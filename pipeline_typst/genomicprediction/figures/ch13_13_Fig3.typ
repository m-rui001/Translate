// 图 13.3：核（滤波器）维度 2×2、步幅 1 的 2D 卷积示例
#import "../fig_common.typ": *
#let W = 1381
#let H = 662
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let b = rgb("#bdd7ee")
  let o = rgb("#f8cbad")
  // 输入 4×4，符号 x_ij
  let vals = range(4).map(i => range(4).map(j => "x" + str(i + 1) + str(j + 1)))
  let cols = range(4).map(i => range(4).map(j => if i < 2 and j < 2 { o } else { b }))
  cgridmat(P, 40, 60, 118, 118, vals, cols, size: 17pt)
  // 滤波器 2×2
  let kvals = (("w1", "w2"), ("w3", "w4"))
  let kcols = ((b, b), (b, b))
  cgridmat(P, 570, 230, 118, 118, kvals, kcols, size: 17pt)
  // 输出 3×3，表达式
  let out = (
    ("w1x11+w2x12\n+w3x21+w4x22", "w1x12+w2x13\n+w3x22+w4x23", "w1x13+w2x14\n+w3x23+w4x24"),
    ("w1x21+w2x22\n+w3x31+w4x32", "w1x22+w2x23\n+w3x32+w4x33", "w1x23+w2x24\n+w3x33+w4x34"),
    ("w1x31+w2x32\n+w3x41+w4x42", "w1x32+w2x33\n+w3x42+w4x43", "w1x33+w2x34\n+w3x43+w4x44"),
  )
  let ocols = range(3).map(i => range(3).map(j => b))
  cgridmat(P, 920, 100, 140, 140, out, ocols, size: 8.5pt)
  block-arrow(P, 560, 400, 900, 40, fill: black)
  draw.content(P(730, 440), text(font: sans-font, size: 17pt, "二维卷积（步长 1）"), anchor: "center", padding: 0pt)
  draw.content(P(640, 640), text(font: sans-font, size: 16pt, "滤波器 2 × 2"), anchor: "center", padding: 0pt)
})
