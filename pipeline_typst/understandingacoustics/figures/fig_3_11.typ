// =====================================================================
// 图 3.11 —— 摩擦不计的滑轮与悬挂重物（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_11.png（796×300 px）
//
// 左侧水平绳受简谐力 F(t)=F1 cos(80πt)；绳绕过右侧无摩擦滑轮（Frictionless
// Pulley），下端悬挂 0.20 kg 重物；左端竖向双箭头表示受力方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 796
#let H = 300
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.5pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 水平绳 ----------
  draw.line(P(56, 57), P(658, 57), stroke: st)
  // 左端双向箭头（竖向）
  draw.line(P(78, 8), P(78, 130), stroke: st, mark: (start: "stealth", end: "stealth", scale: 0.9))
  // 右端绕滑轮：从绳端切至滑轮顶部
  draw.line(P(658, 57), P(672, 40), stroke: st)

  // ---------- 滑轮 ----------
  draw.circle(P(672, 72), radius: 32 * u, stroke: st, fill: white)
  // 绳绕过滑轮并竖直向下
  draw.line(P(700, 104), P(700, 195), stroke: st)

  // ---------- 重物（五边形） ----------
  let w = ((640, 195), (730, 195), (750, 225), (750, 290), (618, 290), (618, 225))
  draw.line(..w.map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
  draw.content(P(684, 257), text(size: 12.5pt, fill: ink, font: ("Arial",))[0.20 kg], anchor: "center")

  // ---------- 文字标注 ----------
  draw.content(P(10, 152), text(size: 10.5pt, fill: ink, $F(t) = F_1 cos(80 pi t)$), anchor: "west")
  draw.content(P(430, 126), text(size: 10.5pt, fill: ink, font: ("Arial",))[无摩擦], anchor: "center")
  draw.content(P(430, 160), text(size: 10.5pt, fill: ink, font: ("Arial",))[滑轮], anchor: "center")
  // 指滑轮的引线箭头
  draw.line(P(516, 128), P(636, 94), stroke: st, mark: (end: "stealth", scale: 0.8))
})
