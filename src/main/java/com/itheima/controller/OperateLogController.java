package com.itheima.controller;

import com.itheima.mapper.EmpLogMapper;
import com.itheima.pojo.OperateLog;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.service.EmpLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/log")
@Slf4j
public class OperateLogController {
    @Autowired
    private EmpLogService empLogService;
    @GetMapping("/page")
    public Result findAllLog(Integer page, Integer pageSize){
        log.info("分页查询操作日志,查询页码：{},查询的每页记录数：{}",page,pageSize);
        PageResult<OperateLog> pageResult = empLogService.findAllLog(page,pageSize);
        return Result.success(pageResult);
    }
}
