package com.project.demo.controller;

import com.alibaba.fastjson.JSON;
import com.project.demo.entity.Article;
import com.project.demo.service.ArticleService;

import com.project.demo.controller.base.BaseController;
import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.Map;

/**
 * 文章：用于内容管理系统的文章(Article)表控制层
 */
@RestController
@RequestMapping("article")
public class ArticleController extends BaseController<Article, ArticleService> {
    /**
     * 服务对象
     */
    @Autowired
    public ArticleController(ArticleService service) {
        setService(service);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
            Article article = JSON.parseObject(JSON.toJSONString(service.readBody(request.getReader())),Article.class);
        article.setArticleId(null);
        if (article.getArticleId()!=null){
            throw new IllegalArgumentException("新增数据id必须为空");
        }
        if (article.getTitle()== null || article.getTitle().trim().isEmpty()){
            throw new IllegalArgumentException("标题不能为空");
        }
        this.addEntity(article);
            System.out.println("文章新增成功");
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


