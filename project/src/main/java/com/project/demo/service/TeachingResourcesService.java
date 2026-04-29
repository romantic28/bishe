package com.project.demo.service;

import com.project.demo.entity.TeachingResources;
import com.project.demo.service.base.BaseService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.Query;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 教学资源 Service
 * 在 BaseService 通用能力基础上，新增业务专用查询和状态变更方法。
 */
@Slf4j
@Service
public class TeachingResourcesService extends BaseService<TeachingResources> {

    /**
     * 增加资源点击数
     */
    @Transactional
    public Map<String, Object> incrementHits(Integer resourceId) {
        String sql = "UPDATE teaching_resources SET hits = hits + 1 WHERE teaching_resources_id = " + resourceId;
        runCountSql(sql).executeUpdate();

        String selectSql = "SELECT hits FROM teaching_resources WHERE teaching_resources_id = " + resourceId;
        List<?> resultList = runCountSql(selectSql).getResultList();
        Integer hits = resultList.isEmpty() ? 0 : ((Number) resultList.get(0)).intValue();

        Map<String, Object> result = new HashMap<>();
        result.put("hits", hits);
        return result;
    }

    /**
     * 发布资源（draft → published）
     */
    @Transactional
    public Map<String, Object> publishResource(Integer resourceId) {
        // 先查资源当前状态，给出明确错误提示
        String checkSql = "SELECT status FROM teaching_resources WHERE teaching_resources_id = " + resourceId;
        List<?> checkResult = runCountSql(checkSql).getResultList();
        if (checkResult.isEmpty()) {
            throw new RuntimeException("资源不存在（ID: " + resourceId + "）");
        }
        String currentStatus = checkResult.get(0).toString();
        if (!"draft".equals(currentStatus)) {
            throw new RuntimeException("当前资源状态为 [" + currentStatus + "]，无法发布（只有草稿状态可发布）");
        }

        String sql = "UPDATE teaching_resources SET status = 'published', is_public = 1, update_time = NOW() "
                + "WHERE teaching_resources_id = " + resourceId;
        runCountSql(sql).executeUpdate();

        return queryResourceStatus(resourceId);
    }

    /**
     * 撤回发布（published → draft）
     */
    @Transactional
    public Map<String, Object> unpublishResource(Integer resourceId) {
        String checkSql = "SELECT status FROM teaching_resources WHERE teaching_resources_id = " + resourceId;
        List<?> checkResult = runCountSql(checkSql).getResultList();
        if (checkResult.isEmpty()) {
            throw new RuntimeException("资源不存在（ID: " + resourceId + "）");
        }
        String currentStatus = checkResult.get(0).toString();
        if (!"published".equals(currentStatus)) {
            throw new RuntimeException("当前资源状态为 [" + currentStatus + "]，无法撤回（只有已发布状态可撤回）");
        }

        String sql = "UPDATE teaching_resources SET status = 'draft', is_public = 0, update_time = NOW() "
                + "WHERE teaching_resources_id = " + resourceId;
        runCountSql(sql).executeUpdate();

        return queryResourceStatus(resourceId);
    }

    /**
     * 按章节获取所有资源（教师端，含草稿），按 resource_order ASC 排序
     */
    public Map<String, Object> getAllByChapter(Integer chapterId) {
        String sql = "SELECT * FROM teaching_resources WHERE chapter_id = " + chapterId
                + " ORDER BY resource_order ASC";
        Query query = runEntitySql(sql);
        List<?> list = query.getResultList();

        // 统计总数
        String countSql = "SELECT COUNT(*) FROM teaching_resources WHERE chapter_id = " + chapterId;
        List<?> countResult = runCountSql(countSql).getResultList();
        long count = countResult.isEmpty() ? 0 : ((Number) countResult.get(0)).longValue();

        Map<String, Object> result = new HashMap<>();
        result.put("list", list);
        result.put("count", count);
        return result;
    }

    /**
     * 按课程获取已发布资源（学生端），通过视图按章节顺序+资源顺序双排序
     * 利用数据库视图 v_teaching_resources_with_chapter
     */
    public Map<String, Object> getPublishedByCourse(Integer courseInfoId, Integer chapterId) {
        StringBuilder sql = new StringBuilder(
                "SELECT * FROM v_teaching_resources_with_chapter "
                + "WHERE course_information_id = " + courseInfoId
                + " AND teaching_resources_id IN ("
                + "  SELECT teaching_resources_id FROM teaching_resources "
                + "  WHERE course_information_id = " + courseInfoId
                + "  AND status = 'published' AND is_public = 1"
                + ")"
        );
        if (chapterId != null) {
            sql.append(" AND chapter_id = ").append(chapterId);
        }
        sql.append(" ORDER BY chapter_order ASC, resource_order ASC");

        List<?> list = runCountSql(sql.toString()).getResultList();

        // 统计
        StringBuilder countSql = new StringBuilder(
                "SELECT COUNT(*) FROM teaching_resources WHERE course_information_id = " + courseInfoId
                + " AND status = 'published' AND is_public = 1"
        );
        if (chapterId != null) {
            countSql.append(" AND chapter_id = ").append(chapterId);
        }
        List<?> countResult = runCountSql(countSql.toString()).getResultList();
        long count = countResult.isEmpty() ? 0 : ((Number) countResult.get(0)).longValue();

        Map<String, Object> result = new HashMap<>();
        result.put("list", list);
        result.put("count", count);
        return result;
    }

    /**
     * 查询资源当前状态信息（供 publish/unpublish 返回用）
     */
    private Map<String, Object> queryResourceStatus(Integer resourceId) {
        String selectSql = "SELECT teaching_resources_id, status, is_public, update_time "
                + "FROM teaching_resources WHERE teaching_resources_id = " + resourceId;
        List<?> resultList = runCountSql(selectSql).getResultList();

        Map<String, Object> result = new HashMap<>();
        if (!resultList.isEmpty()) {
            Object[] row = (Object[]) resultList.get(0);
            result.put("teaching_resources_id", row[0]);
            result.put("status", row[1]);
            result.put("is_public", row[2]);
            result.put("update_time", row[3]);
        }
        return result;
    }
}
