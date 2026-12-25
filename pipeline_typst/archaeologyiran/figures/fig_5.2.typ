// =====================================================================
// 图 5.2 —— 伊朗新石器时代主要遗址年代范围（cal BC）
// 原图：figures/fig_5.2.jpg（646×757）
// 说明：横轴为校正年代（cal BC，自左向右递减），每个遗址一条水平条带；
//       黑色条带为主要出土期，灰色条带为次要/存疑期，细灰线为年代误差范围。
//       坐标按原图像素量取，y 轴翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 646
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let gray = rgb("#8f8f8f")
#let grid = rgb("#bdbdbd")

// 绘图区：12000 cal BC 位于 x=151，4000 cal BC 位于 x=629
#let xmin = 151
#let xmax = 629
#let xb(bc) = xmin + (12000 - bc) * (xmax - xmin) / 8000

// 行中心（自上而下按原图逐行量取）
#let rows = (
  (name: "塔勒·伊布利斯", y: 14, bars: ((1, "k", 5766, 5234),), range: (6250, 5200)),
  (name: "泰佩·锡亚勒克", y: 32.5, bars: ((1, "k", 6125, 5766),), range: (6400, 5700)),
  (name: "Tepe Ebrahimabad", y: 51, bars: ((1, "k", 6141, 5766),), range: (6350, 5700)),
  (name: "Tepe Gaz Tavila", y: 69, bars: ((1, "k", 6219, 5891),), range: (6420, 5800)),
  (name: "Aruchlo", y: 87, bars: ((1, "k", 6328, 5844),), range: (6500, 5800)),
  (name: "Yanik Tepe", y: 105, bars: ((1, "k", 6438, 6219),), range: (6550, 6100)),
  (name: "恰哈尔·博内", y: 124, bars: ((1, "k", 6500, 5766),), range: (6700, 5700)),
  (name: "托勒·努拉巴德", y: 142.5, bars: ((1, "k", 6406, 6031),), range: (6900, 5850)),
  (name: "Hajji Firuz", y: 163, bars: ((1, "k", 6734, 6109),), range: (6900, 6000)),
  (name: "Jeitun", y: 184.5, bars: ((1, "g", 6734, 6266),), range: (6900, 6150)),
  (name: "Tal-e Jari", y: 206.5, bars: ((1, "k", 6734, 6109), (1, "k", 5766, 5234)), range: (6900, 4950)),
  (name: "托勒·巴希", y: 226, bars: ((1, "k", 6625, 5984), (1, "k", 5531, 5047)), range: (6900, 4900)),
  (name: "Tal-e Mushki", y: 246, bars: ((1, "k", 6844, 6438),), range: (7600, 6400)),
  (name: "Rahmatabad", y: 268, bars: ((1, "k", 7578, 7172), (1, "k", 6734, 6516)), range: (7900, 6400)),
  (name: "泰佩·萨拉卜", y: 289.5, bars: ((1, "k", 7641, 6625),), range: (7850, 6400)),
  (name: "丘加博努特", y: 310, bars: ((1, "k", 7641, 7172),), range: (7850, 6900)),
  (name: "Shimshara", y: 328.5, bars: ((1, "g", 7641, 7516),), range: (7900, 7400)),
  (name: "泰佩·古兰", y: 350, bars: ((1, "k", 7770, 6797), (1, "k", 6625, 6266)), range: (8050, 6050)),
  (name: "贾尔莫", y: 369.5, bars: ((1, "g", 7562, 5938),), range: (8150, 5400)),
  (name: "Bestansur", y: 388.5, bars: ((1, "g", 7984, 7688), (1, "g", 7484, 7422)), range: (8050, 7300)),
  (name: "阿里·科什", y: 407, bars: ((1, "k", 8234, 7062), (1, "k", 6875, 6234)), range: (8800, 6050)),
  (name: "甘吉·达雷", y: 429, bars: ((1, "k", 8531, 7922),), range: (8850, 7800)),
  (name: "Jani", y: 448, bars: ((1, "k", 8500, 8031),), range: (8800, 7900)),
  (name: "Chogha Golan", y: 465.5, bars: ((1, "k", 9047, 8109),), range: (9250, 8000)),
  (name: "东 Chia Sabz", y: 485, bars: ((1, "k", 9188, 8109),), range: (9550, 8000)),
  (name: "阿西亚布", y: 505, bars: ((1, "k", 9375, 8719), (1, "k", 7172, 6859)), range: (9850, 6700)),
  (name: "Abdul Hosein", y: 523, bars: ((1, "k", 10188, 5547),), range: (10600, 5400)),
  (name: "谢赫阿巴德", y: 542, bars: ((1, "k", 10250, 9078), (1, "k", 8516, 7891)), range: (11200, 7800)),
  (name: "丘加塞菲德", y: 561, bars: ((1, "k", 10812, 10000), (1, "k", 8531, 7875)), range: (11400, 7000)),
  (name: "帕莱加夫拉", y: 579.5, bars: ((1, "g", 11438, 10906), (1, "g", 10281, 9641), (1, "g", 8484, 7922)), range: (12000, 7800)),
  (name: "霍图洞", y: 600, bars: ((1, "k", 11984, 5438),), range: (12000, 5400)),
  (name: "沙尼达尔洞", y: 619.5, bars: ((1, "g", 11250, 9641),), range: (11900, 8700)),
  (name: "扎维·切米·沙尼达尔", y: 637.5, bars: ((1, "g", 11516, 10234),), range: (11900, 9800)),
  (name: "科米尚洞", y: 658, bars: ((1, "k", 11984, 11516),), range: (12000, 11200)),
  (name: "阿里泰佩", y: 678, bars: ((1, "k", 11984, 9672),), range: (12000, 9400)),
  (name: "哈吉·巴赫拉米洞", y: 695, bars: ((1, "k", 10266, 9484), (1, "k", 8875, 8609), (1, "k", 7906, 7812), (1, "k", 11984, 11800)), range: (12000, 9200)),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 网格与坐标框 ----------------
  draw.rect(P(xmin, 9), P(xmax, 735), stroke: (paint: rgb("#888888"), thickness: 0.5pt), fill: none)
  for bc in (12000, 10000, 8000, 6000) {
    draw.line(P(xb(bc), 9), P(xb(bc), 735), stroke: (paint: grid, thickness: 0.45pt))
  }
  // 水平分期分隔线
  for yy in (533, 589, 708) {
    draw.line(P(xmin, yy), P(xmax, yy), stroke: (paint: grid, thickness: 0.45pt))
  }
  // 横轴刻度与标签
  for bc in (12000, 10000, 8000, 6000, 4000) {
    let xx = if bc == 4000 { xmax } else { xb(bc) }
    draw.line(P(xx, 735), P(xx, 741), stroke: (paint: ink, thickness: 0.5pt))
    draw.content(P(xx, 744), text(size: 7.8pt)[#if bc == 4000 { "4,000" } else if bc == 6000 { "6,000" } else if bc == 8000 { "8,000" } else if bc == 10000 { "10,000" } else { "12,000" }], anchor: "center")
  }
  draw.content(P(390, 752), text(size: 8.8pt)[校正公元前年], anchor: "center")

  // ---------------- 各遗址条带 ----------------
  for r in rows {
    // 误差范围细线
    let (lo, hi) = r.range
    draw.line(P(xb(lo), r.y), P(xb(hi), r.y), stroke: (paint: gray, thickness: 0.45pt))
    // 标签（右对齐至绘图区左缘）
    draw.content(P(xmin - 8, r.y), text(size: 7.2pt)[#r.name], anchor: "east")
    // 条带
    for (_, kind, a, b) in r.bars {
      let col = if kind == "g" { gray } else { ink }
      draw.rect(P(xb(a), r.y - 5), P(xb(b), r.y + 5), fill: col, stroke: none)
    }
  }
})
