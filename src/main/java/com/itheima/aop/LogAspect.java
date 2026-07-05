package com.itheima.aop;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.itheima.anno.Log;
import com.itheima.mapper.OperateLogMapper;
import com.itheima.pojo.OperateLog;
import com.itheima.utils.CurrentHolder;
import jakarta.servlet.http.HttpServletRequest;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.reflect.MethodSignature;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import java.lang.reflect.Method;
import java.time.LocalDateTime;
import java.util.Arrays;

@Slf4j
@Component
@Aspect
public class LogAspect {

    @Autowired
    private OperateLogMapper operateLogMapper;

    // 引入 Jackson 的 ObjectMapper 用于将对象/数组转为 JSON 字符串
    private final ObjectMapper objectMapper = new ObjectMapper();

    /**
     * 环绕通知：拦截 com.itheima.controller 包下所有带有 @Log 注解的方法
     */
    @Around("@annotation(com.itheima.anno.Log)")
    public Object logOperation(ProceedingJoinPoint joinPoint) throws Throwable {
        // 在执行方法前就获取用户ID（避免 ThreadLocal 被提前清理）
        Integer userId = getCurrentUserId();
        log.info("当前操作人ID: {}", userId);

        // 1.记录方法开始执行时间
        long startTime = System.currentTimeMillis();

        // 2.获取目标方法信息
        MethodSignature signature = (MethodSignature) joinPoint.getSignature();
        Method method = signature.getMethod();

        // 3.执行目标业务方法
        Object result = joinPoint.proceed();

        // 4.计算方法执行耗时
        long endTime = System.currentTimeMillis();
        long costTime = endTime - startTime;

        // 5.封装操作日志实体
        OperateLog operatelog = new OperateLog();
        operatelog.setOperateEmpId(userId); // 使用之前获取的用户ID
        operatelog.setOperateTime(LocalDateTime.now());
        operatelog.setCostTime(costTime);
        operatelog.setClassName(method.getDeclaringClass().getName()); // 目标类名
        operatelog.setMethodName(method.getName()); // 目标方法名
        operatelog.setMethodParams(Arrays.toString(joinPoint.getArgs())); // 方法入参
        operatelog.setReturnValue(result != null ? result.toString() : "void"); // 方法返回值

        // 6.保存日志
        operateLogMapper.insert(operatelog);
        log.info("记录操作日志：{}", operatelog);

        return result;
    }

    private Integer getCurrentUserId() {
        ServletRequestAttributes attributes = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        if (attributes != null) {
            HttpServletRequest request = attributes.getRequest();
            Integer userId = (Integer) request.getAttribute("userId");
            if (userId != null) {
                return userId;
            }
        }
        // 如果 request 域里没有，再尝试从 ThreadLocal 拿
        return CurrentHolder.getCurrentId();
    }
}