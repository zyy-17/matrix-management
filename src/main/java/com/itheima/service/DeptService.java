package com.itheima.service;

import com.itheima.pojo.Dept;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public interface DeptService {

    public List<Dept> findAll();

    public void deleteById(Integer id);

    public void add(Dept dept);

    public Dept getInfo(Integer deptId);

    public void updateById(Dept dept);
}
