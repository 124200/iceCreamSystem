# iceCreamSystem
这个项目实际上是一个用 Java Servlet + JSP + MySQL 实现的传统“冷饮商城”
主要功能
- 商品展示：分页浏览、按价格区间筛选、显示库存和销量。
- 用户中心：注册、验证码校验、登录、退出、用户名查重。
- 购物车：加入商品、修改数量、删除、清空，数据保存在 Session 中。
- 下单：登录后创建订单、记录订单项、计算金额、更新销量和库存。
- 订单查询：订单列表及订单明细页面。
- 商品后台：新增、修改、删除商品。
- 会员后台：查看、修改、删除用户。
- 权限与事务：后台入口过滤器、全站数据库事务过滤器、404/500 错误页。
- 前端：JSP/JSTL 页面、响应式样式，以及较多动画和 Canvas 视觉效果。
核心流程是：

商品列表 → 加入 Session 购物车 → 登录 → 创建订单 → 写入 t_order/t_order_item → 更新商品库存和销量 → 清空购物车
技术架构
项目采用经典分层结构：
- 表示层：JSP、JSTL、CSS、jQuery
- 控制层：Servlet，通过 BaseServlet 的 action 参数反射调用方法
- 业务层：service 与 service.impl
- 数据访问层：dao、dao.impl，基于 Commons DbUtils
- 数据模型：Book、User、Cart、CartItem、Order、OrderItem、Page
- 基础设施：Druid 连接池、ThreadLocal 连接、事务过滤器
- 运行形式：Maven 构建为 WAR，部署到 Servlet 容器
主要入口及目录：
- [pom.xml](E:/intelij-IDEA-workspace/book/pom.xml)：Maven 配置，Java 11、WAR 打包
- [web.xml](E:/intelij-IDEA-workspace/book/src/main/webapp/WEB-INF/web.xml)：Servlet、Filter、错误页配置
- [web](E:/intelij-IDEA-workspace/book/src/main/java/com/example/homework/web)：登录、购物车、订单、商品等控制器
- [service](E:/intelij-IDEA-workspace/book/src/main/java/com/example/homework/service)：业务逻辑
- [dao](E:/intelij-IDEA-workspace/book/src/main/java/com/example/homework/dao)：SQL 数据访问
- [pojo](E:/intelij-IDEA-workspace/book/src/main/java/com/example/homework/pojo)：领域对象和购物车模型
- [webapp](E:/intelij-IDEA-workspace/book/src/main/webapp)：JSP 页面、图片、样式和脚本
数据库配置位于 [jdbc.properties](E:/intelij-IDEA-workspace/book/src/main/resources/jdbc.properties)，默认连接本机 MySQL 的 book 数据库。代码涉及四张表：t_book、t_user、t_order、t_order_item。
