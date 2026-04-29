package com.project.demo.service;

import com.project.demo.entity.Collect;
import com.project.demo.entity.CourseInformation;
import com.project.demo.service.base.BaseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.Query;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 收藏：(Collect)表服务接口
 *
 */
@Service
public class CollectService extends BaseService<Collect> {

    @Autowired
    private CourseInformationService courseInformationService;

    /**
     * 添加收藏
     */
    @Transactional
    public Integer addCollect(Integer userId, String sourceTable, Integer sourceId, String title, String img) {
        Collect collect = new Collect();
        collect.setUserId(userId);
        collect.setSourceTable(sourceTable);
        collect.setSourceId(sourceId);
        collect.setTitle(title);
        collect.setImg(img);
        
        // 使用 EntityManager 持久化并获取自增 ID
        this.insert(collect);
        
        // 查询最新插入的记录以获取 ID
        String sql = "SELECT collect_id FROM collect WHERE user_id = " + userId + 
                     " AND source_table = '" + sourceTable + "'" +
                     " AND source_id = " + sourceId +
                     " ORDER BY create_time DESC LIMIT 1";
        Query query = this.runCountSql(sql);
        List resultList = query.getResultList();
        
        Integer collectId = null;
        if (resultList.size() > 0) {
            collectId = ((Number) resultList.get(0)).intValue();
        }
        
        // 更新课程收藏数
        if ("course_information".equals(sourceTable)) {
            updateCourseCollectCount(sourceId, 1);
        }
        
        return collectId;
    }

    /**
     * 删除收藏
     */
    @Transactional
    public void deleteCollect(Integer collectId) {
        // 先查询收藏信息，获取来源表和来源ID
        Map<String, String> queryMap = new HashMap<>();
        queryMap.put("collect_id", String.valueOf(collectId));
        Query query = this.select(queryMap, new HashMap<>());
        List<Collect> resultList = query.getResultList();
        
        if (resultList.size() > 0) {
            Collect collect = resultList.get(0);
            String sourceTable = collect.getSourceTable();
            Integer sourceId = collect.getSourceId();
            
            // 删除收藏记录
            Map<String, String> deleteMap = new HashMap<>();
            deleteMap.put("collect_id", String.valueOf(collectId));
            this.delete(deleteMap, new HashMap<>());
            
            // 更新课程收藏数
            if ("course_information".equals(sourceTable)) {
                updateCourseCollectCount(sourceId, -1);
            }
        }
    }

    /**
     * 更新课程收藏数
     */
    @Transactional
    public void updateCourseCollectCount(Integer courseId, Integer delta) {
        String sql = "UPDATE course_information SET collect_len = collect_len + " + delta + " WHERE course_information_id = " + courseId;
        Query query = this.runCountSql(sql);
        query.executeUpdate();
    }

    /**
     * 获取课程收藏数
     */
    public Integer getCourseCollectCount(Integer courseId) {
        String sql = "SELECT collect_len FROM course_information WHERE course_information_id = " + courseId;
        Query query = this.runCountSql(sql);
        List resultList = query.getResultList();
        if (resultList.size() > 0) {
            return ((Number) resultList.get(0)).intValue();
        }
        return 0;
    }
}


