// ============================================================
// 图 16.14：系统价值对 LCOE 的调整示意（左）与组成（右）
// 原图 875×339 px；取自 IEA, 2018
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.20cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 875
#let H = 339

#canvas(length: 16cm / 875, {
  rect(0, 0, W, H, fill: white)
  let gr = rgb("#d9d9d9")
  let gy = rgb("#e8e8e8")
  // ---------- 左图 ----------
  txt(195, 16, "调整平准化度电成本", size: 10.5pt, fill: ink, weight: "bold")
  txt(195, 33, "（示意）", size: 10.5pt, fill: ink, weight: "bold")
  rtxt(22, 165, "美元/兆瓦时", size: 9pt, fill: ink, weight: "bold")
  // 网格线
  for y in (75, 100, 125, 150) { seg(68, y, 370, y, col: gy, w: 0.6pt) }
  seg(68, 220, 370, 220, col: rgb("#9a9a9a"), w: 1pt)
  // 两根灰柱
  rect(80, 92, 68, 128, fill: gr)
  rect(290, 92, 68, 128, fill: gr)
  txt(114, 238, "平准化", size: 7.8pt, fill: ink)
  txt(114, 252, "成本（LCOE）", size: 7.8pt, fill: ink)
  txt(324, 238, "调整后", size: 7.8pt, fill: ink)
  txt(324, 252, "平准化度电成本", size: 7.8pt, fill: ink)
  // 中间调整块：Energy（黄，-）、Capacity（红，-）、Flexibility（绿，+）
  rect(148, 113, 66, 16, fill: rgb("#ffc000"))
  txt(181, 121, "能源", size: 7pt, fill: ink)
  rect(214, 113, 55, 16, fill: rgb("#e01b24"))
  txt(241, 121, "容量", size: 7pt, fill: white)
  rect(214, 97, 55, 16, fill: rgb("#70ad47"))
  txt(241, 105, "灵活性", size: 7pt, fill: white)

  // ---------- 右图 ----------
  txt(620, 16, "决定调整的因素", size: 10.5pt, fill: ink, weight: "bold")
  txt(620, 33, "调整量", size: 10.5pt, fill: ink, weight: "bold")
  rtxt(420, 165, "美元/兆瓦时", size: 9pt, fill: ink, weight: "bold")
  for y in (75, 100, 125, 150, 175) { seg(462, y, 746, y, col: gy, w: 0.6pt) }
  seg(462, 220, 746, 220, col: rgb("#9a9a9a"), w: 1pt)
  // Energy 大型斜线填充（紫）
  rect(475, 120, 50, 94, fill: rgb("#d9d2e9"))
  for k in range(0, 9) { seg(478 + k * 6, 212, 508 + k * 6, 124, col: rgb("#7b5aa6"), w: 2.2pt) }
  // Energy 黄色调整块
  rect(500, 104, 58, 16, fill: rgb("#ffc000"))
  arrow(529, 113, 529, 123, col: white, w: 3pt, markscale: 0.5)
  txt(529, 238, "能源", size: 7.8pt, fill: ink)
  // Capacity 红色斜线 + 红块
  rect(572, 155, 50, 58, fill: rgb("#f4cccc"))
  for k in range(0, 8) { seg(574 + k * 6, 210, 604 + k * 6, 158, col: rgb("#e01b24"), w: 2.4pt) }
  rect(578, 142, 46, 16, fill: rgb("#e01b24"))
  txt(598, 240, "容量", size: 7.8pt, fill: ink)
  // Flexibility 绿色斜线 + 绿块
  rect(660, 183, 50, 32, fill: rgb("#d9ead3"))
  for k in range(0, 8) { seg(662 + k * 6, 212, 692 + k * 6, 186, col: rgb("#4c9a2a"), w: 2.4pt) }
  rect(668, 170, 46, 15, fill: rgb("#4c9a2a"))
  txt(688, 240, "灵活性", size: 7.8pt, fill: ink)
  // 绿色菱形标记（平均系统价值）
  let diamond(x, y) = {
    let s = 5.5
    draw.line((x, -(y - s)), (x + s, -y), (x, -(y + s)), (x - s, -y), close: true, fill: rgb("#00a651"), stroke: none)
  }
  diamond(480, 136)
  diamond(593, 170)
  diamond(660, 176)
  // 图例
  diamond(770, 80)
  txt(784, 80, "平均", size: 8pt, fill: ink, anchor: "west")
  txt(784, 94, "系统价值", size: 8pt, fill: ink, anchor: "west")
  rect(770, 120, 12, 12, fill: rgb("#e0e0e0"), stroke: (paint: rgb("#9a9a9a"), thickness: 0.6pt))
  txt(784, 128, "平均", size: 8pt, fill: rgb("#555555"), anchor: "west")
  txt(784, 142, "单位", size: 8pt, fill: rgb("#555555"), anchor: "west")
  txt(784, 156, "技术", size: 8pt, fill: rgb("#555555"), anchor: "west")
  rect(770, 184, 12, 12, fill: rgb("#d9d9d9"))
  txt(784, 192, "调整", size: 8pt, fill: ink, anchor: "west")
  txt(784, 206, "相对于", size: 8pt, fill: ink, anchor: "west")
  txt(784, 220, "平均", size: 8pt, fill: ink, anchor: "west")
  // 来源
  txt(6, 332, "来源：国际能源署，2018年。", size: 8pt, fill: ink, anchor: "west")
})
