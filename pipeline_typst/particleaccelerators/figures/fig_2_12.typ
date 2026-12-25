// 图 2.12  静电偏转/隔膜草图：同心电极间的弯曲轨迹与径向参考线
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 7.57cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 214
#let H = 135
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// 以 O(16,126) 为圆心、半径 r、角度 a0→a1（度）的圆弧采样点
#let arc(cx, cy, r, a0, a1, n) = {
  let pts = ()
  for k in range(n + 1) {
    let a = (a0 + (a1 - a0) * k / n) * calc.pi / 180
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  pts
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 圆心 O
  draw.circle(P(16, 126), radius: 0.11, fill: black, stroke: none)
  draw.content(P(8, 134), anchor: "center", text(7pt)[$O$])
  // 两条径向边界（极面）
  draw.line(P(16, 126), P(150, 24), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(16, 126), P(184, 112), stroke: (paint: black, thickness: 0.6pt))
  // 同心圆弧：内、外极面与参考轨迹
  draw.line(..arc(16, 126, 108, 30, 62, 16), stroke: (paint: black, thickness: 0.8pt))
  draw.line(..arc(16, 126, 84, 29, 63, 16), stroke: (paint: black, thickness: 0.7pt))
  draw.line(..arc(16, 126, 96, 30, 62, 16), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  // 参考轨迹标注
  draw.content(P(88, 44), anchor: "center", text(6pt)[参考])
  draw.content(P(86, 84), anchor: "center", text(7pt)[$R_0$])
  // 三条偏转轨迹（从左侧进入，沿弧向上偏转）
  draw.line(P(14, 78), P(44, 70), P(78, 60), P(112, 50), P(144, 40), P(172, 32),
    stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(14, 88), P(48, 80), P(82, 70), P(116, 60), P(148, 50), P(176, 42),
    stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(14, 98), P(52, 90), P(86, 80), P(120, 70), P(152, 60), P(180, 52),
    stroke: (paint: black, thickness: 0.6pt))
  // 角度与位置标注
  draw.content(P(118, 88), anchor: "center", text(7pt)[$R$])
  draw.content(P(128, 108), anchor: "center", text(6pt)[$theta$])
  draw.circle(P(120, 60), radius: 0.1, fill: black, stroke: none)
  draw.content(P(122, 52), anchor: "center", text(6pt)[$m$])
})
