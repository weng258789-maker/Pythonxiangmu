# ArkWeb 商品详情与原生结算 · 代码节选

课程实验使用 HarmonyOS 5.0（API 12）。用户在网页查看商品，点击购买后进入原生结算页。结算按钮仅展示提示。

1. [商品详情脚本](resources/rawfile/js/product_detail.js) 读取页面参数，选择商品并更新图片轮播。点击购买时，orderConfirm 将商品序列化为 JSON。
2. [IndexPage](ets/pages/IndexPage.ets) 通过 JavaScript 代理暴露 jumpOrderConfirm，把 JSON 与状态栏高度等参数传递给页面路由。
3. [OrderConfirmPage](ets/pages/OrderConfirmPage.ets) 读取参数，按 [ProductModel](ets/model/ProductModel.ets) 展示商品、规格与价格。

目录保留上述流程涉及的核心代码及详情页 HTML。运行依赖原实验框架、资源文件、页面路由配置和 HarmonyOS SDK，不能单独打包。示例 SKU 是课程统一占位文字。
