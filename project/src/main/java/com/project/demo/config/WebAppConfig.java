package com.project.demo.config;

import com.project.demo.interceptor.LoginInterceptor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.servlet.config.annotation.ViewControllerRegistry;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
/**
 */
@Configuration
@Slf4j
public class WebAppConfig implements WebMvcConfigurer {

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        //登录拦截的管理器
        InterceptorRegistration registration = registry.addInterceptor(loginInterceptor());
        //拦截的地址
        registration.addPathPatterns("/**");
        registration.excludePathPatterns("/upload/teaching_resources/**");
        //方行的地址
//        registration.excludePathPatterns("/**");
        //根据需要拦截，一般设置所有地址拦截，放行公共连接
        registration.excludePathPatterns(
            "/",
            "/index.html",
            "/assets/**",
            "/favicon.svg",
            "/upload/teaching_resources/**"
        );
    }
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        String staticRoot = "file:" + System.getProperty("user.dir") + "/project/src/main/resources/static/";
        String teachingResourcePath = "file:" + System.getProperty("user.dir") + "/project/src/main/resources/static/teaching_resources/";
    
        registry.addResourceHandler("/upload/**")
                .addResourceLocations(staticRoot);
    
        registry.addResourceHandler("/upload/teaching_resources/**")
                .addResourceLocations(teachingResourcePath);
    }
    @Override
    public void addViewControllers(ViewControllerRegistry registry) {
    registry.addViewController("/{spring:[^.]+}")
            .setViewName("forward:/index.html");
    registry.addViewController("/**/{spring:[^.]+}")
            .setViewName("forward:/index.html");
    }

    @Bean
    public LoginInterceptor loginInterceptor(){
        return new LoginInterceptor();
    }

}
