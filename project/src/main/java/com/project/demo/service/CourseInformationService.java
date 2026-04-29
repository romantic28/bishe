package com.project.demo.service;

import com.project.demo.entity.CourseInformation;
import com.project.demo.entity.Hits;
import com.project.demo.service.base.BaseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.Query;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

/**
 * 课程信息：(CourseInformation)表服务接口
 *
 */
@Service
public class CourseInformationService extends BaseService<CourseInformation> {

    @Autowired
    private HitsService hitsService;

    /**
     * 增加课程点击数
     * @param courseId 课程ID
     * @return 操作结果
     */
    @Transactional
    public Map<String, Object> incrementHits(Integer courseId) {
        return incrementHits(courseId, null);
    }

    /**
     * 增加课程点击数（可选记录用户信息）
     * @param courseId 课程ID
     * @param userId 用户ID（可选）
     * @return 操作结果
     */
    @Transactional
    public Map<String, Object> incrementHits(Integer courseId, Integer userId) {
        try {
            // 更新课程点击数
            String sql = "UPDATE course_information SET hits = hits + 1 WHERE course_information_id = " + courseId;
            Query query = runCountSql(sql);
            query.executeUpdate();
            
            // 如果提供了用户ID，记录到 hits 表
            if (userId != null) {
                Hits hits = new Hits();
                hits.setUserId(userId);
                hits.setSourceTable("course_information");
                hits.setSourceField("course_information_id");
                hits.setSourceId(courseId);
                hits.setCreateTime(Timestamp.valueOf(LocalDateTime.now()));
                hitsService.insert(hits);
            }
            
            return new HashMap<String, Object>() {{
                put("code", 200);
                put("message", "点击数已更新");
                put("data", null);
            }};
        } catch (Exception e) {
            return new HashMap<String, Object>() {{
                put("code", 500);
                put("message", "更新失败");
            }};
        }
    }
}
