// =====================================================================
// 图 9.9 —— 流变应力 lnσ0.2 随应变速率 ln ε̇ 的变化（两种晶粒尺寸）
// 原图：figures/fig_9_9.png（886×675）
// 圆点：d = 9 nm（Ni-W）；三角：d = 50 nm（NC-Ni）；各自带误差棒与虚线拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 886
#let H = 675
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：x 155–855（−12 … −2），y 540–27（6.8 … 7.8）
#let px(v) = 155 + (v + 12) / 10 * 700
#let py(v) = 540 - (v - 6.8) / 1.0 * 513

// ---- 原图逐点量取的数据：(x, y, ybar_top, ybar_bottom) ----
#let circles = (
  (-10.00, 7.555, 7.598, 7.521),
  (-8.46, 7.575, 7.623, 7.526),
  (-7.79, 7.618, 7.653, 7.565),
  (-6.21, 7.614, 7.632, 7.613),
  (-5.54, 7.653, 7.682, 7.623),
  (-3.25, 7.735, 7.753, 7.688),
)
#let triangles = (
  (-10.00, 7.083, 7.219, 6.980),
  (-8.43, 7.044, 7.100, 7.000),
  (-7.79, 7.078, 7.190, 7.005),
  (-6.14, 7.166, 7.224, 7.122),
  (-5.46, 7.248, none, none),
)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(155, 27, 855, 540, stroke: black + 1.6pt)
  // x：−12…−2，步长 2
  for i in range(0, 6) {
    let v = -12 + i * 2
    let s = if v < 0 { "−" + str(-v) } else { str(v) }
    draw.line(P(px(v), 540), P(px(v), 540 - 14), stroke: black + 1.4pt)
    txt(px(v), 575, s, size: 13pt)
  }
  // y：6.8…7.8，步长 0.2
  let ylab = ("6.8", "7", "7.2", "7.4", "7.6", "7.8")
  for i in range(0, 6) {
    let v = 6.8 + i * 0.2
    draw.line(P(155, py(v)), P(155 + 14, py(v)), stroke: black + 1.4pt)
    txt(141, py(v), ylab.at(i), size: 13pt, anchor: "east")
  }

  // ---------------- 轴标题（粗体） ----------------
  txt(55, 283, [ln$sigma_(0.2)$ / MPa], size: 14.5pt, weight: "bold", rot: -90deg)
  txt(505, 630, [ln $dot(epsilon)$ / s⁻¹], size: 14.5pt, weight: "bold")

  // ---------------- 虚线拟合 ----------------
  let dash = (paint: black, thickness: 1.6pt, dash: "dashed")
  draw.line(P(px(-9.82), py(7.548)), P(px(-3.25), py(7.730)), stroke: dash)
  draw.line(P(px(-10.0), py(7.015)), P(px(-5.46), py(7.232)), stroke: dash)

  // ---------------- 圆点系列（d = 9 nm） ----------------
  for p in circles {
    let (x, y, yt, yb) = p
    err(px(x), py(yt), py(yb), cap: 7, stroke: black + 1.7pt)
    circ(px(x), py(y), 9.5, stroke: black + 1.9pt)
  }
  // ---------------- 三角系列（d = 50 nm） ----------------
  for p in triangles {
    let (x, y, yt, yb) = p
    if yt != none {
      err(px(x), py(yt), py(yb), cap: 7, stroke: black + 1.7pt)
    }
    marker("triangle", px(x), py(y), r: 10.0, fill: white, stroke: black + 1.9pt)
  }

  // ---------------- 虚线框图例 ----------------
  draw.line(
    P(673, 325), P(855, 325), P(855, 525), P(673, 525),
    close: true, stroke: (paint: black, thickness: 1.6pt, dash: "dashed"),
  )
  circ(707, 354, 9.5, stroke: black + 1.9pt)
  txt(730, 352, [d=9nm], size: 14pt, weight: "bold", anchor: "west")
  txt(730, 395, [(Ni-W)], size: 14pt, weight: "bold", anchor: "west")
  marker("triangle", 707, 463, r: 10.0, fill: white, stroke: black + 1.9pt)
  txt(730, 461, [d=50nm], size: 14pt, weight: "bold", anchor: "west")
  txt(730, 500, [(NC-Ni)], size: 14pt, weight: "bold", anchor: "west")
})
