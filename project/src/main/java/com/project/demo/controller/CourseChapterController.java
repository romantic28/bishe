package com.project.demo.controller;

import com.project.demo.controller.base.BaseController;
import com.project.demo.entity.CourseChapter;
import com.project.demo.service.CourseChapterService;
import com.project.demo.rpc.service.UserRPCService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 课程章节控制器
 * 在 BaseController 通用 CRUD 基础上，覆盖 add/set/del 以注入 create_by 并进行权限校验。
 * 其余接口（get_list、get_obj）直接继承，不受影响。
 */
@Slf4j
@RestController
@RequestMapping("/course_chapter")
public class CourseChapterController extends BaseController<CourseChapter, CourseChapterService> {

    @Autowired
    private UserRPCService userRPCService;

    @Autowired
    public void setService(CourseChapterService service) {
        this.service = service;
    }

    // ─────────────────────────────────────────────
    // 覆盖：新增章节
    // 额外逻辑：注入 create_by，校验 course_information_id 归属当前教师
    // ─────────────────────────────────────────────
    @Override
    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        String token = request.getHeader("x-auth-token");

        // 获取当前登录用户信息
        Map<String, Object> userInfo = getUserInfoFromToken(token);
        if (userInfo == null) {
            return error(10000, "用户未登录");
        }

        Integer userId = parseUserId(userInfo);
        if (userId == null) {
            return error(10000, "无法获取用户信息");
        }

        // 读取请求体
        Map<String, Object> body = service.readBody(request.getReader());
        if (body == null) {
            return error(30000, "请求体为空");
        }

        // 校验必填字段
        if (body.get("chapter_name") == null || body.get("chapter_name").toString().trim().isEmpty()) {
            return error(30000, "章节名称不能为空");
        }
        if (body.get("course_information_id") == null) {
            return error(30000, "课程ID不能为空");
        }

        Integer courseInfoId = parseInteger(body.get("course_information_id"));
        if (courseInfoId == null) {
            return error(30000, "课程ID格式错误");
        }

        // 查询当前用户是否为教师
        Integer teacherUserId = getTeacherUserId(userId);
        if (teacherUserId == null) {
            // 非教师身份（管理员）允许操作，不做归属校验
            String userGroup = userInfo.get("user_group") != null ? userInfo.get("user_group").toString() : "";
            if (!"管理员".equals(userGroup)) {
                return error(10000, "无权限：仅教师或管理员可新增章节");
            }
        } else {
            // 教师：校验 course_information_id 是否属于当前教师
            if (!isCourseOwner(courseInfoId, teacherUserId)) {
                return error(10000, "无权限：该课程不属于当前教师");
            }
        }

        // 注入 create_by
        body.put("create_by", userId);

        service.insert(body);
        return success(1);
    }

    // ─────────────────────────────────────────────
    // 覆盖：修改章节
    // 额外逻辑：校验章节归属当前教师
    // ─────────────────────────────────────────────
    @Override
    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        String token = request.getHeader("x-auth-token");

        Map<String, Object> userInfo = getUserInfoFromToken(token);
        if (userInfo == null) {
            return error(10000, "用户未登录");
        }

        Integer userId = parseUserId(userInfo);
        if (userId == null) {
            return error(10000, "无法获取用户信息");
        }

        // 从 query 获取 chapter_id
        String chapterIdStr = request.getParameter("chapter_id");
        if (chapterIdStr == null || chapterIdStr.isEmpty()) {
            return error(30000, "缺少参数 chapter_id");
        }
        Integer chapterId;
        try {
            chapterId = Integer.parseInt(chapterIdStr);
        } catch (NumberFormatException e) {
            return error(30000, "chapter_id 格式错误");
        }

        // 管理员跳过归属校验
        String userGroup = userInfo.get("user_group") != null ? userInfo.get("user_group").toString() : "";
        if (!"管理员".equals(userGroup)) {
            Integer teacherUserId = getTeacherUserId(userId);
            if (teacherUserId == null) {
                return error(10000, "无权限：仅教师或管理员可修改章节");
            }
            if (!isChapterOwner(chapterId, teacherUserId)) {
                return error(10000, "无权限：该章节不属于当前教师");
            }
        }

        // 校验通过，执行父类 set 逻辑
        service.update(service.readQuery(request), service.readConfig(request), service.readBody(request.getReader()));
        return success(1);
    }

    // ─────────────────────────────────────────────
    // 覆盖：删除章节
    // 额外逻辑：校验章节归属当前教师（级联删除资源由 DB 外键保证）
    // ─────────────────────────────────────────────
    @Override
    @RequestMapping("/del")
    @Transactional
    public Map<String, Object> del(HttpServletRequest request) {
        String token = request.getHeader("x-auth-token");

        Map<String, Object> userInfo = getUserInfoFromToken(token);
        if (userInfo == null) {
            return error(10000, "用户未登录");
        }

        Integer userId = parseUserId(userInfo);
        if (userId == null) {
            return error(10000, "无法获取用户信息");
        }

        String chapterIdStr = request.getParameter("chapter_id");
        if (chapterIdStr == null || chapterIdStr.isEmpty()) {
            return error(30000, "缺少参数 chapter_id");
        }
        Integer chapterId;
        try {
            chapterId = Integer.parseInt(chapterIdStr);
        } catch (NumberFormatException e) {
            return error(30000, "chapter_id 格式错误");
        }

        // 管理员跳过归属校验
        String userGroup = userInfo.get("user_group") != null ? userInfo.get("user_group").toString() : "";
        if (!"管理员".equals(userGroup)) {
            Integer teacherUserId = getTeacherUserId(userId);
            if (teacherUserId == null) {
                return error(10000, "无权限：仅教师或管理员可删除章节");
            }
            if (!isChapterOwner(chapterId, teacherUserId)) {
                return error(10000, "无权限：该章节不属于当前教师");
            }
        }

        service.delete(service.readQuery(request), service.readConfig(request));
        return success(1);
    }

    // ═══════════════════════════════════════════════
    // 私有辅助方法
    // ═══════════════════════════════════════════════

    /**
     * 通过 token 获取当前登录用户信息
     */
    private Map<String, Object> getUserInfoFromToken(String token) {
        if (token == null || token.trim().isEmpty()) {
            return null;
        }
        try {
            Map<String, String> header = new HashMap<>();
            header.put("x-auth-token", token);
            Map<String, Object> response = userRPCService.state(new HashMap<>(), header);
            if (response == null) return null;

            Object result = response.get("result");
            if (result instanceof Map) {
                Map<String, Object> resultMap = (Map<String, Object>) result;
                // 兼容两种响应结构：{result: {obj: {...}}} 和 {result: {...}}
                if (resultMap.containsKey("obj")) {
                    return (Map<String, Object>) resultMap.get("obj");
                }
                return resultMap;
            }
        } catch (Exception e) {
            log.error("获取用户信息失败：{}", e.getMessage());
        }
        return null;
    }

    /**
     * 从用户信息 Map 安全解析 userId
     */
    private Integer parseUserId(Map<String, Object> userInfo) {
        try {
            Object id = userInfo.get("userId");
            if (id == null) id = userInfo.get("user_id");
            if (id == null) return null;
            return ((Number) id).intValue();
        } catch (Exception e) {
            return null;
        }
    }

    /**
     * 通过 userId 查询对应的 teacher_user_id
     * 若该 userId 不是教师，返回 null
     */
    private Integer getTeacherUserId(Integer userId) {
        try {
            String sql = "SELECT teacher_user_id FROM teacher_user WHERE user_id = " + userId;
            javax.persistence.Query query = service.runCountSql(sql);
            List resultList = query.getResultList();
            if (resultList.isEmpty()) return null;
            return ((Number) resultList.get(0)).intValue();
        } catch (Exception e) {
            log.error("查询 teacher_user_id 失败：{}", e.getMessage());
            return null;
        }
    }

    /**
     * 校验课程是否属于指定教师
     */
    private boolean isCourseOwner(Integer courseInfoId, Integer teacherUserId) {
        try {
            String sql = "SELECT COUNT(*) FROM course_information WHERE course_information_id = "
                    + courseInfoId + " AND teacher_user = " + teacherUserId;
            javax.persistence.Query query = service.runCountSql(sql);
            List resultList = query.getResultList();
            if (resultList.isEmpty()) return false;
            return ((Number) resultList.get(0)).intValue() > 0;
        } catch (Exception e) {
            log.error("校验课程归属失败：{}", e.getMessage());
            return false;
        }
    }

    /**
     * 校验章节是否属于指定教师（通过 course_information 的 teacher_user 字段关联）
     */
    private boolean isChapterOwner(Integer chapterId, Integer teacherUserId) {
        try {
            String sql = "SELECT COUNT(*) FROM course_chapter cc "
                    + "JOIN course_information ci ON cc.course_information_id = ci.course_information_id "
                    + "WHERE cc.chapter_id = " + chapterId
                    + " AND ci.teacher_user = " + teacherUserId;
            javax.persistence.Query query = service.runCountSql(sql);
            List resultList = query.getResultList();
            if (resultList.isEmpty()) return false;
            return ((Number) resultList.get(0)).intValue() > 0;
        } catch (Exception e) {
            log.error("校验章节归属失败：{}", e.getMessage());
            return false;
        }
    }

    /**
     * 安全解析 Integer
     */
    private Integer parseInteger(Object val) {
        if (val == null) return null;
        try {
            return ((Number) val).intValue();
        } catch (Exception e) {
            try {
                return Integer.parseInt(val.toString());
            } catch (Exception ex) {
                return null;
            }
        }
    }
}
