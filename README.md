# 矩阵管理系统（Matrix Management）

> 一个基于 Spring Boot 3 的培训机构综合管理系统，涵盖员工管理、班级管理、学员管理、报表统计等核心业务模块。

[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.2.5-brightgreen)](https://spring.io/projects/spring-boot)
[![Java](https://img.shields.io/badge/Java-21-orange)](https://www.oracle.com/java/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-blue)](https://www.mysql.com/)
[![MyBatis](https://img.shields.io/badge/MyBatis-3.0.3-red)](https://mybatis.org/)

---

## 📖 目录

- [项目简介](#项目简介)
- [技术栈](#技术栈)
- [功能模块](#功能模块)
- [项目结构](#项目结构)
- [数据库设计](#数据库设计)
- [快速开始](#快速开始)
- [API 接口概览](#api-接口概览)
- [配置文件说明](#配置文件说明)

---

## 项目简介

矩阵管理系统是一个面向 IT 培训机构的综合管理平台，用于管理培训机构的日常运营。系统支持多角色登录、员工及部门管理、班级与学员管理，并提供丰富的统计报表功能，帮助管理者全面掌握机构运营状况。

### 核心业务场景

- **教务管理**：管理班级信息，包括开班时间、学科方向、班主任分配等
- **人事管理**：管理员工信息、部门归属、工作经历等
- **学员管理**：管理学员档案、班级分配、违纪记录等
- **数据报表**：多维度可视化统计，辅助管理决策

---

## 技术栈

| 层级 | 技术 | 版本 | 说明 |
|------|------|------|------|
| **框架** | Spring Boot | 3.2.5 | 核心应用框架 |
| **语言** | Java | 21 | 编程语言 |
| **ORM** | MyBatis | 3.0.3 | 数据库持久层框架 |
| **数据库** | MySQL | 8.0 | 关系型数据库 |
| **分页** | PageHelper | 2.1.0 | 物理分页插件 |
| **认证** | JWT (jjwt) | 0.11.5 | 基于 Token 的身份认证 |
| **文件存储** | Aliyun OSS | 3.17.4 | 阿里云对象存储（头像上传） |
| **AOP** | Spring AOP | — | 操作日志切面记录 |
| **工具** | Lombok | 1.18.30 | 简化 Java 代码 |

---

## 功能模块

### 1. 🔐 登录认证

- 基于 JWT Token 的身份认证机制
- 登录拦截器校验，未登录自动拦截
- Token 存储在请求头中，前后端分离

### 2. 🏢 部门管理（Dept）

- 部门的增删改查
- 部门名称唯一性校验
- 关联员工信息查询

### 3. 👨‍💼 员工管理（Emp）

- 员工的增删改查，支持批量删除
- 多条件分页查询（姓名、性别、入职日期范围、部门等）
- **工作经历**：每位员工可记录多条工作经历（公司、职位、起止时间）
- **头像上传**：支持图片上传到阿里云 OSS
- 员工职位：班主任、讲师、学工主管、教研主管、咨询师

### 4. 📚 班级管理（Clazz）

- 班级的增删改查
- 学科方向：Java、前端、大数据、Python、Go、嵌入式
- 分配班主任（关联员工表）
- 记录开班/结课时间

### 5. 🎓 学员管理（Student）

- 学员的增删改查，支持批量删除
- 多条件分页查询（姓名、学号、班级、学历等）
- **违纪管理**：记录违纪次数和扣分
- 学历范围：初中 → 博士
- 学号、手机号、身份证号唯一性校验

### 6. 📊 报表统计（Report）

- **员工职位统计**：各职位人数分布
- **员工性别统计**：男女比例
- **学员学历统计**：各学历层次人数
- **班级学员统计**：各班学员人数分布

### 7. 📝 操作日志（Operate Log）

- 基于 AOP 切面自动记录操作日志
- 记录操作人、操作时间、类名、方法名、参数、返回值、耗时
- 自定义 `@Log` 注解标记需要记录的方法

### 8. 📁 文件上传

- 集成阿里云 OSS 对象存储
- 支持图片上传（员工头像）
- 自动生成唯一文件名，按日期分目录存储

---

## 项目结构

```
matrix-management/
├── src/main/java/com/itheima/
│   ├── MatrixManagementApplication.java    # 应用启动类
│   ├── anno/
│   │   └── Log.java                        # 自定义操作日志注解
│   ├── aop/
│   │   └── LogAspect.java                  # 操作日志 AOP 切面
│   ├── config/
│   │   └── WebConfig.java                  # Web 配置（拦截器注册）
│   ├── controller/                          # 控制层（REST API）
│   │   ├── ClazzController.java            # 班级管理
│   │   ├── DeptController.java             # 部门管理
│   │   ├── EmpController.java              # 员工管理
│   │   ├── LoginController.java            # 登录认证
│   │   ├── OperateLogController.java       # 操作日志
│   │   ├── ReportController.java           # 数据报表
│   │   ├── StudentController.java          # 学员管理
│   │   └── UploadController.java           # 文件上传
│   ├── exception/
│   │   ├── BusinessException.java          # 业务异常类
│   │   └── GlobalExceptionHandler.java     # 全局异常处理器
│   ├── interceptor/
│   │   └── TokenInterceptor.java           # JWT 登录拦截器
│   ├── mapper/                              # MyBatis Mapper 接口
│   │   ├── ClazzMapper.java
│   │   ├── DeptMapper.java
│   │   ├── EmpExprMapper.java
│   │   ├── EmpLogMapper.java
│   │   ├── EmpMapper.java
│   │   ├── OperateLogMapper.java
│   │   └── StudentMapper.java
│   ├── pojo/                                # 实体类 & DTO
│   │   ├── Clazz.java
│   │   ├── ClazzCountOption.java
│   │   ├── ClazzQueryParam.java
│   │   ├── Dept.java
│   │   ├── Emp.java
│   │   ├── EmpExpr.java                     # 员工工作经历
│   │   ├── EmpLog.java
│   │   ├── EmpQueryParam.java
│   │   ├── JobOption.java
│   │   ├── LoginInfo.java
│   │   ├── OperateLog.java
│   │   ├── PageResult.java                  # 分页结果通用封装
│   │   ├── Result.java                      # 统一响应结果
│   │   ├── Student.java
│   │   └── StudentQueryParam.java
│   ├── service/                             # 服务接口
│   │   ├── ClazzService.java
│   │   ├── DeptService.java
│   │   ├── EmpLogService.java
│   │   ├── EmpService.java
│   │   ├── ReportService.java
│   │   ├── StudentService.java
│   │   └── impl/                            # 服务实现类
│   │       ├── ClazzServiceImpl.java
│   │       ├── DeptServiceImpl.java
│   │       ├── EmpLogServiceImpl.java
│   │       ├── EmpServiceImpl.java
│   │       ├── ReportServiceImpl.java
│   │       └── StudentServiceImpl.java
│   └── utils/
│       ├── AliyunOSSOperator.java           # 阿里云 OSS 操作工具
│       ├── AliyunOSSProperties.java         # OSS 配置属性
│       ├── CurrentHolder.java               # ThreadLocal 当前用户持有
│       └── JwtUtils.java                    # JWT Token 工具类
├── src/main/resources/
│   ├── application.yml                      # 应用主配置文件
│   ├── logback.xml                          # 日志配置
│   ├── com/itheima/mapper/                  # MyBatis XML 映射文件
│   │   ├── ClazzMapper.xml
│   │   ├── EmpExprMapper.xml
│   │   ├── EmpMapper.xml
│   │   └── StudentMapper.xml
│   └── static/                              # 前端静态资源
│       ├── index.html
│       ├── favicon.ico
│       └── assets/
├── pom.xml                                  # Maven 项目配置
├── tlias.sql                                # 数据库初始化脚本
└── README.md
```

---

## 数据库设计

系统使用 MySQL 数据库，数据库名为 `tlias`，包含以下 7 张表：

| 表名 | 说明 | 主要字段 |
|------|------|---------|
| `dept` | 部门表 | id, name, create_time, update_time |
| `emp` | 员工表 | id, username, password, name, gender, phone, job, salary, image, entry_date, dept_id |
| `emp_expr` | 工作经历表 | id, emp_id, begin, end, company, job |
| `emp_log` | 员工日志表 | id, operate_time, info |
| `clazz` | 班级表 | id, name, room, begin_date, end_date, master_id, subject |
| `student` | 学员表 | id, name, no, gender, phone, id_card, degree, clazz_id, violation_count, violation_score |
| `operate_log` | 操作日志表 | id, operate_emp_id, operate_time, class_name, method_name, method_params, return_value, cost_time |

### 数据库 ER 关系

```
dept (部门) ──1:N──→ emp (员工)
emp  (员工) ──1:N──→ emp_expr (工作经历)
emp  (员工) ──1:N──→ clazz (班级，作为班主任)
clazz(班级) ──1:N──→ student (学员)
```

### 初始化数据库

```bash
mysql -u root -p < tlias.sql
```

该 SQL 脚本包含完整的建表语句和示例数据。

---

## 快速开始

### 环境要求

- **JDK** 21 或以上
- **Maven** 3.6+
- **MySQL** 8.0+
- **阿里云 OSS** 账号（用于文件上传功能）

### 1. 克隆项目

```bash
git clone git@github.com:zyy-17/matrix-management.git
cd matrix-management
```

### 2. 初始化数据库

```bash
mysql -u root -p < tlias.sql
```

### 3. 修改配置

编辑 `src/main/resources/application.yml`，修改以下内容为你自己的配置：

```yaml
spring:
  datasource:
    url: jdbc:mysql://你的数据库IP:3306/tlias
    username: 你的数据库用户名
    password: 你的数据库密码

aliyun:
  oss:
    endpoint: https://oss-cn-beijing.aliyuncs.com   # 你的 OSS 地域
    bucketName: 你的Bucket名称
    region: cn-beijing
```

### 4. 启动项目

```bash
mvn spring-boot:run
```

项目启动后访问：**http://localhost:8080**

---

## API 接口概览

### 登录相关

| 方法 | 路径 | 说明 |
|------|------|------|
| POST | `/login` | 用户登录，返回 JWT Token |

### 部门管理 `/depts`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/depts` | 查询全部部门 |
| GET | `/depts/{id}` | 按 ID 查询部门详情 |
| POST | `/depts` | 新增部门 🔒 |
| PUT | `/depts` | 修改部门 🔒 |
| DELETE | `/depts?id={id}` | 删除部门 🔒 |

### 员工管理 `/emps`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/emps` | 多条件分页查询员工 |
| GET | `/emps/list` | 查询全部员工 |
| POST | `/emps` | 新增员工（含工作经历） |
| PUT | `/emps` | 修改员工信息 |
| DELETE | `/emps?ids=1,2,3` | 批量删除员工 |
| GET | `/emps/{id}` | 查询员工详情 |

### 班级管理 `/clazzs`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/clazzs` | 多条件分页查询班级 |
| GET | `/clazzs/list` | 查询全部班级 |
| POST | `/clazzs` | 新增班级 🔒 |
| PUT | `/clazzs` | 修改班级信息 🔒 |
| DELETE | `/clazzs/{id}` | 删除班级 🔒 |
| GET | `/clazzs/{id}` | 查询班级详情 |

### 学员管理 `/students`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/students` | 多条件分页查询学员 |
| POST | `/students` | 新增学员 |
| PUT | `/students` | 修改学员信息 |
| DELETE | `/students/{ids}` | 批量删除学员 |
| GET | `/students/{id}` | 查询学员详情 |
| PUT | `/students/violation/{id}/{score}` | 违纪扣分 |

### 报表统计 `/report`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/report/empJobData` | 员工职位人数统计 |
| GET | `/report/empGenderData` | 员工性别人数统计 |
| GET | `/report/studentDegreeData` | 学员学历人数统计 |
| GET | `/report/studentCountData` | 各班级学员人数统计 |

### 文件上传 `/api`

| 方法 | 路径 | 说明 |
|------|------|------|
| POST | `/api/upload` | 上传图片到阿里云 OSS |

### 操作日志 `/log`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/log/page` | 分页查询操作日志 |

> 🔒 表示该接口使用 `@Log` 注解，操作自动记录到日志表

### 统一响应格式

所有接口返回统一 JSON：

```json
{
  "code": 1,
  "msg": "success",
  "data": {}
}
```

- `code = 1`：成功
- `code = 0`：失败
- `data`：返回数据（分页查询时含 `rows` 和 `total`）

---

## 配置文件说明

| 配置项 | 说明 |
|--------|------|
| `spring.datasource.*` | MySQL 数据库连接信息 |
| `spring.servlet.multipart.*` | 文件上传大小限制（单文件 10MB，总请求 100MB） |
| `mybatis.configuration.*` | MyBatis 配置（SQL 日志、驼峰自动映射） |
| `aliyun.oss.*` | 阿里云 OSS 配置（图片上传） |
| `server.port` | 服务端口号，默认 8080 |
| `logging.level.*` | 日志级别配置 |

---

## 许可

本项目采用 MIT 开源许可协议

---

## 联系方式

- **GitHub**：[zyy-17](https://github.com/zyy-17)
- **仓库地址**：[matrix-management](https://github.com/zyy-17/matrix-management)
