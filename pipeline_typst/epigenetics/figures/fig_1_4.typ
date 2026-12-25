// 图 1.4：组蛋白修饰命名法（Histone protein + 氨基酸代码 + 修饰）示意表
#set page(width: 12cm, height: (12 * 1089 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 1089
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1b1b1b")
#let steel = rgb("#8fa0a6")
#let pale = rgb("#b9d3da")
#let border = rgb("#4a6b74")

// 粗箭头（向下，淡蓝填充）
#let fat-arrow(cx, y0) = {
  let w1 = 90 * u
  let w2 = 26 * u
  let stem = 22 * u
  let head = 28 * u
  draw.line(
    (cx * u - w2, -y0 * u), (cx * u + w2, -y0 * u),
    (cx * u + w2, -(y0 * u + stem)), (cx * u + w1, -(y0 * u + stem)),
    (cx * u, -(y0 * u + stem + head)), (cx * u - w1, -(y0 * u + stem)),
    (cx * u - w2, -(y0 * u + stem)),
    close: true, fill: pale, stroke: 1.2pt + border,
  )
}

// 细箭头
#let tarrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.65, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(755, 38), text(size: 9.5pt, fill: rgb("#1f3d6b"), "组蛋白修饰命名法"), anchor: "center")

  // 表头外框
  draw.rect(P(88, 86), P(1438, 196), stroke: 2pt + steel, fill: none)
  draw.content(P(220, 126), text(size: 8pt, weight: "bold", "组蛋白"), anchor: "center")
  draw.content(P(220, 160), text(size: 8pt, "（异构体）"), anchor: "center")
  draw.content(P(522, 148), text(size: 9pt, "+"), anchor: "center")
  draw.content(P(785, 128), text(size: 8pt, weight: "bold", "氨基酸代码"), anchor: "center")
  draw.content(P(1074, 148), text(size: 9pt, "+"), anchor: "center")
  draw.content(P(1315, 128), text(size: 8pt, weight: "bold", "修饰"), anchor: "center")

  // 第一列：组蛋白蛋白/异构体
  for (y, s) in ((285, "H3, H3.1, H3.3"), (346, "H4"), (407, "H2A, H2A.Z, macroH2A"), (512, "H2B")) {
    draw.content(P(128, y), text(size: 8.5pt, s), anchor: "west")
  }

  // 第二列：氨基酸代码
  for (y, s) in ((285, "K……赖氨酸"), (346, "R……精氨酸"), (407, "S……丝氨酸"),
                 (462, "其后为"), (511, "位点编号")) {
    draw.content(P(632, y), text(size: 8.5pt, s), anchor: "west")
  }

  // 第三列：修饰类型
  for (y, s) in ((285, "p……磷酸化"), (346, "ac……乙酰化"), (407, "me1……单甲基化"),
                 (454, "me2……二甲基化"), (501, "me3……三甲基化")) {
    draw.content(P(1098, y), text(size: 8.5pt, s), anchor: "west")
  }

  // 三个向下粗箭头
  fat-arrow(178, 566)
  fat-arrow(685, 566)
  fat-arrow(1138, 566)

  // Examples 圆角框
  draw.rect(P(135, 640), P(1440, 1037), radius: 42 * u, stroke: 2pt + steel, fill: none)
  draw.content(P(150, 700), text(size: 8.5pt, "示例"), anchor: "west")

  // 示例：H3 → H3S10 / H3K4 → 四种修饰
  draw.content(P(186, 795), text(size: 8.5pt, "H3"), anchor: "center")
  draw.content(P(745, 807), text(size: 8.5pt, "H3S10"), anchor: "center")
  draw.content(P(755, 931), text(size: 8.5pt, "H3K4"), anchor: "center")

  tarrow(245, 790, 655, 795)
  tarrow(245, 803, 655, 912)
  tarrow(835, 790, 1245, 757)
  tarrow(835, 915, 1245, 840)
  tarrow(835, 925, 1245, 903)
  tarrow(835, 932, 1245, 972)

  for (y, s) in ((757, "H3S10p"), (840, "H3K4me1"), (903, "H3K4ac"), (972, "H3K4me3")) {
    draw.content(P(1262, y), text(size: 8.5pt, s), anchor: "west")
  }
})
