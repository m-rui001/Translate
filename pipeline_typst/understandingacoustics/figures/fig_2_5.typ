// =====================================================================
// 图 2.5 —— 单摆受力图与角位移几何（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_5.png（717×262 px）
//
// 左：摆球受力：向上张力 T、沿摆线张力 T、向下偏右的恢复力 F，以及角 θ、θ/2；
// 右：几何关系：摆球受向上张力 T，两侧摆线关于竖直线对称，倾角均为 θ/2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 717
#let H = 262
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.3pt)
#let dash-st = (paint: ink, thickness: 1.1pt, dash: "dashed")
#let arrow = (end: "stealth", scale: 0.75)

// 角度圆弧：圆心 (cx, cy)，半径 r，从屏幕角 a0 到 a1（度，y 向下坐标）
#let angle-arc(cx, cy, r, a0, a1) = {
  let n = 24
  let pts = ()
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, stroke: st, mark: (end: "stealth", scale: 0.55))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图 =================
  let cx = 106
  let cy = 105
  let r = 16
  // 摆球
  draw.circle(P(cx, cy), radius: r * u, stroke: st, fill: white)
  draw.circle(P(cx, cy), radius: 1.8 * u, fill: ink, stroke: none)
  // 向上张力 T
  draw.line(P(cx, cy - r), P(cx, 12), stroke: st, mark: arrow)
  draw.content(P(cx - 12, 6), text(size: 11pt, fill: ink, $T$), anchor: "center")
  // 沿摆线向左下的张力 T
  draw.line(P(cx - 8, cy + 12), P(14, 225), stroke: st, mark: arrow)
  draw.content(P(34, 232), text(size: 11pt, fill: ink, $T$), anchor: "center")
  // 恢复力 F（沿 θ/2 方向向右下）
  let a2 = 38deg
  draw.line(P(cx + 8, cy + 12), P(cx + 8 + 62 * calc.cos(a2), cy + 12 + 62 * calc.sin(a2)), stroke: st, mark: arrow)
  draw.content(P(210, 180), text(size: 11pt, fill: ink, $F$), anchor: "center")
  // 水平辅助虚线
  draw.line(P(cx + 18, cy - 18), P(270, cy - 18), stroke: dash-st)
  // 竖直辅助虚线
  draw.line(P(cx, cy + r), P(cx, H - 2), stroke: dash-st)
  // 角 θ（竖直线与摆线之间）
  angle-arc(cx, cy, 62, 90, 132)
  draw.content(P(72, 198), text(size: 11pt, fill: ink, $theta$), anchor: "center")
  // 角 θ/2（水平线与 F 方向之间）
  angle-arc(cx + 18, cy - 18, 42, 0, 38)
  draw.content(P(212, 130), text(size: 11pt, fill: ink, $theta / 2$), anchor: "center")

  // ================= 右图 =================
  let cx2 = 505
  let cy2 = 112
  // 摆球
  draw.circle(P(cx2, cy2), radius: 18 * u, stroke: st, fill: white)
  draw.circle(P(cx2, cy2), radius: 1.8 * u, fill: ink, stroke: none)
  // 向上张力 T
  draw.line(P(cx2, cy2 - 18), P(cx2, 12), stroke: st, mark: arrow)
  draw.content(P(cx2, 2), text(size: 11pt, fill: ink, $T$), anchor: "center")
  // 两侧摆线（关于竖直线对称，向下张开）
  draw.line(P(cx2 - 14, cy2 + 10), P(340, 242), stroke: st)
  draw.line(P(cx2 + 14, cy2 + 10), P(670, 242), stroke: st)
  // 水平辅助虚线
  draw.line(P(362, cy2 - 18), P(672, cy2 - 18), stroke: dash-st)
  // 左侧角 θ/2
  angle-arc(cx2 - 78, cy2 - 18, 50, 180, 148)
  draw.content(P(400, 145), text(size: 11pt, fill: ink, $theta / 2$), anchor: "center")
  // 右侧角 θ/2
  angle-arc(cx2 + 78, cy2 - 18, 50, 0, 32)
  draw.content(P(660, 135), text(size: 11pt, fill: ink, $theta / 2$), anchor: "center")
})
