// =====================================================================
// 图 3.10 —— 边界处入射与反射波（驻波与行波叠加）（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_10.png（582×368 px）
//
// 左侧为带斜线阴影的固定墙面；实线为入射+反射的合成波（驻波），
// 虚线为反向相位的另一组波；右端双向箭头表示振动方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 582
#let H = 368
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 2pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左侧固定墙（斜线阴影） ----------
  draw.line(P(36, 120), P(36, 300), stroke: st)
  for i in range(0, 13) {
    let y = 120 + i * 15
    draw.line(P(36, y), P(4, y + 22), stroke: st)
  }

  // ---------- 实线：余弦驻波（峰在 x=115、435，谷在 275） ----------
  let solid = ()
  for i in range(0, 441) {
    let x = 40 + i * 1.2
    let y = 190 - 148 * calc.cos(2 * calc.pi * (x - 115) / 320)
    solid.push(P(x, y))
  }
  draw.line(..solid, stroke: st)

  // ---------- 虚线：反相位波（峰在 x=275，谷在 115、435） ----------
  let dashed = ()
  for i in range(0, 441) {
    let x = 40 + i * 1.2
    let y = 190 + 148 * calc.cos(2 * calc.pi * (x - 115) / 320)
    dashed.push(P(x, y))
  }
  draw.line(..dashed, stroke: (paint: ink, thickness: 1.6pt, dash: (7pt, 4pt)))

  // ---------- 左峰处向下的箭头 ----------
  draw.line(P(115, 4), P(115, 34), stroke: st, mark: (end: "stealth", scale: 0.9))

  // ---------- 右侧双向箭头（振动方向） ----------
  draw.line(P(530, 90), P(530, 280), stroke: st, mark: (start: "stealth", end: "stealth", scale: 1.2))
})
