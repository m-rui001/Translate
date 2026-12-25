// =====================================================================
// 图 8.36 —— TripleHelmholtz.sp 后处理曲线：气体面积台阶、Re[p]、Im[U]、Edot
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_36.png（1120×589 px）
// 数据折线按原图逐点量取后以折线连接。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 589
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let ink = luma(15)
#let green = rgb("#3aa53a")
#let dblue = rgb("#4a5f9a")
#let purple = rgb("#6a2a8a")

// 折线数据绘制
#let polyline(pts, stroke, X, Y) = {
  for i in range(0, pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.line(P(X(a.at(0)), Y(a.at(1))), P(X(b.at(0)), Y(b.at(1))), stroke: stroke)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 标题
  draw.content(P(470, 22), text(size: 15pt)[TripleHelmholtz.sp], anchor: "center")

  let x0 = 54
  let x1 = 880
  let yt = 48
  let yb = 530
  let X(v) = x0 + v / 0.30 * (x1 - x0)
  let Y(v) = yb - (v + 30) / 60 * (yb - yt)

  // 坐标框
  draw.rect(P(x0, yt), P(x1, yb), stroke: 0.9pt + ink, fill: white)
  draw.line(P(x0, Y(0)), P(x1, Y(0)), stroke: 0.6pt + ink)
  // x 刻度
  for (v, lab) in ((0.0, "0.0"), (0.05, "5E-02"), (0.1, "0.1"), (0.15, "0.15"), (0.2, "0.2"), (0.25, "0.25"), (0.3, "0.3")) {
    draw.line(P(X(v), yb), P(X(v), yb + 6), stroke: 0.6pt + ink)
    draw.content(P(X(v), yb + 22), text(size: 10pt)[#lab], anchor: "center")
  }
  draw.content(P(468, 576), text(size: 11pt)[x(-m)], anchor: "center")
  // y 刻度
  for ii in range(0, 13) {
    let i = -30 + ii * 5
    draw.line(P(x0, Y(i)), P(x0 + 5, Y(i)), stroke: 0.5pt + ink)
    draw.content(P(x0 - 6, Y(i)), text(size: 9pt)[#i], anchor: "east")
  }

  // ---- 曲线 1：绿色台阶（GasA，0 或 5） ----
  let gas = (
    (0.0, 5), (0.04, 5), (0.042, 0), (0.05, 0), (0.052, 5), (0.095, 5), (0.097, 0),
    (0.115, 0), (0.117, 5), (0.155, 5), (0.157, 0), (0.167, 0), (0.169, 5), (0.172, 5),
    (0.174, 0), (0.18, 0), (0.182, 5), (0.195, 5), (0.197, 0), (0.22, 0),
  )
  polyline(gas, (paint: green, thickness: 1.8pt, dash: (7pt, 3pt, 1.5pt, 3pt)), X, Y)

  // ---- 曲线 2：黑色实线 Re[p] ----
  let rep = (
    (0.0, 28.2), (0.01, 27.5), (0.02, 27), (0.045, 24), (0.058, 10), (0.068, -17.8),
    (0.082, -21.5), (0.10, -22.8), (0.13, -22.2), (0.152, -21), (0.16, -19.6),
    (0.164, -16.5), (0.168, -8), (0.171, 0), (0.174, 8), (0.176, 15.0),
    (0.182, 16.2), (0.196, 17.5), (0.212, 18), (0.22, 18),
  )
  polyline(rep, 1.5pt + ink, X, Y)

  // ---- 曲线 3：灰蓝色虚线 Im[U] ----
  let imu = (
    (0.0, 0), (0.01, -5), (0.028, -11), (0.042, -13), (0.05, -17), (0.06, -16.8),
    (0.075, -13), (0.085, -9), (0.098, -2.8), (0.112, -2.6), (0.12, 0), (0.135, 4),
    (0.15, 8.5), (0.165, 11.5), (0.172, 11.5), (0.185, 8.5), (0.20, 3), (0.22, 0),
  )
  polyline(imu, (paint: dblue, thickness: 1.3pt, dash: (5pt, 3pt)), X, Y)

  // ---- 曲线 4：紫色点线 Edot ----
  let edot = (
    (0.0, 28.2), (0.02, 27.8), (0.04, 27), (0.055, 24), (0.062, 20), (0.08, 19),
    (0.098, 18.5), (0.115, 14.5), (0.13, 15.2), (0.148, 14.5), (0.158, 14),
    (0.163, 11), (0.168, 5.5), (0.176, 2), (0.19, 1.4), (0.205, 0.4), (0.22, 0),
  )
  polyline(edot, (paint: purple, thickness: 1.3pt, dash: (1.5pt, 2.5pt)), X, Y)

  // 图例
  let lx = 902
  let ly = 44
  let lh = 27
  draw.line(P(lx, ly), P(lx + 40, ly), stroke: (paint: green, thickness: 1.8pt, dash: (7pt, 3pt, 1.5pt, 3pt)))
  draw.content(P(lx + 46, ly), text(size: 8pt, fill: green)[GasA（100 μm²）], anchor: "west")
  draw.line(P(lx, ly + lh), P(lx + 40, ly + lh), stroke: 1.5pt + ink)
  draw.content(P(lx + 46, ly + lh), text(size: 8pt)[Re[p]（−Pa）], anchor: "west")
  draw.line(P(lx, ly + 2 * lh), P(lx + 40, ly + 2 * lh), stroke: (paint: dblue, thickness: 1.3pt, dash: (5pt, 3pt)))
  draw.content(P(lx + 46, ly + 2 * lh), text(size: 8pt, fill: dblue)[Im[U]（μm³/s）], anchor: "west")
  draw.line(P(lx, ly + 3 * lh), P(lx + 40, ly + 3 * lh), stroke: (paint: purple, thickness: 1.3pt, dash: (1.5pt, 2.5pt)))
  draw.content(P(lx + 46, ly + 3 * lh), text(size: 8pt, fill: purple)[Edot（100 μW）], anchor: "west")
})
