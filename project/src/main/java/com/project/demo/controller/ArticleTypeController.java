package com.project.demo.controller;

import com.alibaba.fastjson.JSON;
import com.project.demo.entity.ArticleType;
import com.project.demo.service.ArticleTypeService;

import com.project.demo.controller.base.BaseController;
import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.Map;

/**
 * 文章频道：用于汇总浏览文章，在不同频道下展示不同文章。(ArticleType)表控制层
 */
@RestController
@RequestMapping("article_type")
public class ArticleTypeController extends BaseController<ArticleType, ArticleTypeService> {
    /**
     * 服务对象
     */
    @Autowired
    public ArticleTypeController(ArticleTypeService service) {
        setService(service);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
            ArticleType articleType = JSON.parseObject(JSON.toJSONString(service.readBody(request.getReader())),ArticleType.class);
        articleType.setTypeId(null);
        if (articleType.getTypeId()!=null){
            throw new IllegalArgumentException("新增数据id必须为空");
        }
        if (articleType.getName()== null || articleType.getName().trim().isEmpty()){
            throw new IllegalArgumentException("名称不能为空");
        }
        this.addEntity(articleType);
            System.out.println("类型新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        this.service.update(this.service.readQuery(request), this.service.readConfig(request), this.service.readBody(request.getReader()));
        return success(1);
    }

    @RequestMapping(value = "/del")
    @Transactional
    public Map<String, Object> del(HttpServletRequest request) {
        this.service.delete(service.readQuery(request), service.readConfig(request));
        return success(1);
    }

    @RequestMapping("/get_list")
    public Map<String, Object> getList(HttpServletRequest request) {
        Map<String, Object> map = this.service.selectToPage(service.readQuery(request), service.readConfig(request));
        return success(map);
    }

}


