# 奶茶信息管理系统 · JDBC 数据访问模块

[MilkTeaDao](src/com/xf/dao/MilkTeaDao.java) 读取商品编号、名称、价格和图片路径，将结果集映射为对象列表。[UserDao](src/com/xf/dao/UserDao.java) 通过参数化 SQL 完成注册和登录查询。数据库连接、语句和结果集使用 try-with-resources 释放。

本目录由课程项目中的两个 DAO 和数据库连接工具类整理而来。为便于单独阅读和运行，补充了实体类、示例表结构和命令行入口。展示版将连接参数改为环境变量，并使用带随机盐的 PBKDF2 摘要验证口令。用户表采用独立的 demo_users 结构。本目录不含原项目的 Servlet、网页和商品图片。

## 运行商品查询

1. 准备 JDK 21、MySQL 8 和 MySQL Connector/J。在空的练习数据库中执行 [schema.sql](schema.sql)，该脚本会创建两张表并插入两条商品记录。
2. 在本地运行环境设置 `DB_URL`、`DB_USER` 和 `DB_PASSWORD`。连接地址示例为 `jdbc:mysql://localhost:3306/milktea_demo`。将驱动 JAR 的路径设置为 `MYSQL_JAR`。请勿提交本机配置。
3. 进入本目录，在 Bash 中执行以下命令。

```sh
javac -encoding UTF-8 -d out $(find src -name '*.java')
java -cp "out:$MYSQL_JAR" com.xf.dao.MilkTeaDao
```

在 Windows PowerShell 中执行以下命令。

```powershell
$files = (Get-ChildItem -Path src -Recurse -Filter *.java).FullName
javac -encoding UTF-8 -d out $files
java -cp "out;$env:MYSQL_JAR" com.xf.dao.MilkTeaDao
```

使用示例数据时，预期依次读到 M01 茉莉奶绿（12.00 元）和 M02 红茶拿铁（15.50 元）。入口只执行商品查询。
