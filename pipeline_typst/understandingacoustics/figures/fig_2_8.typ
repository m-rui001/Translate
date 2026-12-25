// =====================================================================
// 图 2.8 —— 理想衰减（fantasy）与实际衰减（reality）对比（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_8.png（796×543 px）
//
// 左：天花板下的弹簧-质量块振子；右：上图为理想平滑的指数衰减振荡（fantasy），
// 下图为含噪声与小扰动、衰减不规则的真实响应（reality）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 796
#let H = 543
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.5pt)

// 垂直螺旋弹簧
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

  // ---------- 左：弹簧-质量系统 ----------
  // 天花板（带灰度渐变的厚板）
  for i in range(16) {
    let g = 120 + i * 8
    draw.rect(P(4 + i * 11.6, 88), P(4 + (i + 1) * 11.6, 118), fill: rgb(g, g, g), stroke: none)
  }
  draw.rect(P(4, 88), P(180, 118), fill: none, stroke: stroke(paint: rgb("#666666"), thickness: 1pt))
  // 吊杆与弹簧
  draw.line(P(90, 118), P(90, 146), stroke: st)
  spring-v(90, 146, 292, 6, r: 16)
  draw.line(P(90, 292), P(90, 332), stroke: st)
  // 质量球（浅灰填充）
  draw.circle(P(88, 390), radius: 48 * u, fill: rgb("#cfcfcf"), stroke: st)

  // ---------- 右上：fantasy 理想响应 ----------
  draw.line(P(280, 0), P(280, 275), stroke: stroke(paint: ink, thickness: 1.5pt))
  draw.line(P(280, 150), P(795, 150), stroke: stroke(paint: ink, thickness: 1.5pt))
  let pts = ()
  for i in range(0, 261) {
    let x = 280 + (790 - 280) * i / 260
    let t = (x - 280) / 510
    // 指数衰减正弦，起点在上方 ~20px，振幅约 120
    let y = 150 - 128 * calc.exp(-3.4 * t) * calc.cos(21 * t)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: stroke(paint: ink, thickness: 1.0pt))
  draw.content(P(620, 95), text(size: 13pt, fill: ink, font: ("Arial",))[想象], anchor: "center")

  // ---------- 右下：reality 实际响应（噪声 + 不规则） ----------
  draw.line(P(280, 268), P(280, 543), stroke: st)
  draw.line(P(280, 425), P(795, 425), stroke: st)
  let pts2 = ()
  for i in range(0, 301) {
    let x = 280 + (790 - 280) * i / 300
    let t = (x - 280) / 510
    // 基频略微变化 + 高频抖动与随机样噪声（确定性叠加，保证可复现）
    let env = calc.exp(-3.2 * t)
    let base = -125 * env * calc.cos(21.5 * t - 0.1 + 0.9 * t * t)
    let noise = (2.0 + 9 * env) * (calc.sin(210 * t) + 0.6 * calc.sin(340 * t + 1.3) + 0.35 * calc.sin(520 * t + 0.4))
    let y = 425 + base + noise * 0.9
    pts2.push(P(x, y))
  }
  draw.line(..pts2, stroke: stroke(paint: ink, thickness: 0.9pt))
  draw.content(P(655, 385), text(size: 13pt, fill: ink, font: ("Arial",))[现实], anchor: "center")
})
