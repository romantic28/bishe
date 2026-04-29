package com.project.demo.controller;

import com.project.demo.entity.Collect;
import com.project.demo.service.CollectService;

import com.project.demo.controller.base.BaseController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

/**
 * 收藏：(Collect)表控制层
 *
 */
@RestController
@RequestMapping("collect")
public class CollectController extends BaseController<Collect, CollectService> {
    /**
     * 服务对象
     */
    @Autowired
    public CollectController(CollectService service) {
        setService(service);
    }

    /**
     * 添加收藏
     * POST /api/collect
     */
    @PostMapping
    @Transactional
    public Map<String, Object> addCollect(HttpServletRequest request) throws IOException {
        Map<String, Object> paramMap = service.readBody(request.getReader());
        
        Integer userId = paramMap.get("user_id") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("user_id")));
        String sourceTable = paramMap.get("source_table") == null ? null : String.valueOf(paramMap.get("source_table"));
        Integer sourceId = paramMap.get("source_id") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("source_id")));
        String title = paramMap.get("title") == null ? null : String.valueOf(paramMap.get("title"));
        String img = paramMap.get("img") == null ? null : String.valueOf(paramMap.get("img"));
        
        if (userId == null || sourceTable == null || sourceId == null) {
            return error(30000, "缺少必要参数");
        }
        
        Integer collectId = service.addCollect(userId, sourceTable, sourceId, title, img);
        Integer collectLen = service.getCourseCollectCount(sourceId);
        
        Map<String, Object> result = new HashMap<>();
        result.put("collect_id", collectId);
        result.put("collect_len", collectLen);
        
        return success(result);
    }

    /**
     * 删除收藏
     * DELETE /api/collect/{collect_id}
     */
    @DeleteMapping("/{collectId}")
    @Transactional
    public Map<String, Object> deleteCollect(@PathVariable Integer collectId) {
        service.deleteCollect(collectId);
        return success(null);
    }

    /**
     * 查询收藏列表
     * GET /api/collect/list
     */
    @GetMapping("/list")
    public Map<String, Object> getCollectList(HttpServletRequest request) {
        return getList(request);
    }
}


