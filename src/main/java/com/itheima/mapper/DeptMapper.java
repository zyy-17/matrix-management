package com.itheima.mapper;

import com.itheima.pojo.Dept;
import com.itheima.pojo.Result;
import org.apache.ibatis.annotations.*;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.List;

@Mapper
public interface DeptMapper {

    @Select("select id,name,create_time,update_time from dept order by dept.update_time desc ")
    public List<Dept> selectAll();

    @Delete("delete from dept where id = #{id}")
    public void deleteById(Integer id);

    @Insert("insert into dept(name,create_time,update_time) values (#{name},#{createTime},#{updateTime})")
    public void add(Dept dept);

    @Select("select id,name,dept.create_time,dept.update_time from dept where id = #{id}")
    public Dept selectById(Integer id);

    @Update("update dept set name = #{name},update_time = #{updateTime} where id = #{id}")
    public void updateById(Dept dept);

    @Select("select count(*) from emp where dept_id = #{id}")
    Integer countByDeptId(Integer id);
}
