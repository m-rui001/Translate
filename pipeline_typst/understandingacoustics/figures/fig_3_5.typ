// =====================================================================
// 图 3.5 —— 简谐行波在空间（λ）与时间（T）上的波形（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_5.png（796×868 px）
//
// 上：x 方向（波长为 λ），实线与虚线相差 1/4 周期；下：t 方向（周期为 T），
// 两曲线形状相同。幅值标为 +A、-A（点线指示）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 796
#let H = 868
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 2pt)
#let dot-line = (paint: ink, thickness: 1.2pt, dash: (1.6pt, 2.6pt))

// 画一个面板：oy 为面板顶部偏移；xlab 为水平轴名（x 或 t）；plab 为周期/波长名
#let panel(oy, xlab, plab) = {
  // 纵轴与横轴
  draw.line(P(55, oy + 4), P(55, oy + 398), stroke: st)
  draw.line(P(55, oy + 228), P(790, oy + 228), stroke: stroke(paint: rgb("#888888"), thickness: 1.0pt))
  draw.line(P(55, oy + 228), P(788, oy + 228), stroke: st, mark: (end: "stealth", scale: 0.8))
  // 坐标轴标签
  draw.content(P(770, oy + 242), text(size: 12pt, fill: ink, style: "italic", xlab), anchor: "center")

  // 幅值点线与 +A/-A
  draw.line(P(55, oy + 58), P(138, oy + 58), stroke: dot-line)
  draw.line(P(55, oy + 330), P(282, oy + 330), stroke: dot-line)
  draw.content(P(26, oy + 58), text(size: 11pt, fill: ink, $+A$), anchor: "center")
  draw.content(P(26, oy + 330), text(size: 11pt, fill: ink, $-A$), anchor: "center")

  // 实线余弦
  let solid = ()
  for i in range(0, 361) {
    let x = 60 + i * 2
    let y = oy + 228 - 115 * calc.cos(2 * calc.pi * (x - 130) / 270)
    solid.push(P(x, y))
  }
  draw.line(..solid, stroke: st)
  // 虚线余弦（相位滞后 1/4 周期）
  let dashes = ()
  for i in range(0, 361) {
    let x = 60 + i * 2
    let y = oy + 228 - 115 * calc.cos(2 * calc.pi * (x - 200) / 270)
    dashes.push(P(x, y))
  }
  draw.line(..dashes, stroke: (paint: ink, thickness: 1.6pt, dash: (7pt, 4pt)))

  // 波长/周期尺寸标注
  draw.line(P(405, oy + 18), P(405, oy + 48), stroke: st)
  draw.line(P(675, oy + 18), P(675, oy + 48), stroke: st)
  draw.line(P(408, oy + 30), P(538, oy + 30), stroke: st, mark: (start: "stealth", scale: 0.8))
  draw.line(P(558, oy + 30), P(672, oy + 30), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.content(P(548, oy + 30), text(size: 14pt, fill: ink, plab), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(0, "x", $lambda$)
  panel(420, "t", $T$)
})
