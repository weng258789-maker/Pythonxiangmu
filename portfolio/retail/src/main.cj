package retail_analysis

import std.collection.*
import std.convert.*
import std.env.*
import std.fs.*
import std.io.*
import std.sort.*
import std.time.*

// 元组顺序与 CSV 表头一致。区域、数量、总额、支付状态分别位于下标 2、7、8、9。
type TradeType = (String, Int64, String, String, String, String, Float64, Int64, Float64, Bool)
type RegionTotal = (String, Int64, Float64)

let rawdata = ArrayList<TradeType>()
let trades = ArrayList<TradeType>()
var cleaned = false

// 按课件约定，数字字段无法解析时使用 0。
func safeParseInt64(value: String): Int64 {
    try {
        Int64.parse(value.trimAscii())
    } catch (_: Exception) {
        0
    }
}

func safeParseFloat64(value: String): Float64 {
    try {
        Float64.parse(value.trimAscii())
    } catch (_: Exception) {
        0.0
    }
}

// 本任务 CSV 每行十列，字段内部没有逗号或换行。
func parseLine(line: String): Option<TradeType> {
    let fields = line.split(",")
    if (fields.size != 10) {
        return None
    }
    let status = fields[9].trimAscii().toAsciiLower()
    if (status != "true" && status != "false" && status != "成功" && status != "失败") {
        return None
    }
    let paid = status == "true" || status == "成功"
    return Some((fields[0], safeParseInt64(fields[1]), fields[2].trimAscii(), fields[3],
        fields[4], fields[5], safeParseFloat64(fields[6]), safeParseInt64(fields[7]),
        safeParseFloat64(fields[8]), paid))
}

func readTradeFile(filename: String): Bool {
    try (file = File(filename, OpenMode.Read)) {
        let start = DateTime.now()
        let reader = StringReader(BufferedInputStream(file))
        let header = reader.readln() ?? ""
        if (header.isEmpty()) {
            println("文件为空或缺少表头。")
            return false
        }
        var skipped: Int64 = 0
        while (let Some(line) <- reader.readln()) {
            if (let Some(trade) <- parseLine(line)) {
                rawdata.add(trade)
            } else {
                skipped++
            }
        }
        let elapsed = DateTime.now() - start
        println("已读取 ${rawdata.size} 条记录，跳过 ${skipped} 行，耗时 ${elapsed}。")
        return true
    } catch (e: Exception) {
        println("读取失败，请检查文件路径和 UTF-8 编码。")
        println(e.toString())
        return false
    }
}

func showSomeData() {
    println("交易日期\t编号\t区域\t交易时间戳\t商品ID\t商品名称\t单价\t数量\t总额\t支付状态")
    let limit = if (rawdata.size < 5) { rawdata.size } else { 5 }
    for (i in 0..limit) {
        let t = rawdata[i]
        let status = if (t[9]) { "成功" } else { "失败" }
        let price = t[6].format(".2")
        let amount = t[8].format(".2")
        println("${t[0]}\t${t[1]}\t${t[2]}\t${t[3]}\t${t[4]}\t${t[5]}\t${price}\t${t[7]}\t${amount}\t${status}")
    }
}

func filterByPayStatus() {
    trades.clear()
    for (trade in rawdata) {
        if (trade[9]) {
            trades.add(trade)
        }
    }
    cleaned = true
    println("交易总数：${rawdata.size}  支付成功：${trades.size}  支付失败：${rawdata.size - trades.size}")
}

func tradesAnalysisByAmount(): ArrayList<RegionTotal> {
    // 各区域分别累计商品件数和已支付订单金额。
    let totals = HashMap<String, (Int64, Float64)>()
    for (trade in trades) {
        let region = trade[2]
        let previous = totals.get(region) ?? (0, 0.0)
        totals[region] = (previous[0] + trade[7], previous[1] + trade[8])
    }
    let result = ArrayList<RegionTotal>()
    for ((region, total) in totals) {
        result.add((region, total[0], total[1]))
    }
    return result
}

func analysisByLocation() {
    if (!cleaned) {
        println("请先选择【2】进行数据清洗。")
        return
    }
    if (trades.isEmpty()) {
        println("没有支付成功的交易。")
        return
    }
    let result = tradesAnalysisByAmount()
    sort<RegionTotal>(result, by: { a, b => b[2].compare(a[2]) })
    println("区域\t销量（件）\t销售总额（元）\t销售额柱状图（每格 30000 元，向下取整）")
    for ((region, quantity, amount) in result) {
        let bar = "█" * Int64(amount / 30000.0)
        let money = amount.format(".2")
        println("${region}\t${quantity}\t\t${money}\t${bar}")
    }
}

main() {
    if (!readTradeFile("./smart_retail_sales.csv")) {
        return
    }
    while (true) {
        println("\n【1】数据显示  【2】数据清洗  【3】数据统计（区域）  【4】退出")
        print("请输入命令：")
        let command = getStdIn().readln() ?? "4"
        match (command.trimAscii()) {
            case "1" => showSomeData()
            case "2" => filterByPayStatus()
            case "3" => analysisByLocation()
            case "4" => return
            case _ => println("命令输入错误，请输入 1 到 4。")
        }
    }
}
