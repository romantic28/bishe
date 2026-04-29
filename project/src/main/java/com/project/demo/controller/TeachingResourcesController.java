package com.project.demo.controller;

import com.alibaba.fastjson.JSONObject;
import com.project.demo.controller.base.BaseController;
import com.project.demo.entity.TeachingResources;
import com.project.demo.service.TeachingResourcesService;
import com.project.demo.rpc.service.UserRPCService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import java.io.File;
import java.io.IOException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 教学资源控制器
 *
 * 改造说明：
 *  1. 禁用通用 /add，强制走 /addResource（保证业务字段完整性）
 *  2. 覆盖 /set、/del，加资源归属校验
 *  3. 修复 /get_published_list：按 chapter_order+resource_order 双排序
 *  4. 新增 /get_by_chapter：教师端按章节查全部资源（含草稿）
 *  5. 其余通用接口（get_list、get_obj）直接继承不受影响
 */
@Slf4j
@RestController
@RequestMapping("/teaching_resources")
public class TeachingResourcesController extends BaseController<TeachingResources, TeachingResourcesService> {

    @Autowired
    private TeachingResourcesService teachingResourcesService;

    @Autowired
    private UserRPCService userRPCService;

    @Autowired
    public void setService(TeachingResourcesService service) {
        this.service = service;
    }

    // ══════════════════════════════════════════════════════
    // 禁用通用 /add，防止绕过业务校验直接写库
    // ══════════════════════════════════════════════════════
    @Override
    @PostMapping("/add")
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        return error(40000, "请使用 /addResource 接口新增教学资源");
    }

    // ══════════════════════════════════════════════════════
    // 覆盖 /set：加资源归属校验
    // ══════════════════════════════════════════════════════
    @Override
    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        String token = request.getHeader("x-auth-token");
        Map<String, Object> userInfo = getUserInfoFromToken(token);
        if (userInfo == null) return error(10000, "用户未登录");

        String resourceIdStr = request.getParameter("teaching_resources_id");
        if (resourceIdStr == null || resourceIdStr.isEmpty())
            return error(30000, "缺少参数 teaching_resources_id");
        Integer resourceId;
        try { resourceId = Integer.parseInt(resourceIdStr); }
        catch (NumberFormatException e) { return error(30000, "teaching_resources_id 格式错误"); }

        String userGroup = userInfo.get("user_group") != null ? userInfo.get("user_group").toString() : "";
        if (!"管理员".equals(userGroup)) {
            Integer userId = parseUserId(userInfo);
            if (userId == null) return error(10000, "无法获取用户信息");
            if (!verifyResourceOwner(resourceId, userId))
                return error(10000, "无权限：只有资源创建者可修改");
        }
        service.update(service.readQuery(request), service.readConfig(request), service.readBody(request.getReader()));
        return success(1);
    }

    // ══════════════════════════════════════════════════════
    // 覆盖 /del：加资源归属校验
    // ══════════════════════════════════════════════════════
    @Override
    @RequestMapping("/del")
    @Transactional
    public Map<String, Object> del(HttpServletRequest request) {
        String token = request.getHeader("x-auth-token");
        Map<String, Object> userInfo = getUserInfoFromToken(token);
        if (userInfo == null) return error(10000, "用户未登录");

        String resourceIdStr = request.getParameter("teaching_resources_id");
        if (resourceIdStr == null || resourceIdStr.isEmpty())
            return error(30000, "缺少参数 teaching_resources_id");
        Integer resourceId;
        try { resourceId = Integer.parseInt(resourceIdStr); }
        catch (NumberFormatException e) { return error(30000, "teaching_resources_id 格式错误"); }

        String userGroup = userInfo.get("user_group") != null ? userInfo.get("user_group").toString() : "";
        if (!"管理员".equals(userGroup)) {
            Integer userId = parseUserId(userInfo);
            if (userId == null) return error(10000, "无法获取用户信息");
            if (!verifyResourceOwner(resourceId, userId))
                return error(10000, "无权限：只有资源创建者可删除");
        }
        service.delete(service.readQuery(request), service.readConfig(request));
        return success(1);
    }

    // ══════════════════════════════════════════════════════
    // 上传资源文件
    // ══════════════════════════════════════════════════════
    @PostMapping("/uploadResource")
    public Map<String, Object> uploadResource(@RequestParam("file") MultipartFile file) {
        if (file.isEmpty()) return error(30000, "没有选择文件");
        try {
            if (file.getSize() > 500L * 1024 * 1024) return error(30000, "文件大小超过限制（最大500MB）");
            String fileName = file.getOriginalFilename();
            if (fileName == null || !fileName.contains(".")) return error(30000, "无效的文件名");
            String ext = fileName.substring(fileName.lastIndexOf(".") + 1).toLowerCase();
            if (!isAllowedFileType(ext)) return error(30000, "不支持的文件类型：" + ext);

            String dirPath = System.getProperty("user.dir") + "/project/src/main/resources/static/teaching_resources/";
            File dir = new File(dirPath);
            if (!dir.exists()) dir.mkdirs();

            String newFileName = System.currentTimeMillis() + "_" + fileName;
            file.transferTo(new File(dirPath + newFileName));

            JSONObject json = new JSONObject();
            json.put("url", "/api/upload/teaching_resources/" + newFileName);
            json.put("file_size", file.getSize());
            json.put("file_name", newFileName);
            return success(json);
        } catch (IOException e) {
            log.error("上传失败：{}", e.getMessage());
            return error(30000, "上传失败");
        }
    }

    // ══════════════════════════════════════════════════════
    // 新增教学资源（保存为草稿）—— 教师专用
    // ══════════════════════════════════════════════════════
    @PostMapping("/addResource")
    @Transactional
    public Map<String, Object> addResource(HttpServletRequest request) throws IOException {
        String token = request.getHeader("x-auth-token");
        Map<String, Object> userInfo = getUserInfoFromToken(token);
        if (userInfo == null) return error(10000, "用户未登录或 token 已过期");

        Integer userId = parseUserId(userInfo);
        if (userId == null) return error(10000, "无法获取用户信息");

        Object[] teacherInfo = getTeacherInfo(userId);
        if (teacherInfo == null) return error(10000, "当前用户不是教师或教师信息不存在");
        Integer teacherUserId = ((Number) teacherInfo[0]).intValue();
        String teacherName    = (String) teacherInfo[1];

        Map<String, Object> body = service.readBody(request.getReader());
        if (body == null) return error(30000, "请求体为空");

        if (body.get("chapter_id") == null)          return error(30000, "必填字段缺失：chapter_id");
        if (body.get("course_information_id") == null) return error(30000, "必填字段缺失：course_information_id");
        if (isBlank(body.get("resource_title")))     return error(30000, "必填字段缺失：resource_title");
        if (isBlank(body.get("resource_file")))      return error(30000, "必填字段缺失：resource_file");

        String resourceType = body.get("resource_type") != null ? body.get("resource_type").toString() : "video";
        if (!resourceType.matches("video|document|image|audio"))
            return error(30000, "resource_type 无效，允许值：video/document/image/audio");

        body.put("teacher_user_id", teacherUserId);
        body.put("teacher_name",    teacherName);
        body.put("status",          "draft");
        body.put("is_public",       0);
        body.put("hits",            0);
        body.put("resource_type",   resourceType);
        body.putIfAbsent("resource_order", 0);
        body.putIfAbsent("duration",       0);
        body.putIfAbsent("file_size",      0);
        body.putIfAbsent("access_level",   "all");
        body.put("create_time", Timestamp.valueOf(LocalDateTime.now()));
        body.put("update_time", Timestamp.valueOf(LocalDateTime.now()));

        service.insert(body);

        JSONObject result = new JSONObject();
        result.put("status",      "draft");
        result.put("create_time", body.get("create_time"));
        return success(result);
    }

    @PostMapping("/publish")
    @Transactional
    public Map<String, Object> publish(HttpServletRequest request) {
        String token = request.getHeader("x-auth-token");
        Map<String, Object> userInfo = getUserInfoFromToken(token);
        if (userInfo == null) return error(10000, "用户未登录");
        String resourceIdStr = request.getParameter("teaching_resources_id");
        if (resourceIdStr == null || resourceIdStr.isEmpty()) return error(30000, "缺少参数 teaching_resources_id");
        Integer resourceId;
        try { resourceId = Integer.parseInt(resourceIdStr); } catch (NumberFormatException e) { return error(30000, "teaching_resources_id 格式错误"); }
        String userGroup = userInfo.get("user_group") != null ? userInfo.get("user_group").toString() : "";
        if (!"管理员".equals(userGroup)) {
            Integer userId = parseUserId(userInfo);
            if (userId == null) return error(10000, "无法获取用户信息");
            if (!verifyResourceOwner(resourceId, userId)) return error(10000, "无权限：只有资源创建者可发布");
        }
        try { return success(teachingResourcesService.publishResource(resourceId)); }
        catch (RuntimeException e) { return error(30000, e.getMessage()); }
    }

    @PostMapping("/unpublish")
    @Transactional
    public Map<String, Object> unpublish(HttpServletRequest request) {
        String token = request.getHeader("x-auth-token");
        Map<String, Object> userInfo = getUserInfoFromToken(token);
        if (userInfo == null) return error(10000, "用户未登录");
        String resourceIdStr = request.getParameter("teaching_resources_id");
        if (resourceIdStr == null || resourceIdStr.isEmpty()) return error(30000, "缺少参数 teaching_resources_id");
        Integer resourceId;
        try { resourceId = Integer.parseInt(resourceIdStr); } catch (NumberFormatException e) { return error(30000, "teaching_resources_id 格式错误"); }
        String userGroup = userInfo.get("user_group") != null ? userInfo.get("user_group").toString() : "";
        if (!"管理员".equals(userGroup)) {
            Integer userId = parseUserId(userInfo);
            if (userId == null) return error(10000, "无法获取用户信息");
            if (!verifyResourceOwner(resourceId, userId)) return error(10000, "无权限：只有资源创建者可撤回");
        }
        try { return success(teachingResourcesService.unpublishResource(resourceId)); }
        catch (RuntimeException e) { return error(30000, e.getMessage()); }
    }

    @PostMapping("/add_hits")
    @Transactional
    public Map<String, Object> addHits(HttpServletRequest request) {
        String resourceIdStr = request.getParameter("teaching_resources_id");
        if (resourceIdStr == null || resourceIdStr.isEmpty()) return error(30000, "缺少参数 teaching_resources_id");
        Integer resourceId;
        try { resourceId = Integer.parseInt(resourceIdStr); } catch (NumberFormatException e) { return error(30000, "teaching_resources_id 格式错误"); }
        return success(teachingResourcesService.incrementHits(resourceId));
    }

    @RequestMapping("/get_published_list")
    public Map<String, Object> getPublishedList(HttpServletRequest request) {
        String courseIdStr = request.getParameter("course_information_id");
        if (courseIdStr == null || courseIdStr.isEmpty()) return error(30000, "缺少参数 course_information_id");
        Integer courseId;
        try { courseId = Integer.parseInt(courseIdStr); } catch (NumberFormatException e) { return error(30000, "course_information_id 格式错误"); }
        Integer chapterId = null;
        String chapterIdStr = request.getParameter("chapter_id");
        if (chapterIdStr != null && !chapterIdStr.isEmpty()) {
            try { chapterId = Integer.parseInt(chapterIdStr); } catch (NumberFormatException ignored) {}
        }
        return success(teachingResourcesService.getPublishedByCourse(courseId, chapterId));
    }

    @RequestMapping("/get_by_chapter")
    public Map<String, Object> getByChapter(HttpServletRequest request) {
        String token = request.getHeader("x-auth-token");
        Map<String, Object> userInfo = getUserInfoFromToken(token);
        if (userInfo == null) return error(10000, "用户未登录");
        String chapterIdStr = request.getParameter("chapter_id");
        if (chapterIdStr == null || chapterIdStr.isEmpty()) return error(30000, "缺少参数 chapter_id");
        Integer chapterId;
        try { chapterId = Integer.parseInt(chapterIdStr); } catch (NumberFormatException e) { return error(30000, "chapter_id 格式错误"); }
        return success(teachingResourcesService.getAllByChapter(chapterId));
    }

    private Map<String, Object> getUserInfoFromToken(String token) {
        if (token == null || token.trim().isEmpty()) return null;
        try {
            Map<String, String> header = new HashMap<>();
            header.put("x-auth-token", token);
            Map<String, Object> response = userRPCService.state(new HashMap<>(), header);
            if (response == null) return null;
            Object result = response.get("result");
            if (result instanceof Map) {
                Map<String, Object> resultMap = (Map<String, Object>) result;
                if (resultMap.containsKey("obj")) return (Map<String, Object>) resultMap.get("obj");
                return resultMap;
            }
        } catch (Exception e) { log.error("获取用户信息失败：{}", e.getMessage()); }
        return null;
    }

    private Integer parseUserId(Map<String, Object> userInfo) {
        try {
            Object id = userInfo.get("userId");
            if (id == null) id = userInfo.get("user_id");
            if (id == null) return null;
            return ((Number) id).intValue();
        } catch (Exception e) { return null; }
    }

    private Object[] getTeacherInfo(Integer userId) {
        try {
            String sql = "SELECT teacher_user_id, teachers_name FROM teacher_user WHERE user_id = " + userId;
            List<?> list = teachingResourcesService.runCountSql(sql).getResultList();
            if (list.isEmpty()) return null;
            Object row = list.get(0);
            if (row instanceof Object[]) {
                Object[] arr = (Object[]) row;
                return new Object[]{ arr[0], arr[1] };
            }
            return null;
        } catch (Exception e) { log.error("查询 teacher_user 失败：{}", e.getMessage()); return null; }
    }

    private boolean verifyResourceOwner(Integer resourceId, Integer userId) {
        try {
            String sql = "SELECT COUNT(*) FROM teaching_resources tr "
                    + "JOIN teacher_user tu ON tr.teacher_user_id = tu.teacher_user_id "
                    + "WHERE tr.teaching_resources_id = " + resourceId + " AND tu.user_id = " + userId;
            List<?> list = teachingResourcesService.runCountSql(sql).getResultList();
            if (list.isEmpty()) return false;
            return ((Number) list.get(0)).intValue() > 0;
        } catch (Exception e) { log.error("校验资源归属失败：{}", e.getMessage()); return false; }
    }

    private boolean isBlank(Object val) {
        return val == null || val.toString().trim().isEmpty();
    }

    private boolean isAllowedFileType(String ext) {
        return ext.matches("mp4|avi|mov|pdf|doc|docx|jpg|jpeg|png|gif|mp3|wav|m4a");
    }
}
