---
layout: page
title: "Java Spring 学习笔记"
permalink: /java-learning/
toc: true
---

## 📚 学习计划

**目标：** 四月前找到 Java 实习

**项目路径：** `/home/elian/IdeaProjects/todo-app`

**开始日期：** 2026-03-03

---

## 🎯 学习进度

### 阶段一：代码规范化（巩固基础）✅

| 天数 | 主题 | 学习内容 | 状态 |
|------|------|----------|------|
| Day 1 | 参数绑定 | @RequestBody, @RequestParam, @PathVariable | ✅ 完成 |
| Day 2 | RESTful + 校验 | REST 设计, @Valid, Bean Validation | ✅ 完成 |
| Day 3 | DTO 重构 | DTO 设计, 对象转换 | ✅ 完成 |
| Day 4 | 统一响应 | Result 包装类, 状态码 | ✅ 完成 |
| Day 5 | 异常处理 | @ExceptionHandler, 全局处理 | ✅ 完成 |

### 阶段二：功能扩展（学习更多特性）✅

| 天数 | 主题 | 学习内容 | 状态 |
|------|------|----------|------|
| Day 6 | 功能扩展 | 新字段, 更新逻辑 | ✅ 完成 |
| Day 7 | 分页查询 | Pageable, Page\<T\> | ✅ 完成 |
| Day 8 | 搜索筛选 | JPQL, 方法命名约定 | ✅ 完成 |

### 阶段三：用户系统（进阶）✅

| 天数 | 主题 | 学习内容 | 状态 |
|------|------|----------|------|
| Day 9 | JWT + Security | JwtUtil, 过滤器, SecurityConfig | ✅ 完成 |
| Day 10 | 用户关联 | Todo 关联 User, 权限控制 | ✅ 完成 |
| Day 11-12 | 标签系统 | 多对多关系, 中间表 | ✅ 完成 |

### 阶段四：企业实战（MyBatis）🔲

| 天数 | 主题 | 学习内容 | 状态 |
|------|------|----------|------|
| Day 13-14 | MyBatis 基础 | Mapper XML, 注解方式 | 🔲 待做 |
| Day 15 | MyBatis 进阶 | 动态 SQL, 分页插件 | 🔲 待做 |

---

## 📖 学习日志

{% assign java_posts = site.posts | where_exp: "post", "post.categories contains 'java-learning'" %}
{% for post in java_posts %}
- [{{ post.title }}]({{ post.url }}) - {{ post.date | date: "%Y-%m-%d" }}
{% endfor %}

---

## 🛠️ 项目结构

```
todo-app/
├── controller/
│   ├── TodoController.java
│   ├── AuthController.java
│   └── TagController.java
├── service/
│   ├── TodoService.java
│   ├── AuthService.java
│   └── TagService.java
├── repository/
│   ├── TodoRepository.java
│   ├── UserRepository.java
│   └── TagRepository.java
├── entity/
│   ├── Todo.java
│   ├── User.java
│   ├── Tag.java
│   └── Priority.java
├── dto/
│   ├── CreateTodoDTO.java
│   ├── TodoResponseDTO.java
│   └── TagDTO.java
├── security/
│   ├── JwtUtil.java
│   ├── JwtAuthenticationFilter.java
│   └── SecurityConfig.java
└── config/
    └── CorsConfig.java
```

---

## ✨ 已实现功能

- ✅ 基本 CRUD（增删改查）
- ✅ DTO + Result 统一响应
- ✅ 全局异常处理
- ✅ 分页查询
- ✅ 搜索筛选
- ✅ JWT 认证
- ✅ 用户关联（权限控制）
- ✅ 标签系统（多对多）
- ✅ Vue 3 前端（淡雅绿色主题）

---

## 🔗 相关链接

- [项目后端](https://github.com/Violet-Epic/todo-app)
- [项目前端](https://github.com/Violet-Epic/todo-app-frontend)
