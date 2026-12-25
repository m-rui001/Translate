// =====================================================================
// 图 2.20 —— 相对生物效应（RBE）随 LET 的变化：低 LET 平台、高 LET 峰、
// 约 100 keV/μm 处最大及更高 LET 的 “Overkill” 下降。
// 原图：fig_2.20.png（617×407 px）
// 纯 CeTZ：淡紫渐变背景（用色带近似）、RBE 曲线、标注与箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 407
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 12pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#3a1a5e")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 绘图区 ============
  let x0 = 42
  let x1 = 600
  let y0 = 335
  let y1 = 8
  // 背景渐变：顶部白、底部淡紫（多层水平细带）
  let n = 100
  for i in range(n) {
    let t = i / (n - 1)
    // t=0 顶白，t=1 底淡紫
    let r = int(255 - 22 * t)
    let g = int(255 - 50 * t)
    let b = int(255 - 20 * t)
    let yy = y1 + t * (y0 - y1)
    draw.rect(P(x0, yy), P(x1, yy + (y0 - y1) / n + 0.5), fill: rgb(r, g, b), stroke: none)
  }
  // 外框
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: (paint: rgb("#333333"), thickness: 1.4pt))

  // ============ RBE 曲线 ============
  // 低 LET 平缓；在 x≈420（100 keV/μm）处尖峰；之后下降
  let pts = ()
  let n2 = 160
  for i in range(n2 + 1) {
    let t = i / n2
    let x = x0 + 6 + t * (x1 - x0 - 70)
    // 峰位 t≈0.68
    let peak = 0.68
    let val
    if t < peak {
      val = 0.08 + 0.05 * t + 0.87 * calc.pow(t / peak, 9)
    } else {
      val = 1.0 - 0.52 * calc.pow((t - peak) / (1 - peak), 1.25)
    }
    let y = y0 - 10 - val * (y0 - y1 - 30)
    pts.push(P(x, y))
  }
  for i in range(pts.len() - 1) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: purple, thickness: 1.8pt))
  }

  // 100 keV/μm 竖线
  let xp = x0 + 6 + 0.68 * (x1 - x0 - 70)
  draw.line(P(xp, y1 + 2), P(xp, y0), stroke: (paint: purple, thickness: 1.0pt))
  // 底部黑色三角标记
  let bx = xp
  let by = y0 + 12
  draw.line(P(bx, by), P(bx - 8, by + 12), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(bx, by), P(bx + 8, by + 12), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(bx - 8, by + 12), P(bx + 8, by + 12), stroke: (paint: black, thickness: 1.4pt))
  T(xp + 38, y0 + 32, [100 keV/μm], size: 13pt)

  // “Overkill” 标注及黑三角
  T(475, 202, [“过度杀伤”], size: 11pt)
  let ox = 490
  let oy = 225
  draw.line(P(ox, oy), P(ox - 8, oy + 12), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(ox, oy), P(ox + 8, oy + 12), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(ox - 8, oy + 12), P(ox + 8, oy + 12), stroke: (paint: black, thickness: 1.4pt))

  // 标签
  T(170, 62, [低 LET], size: 15pt, fill: rgb("#1f3a8a"), weight: "bold")
  T(410, 62, [高 LET], size: 15pt, fill: rgb("#1f3a8a"), weight: "bold")
  draw.content(P(16, 180), text(size: 14pt, rotate(-90deg, reflow: true)[RBE]), anchor: "center")
  T(300, 388, [LET], size: 14pt)
})
