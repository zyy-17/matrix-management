package com.itheima.service;

import com.itheima.pojo.EmpLog;
import com.itheima.pojo.OperateLog;
import com.itheima.pojo.PageResult;

public interface EmpLogService {
    public void insertLog(EmpLog empLog);

    PageResult<OperateLog> findAllLog(Integer page, Integer pageSize);

}