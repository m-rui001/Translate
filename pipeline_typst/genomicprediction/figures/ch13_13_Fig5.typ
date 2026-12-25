// 图 13.5：步幅为 2 的卷积操作示例
#import "../fig_common.typ": *
#let W = 1384
#let H = 342
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#bdd7ee")
  let orange = rgb("#f8cbad")
  let inp = ((5, 4, 3, 0, 0), (0, 3, 4, 3, 0), (0, 0, 4, 4, 3), (0, 0, 5, 4, 0), (0, 5, 4, 0, 0))
  let ic = range(5).map(i => range(5).map(j => if i < 3 and j < 3 { orange } else { blue }))
  cgridmat(P, 14, 14, 92, 60, inp, ic, size: 18pt)
  let ker = ((1, 0, 2), (0, 1, 0), (2, 0, 2))
  let kc = range(3).map(i => range(3).map(j => blue))
  cgridmat(P, 560, 72, 92, 60, ker, kc, size: 18pt)
  draw.content(P(695, 304), text(font: sans-font, size: 17pt, "滤波器 3 × 3"), anchor: "center", padding: 0pt)
  let out = ((22, 20), (16, 22))
  let oc = range(2).map(i => range(2).map(j => blue))
  cgridmat(P, 1060, 88, 92, 60, out, oc, size: 18pt)
  block-arrow(P, 430, 192, 545, 60, fill: black)
  draw.content(P(487, 242), text(font: sans-font, size: 17pt, "卷积"), anchor: "center", padding: 0pt)
  block-arrow(P, 890, 192, 1045, 60, fill: black)
  draw.content(P(967, 242), text(font: sans-font, size: 17pt, "特征图"), anchor: "center", padding: 0pt)
})
