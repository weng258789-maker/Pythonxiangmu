import std.console.*
import std.collection.*

func input(msg: String): String {
    print(msg)
    return Console.stdIn.readln() ?? ""
}

main() {
    let machines = HashMap<String, String>()

    while (true) {
        println("\n1.打印 2.录入 3.删除 4.修改 5.区域查询 6.退出")
        let op = input("请选择：")

        if (op == "1") {
            println("设备总数：${machines.size}")

            for ((id, area) in machines) {
                println("${id}：${area}")
            }
        } else if (op == "2" || op == "4") {
            let id = input("机器ID：")

            if (op == "4" && !machines.contains(id)) {
                println("设备不存在")
                continue
            }

            let area = input("所在区域：")
            machines.add(id, area)
            println("保存成功")
        } else if (op == "3") {
            let id = input("机器ID：")

            if (machines.contains(id)) {
                machines.remove(id)
                println("删除成功")
            } else {
                println("设备不存在")
            }
        } else if (op == "5") {
            let area = input("查询区域：")
            var count = 0

            for ((id, location) in machines) {
                if (location == area) {
                    println("${id}：${location}")
                    count++
                }
            }

            println("设备总数：${count}")
        } else if (op == "6") {
            break
        } else {
            println("输入错误")
        }
    }
}
