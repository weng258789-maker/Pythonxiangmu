# 软件工程课程作品集

从 Java 数据访问到移动端页面交互，以下五个目录分别保留了可以独立阅读的实现。点击项目名可查看源码、运行条件和示例。

| 项目 | 技术 | 阅读重点 | 内容范围 |
| --- | --- | --- | --- |
| [奶茶信息管理](milk-tea/) | Java · JDBC · MySQL | 商品查询、注册与登录、资源释放 | DAO 模块和建表脚本 |
| [银行账户管理](bank/) | Python · Decimal · unittest | 账户状态、金额校验、转账测试 | 命令行程序和测试 |
| [零售数据分析](retail/) | 仓颉 · CSV · HashMap | 支付状态清洗、区域汇总、销售额排序 | CJPM 工程和模拟数据 |
| [自动售货机管理](vending/) | 仓颉 · HashMap | 按编号维护设备、按区域查询 | 单文件程序 |
| [ArkWeb 商品结算](arkweb/) | ArkTS · JavaScript | 从详情页传递商品数据到原生页面 | 混合应用代码节选 |

## 快速体验

在仓库根目录运行以下命令。只需 Python 3.9 或更高版本，无需安装依赖。

```sh
cd portfolio/bank
python3 -m unittest -v
python3 bank.py
```

以上为课程练习，请只使用模拟数据。
