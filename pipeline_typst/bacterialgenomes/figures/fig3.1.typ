// =====================================================================
// 图 3.1 —— 最小细胞基因组中的基因功能
// 原图：pipeline_typst/bacterialgenomes/figures/fig3.1.png（1233×1571）
// (A) H. influenzae 与 M. genitalium 基因组共线性（上方=参考基因组，
//     下方=比较基因组，彩线连接直系同源基因）；
// (B) 最小基因组中各 COG 功能类别的基因数量（水平条形图）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1233
#set page(width: W * 1cm, height: 1571 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let pr(k) = calc.rem(calc.sin(k * 12.9898 + 2.3) * 43758.5453, 1.0)

#context canvas({
  draw.rect(P(0, 0), P(1233, 1571), fill: white, stroke: none)

  // ================= (A) 共线性图 =================
  draw.content(P(18, 20), text(size: 13pt, weight: "bold")[(A)], anchor: "north-west")
  // 两条基因组轨道
  draw.rect(P(90, 120), P(1180, 168), fill: rgb("#d9d9d9"), stroke: 0.8pt)
  for k in range(210) {
    let xx = 96 + k * 5.15
    if calc.rem(k * 17, 7) < 5 {
      draw.line(P(xx, 124), P(xx, 164), stroke: 0.7pt + (if calc.rem(k * 13, 5) == 0 { rgb("#2e9e44") } else { rgb("#222222") }))
    }
  }
  draw.rect(P(90, 330), P(1180, 372), fill: rgb("#d9d9d9"), stroke: 0.8pt)
  for k in range(280) {
    let xx = 96 + k * 3.86
    if calc.rem(k * 19, 9) < 5 {
      draw.line(P(xx, 334), P(xx, 368), stroke: 0.7pt + (if calc.rem(k * 11, 4) == 0 { rgb("#2e9e44") } else { rgb("#222222") }))
    }
  }
  // 轨道标签（旋转）
  draw.content(P(48, 144), text(size: 9.5pt, weight: "bold", rotate(-90deg, reflow: true)[#emph[H. influenzae]]), anchor: "center")
  draw.content(P(48, 351), text(size: 9.5pt, weight: "bold", rotate(-90deg, reflow: true)[#emph[M. genitalium]]), anchor: "center")

  // 连接彩线（直系同源基因对，按原图大致分布）
  let cols = (rgb("#b2182b"), rgb("#2166ac"), rgb("#2e9e44"), rgb("#d98c00"), rgb("#6a3d9a"))
  for k in range(170) {
    let x1 = 95 + pr(k * 3 + 1) * 1080
    let x2 = 95 + pr(k * 3 + 2) * 1080
    let col = cols.at(calc.rem(k, cols.len()))
    draw.line(P(x1, 168), P(x2, 330), stroke: 0.55pt + col)
  }
  // 轨道间的坐标刻度
  for k in range(0, 11) {
    let xx = 90 + k * 109
    draw.line(P(xx, 110), P(xx, 120), stroke: 0.8pt)
    draw.line(P(xx, 372), P(xx, 382), stroke: 0.8pt)
    draw.content(P(xx, 102), text(size: 5.5pt)[#(k * 100000)], anchor: "center")
    draw.content(P(xx, 392), text(size: 5.5pt)[#(k * 100000)], anchor: "center")
  }

  // ================= (B) 条形图 =================
  draw.content(P(18, 440), text(size: 13pt, weight: "bold")[(B)], anchor: "north-west")
  // 条形图坐标：x 0..100 → 260..1130；y 从 520 到 1530
  let bx(v) = 260 + v / 100 * (1130 - 260)
  let cats = (
    ("翻译", 91.0), ("蛋白质家族：一般", 46.0), ("碳水化合物转运与代谢", 22.0),
    ("复制、重组与修复", 19.0), ("核苷酸转运与代谢", 16.0),
    ("膜转运", 13.0), ("折叠、分选与降解", 11.0), ("能量产生与转换", 9.2),
    ("代谢：辅因子与维生素", 8.2), ("脂质转运与代谢", 7.0),
    ("蛋白质家族：信号与细胞过程", 4.6), ("代谢：其他氨基酸", 3.8),
    ("转录", 3.2), ("未分类：遗传信息处理", 2.5),
    ("细胞生长与死亡", 1.8), ("氨基酸转运与代谢", 1.5),
    ("信号转导机制", 1.2), ("细胞运动", 1.0), ("环境适应", 0.8),
    ("传染病", 0.7), ("RNA 家族", 0.6), ("聚糖生物合成与代谢", 0.5),
  )
  // 顶部坐标轴
  draw.line(P(260, 505), P(260, 1530), stroke: 0.8pt)
  draw.line(P(260, 505), P(1130, 505), stroke: 0.8pt)
  for v in range(0, 101, step: 10) {
    draw.line(P(bx(v), 505), P(bx(v), 498), stroke: 0.7pt)
    draw.line(P(bx(v), 505), P(bx(v), 1530), stroke: 0.3pt + rgb("#dddddd"))
    draw.content(P(bx(v), 486), text(size: 7pt)[#v], anchor: "center")
  }
  draw.content(P(700, 462), text(size: 10pt, weight: "bold")[基因数], anchor: "center")
  // 水平条
  for i in range(cats.len()) {
    let yy = 535 + i * 44
    let val = cats.at(i).at(1)
    draw.rect(P(260, yy), P(bx(val), yy + 30), fill: rgb("#3b5f8f"), stroke: none)
    draw.content(P(250, yy + 15), text(size: 8.5pt)[#(cats.at(i).at(0))], anchor: "east")
  }
})
