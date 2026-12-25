// =====================================================================
// 图 12.8 —— 四种类别下 β 的点估计与误差区间（森林图）
// 原图：figures/12.8.png（747×715）
// 青色竖线与横线为误差区间；红色短竖线为参考点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 747
#let H = 715
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#10d8e0")
  let redc = rgb("#e01818")
  let x0 = 190
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(v) = x0 + (v + 0.75) / 1.55 * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)
  // 坐标轴
  draw.line(P(x0, yb), P(x1, yb), stroke: st(c: ink, w: 3.0))
  draw.line(P(x0, yb), P(x0, yt), stroke: st(c: ink, w: 3.0))
  for v in (-0.5, 0.0, 0.5) {
    draw.line(P(X(v), yb), P(X(v), yb + 12), stroke: st(c: ink, w: 2.6))
    txt(X(v), yb + 32, if v == 0.0 { "0.0" } else if v > 0 { "0.5" } else { "-0.5" }, px: 30)
  }
  txt((x0 + x1) / 2, yb + 66, $beta$, px: 34)
  // 四类：公共、默认、受保护、私有（自上而下）
  let rows = (("公共", 0.30, -0.24, -0.10, 0.04), ("默认", 0.00, -0.32, 0.03, 0.35), ("受保护", -0.30, -0.62, -0.34, -0.07), ("私有", -0.68, -1.0, -0.70, -0.36))
  for (name, ref, lo, mid, hi) in rows {
    let y = Y(ref)
    txt(x0 - 30, y, name, px: 32, anchor: "east")
    // 青色水平误差线及端点
    draw.line(P(X(lo), y), P(X(hi), y), stroke: st(c: cyan, w: 3.4))
    draw.line(P(X(lo), y - 12), P(X(lo), y + 12), stroke: st(c: cyan, w: 3.4))
    draw.line(P(X(hi), y - 12), P(X(hi), y + 12), stroke: st(c: cyan, w: 3.4))
    // 红色参考短线
    draw.line(P(X(ref), y - 18), P(X(ref), y + 18), stroke: st(c: redc, w: 3.4))
  }
  txt(x0 - 90, (yt + yb) / 2, [类别], px: 32)
})
