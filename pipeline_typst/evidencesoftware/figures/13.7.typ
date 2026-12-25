// =====================================================================
// 图 13.7 —— 平均 cint 值与参数置信区间的比较
// 原图：figures/13.7.png（749×760）
// 横轴：结合性、映射、置换；纵轴：平均 cint；青色误差线与红色数值标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 749
#let H = 760
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#a04040")
  let redc = rgb("#c04040")
  let x0 = 160
  let x1 = 720
  let yb = 650
  let yt = 30
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = yb - (v - 8) / 44 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0.5), [结合性]), (X(0.72), [映射]), (X(0.92), [置换])),
    yt: ((Y(10), "10"), (Y(20), "20"), (Y(30), "30"), (Y(40), "40"), (Y(50), "50")),
    w: 3.0, tick: 12, px: 29, xlabel: [], ylabel: [平均 cint])
  // 基准水平线 30.5
  draw.line(P(x0, Y(30.5)), P(x1, Y(30.5)), stroke: st(c: rgb("#b07060"), w: 3.0))
  // 结合性：竖直误差线 10~50，均值 30.5
  draw.line(P(X(0.32), Y(50)), P(X(0.32), Y(10)), stroke: st(c: rgb("#b09080"), w: 3.0))
  draw.line(P(X(0.27), Y(50)), P(X(0.37), Y(50)), stroke: st(c: rgb("#b09080"), w: 3.0))
  draw.line(P(X(0.27), Y(10)), P(X(0.37), Y(10)), stroke: st(c: rgb("#b09080"), w: 3.0))
  // 映射：误差线 25~36，均值 30.5
  draw.line(P(X(0.70), Y(36)), P(X(0.70), Y(25)), stroke: st(c: redc, w: 3.0))
  draw.line(P(X(0.66), Y(36)), P(X(0.74), Y(36)), stroke: st(c: redc, w: 3.0))
  draw.line(P(X(0.66), Y(25)), P(X(0.74), Y(25)), stroke: st(c: redc, w: 3.0))
  draw.line(P(X(0.65), Y(30.5)), P(X(0.75), Y(30.5)), stroke: st(c: redc, w: 3.0))
  // 置换：短横线与离散小段
  draw.line(P(X(0.93), Y(30.5)), P(X(0.98), Y(30.5)), stroke: st(c: rgb("#b09080"), w: 3.0))
  // 红色标注文字
  txt(110, 60, [1000], px: 28, c: redc)
  txt(110, 640, [32], px: 28, c: redc)
  txt(X(0.03), Y(30.5) - 40, [1], px: 26, c: redc)
  txt(X(0.68), Y(38) - 6, [8], px: 26, c: redc)
  txt(X(0.55), Y(38), [操作], px: 30, c: rgb("#b06020"))
  txt(X(0.55), Y(25), [pc], px: 30, c: rgb("#b06020"))
})
