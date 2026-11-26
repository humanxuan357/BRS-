# BSR 系统源码

- frontend：顾客、员工与维修商 Vue 网页。
- backend：Java 17 / Spring Boot 后端，数据库迁移位于 src/main/resources/db/migration。
- miniprogram：原生微信顾客小程序。
- database：数据库结构及预约时段初始化SQL。
- deploy、compose*.yml：可选容器部署配置。

在线入口、演示账号和本次交付材料见仓库根目录README.md。后端与小程序共用云端数据库；本机新建数据库的数据与账号不自动同步到云端。

重新构建时先在frontend目录运行pnpm install、pnpm run build，再用Java17在backend目录运行mvn test、mvn package；前端产物会自动打入后端JAR。数据库连接和初始化配置通过环境变量提供，参照.env.example，不将真实密钥提交仓库。
