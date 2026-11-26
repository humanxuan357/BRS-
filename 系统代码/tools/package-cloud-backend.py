"""Package the tested delivery JAR for a Docker-compatible cloud runtime."""
from hashlib import sha256
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import json

root = Path(__file__).resolve().parents[1]
jar = root.parent / '05_网页' / 'backend' / 'bsr-system-1.0.0.jar'
target = root / 'deploy' / 'BSR顾客小程序云端后台.zip'
if not jar.is_file():
    raise SystemExit('找不到交付版后端JAR，请先重新构建后端。')
with ZipFile(jar) as archive:
    manifest = archive.read('META-INF/MANIFEST.MF').decode('utf-8')
    if 'Start-Class: com.bsr.BsrApplication' not in manifest:
        raise SystemExit('后端JAR身份校验失败，停止打包。')
metadata = {
    'system': 'BSR', 'java': 17, 'port': 8080,
    'jar_sha256': sha256(jar.read_bytes()).hexdigest(),
    'source_jar': '05_网页/backend/bsr-system-1.0.0.jar',
    'status': 'runtime-package',
}
instructions = '''BSR云端系统：员工网页、维修商网页与小程序后台

这是包含员工网页、维修商网页与Java业务接口的一体化部署包，容器监听8080端口。
网页入口为/employee与/contractor；登录页公开，业务数据仍须登录并按角色、所属门店校验。
网页使用同一域名下的/api接口，小程序继续通过微信云托管调用同一个服务。
不依赖ChatGPT Sites。腾讯云默认测试域名可能显示访问提示，只用于开发或课程演示；长期正式网站需配置自己的已备案域名。
需要独立的MySQL 8数据库；数据库不在本容器内，不能使用容器临时目录存储业务数据。

在云端环境变量中配置：
DB_URL=jdbc:mysql://数据库主机:3306/bsr_system?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai
DB_USER=bsr_app
DB_PASSWORD=应用数据库账号密码
DB_MIGRATION_USER=bsr_migrate
DB_MIGRATION_PASSWORD=数据库迁移账号密码
BSR_ADMIN_PASSWORD=首次初始化管理员密码，12至72位
BSR_DEMO=true
COOKIE_SECURE=true
PORT=8080
SPRING_DATASOURCE_HIKARI_MAXIMUMPOOLSIZE=5
SPRING_DATASOURCE_HIKARI_MINIMUMIDLE=0
SPRING_DATASOURCE_HIKARI_IDLETIMEOUT=60000
SPRING_DATASOURCE_HIKARI_KEEPALIVETIME=0
SPRING_DATASOURCE_HIKARI_CONNECTIONTIMEOUT=30000
SPRING_DATASOURCE_HIKARI_INITIALIZATIONFAILTIMEOUT=60000

Hikari环境变量使用上述完整名称，不在MAXIMUMPOOLSIZE、CONNECTIONTIMEOUT等属性名内部添加下划线。

应用账号需要bsr_system的SELECT/INSERT/UPDATE权限；迁移账号需要在该库内创建表、索引、约束、触发器及迁移数据的权限。
新建空库会自动执行数据库迁移。BSR_DEMO=true时仅在首次初始化生成虚构演示门店、装备和演示账号，密码采用BSR_ADMIN_PASSWORD。
已有数据库不会被演示初始化覆盖。请勿把真实数据库密码写进小程序或发给老师。
后台启动后，执行database内的时段初始化SQL可开放未来90天日期。业务规则仍由管理员按系统流程核定。

重新构建时先构建frontend，保证frontend/dist存在，再在backend目录使用Java17运行mvn package。
前端构建产物会被打包进JAR的static目录。
部署包本身不代表小程序已经正式发布，具体云端部署记录见系统代码中的说明文档。
通过公网HTTPS或微信云托管接入，完成模拟器与手机实测后，再上传小程序代码。
公开扫码入口需在微信公众平台完成真实基础资料、类目、隐私指引与备案，提交审核并在通过后发布。
'''
with ZipFile(target, 'w', ZIP_DEFLATED, compresslevel=1) as archive:
    archive.write(root / 'deploy' / 'backend-runtime.Dockerfile', 'Dockerfile')
    archive.write(jar, 'app.jar')
    archive.write(root / 'database' / '预约时段初始化.sql', 'database/预约时段初始化.sql')
    archive.writestr('README.txt', instructions)
    archive.writestr('package-info.json', json.dumps(metadata, ensure_ascii=False, indent=2))
with ZipFile(target) as archive:
    if archive.testzip() is not None:
        raise SystemExit('部署包完整性校验失败。')
print(json.dumps({'status': 'passed', 'file': str(target), 'bytes': target.stat().st_size, 'jar_sha256': metadata['jar_sha256']}, ensure_ascii=False))
