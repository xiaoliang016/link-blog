SET NAMES utf8mb4;

-- ==================== 用户数据 ====================
-- 已有 test@qq.com (管理员), 再添加 5 个用户
INSERT INTO blog_user (username, password, qq_open_id, weibo_id, avatar, role, nickname, email, ip_address, ip_source, website, intro, login_type, create_time, update_time, last_login_time, is_disable) VALUES
('alice@qq.com', '123456', NULL, NULL, 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', 0, 'Alice', 'alice@qq.com', '192.168.1.101', '北京', 'https://alice.dev', '前端开发者，热爱Vue和React', 1, NOW(), NULL, NOW(), 0),
('bob@qq.com', '123456', NULL, NULL, 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', 0, 'Bob', 'bob@qq.com', '192.168.1.102', '上海', 'https://bob.tech', 'Java后端工程师，Spring Boot爱好者', 1, NOW(), NULL, NOW(), 0),
('coder@qq.com', '123456', NULL, NULL, 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', 0, '码农小王', 'coder@qq.com', '192.168.1.103', '深圳', NULL, '全栈工程师，喜欢折腾新技术', 1, NOW(), NULL, NOW(), 0),
('designer@qq.com', '123456', NULL, NULL, 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', 0, '设计师Lisa', 'designer@qq.com', '192.168.1.104', '杭州', 'https://lisa.design', 'UI/UX设计师，追求极致用户体验', 1, NOW(), NULL, NOW(), 0),
('devops@qq.com', '123456', NULL, NULL, 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', 1, 'DevOps老张', 'devops@qq.com', '192.168.1.105', '广州', NULL, '十年运维经验，专注CI/CD和云原生', 1, NOW(), NULL, NOW(), 0);

-- ==================== 消息/留言数据 ====================
INSERT INTO blog_message (nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_time, update_time) VALUES
('Alice', 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', '博客做得太棒了！想请教一下Vue 3的组合式API怎么学？', '192.168.1.101', '北京', 5, 1, NOW(), NULL),
('Bob', 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', 'Spring Boot 3那篇文章写得很好，学习了！', '192.168.1.102', '上海', 3, 1, NOW(), NULL),
('码农小王', 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', '请问博主，这个博客可以开源吗？想参考一下', '192.168.1.103', '深圳', 7, 0, NOW(), NULL),
('设计师Lisa', 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', '界面设计很漂亮！可以分享一下配色方案吗？', '192.168.1.104', '杭州', 4, 1, NOW(), NULL),
('匿名用户', 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', '文章质量很高，已经收藏了，期待更多干货！', '192.168.1.200', '成都', 6, 1, NOW(), NULL),
('DevOps老张', 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/userAvatar.png', '博主什么时候写一篇Docker部署的文章？', '192.168.1.105', '广州', 2, 0, NOW(), NULL);

-- ==================== 评论数据 ====================
INSERT INTO blog_comment (user_id, article_id, talk_id, comment_content, reply_user_id, parent_id, type, is_review, create_time, update_time) VALUES
(17, 4, NULL, 'Vue 3 入门这篇文章写得真好，我新手一看就懂了！', NULL, NULL, 1, 1, NOW(), NULL),
(18, 4, NULL, '同意楼上，组合式API确实比选项式好用很多', NULL, NULL, 1, 1, NOW(), NULL),
(19, 5, NULL, 'Spring Boot 3 的Jakarta EE迁移确实坑了不少人', NULL, NULL, 1, 1, NOW(), NULL),
(20, 6, NULL, '博主加油！期待看到更多技术分享', NULL, NULL, 1, 0, NOW(), NULL),
(17, NULL, 4, '今天天气真好，适合写代码~', NULL, NULL, 3, 1, NOW(), NULL),
(18, NULL, 5, '周末也要加班，程序员的日常哈哈哈', NULL, NULL, 3, 1, NOW(), NULL),
(16, NULL, NULL, '感谢分享，友情链接已添加！', NULL, NULL, 2, 1, NOW(), NULL),
(19, NULL, NULL, '交换友链，已经加上贵站了', NULL, NULL, 2, 0, NOW(), NULL);

-- ==================== 操作日志数据 ====================
INSERT INTO blog_operation_log (opt_module, opt_type, opt_url, opt_method, opt_desc, request_param, request_method, response_data, user_id, nickname, ip_address, ip_source, create_time, update_time) VALUES
('用户模块', '登录', '/api/user/login', 'com.lss.controller.UserController.login', '用户登录成功', '{"username":"test@qq.com","password":"123456"}', 'POST', '{"code":200,"message":"登录成功"}', 16, '小梁', '127.0.0.1', '本地', NOW(), NULL),
('文章模块', '新增', '/api/article/saveArticle', 'com.lss.controller.ArticleController.saveArticle', '新增文章', '{"articleTitle":"Vue 3 组合式 API 入门指南","classificationName":"前端开发"}', 'POST', '{"code":200,"message":"新增成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL),
('文章模块', '修改', '/api/article/saveArticle', 'com.lss.controller.ArticleController.saveArticle', '修改文章', '{"id":4,"articleTitle":"Vue 3 组合式 API 入门指南"}', 'POST', '{"code":200,"message":"修改成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 12 HOUR), NULL),
('文章模块', '新增', '/api/article/saveArticle', 'com.lss.controller.ArticleController.saveArticle', '新增文章', '{"articleTitle":"Spring Boot 3 新特性详解","classificationName":"后端开发"}', 'POST', '{"code":200,"message":"新增成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 20 HOUR), NULL),
('分类模块', '新增', '/api/classification/save', 'com.lss.controller.ClassificationController.save', '新增分类', '{"classificationName":"前端开发"}', 'POST', '{"code":200,"message":"新增成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 2 DAY), NULL),
('分类模块', '新增', '/api/classification/save', 'com.lss.controller.ClassificationController.save', '新增分类', '{"classificationName":"后端开发"}', 'POST', '{"code":200,"message":"新增成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 2 DAY), NULL),
('标签模块', '新增', '/api/tag/save', 'com.lss.controller.TagController.save', '新增标签', '{"tagName":"Vue"}', 'POST', '{"code":200,"message":"新增成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 2 DAY), NULL),
('标签模块', '新增', '/api/tag/save', 'com.lss.controller.TagController.save', '新增标签', '{"tagName":"Spring Boot"}', 'POST', '{"code":200,"message":"新增成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 2 DAY), NULL),
('说说模块', '新增', '/api/talk/save', 'com.lss.controller.TalkController.save', '新增说说', '{"content":"今天学习了Spring Boot和Vue，收获满满"}', 'POST', '{"code":200,"message":"新增成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL),
('评论模块', '审核', '/api/comment/review', 'com.lss.controller.CommentController.review', '审核评论', '{"id":28,"isReview":1}', 'POST', '{"code":200,"message":"审核成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 6 HOUR), NULL),
('用户模块', '修改', '/api/user/updateRole', 'com.lss.controller.UserController.updateRole', '修改用户角色', '{"id":21,"role":1}', 'POST', '{"code":200,"message":"修改成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 3 HOUR), NULL),
('相册模块', '新增', '/api/album/save', 'com.lss.controller.AlbumController.save', '新增相册', '{"albumName":"我的相册","albumDesc":"记录生活点滴"}', 'POST', '{"code":200,"message":"新增成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 2 DAY), NULL),
('消息模块', '审核', '/api/message/review', 'com.lss.controller.MessageController.review', '审核留言', '{"id":15,"isReview":1}', 'POST', '{"code":200,"message":"审核成功"}', 16, '小梁', '127.0.0.1', '本地', DATE_SUB(NOW(), INTERVAL 4 HOUR), NULL),
('用户模块', '登录', '/api/user/login', 'com.lss.controller.UserController.login', 'Alice登录成功', '{"username":"alice@qq.com","password":"123456"}', 'POST', '{"code":200,"message":"登录成功"}', 17, 'Alice', '192.168.1.101', '北京', DATE_SUB(NOW(), INTERVAL 5 HOUR), NULL),
('用户模块', '登录', '/api/user/login', 'com.lss.controller.UserController.login', 'Bob登录成功', '{"username":"bob@qq.com","password":"123456"}', 'POST', '{"code":200,"message":"登录成功"}', 18, 'Bob', '192.168.1.102', '上海', DATE_SUB(NOW(), INTERVAL 8 HOUR), NULL);

-- ==================== 说说数据 ====================
-- 已有3条，再添加3条
INSERT INTO blog_talk (user_id, content, images, is_top, status, create_time, update_time) VALUES
(16, '今天天气真好，适合出去走走，顺便写写代码~ 😄', NULL, 1, 1, NOW(), NULL),
(17, '终于把Vue 3的项目部署上线了，欢迎大家来体验！', NULL, 0, 1, NOW(), NULL),
(18, 'Spring Boot 3 + Docker 一键部署，真的太香了', NULL, 0, 2, NOW(), NULL);

-- ==================== 照片数据 ====================
INSERT INTO blog_photo (album_id, photo_name, photo_desc, photo_src, is_delete, create_time, update_time) VALUES
(2, '夕阳下的代码', '写代码到傍晚，窗外的夕阳很美', 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/c1cc4460-2fb5-40a9-a21e-a420afe64236.png', 0, NOW(), NULL),
(2, '咖啡与键盘', '程序员的标配：一杯咖啡，一个键盘', 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/e0fb057c-b69d-4351-8977-d09586aef41c.jpg', 0, NOW(), NULL),
(2, '技术分享会', '周末参加了一场技术分享，收获很大', 'https://blog-1307541812.cos.ap-shanghai.myqcloud.com/804c2909-7374-4566-9d4a-cd8c99d4f040.jpg', 0, NOW(), NULL);
