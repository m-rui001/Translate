// CTCF 结合基序序列 Logo：左为概率（Probability），右为信息含量（Information content）。
// 依据原图 900×312 重绘；逐列叠加 A/C/G/T 字母，字母高度表示该位点碱基频率或信息量。
#set page(width: 14cm, height: 4.853cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate

#let u = 14.0 / 900      // 1 像素对应的厘米数
#let P(x, y) = (x * u, -y * u)

// 碱基配色（与原图一致）
#let colA = rgb("#00a650")
#let colC = rgb("#1f5fbf")
#let colG = rgb("#f08a00")
#let colT = rgb("#e00000")

// 每个位点：从下到上的碱基及高度比例（依据原图逐列量取估计）
// 左图：概率（0–1）；右图：信息含量（0–2）
#let prob = (
  (0.22, 0.50, 0.40, 0.45), // 1: A C G T 自下而上
  (0.10, 0.65, 0.25, 0.95),
  (0.15, 0.55, 0.35, 0.80),
  (0.20, 0.75, 0.30, 0.60),
  (0.25, 0.60, 0.85, 0.35),
  (0.30, 0.55, 0.45, 0.70),
  (0.35, 0.80, 0.25, 0.45),
  (0.25, 0.55, 0.50, 0.40),
  (0.20, 0.45, 0.90, 0.35),
  (0.55, 0.35, 0.25, 0.30),
  (0.45, 0.55, 0.25, 0.30),
  (0.35, 0.30, 0.85, 0.30),
  (0.30, 0.35, 0.25, 0.65),
  (0.35, 0.25, 0.55, 0.65),
  (0.50, 0.35, 0.25, 0.45),
  (0.35, 0.65, 0.25, 0.35),
  (0.35, 0.55, 0.55, 0.25),
  (0.65, 0.35, 0.25, 0.25),
  (0.55, 0.30, 0.35, 0.25),
)
#let info = (
  (0.06, 0.16, 0.06, 0.10),
  (0.04, 0.18, 0.10, 0.16),
  (0.06, 0.30, 0.10, 0.18),
  (0.05, 0.62, 0.12, 0.22),
  (0.06, 0.95, 0.35, 0.10),
  (0.08, 0.42, 0.25, 0.28),
  (0.10, 0.70, 0.12, 0.35),
  (0.08, 0.35, 0.30, 0.25),
  (0.06, 0.38, 1.38, 0.12),
  (0.12, 0.30, 0.25, 0.42),
  (0.18, 0.62, 1.05, 0.14),
  (0.10, 0.40, 0.38, 0.20),
  (0.10, 0.35, 0.28, 0.58),
  (0.12, 0.30, 0.45, 0.62),
  (0.15, 0.60, 0.20, 0.38),
  (0.18, 0.30, 0.98, 0.15),
  (0.12, 0.38, 0.42, 0.22),
  (0.30, 0.35, 0.20, 0.20),
  (0.22, 0.30, 0.26, 0.16),
)

#let bcol = (colA, colC, colG, colT)
#let bstr = ("A", "C", "G", "T")

// 绘制一个序列 logo 面板
#let logo(x0, x1, y0, y1, vals, vmax, xs) = {
  // 面板外框
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.6pt + black)
  // 纵轴刻度
  let ticks = if vmax == 1 { (0, 0.2, 0.4, 0.6, 0.8, 1) } else { (0, 0.5, 1, 1.5, 2) }
  for t in ticks {
    let yy = y1 - (y1 - y0) * t / vmax
    draw.line(P(x0 - 4, yy), P(x0, yy), stroke: 0.6pt)
    draw.content(P(x0 - 7, yy), text(size: 7pt)[#if vmax == 1 { str(t) } else { str(t) }], anchor: "east")
  }
  // 底部横轴位置编号
  for (i, x) in xs.enumerate() {
    draw.line(P(x, y1), P(x, y1 + 4), stroke: 0.5pt)
    if i in (0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18) {
      draw.content(P(x, y1 + 14), text(size: 7pt)[#(i + 1)])
    }
  }
  // 逐列堆叠字母
  let colw = (x1 - x0) / xs.len()
  for (i, x) in xs.enumerate() {
    let total = vals.at(i).sum()
    let scale = if total > 0 { calc.min(1.0, vmax / total) } else { 1 }
    let y = y1
    for k in range(4) {
      let h = vals.at(i).at(k) * scale
      if h <= 0.001 { continue }
      let hh = (y1 - y0) * h / vmax
      // 把字母作为带背景的文本放在该堆叠层中心，字号随层高缩放
      let fs = calc.min(19pt, calc.max(4pt, hh * u * 1cm * 0.95))
      draw.content(P(x, y - hh / 2), text(size: fs, fill: bcol.at(k), weight: "bold")[#bstr.at(k)],
        anchor: "center")
      y -= hh
    }
  }
}

#canvas(length: 1cm, {
  import draw: *
  // 白底固定包围盒
  draw.rect(P(0, 0), P(900, 312), fill: white, stroke: none)
  // 左图：Probability
  let xs1 = range(19).map(i => 66 + i * 19.5)
  logo(56, 444, 58, 246, prob, 1, xs1)
  draw.content(P(12, 100), text(size: 8pt, rot(-90deg, reflow: true)[Probability]), anchor: "center")
  draw.content(P(250, 286), text(size: 8pt)[Position], anchor: "center")
  // 右图：Information content
  let xs2 = range(19).map(i => 556 + i * 17.5)
  logo(546, 884, 50, 246, info, 2, xs2)
  draw.content(P(498, 100), text(size: 8pt, rot(-90deg, reflow: true)[信息量]), anchor: "center")
  draw.content(P(720, 286), text(size: 8pt)[Position], anchor: "center")
})
