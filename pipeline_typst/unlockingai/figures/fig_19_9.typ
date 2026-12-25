// =====================================================================
// 图 19.9  多目标优化结果：(上) 超体积随样本数变化（ParEGO / NSGA-II /
//          Random，含置信带）；(下) 三类配置在 ROM、RAM、FLOPs 与 Accuracy
//          平面上的散点
// 原图：fig_19_9.png（1059×761 px）。曲线与散点为按原图分布近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1059
#let H = 761
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#2b6aa3")
#let orange = rgb("#f08a24")
#let green = rgb("#2f7a3a")
#let rnd(i, j) = calc.rem(calc.abs(i * 73 + j * 137 + i * j * 29), 101) / 101.0

#canvas({
  draw.rect(P(0, 0), P(1059, 761), fill: white, stroke: none)
  // ---------- 上：Hypervolume ----------
  let x0 = 300; let pw = 520; let y0 = 24; let y1 = 330
  let X(s) = x0 + s / 150 * pw
  let Y(v) = y1 - (v + 0.02) / 0.57 * (y1 - y0)
  for v in (0, 0.1, 0.2, 0.3, 0.4, 0.5) {
    draw.line(P(x0, Y(v)), P(x0 + pw, Y(v)), stroke: 0.5pt + luma(200))
    draw.content(P(x0 - 10, Y(v)), text(size: 11pt)[#if v == 0 { "0.0" } else { str(v) }], anchor: "east")
  }
  for s in (0, 25, 50, 75, 100, 125, 150) {
    draw.line(P(X(s), y0), P(X(s), y1), stroke: 0.5pt + luma(200))
    draw.content(P(X(s), y1 + 16), text(size: 11pt)[#s], anchor: "center")
  }
  draw.rect(P(x0, y0), P(x0 + pw, y1), fill: none, stroke: 0.7pt + luma(90))
  draw.content(P(x0 + pw / 2, y1 + 38), text(size: 12pt)[样本数], anchor: "center")
  draw.content(P(x0 - 56, (y0 + y1) / 2), text(size: 12pt)[#rotate(-90deg)[Hypervolume \[arb. unit\]]], anchor: "center")
  // 曲线函数
  let fn(which, s) = {
    let t = s / 150
    if which == 0 { calc.min(0.465, 0.44 * (1 - calc.exp(-t * 4.2)) + 0.02 * t) }
    else if which == 1 { calc.min(0.41, 0.38 * (1 - calc.exp(-t * 5.5)) + 0.01 * t) }
    else { calc.min(0.39, 0.36 * (1 - calc.exp(-t * 3.3 * t * 4 + 0.0001)) + 0.03 * t) }
  }
  // 阴影带 + 曲线
  for (w, col) in ((0, blue), (1, orange), (2, green)) {
    let hi = (); let lo = ()
    for i in range(0, 61) {
      let s = i * 2.5
      let v = fn(w, s)
      let spread = (if w == 0 { 0.012 } else if w == 1 { 0.018 } else { 0.035 }) + 0.05 * (if w == 2 { calc.exp(-s / 25) } else { 0.25 * calc.exp(-s / 12) })
      hi.push(P(X(s), Y(calc.min(0.52, v + spread))))
      lo.push(P(X(s), Y(calc.max(-0.01, v - spread))))
    }
    let band = hi + lo.rev()
    draw.line(..band.map(p => if p.len() == 2 { p } else { p }), close: true, fill: col.transparentize(78%), stroke: none)
    let pts = ()
    for i in range(0, 61) { pts.push(P(X(i * 2.5), Y(fn(w, i * 2.5)))) }
    draw.line(..pts, stroke: 1.4pt + col)
  }
  // 上图图例
  draw.rect(P(X(104), Y(0.17)), P(X(147), Y(-0.005)), fill: rgb("#ffffffcc"), stroke: 0.5pt + luma(160))
  for (i, t) in ((0, [ParEGO]), (1, [NSGA-II]), (2, [随机])) {
    let ly = Y(0.135 - i * 0.045)
    draw.line(P(X(106), ly), P(X(122), ly), stroke: 1.4pt + (if i == 0 { blue } else if i == 1 { orange } else { green }))
    draw.content(P(X(124), ly), text(size: 10pt, t), anchor: "west")
  }
  // ---------- 下：三个散点面板 ----------
  let sc-panel(x0, y0, pw, ph, xr, xlab, nblue, norange, ngreen) = {
    let y1 = y0 + ph
    draw.rect(P(x0, y0), P(x0 + pw, y1), fill: white, stroke: 0.7pt + luma(80))
    for a in (20, 40, 60, 80) {
      draw.line(P(x0, y1 - (a - 10) / 80 * ph), P(x0 + pw, y1 - (a - 10) / 80 * ph), stroke: 0.4pt + luma(215))
      draw.content(P(x0 - 8, y1 - (a - 10) / 80 * ph), text(size: 10pt)[#a], anchor: "east")
    }
    for k in range(1, 4) {
      let xx = x0 + pw * k / 4
      draw.line(P(xx, y0), P(xx, y1), stroke: 0.4pt + luma(215))
    }
    draw.content(P(x0 + pw / 2, y1 + 22), text(size: 12pt, xlab), anchor: "center")
    // 散点：蓝(高准确率)、橙(部分低准确率)、绿(分散)
    for i in range(nblue) {
      let fx = rnd(i, 3); let fa = 0.78 + rnd(i, 4) * 0.2
      draw.circle(P(x0 + 10 + fx * (pw - 20), y1 - (fa) * ph), radius: 3.2 * u, fill: blue, stroke: none)
    }
    for i in range(norange) {
      let fx = rnd(i, 7); let fa = if i < 3 { 0.05 + rnd(i, 8) * 0.2 } else { 0.6 + rnd(i, 8) * 0.3 }
      draw.line(P(x0 + 10 + fx * (pw - 20), y1 - fa * ph - 5), P(x0 + 10 + fx * (pw - 20) + 5, y1 - fa * ph + 4), P(x0 + 10 + fx * (pw - 20) - 5, y1 - fa * ph + 4), close: true, fill: orange, stroke: none)
    }
    for i in range(ngreen) {
      let fx = rnd(i, 11); let fa = 0.08 + rnd(i, 12) * 0.9
      draw.rect(P(x0 + 10 + fx * (pw - 20) - 3, y1 - fa * ph - 3), P(x0 + 10 + fx * (pw - 20) + 3, y1 - fa * ph + 3), fill: green, stroke: none)
    }
  }
  // 三个面板（底部）
  sc-panel(100, 470, 250, 200, (100, 500), [ROM \[KB\]], 22, 14, 38)
  sc-panel(380, 470, 250, 200, (87, 104), [RAM \[KB\]], 20, 13, 36)
  sc-panel(660, 470, 250, 200, (0, 4.4), [FLOPs], 22, 11, 37)
  draw.content(P(40, 568), text(size: 12pt)[#rotate(-90deg)[准确率 %]], anchor: "center")
  draw.content(P(812, 690), text(size: 10pt)[1e8], anchor: "center")
  // 底部图例
  draw.rect(P(755, 588), P(930, 660), fill: rgb("#ffffffcc"), stroke: 0.5pt + luma(150))
  draw.circle(P(768, 602), radius: 4 * u, fill: blue, stroke: none)
  draw.content(P(780, 602), text(size: 10pt)[MOBOpt $n = 28$], anchor: "west")
  draw.line(P(764, 622), P(770, 628), P(758, 628), close: true, fill: orange, stroke: none)
  draw.content(P(780, 622), text(size: 10pt)[NSGA-II $n = 13$], anchor: "west")
  draw.rect(P(760, 640), P(768, 648), fill: green, stroke: none)
  draw.content(P(780, 644), text(size: 10pt)[Random $n = 38$], anchor: "west")
})
