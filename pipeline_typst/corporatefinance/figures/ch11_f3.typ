// 图 11.3 根据 Inditex 的认定，Inditex 的利益相关方（六类利益相关方图标）
#import "../cf_common.typ": *

#fig(685, 200, {
  rect(2, 2, 681, 30, fill: white, stroke: 1, color: rgb("#bfbfbf"))
  tc(14, 17, "Inditex 的利益相关方", size: 12, anchor: "west", weight: "bold")
  rect(2, 36, 681, 132, fill: white, stroke: 1, color: rgb("#bfbfbf"))
  let ink = rgb("#2f3e4e")
  let cy = 92
  let cx(x) = x
  let person(x, y, s: 1) = {
    circ(x, y - 22, 10, fill: none, stroke: 2.2, color: ink)
    poly(((x - 18, y + 16), (x - 15, y - 6), (x + 15, y - 6), (x + 18, y + 16)), stroke: 2.2, color: ink)
  }
  // Customers：三个人
  person(56, cy)
  person(34, cy + 8, s: 0.9)
  person(78, cy + 8, s: 0.9)
  tc(60, 152, "客户", size: 11)
  // Employees：两人
  person(152, cy)
  circ(178, cy - 28, 10, fill: none, stroke: 2.2, color: ink)
  tc(165, 152, "员工", size: 11)
  // Suppliers：工厂
  rect(248, cy - 14, 40, 30, fill: none, stroke: 2.2, color: ink)
  poly(((248, cy - 14), (258, cy - 26), (268, cy - 14), (278, cy - 26), (288, cy - 14)), stroke: 2.2, color: ink)
  for i in range(3) { rect(296, cy - 22 + i * 14, 20, 9, fill: none, stroke: 2, color: ink) }
  tc(274, 152, "供应商", size: 11)
  // Community：网络节点
  circ(382, cy, 12, fill: none, stroke: 2.2, color: ink)
  for i in range(6) {
    let a = i * 60deg
    let x2 = 382 + 34 * calc.cos(a)
    let y2 = cy + 34 * calc.sin(a)
    line(382, cy, x2, y2, color: ink, w: 2)
    circ(x2, y2, 7, fill: none, stroke: 2, color: ink)
  }
  tc(382, 152, "社区", size: 11)
  // Environment：地球+叶子
  circ(510, cy, 34, fill: none, stroke: 2.2, color: ink)
  poly(((490, cy - 8), (510, cy - 30), (528, cy - 8), (510, cy + 14)), fill: none, stroke: 2, color: ink, close: true)
  line(510, cy - 30, 510, cy + 14, color: ink, w: 1.6)
  tc(510, 152, "环境", size: 11)
  // Shareholders：带美元符号的屏幕 + 三个人
  rect(618, cy - 32, 54, 32, fill: none, stroke: 2.2, color: ink)
  tc(645, cy - 16, "$", size: 18, fill: ink, weight: "bold")
  for i in range(3) { person(606 + i * 26, cy + 20, s: 0.7) }
  tc(642, 152, "股东", size: 11)
  tc(2, 190, "来源：改编自 Inditex《2020 年年度报告》第 42 页。", size: 10, anchor: "west")
})
