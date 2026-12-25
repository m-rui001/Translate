// =====================================================================
// 图 2.41 —— 单自由度受迫振动系统（质量-弹簧-阻尼器，CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_41.png（274×403 px）
//
// 质量块 m（灰色）上方受简谐力 F_o e^{jωt}（粗黑箭头）；下方左侧为弹簧、
// 右侧为黏性阻尼器 R_m，二者固定于带斜线阴影的底座。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 274
#let H = 403
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.5pt)

// 垂直弹簧
#let spring-v(x0, y0, y1, n, r: 17) = {
  let lead = 6
  let ya = y0 + lead
  let yb = y1 - lead
  let pts = ((x0, y0),)
  let steps = n * 40
  for i in range(steps + 1) {
    let t = i / steps
    let th = 2 * calc.pi * n * t
    let y = ya + (yb - ya) * t - r * 0.62 * calc.sin(th)
    let x = x0 + r * calc.cos(th)
    pts.push((x, y))
  }
  pts.push((x0, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 底座（斜线阴影） ----------
  draw.line(P(0, 372), P(W, 372), stroke: st)
  for i in range(15) {
    let x = 8 + i * 19
    draw.line(P(x, 403), P(x + 26, 372), stroke: st)
  }

  // ---------- 弹簧（左） ----------
  draw.line(P(56, 212), P(56, 238), stroke: st)
  spring-v(56, 238, 350, 6, r: 16)
  draw.line(P(56, 350), P(56, 372), stroke: st)

  // ---------- 阻尼器（右） ----------
  draw.line(P(155, 212), P(155, 268), stroke: st)
  // U 形缸体
  draw.line(P(128, 266), P(128, 302), stroke: st)
  draw.line(P(184, 266), P(184, 302), stroke: st)
  draw.line(P(128, 302), P(184, 302), stroke: st)
  // 活塞板
  draw.line(P(140, 280), P(170, 280), stroke: st)
  draw.line(P(155, 268), P(155, 280), stroke: st)
  // 缸底连接杆
  draw.line(P(155, 302), P(155, 372), stroke: st)
  draw.content(P(204, 286), text(size: 11pt, fill: ink, $R_m$), anchor: "center")

  // ---------- 质量块 m ----------
  draw.rect(P(20, 122), P(202, 212), fill: rgb("#bdbdbd"), stroke: stroke(paint: ink, thickness: 2pt))
  draw.content(P(110, 168), text(size: 12pt, fill: ink, $m$), anchor: "center")

  // ---------- 外力箭头 F_o e^{jωt} ----------
  draw.line(P(100, 12), P(100, 108), stroke: stroke(paint: ink, thickness: 5pt), mark: (end: "stealth", scale: 2.2))
  draw.content(P(108, 18), text(size: 11pt, fill: ink, $F_o e^(j omega t)$), anchor: "west")
})
