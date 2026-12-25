// =====================================================================
// 图 6.10 —— 非线性函数 f_al 的曲线族
// 原图：figures/fig6.10.png（1375×553）
// f_al(x, α, δ) = x/δ^(1-α)（|x|≤δ），sign(x)|x|^α（|x|>δ）。
// 左：δ=2，不同 α；右：α=0.75，不同 δ（灰绿竖点线标出 δ 位置）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1375
#let kit = kit(1375, 553, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 553 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#9a9a9a")
#let cred = rgb("#c0392b")
#let corange = rgb("#e07b39")
#let clblue = rgb("#7fb3d9")
#let cdblue = rgb("#1f5f9e")
#let cblack = rgb("#111111")
#let gpal = (rgb("#b7e2bf"), rgb("#74c686"), rgb("#3ba05a"), rgb("#145c1e"))

// f_al 计算（用于正 x）
#let fal(x, alpha, delta) = {
  if x <= delta { x / calc.pow(delta, 1 - alpha) } else { calc.pow(x, alpha) }
}

// 通用面板框架
#let frame(x0, xp, y0, yp, xmax, title, xlab-x) = {
  ln((x0, 50), (x0, y0), stroke: st(caxis, 0.9pt))
  ln((x0, y0), (x0 + xmax * xp, y0), stroke: st(caxis, 0.9pt))
  for t in range(0, 5) {
    ln((x0 + t * xp, y0), (x0 + t * xp, y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 + t * xp, y0 + 28), text(size: 10pt, fill: ink, str(t)))
  }
  for k in range(0, 4) {
    let yy = y0 - k * yp
    ln((x0, yy), (x0 - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, str(k)))
  }
  txt(x0 + 2.4 * xp, 28, title, size: 10.5pt)
  txt(xlab-x, 522, [$x_("in")(t)$], size: 11pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 553), fill: white, stroke: none)

  // ================= 左面板：δ = 2，不同 α =================
  let x0 = 43
  let xp = 85.0
  let y0 = 457
  let yp = 127.0
  frame(x0, xp, y0, yp, 4.8, [$x_("out")(t) = f_("al")(x_("in")(t), α, δ = "const")$], x0 + 2.4 * xp)
  // δ=2 竖虚线
  pl(((x0 + 2 * xp, y0), (x0 + 2 * xp, y0 - 3.3 * yp)), stroke: st(rgb("#bdbdbd"), 1.0pt, dash: (1.2pt, 1.8pt)))
  let alphas = (1.5, 1.25, 1.0, 0.75, 0.5)
  let cols = (cred, corange, cblack, clblue, cdblue)
  for (k, al) in alphas.enumerate() {
    let pts = ()
    for m in range(0, 61) {
      let xv = m * 4.8 / 60
      let yv = fal(xv, al, 2)
      if yv <= 3.35 { pts.push((x0 + xv * xp, y0 - yv * yp)) }
    }
    pl(pts, stroke: st(cols.at(k), 2.0pt))
  }
  // 图例（右侧中部）
  for (k, al) in alphas.enumerate() {
    let yy = 270 + k * 30
    ln((386, yy), (438, yy), stroke: st(cols.at(k), 2.0pt))
    let lab = if al == 1.0 { [α = 1.0, δ = 2] } else { [α = #al, δ = 2] }
    draw.content(P(448, yy), anchor: "west", text(size: 9.5pt, fill: ink, lab))
  }
  // 注释 α ↑ 与灰色弯箭头
  draw.content(P(228, 450), text(size: 10pt, fill: cgray)[$α ↑$])
  draw.catmull(P(228, 425), P(225, 405), P(205, 385), P(188, 372), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.42, fill: cgray))

  // ================= 右面板：α = 0.75，不同 δ =================
  let x0r = 710
  let xpr = 100.0
  let xr(t) = x0r + xpr * t
  let yvr(v) = y0 - yp * v
  frame(x0r, xpr, y0, yp, 4.8, [$x_("out")(t) = f_("al")(x_("in")(t), α = "const", δ)$], x0r + 2.4 * xpr)
  for k in range(1, 5) {
    pl(((xr(k), y0), (xr(k), yvr(calc.pow(k, 0.75)))), stroke: st(rgb("#a8d5a8"), 1.0pt, dash: (1.2pt, 1.8pt)))
  }
  for (k, de) in (1, 2, 3, 4).enumerate() {
    let pts = ()
    for m in range(0, 61) {
      let xv = m * 4.8 / 60
      pts.push((xr(xv), yvr(fal(xv, 0.75, de))))
    }
    pl(pts, stroke: st(gpal.at(k), 2.0pt))
  }
  // 图例（左上）
  for (k, de) in (1, 2, 3, 4).enumerate() {
    let yy = 100 + k * 33
    ln((735, yy), (790, yy), stroke: st(gpal.at(k), 2.0pt))
    draw.content(P(800, yy), anchor: "west", text(size: 9.5pt, fill: ink)[α = 0.75, δ = #de])
  }
})
