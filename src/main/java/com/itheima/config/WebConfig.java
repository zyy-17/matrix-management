package com.itheima.config;

import com.itheima.interceptor.TokenInterceptor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ViewControllerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {
    @Autowired
    private TokenInterceptor tokenInterceptor;

    @Override
    public void addViewControllers(ViewControllerRegistry registry) {
        // 💡 完善点 1：移除或注释掉本地 forward 到 index.html 的配置
        // 因为现在前端静态资源由 Nginx 负责处理和分发，后端不再需要接管 "/" 的视图跳转
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(tokenInterceptor)
                .addPathPatterns("/**")
                .excludePathPatterns(
                        "/login",      // 登录接口必须放行
                        "/upload",     // 上传接口根据你的业务决定是否放行
                        "/error"       // SpringBoot 默认错误页面放行
                );
    }
}