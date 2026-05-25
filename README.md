## link-blog 介绍

<p align=center>
  <a href="https://lsstop.com">
    <img src="https://blog-1307541812.cos.ap-shanghai.myqcloud.com/favicon.jpg" alt="小梁的个人博客" style="border-radius: 50%">
  </a>
</p>

<p align=center>
  基于 SpringBoot 3 + Vue 3 开发的前后端分离博客系统
</p>

<p align="center">
  <img src="https://img.shields.io/badge/JDK-17-orange"/>
  <img src="https://img.shields.io/badge/SpringBoot-3.3.7-brightgreen"/>
  <img src="https://img.shields.io/badge/MyBatis--Plus-3.5.7-blue"/>
  <img src="https://img.shields.io/badge/Vue-3.5.13-4fc08d"/>
  <img src="https://img.shields.io/badge/MySQL-8.0-4479a1"/>
  <img src="https://img.shields.io/badge/Redis-7-ff4438"/>
  <img src="https://img.shields.io/badge/RabbitMQ-3.12-ff6600"/>
  <img src="https://img.shields.io/badge/Docker-supported-2496ed"/>
</p>
[目录结构](#目录结构) | [项目特点](#项目特点) | [技术介绍](#技术介绍) | [运行环境](#运行环境) | [快速开始](#快速开始) | [项目截图](#项目截图)

## 目录结构

```
blog-master
├── springBoot-blog          -- 后端项目 (SpringBoot 3)
│   ├── annotation           -- 自定义注解 (@OptLog)
│   ├── aspect               -- AOP 切面模块
│   ├── config               -- Spring 配置
│   ├── constant             -- 常量与枚举
│   ├── consumer             -- RabbitMQ 消费者
│   ├── controller           -- REST 控制器 (13个)
│   ├── entity               -- 实体类
│   ├── handler              -- 拦截器与全局异常处理
│   ├── mapper               -- MyBatis-Plus Mapper
│   ├── service              -- 业务服务层
│   ├── strategy             -- 策略模式 (第三方登录)
│   └── util                 -- 工具类
├── vue-blog                 -- 前台前端 (Vue 3 + Vuetify)
│   └── src
│       ├── assets           -- 静态资源
│       ├── components       -- 公共组件
│       ├── router           -- 路由配置
│       ├── store            -- Vuex 状态管理
│       └── views            -- 页面视图
├── vue-admin                -- 后台前端 (Vue 3 + Element Plus)
│   └── src
│       ├── assets           -- 静态资源
│       ├── components       -- 公共组件
│       ├── router           -- 路由配置
│       ├── store            -- Vuex 状态管理
│       └── views            -- 管理页面
├── docker-compose.yml       -- Docker 基础设施编排
├── blog.sql                 -- 数据库初始化脚本
└── seed-data.sql            -- 示例数据
```

## 项目特点

- [x] 前台参考 "Hexo" 的 "Butterfly" 主题设计，响应式布局，深色模式支持
- [x] 后台使用 Element Plus，ECharts 数据看板，操作简洁直观
- [x] Markdown 编辑器 (md-editor-v3)，支持代码高亮、一键复制、图片预览
- [x] 文章目录导航、推荐文章、上一篇/下一篇，阅读体验流畅
- [x] WebSocket 实时聊天室，支持文本/语音/图片消息、消息撤回、Emoji 表情
- [x] 留言弹幕墙 (vue-baberrage)，趣味展示用户留言
- [x] QQ + 微博第三方 OAuth 登录，降低注册门槛
- [x] 阿里云智能验证码 + IP 去重 + XSS 过滤，多层安全防护
- [x] 搜索支持关键词高亮，内容预览定位
- [x] 音乐播放器，支持在线搜索与播放
- [x] Live2D 看板娘，增加互动趣味
- [x] AOP 自定义注解实现操作日志全量记录，IP 属地解析
- [x] RabbitMQ 异步邮件通知，解耦消息处理
- [x] 腾讯云 COS 文件存储，图片/语音/头像统一管理
- [x] Docker Compose + 多阶段构建，一键部署
- [x] Nginx 反向代理，前后端分离部署

## 技术介绍

**前端 (vue-blog)：** Vue 3 + Vue Router + Vuex + Vuetify 3 + Axios + vue-baberrage + tocbot + highlight.js + markdown-it + recorderx + Live2D

**前端 (vue-admin)：** Vue 3 + Vue Router + Vuex + Element Plus + ECharts 5 + md-editor-v3 + Axios + NProgress

**后端：** SpringBoot 3.3 + MyBatis-Plus 3.5 + MySQL 8.0 + Redis 7 + RabbitMQ 3.12 + WebSocket (STOMP) + JWT + AOP + Fastjson2

**中间件 & 云服务：** Nginx、Docker、Docker Compose、腾讯云 COS、阿里云人机验证

**第三方登录：** QQ 互联、微博开放平台

## 开发环境

| 工具 | 说明 |
| --- | --- |
| IntelliJ IDEA | Java 后端开发 |
| VS Code | Vue 前端开发 |
| Navicat | MySQL 管理工具 |

| 环境 | 版本 |
| --- | --- |
| JDK | 17 |
| MySQL | 8.0 |
| Redis | 7.x |
| RabbitMQ | 3.12 |
| Node.js | 18.x |
| Maven | 3.9 |

## 快速开始

### 1. 克隆项目

```bash
git clone https://github.com/lss2317/blog.git
cd blog
```

### 2. 启动中间件 (Docker)

```bash
docker-compose up -d
```

这会启动 MySQL (3307)、Redis (6380)、RabbitMQ (5673/15673) 三个服务，并自动初始化数据库。

### 3. 配置后端

修改 `springBoot-blog/src/main/resources/application.yml` 中的配置项：

```yaml
# 数据库连接（Docker 启动的 MySQL，端口 3307）
spring:
  datasource:
    url: jdbc:mysql://127.0.0.1:3307/blog?useSSL=false&...
    
# 邮箱配置（用于发送通知）
spring:
  mail:
    username: your_email@qq.com
    password: your_authorization_code

# 腾讯云 COS（文件上传）
cos:
  bucket-name: your-bucket
  region: ap-shanghai
  app-id: your-app-id
  secret-id: your-secret-id
  secret-key: your-secret-key
  url: https://your-bucket.cos.ap-shanghai.myqcloud.com
```

### 4. 启动后端

```bash
cd springBoot-blog
mvn spring-boot:run
```

后端默认运行在 `http://localhost:8088`。

### 5. 启动前端

```bash
# 前台 (端口 80)
cd vue-blog
npm install
npm run serve

# 后台管理 (端口 9091)
cd vue-admin
npm install
npm run serve
```

### 6. Docker 一键部署

项目提供完整 Dockerfile，支持多阶段构建：

```bash
# 构建并运行后端
cd springBoot-blog
docker build -t link-blog-api .
docker run -d -p 8088:8088 --network blog_default --name link-blog-api link-blog-api

# 构建并运行前端
cd vue-blog
docker build -t link-blog-web .
docker run -d -p 80:80 --network blog_default link-blog-web
```

## 核心功能模块

### 前台 (vue-blog)

| 页面 | 路由 | 说明 |
| --- | --- | --- |
| 首页 | `/` | 文章列表 + 博主信息 + 标签云 |
| 文章详情 | `/articles/:id` | 目录导航 + 代码高亮 + 社交分享 |
| 归档 | `/archives` | 时间轴展示 |
| 分类 | `/categories` | 分类下文章列表 |
| 分类文章 | `/categories/:name` | 按分类筛选 |
| 标签 | `/tags` | 标签墙 |
| 标签文章 | `/tags/:name` | 按标签筛选 |
| 说说 | `/talks` | 说说列表 |
| 说说详情 | `/talks/:id` | 单条说说 |
| 友链 | `/links` | 友情链接展示 |
| 相册 | `/albums` | 相册列表 |
| 相册照片 | `/albums/:id` | 相册内照片 |
| 关于 | `/about` | 关于页面 |
| 留言 | `/message` | 弹幕墙留言 |
| 个人中心 | `/user` | 用户信息管理 |

### 后台管理 (vue-admin)

| 分组 | 页面 | 说明 |
| --- | --- | --- |
| 仪表盘 | 首页 | ECharts 数据看板 |
| 文章管理 | 发布文章 / 文章列表 / 标签 / 分类 | 文章 CRUD + 批量操作 |
| 消息管理 | 留言审核 / 评论审核 | 内容审核 + 批量处理 |
| 用户管理 | 用户列表 / 在线用户 | 角色管理 + 在线状态 |
| 说说管理 | 发布说说 / 说说列表 | 说说 CRUD |
| 相册管理 | 相册列表 / 照片管理 / 回收站 | 相册 CRUD + 软删除 |
| 系统管理 | 友链 / 网站配置 / 页面管理 / 关于 | 全局配置 |
| 日志管理 | 操作日志 | 管理员操作审计 |
| 个人中心 | 个人信息设置 | 修改资料 |

## 接口概览

> 所有接口前缀 `/api`，由 Nginx 反向代理转发至后端

| 模块 | 主要接口 |
| --- | --- |
| 文章 | `GET /articles` `GET /articles/:id` `POST /articles/save` `PUT /articles/update` `DELETE /articles` |
| 分类 | `GET /classifications` `POST /classifications/save` `DELETE /classifications` |
| 标签 | `GET /tags` `POST /tags/save` `DELETE /tags` |
| 评论 | `GET /comments` `POST /comments` `PUT /comments/review` `DELETE /comments` |
| 说说 | `GET /talks` `GET /talks/:id` `POST /talks/save` `DELETE /talks` |
| 相册 | `GET /albums` `POST /albums/save` `PUT /albums/update` `DELETE /albums` |
| 照片 | `GET /photos` `POST /photos/upload` `PUT /photos/update` `DELETE /photos` |
| 用户 | `POST /user/login` `POST /user/register` `POST /user/qq/login` `POST /user/weibo/login` |
| 留言 | `GET /messages` `POST /messages` `PUT /messages/review` `DELETE /messages` |
| 友链 | `GET /friendLinks` `POST /friendLinks/save` `DELETE /friendLinks` |
| 文件 | `POST /upload/image` `POST /upload/voice` `GET /file/**` |
| 搜索 | `GET /article/search?keywords=xxx` |
| WebSocket | `/live` (STOMP 协议，聊天室) |



