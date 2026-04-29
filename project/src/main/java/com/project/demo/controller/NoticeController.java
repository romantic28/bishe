package com.project.demo.controller;

import com.alibaba.fastjson.JSON;
import com.project.demo.entity.Notice;
import com.project.demo.service.NoticeService;

import com.project.demo.controller.base.BaseController;
import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.Map;

/**
 * 公告：(Notice)表实体类
 */
@RestController
@RequestMapping("notice")
public class NoticeController extends BaseController<Notice, NoticeService> {
    /**
     * 服务对象
     */
    @Autowired
    public NoticeController(NoticeService service) {
        setService(service);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
            Notice notice = JSON.parseObject(JSON.toJSONString(service.readBody(request.getReader())),Notice.class);
        notice.setNoticeId(null);
        if (notice.getNoticeId()!=null){
            throw new IllegalArgumentException("新增数据id必须为空");
        }
        if (notice.getTitle()== null || notice.getTitle().trim().isEmpty()){
            throw new IllegalArgumentException("标题不能为空");
        }
        this.addEntity(notice);
            System.out.println("公告新增成功");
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


