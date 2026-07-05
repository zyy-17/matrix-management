package com.itheima.interceptor;

import com.itheima.utils.CurrentHolder;
import com.itheima.utils.JwtUtils;
import io.jsonwebtoken.Claims;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.lang.Nullable;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

@Slf4j
@Component
public class TokenInterceptor implements HandlerInterceptor {
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String token = request.getHeader("token");
        
        if (token == null || token.isEmpty()) {
            log.warn("请求 [{}] 令牌为空，响应401", request.getRequestURI());
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return false;
        }

        try {
            Claims claims = JwtUtils.parseJwt(token);
            Integer id = Integer.valueOf(claims.get("id").toString());
            log.info("请求 [{}] 解析到用户ID: {}", request.getRequestURI(), id);
            request.setAttribute("userId", id);
            CurrentHolder.setCurrentId(id);
        } catch (Exception e) {
            log.warn("请求 [{}] 令牌解析失败: {}", request.getRequestURI(), e.getMessage());
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return false;
        }
        
        log.info("请求 [{}] 令牌合法，放行", request.getRequestURI());
        return true;
    }

    @Override
    public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object handler, @Nullable Exception ex) throws Exception {
        CurrentHolder.remove();
        log.info("线程清理完毕，ThreadLocal 已卸载");
    }
}
