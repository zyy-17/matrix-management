package com.itheima.mapper;

import com.itheima.pojo.Clazz;
import com.itheima.pojo.ClazzQueryParam;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;

@Mapper
public interface ClazzMapper {

    List<Clazz> list(ClazzQueryParam clazzQueryParam);

    @Select("select id, name, room, begin_date, end_date, master_id, subject, create_time, update_time from clazz order by update_time")
    List<Clazz> selectAll();

    @Insert("insert into clazz(name, room, begin_date, end_date, master_id, subject, create_time, update_time) " +
            "values (#{name},#{room},#{beginDate},#{endDate},#{masterId},#{subject},#{createTime},#{updateTime})")
    void insert(Clazz clazz);

    Clazz getById(Integer id);

    void updateById(Clazz clazz);

    void deleteById(Integer id);

    List<Map<String, Object>> countStudentData();

    @Select("select count(*) from student where student.clazz_id = #{id}")
    Integer countByClazzId(Integer id);
}
