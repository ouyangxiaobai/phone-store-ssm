# 手机商城与订单管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/46126) · [GitHub](https://github.com/ouyangxiaobai/phone-store-ssm) · [Gitee](https://gitee.com/asdfasdasdfe/phone-store-ssm)

顾客可以在商品页选择手机规格，查看评价并加入购物车。后台维护品牌和商品信息，购物车、订单和收货地址分别由 CartController、OrderController 与 AddressController 处理。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 手机列表

![手机列表](docs/1.png)

### 规格与评价

![规格与评价](docs/2.png)

### 购物车

![购物车](docs/3.png)

### 下单结果

![下单结果](docs/4.png)

### 运营统计

![运营统计](docs/5.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 20 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE phonemarket CHARACTER SET utf8mb4;
USE phonemarket;
SOURCE schema.sql;
~~~

## 部署应用

使用 JDK 8，将 src 设为源码及资源目录，WebContent 设为 Web 根目录。按依赖清单补齐类库后部署到 Tomcat 8.5。 把 resources 也加入类路径，修改 [Spring 数据源](resources/applicationContext.xml) 中的连接地址、用户名及密码。检查打包结果中的 WEB-INF/classes 是否包含 Spring 配置。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/phone_shop`，访问 `http://localhost:8080/phone_shop/`。
请勿将本机数据库口令提交到仓库。

## 功能检查

准备两种容量的同款手机，在详情页选择规格并加入购物车。提交测试订单，核对规格、单价和数量，再查看后台订单列表。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
alipay-sdk-java-3.1.0.jar
aopalliance-1.0.jar
aspectjweaver-1.8.7.jar
c3p0-0.9.1.1.jar
commons-codec-1.6.jar
commons-fileupload-1.3.1.jar
commons-io-1.3.2.jar
commons-lang3-3.3.2.jar
commons-logging-1.1.3.jar
commons-net-3.3.jar
commons-pool2-2.5.0.jar
druid-1.0.9.jar
fastjson-1.2.8.jar
httpclient-4.3.5.jar
httpcore-4.3.2.jar
jackson-annotations-2.4.0.jar
jackson-core-2.4.2.jar
jackson-databind-2.4.2.jar
jedis-2.9.0.jar
jsqlparser-0.9.5.jar
jstl-1.2.jar
log4j-1.2.16.jar
mybatis-3.2.8.jar
mybatis-paginator-1.2.15.jar
mybatis-spring-1.2.2.jar
mysql-connector-java-8.0.11.jar
pagehelper-4.1.6.jar
quartz-2.2.2.jar
slf4j-api-1.7.7.jar
slf4j-log4j12-1.6.4.jar
spring-aop-4.2.4.RELEASE.jar
spring-aspects-4.2.4.RELEASE.jar
spring-beans-4.2.4.RELEASE.jar
spring-context-4.2.4.RELEASE.jar
spring-context-support-4.2.4.RELEASE.jar
spring-core-4.2.4.RELEASE.jar
spring-expression-4.2.4.RELEASE.jar
spring-jdbc-4.2.4.RELEASE.jar
spring-jms-4.2.4.RELEASE.jar
spring-messaging-4.2.4.RELEASE.jar
spring-tx-4.2.4.RELEASE.jar
spring-web-4.2.4.RELEASE.jar
spring-webmvc-4.2.4.RELEASE.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
