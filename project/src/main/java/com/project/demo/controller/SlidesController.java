package com.project.demo.controller;

import com.alibaba.fastjson.JSON;
import com.project.demo.entity.Slides;
import com.project.demo.service.SlidesService;

import com.project.demo.controller.base.BaseController;
import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.Map;

/**
 * 轮播图：(Slides)表控制层
 */
@RestController
@RequestMapping("slides")
public class SlidesController extends BaseController<Slides, SlidesService> {
    /**
     * 服务对象
     */
    @Autowired
    public SlidesController(SlidesService service) {
        setService(service);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
            Slides slides = JSON.parseObject(JSON.toJSONString(service.readBody(request.getReader())),Slides.class);
        slides.setSlidesId(null);
        if (slides.getSlidesId()!=null){
            throw new IllegalArgumentException("新增数据id必须为空");
        }
        if (slides.getTitle()== null || slides.getTitle().trim().isEmpty()){
            throw new IllegalArgumentException("标题不能为空");
        }
        this.addEntity(slides);
            System.out.println("轮播图新增成功");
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


