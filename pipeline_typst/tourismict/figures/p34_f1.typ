// =====================================================================
// p34_f1 —— 产品复杂度、媒体丰富度、临场感与消费者信任的结构方程模型
// 原图：pipeline_typst/tourismict/figures/p34_f1.png（1075×364 px）
// 五个矩形变量框 + 五条带系数的路径箭头；文字与系数逐项照录。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1075×364，宽 15.5 cm
#let u = 15.5 / 1075
#set page(width: 15.5cm, height: 364 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let st = 1.0pt + black
#let arr = (end: "stealth", fill: black, scale: 0.75)

// 变量框（白底黑框 + 居中文字）
#let box(x1, y1, x2, y2, lines) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: st)
  let body = lines.join([#linebreak()])
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), anchor: "center",
    text(size: 9.6pt, fill: black, body))
}

#context canvas({
  draw.rect(P(0, 0), P(1075, 364), fill: white, stroke: none)

  // 五个变量框
  box(430, 12, 642, 112, ([Product], [Complexity]))
  box(25, 153, 280, 206, ([Media Richness],))
  box(32, 289, 290, 346, ([Telepresence],))
  box(531, 205, 717, 293, ([Consumer], [Trust]))
  box(883, 204, 1062, 293, ([Purchase], [Intention]))

  // 路径：媒体丰富度 → 消费者信任
  draw.line(P(280, 177), P(528, 242), stroke: st, mark: arr)
  draw.content(P(300, 225), anchor: "center", text(size: 8pt, fill: black, "0.476 (0.009)"))

  // 路径：临场感 → 消费者信任
  draw.line(P(290, 315), P(528, 262), stroke: st, mark: arr)
  draw.content(P(380, 329), anchor: "center", text(size: 8pt, fill: black, "0.053 (0.767)"))

  // 路径：产品复杂度 → （媒体丰富度方向）
  draw.line(P(535, 110), P(417, 205), stroke: st, mark: arr)
  draw.content(P(409, 143), anchor: "center", text(size: 8pt, fill: black, "-0.088 (0.699)"))

  // 路径：产品复杂度 → （临场感方向）
  draw.line(P(538, 110), P(436, 276), stroke: st, mark: arr)
  draw.content(P(520, 166), anchor: "center", text(size: 8pt, fill: black, "0.408 (0.042)"))

  // 路径：消费者信任 → 购买意图
  draw.line(P(717, 249), P(883, 249), stroke: st, mark: arr)
  draw.content(P(800, 226), anchor: "center", text(size: 8pt, fill: black, "0.521 (<0.001)"))
})
