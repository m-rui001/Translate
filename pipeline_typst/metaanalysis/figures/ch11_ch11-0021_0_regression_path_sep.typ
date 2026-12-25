// ============================================================
// 图 11.1 结构方程模型路径图符号示例（x → y 的简单回归）
// 原图：ch11_ch11-0021_0_regression_path_sep.png（1193×922）
// 方框为观测变量，三角形为常数 1，自环为残差方差。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1193
#let H = 922
#let k = kit(W, H, wcm: 11.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 自环方差弧（box-top 处向上凸起，两端箭头向下指入方框）
#let loop(cx, by) = {
  let pts = range(0, 25).map(i => {
    let t = i / 24
    let x = cx - 36 + 72 * t
    let y = by - 68 * calc.pow(calc.sin(t * calc.pi), 0.75)
    (x, y)
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.4pt))
  // 两端箭头翼
  ln((cx - 39, by - 14), (cx - 36, by), stroke: st(ink, 1.4pt))
  ln((cx - 26, by - 6), (cx - 36, by), stroke: st(ink, 1.4pt))
  ln((cx + 39, by - 14), (cx + 36, by), stroke: st(ink, 1.4pt))
  ln((cx + 26, by - 6), (cx + 36, by), stroke: st(ink, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 观测变量方框 ----
  draw.rect(P(48, 180), P(356, 388), fill: rgb("#d9d9d9"), stroke: st(ink, 1.6pt))
  txt(202, 282, [$x$], size: 32pt)
  draw.rect(P(840, 180), P(1148, 388), fill: rgb("#d9d9d9"), stroke: st(ink, 1.6pt))
  txt(994, 282, [$y$], size: 32pt)

  // ---- 路径 x → y ----
  arr((356, 280), (838, 280), t: 1.4pt, scale: 0.55)
  txt(552, 238, [$beta_1$], size: 28pt)

  // ---- 常数 1 三角形 ----
  draw.line(P(575, 635), P(430, 872), P(724, 872), close: true, fill: white, stroke: st(ink, 1.6pt))
  txt(576, 808, [1], size: 24pt)

  // ---- 从常数 1 到 x / y 的路径 ----
  arr((503, 758), (206, 392), t: 1.4pt, scale: 0.55)
  txt(250, 572, [$mu_x$], size: 26pt)
  arr((648, 758), (992, 392), t: 1.4pt, scale: 0.55)
  txt(902, 568, [$beta_0$], size: 26pt)

  // ---- 顶部残差方差自环 ----
  loop(200, 180)
  txt(205, 68, [$sigma_x^2$], size: 26pt)
  loop(994, 180)
  txt(1000, 68, [$sigma_(e y)^2$], size: 26pt)
})
