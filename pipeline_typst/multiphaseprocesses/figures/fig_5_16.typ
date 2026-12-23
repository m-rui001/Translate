// =====================================================================
// 图 5.16 —— 卧式分离器内水相体积分数 alpha.aqueous 的 CFD 云图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_16.png（955×481 px）
//
// 内容：水平圆筒（左端封头 + 筒体 + 右端出口），左侧小管、右上蓝色管、
//       右下红色管、底部竖直出料管；筒内颜色自上（蓝，油相）经青/绿/黄过渡
//       至下（红，水相）。下方标注计算时刻 Time 与色标 alpha.aqueous。
// 云图用大量水平色带矢量化模拟。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 955
#let H = 481
#let u = 17 / W
#set page(width: 17cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 彩虹色标：t ∈ [0,1]，t=0 蓝（alpha=0）→ t=1 红（alpha=1）
#let jet(t) = {
  let stops = (
    (0.00, (31, 78, 170)),
    (0.20, (35, 110, 200)),
    (0.35, (45, 170, 215)),
    (0.48, (60, 200, 170)),
    (0.58, (125, 200, 70)),
    (0.68, (210, 220, 45)),
    (0.78, (245, 190, 25)),
    (0.88, (200, 90, 35)),
    (1.00, (176, 38, 30)),
  )
  let tt = calc.max(0, calc.min(1, t))
  let k = 0
  while k < stops.len() - 2 and tt > stops.at(k + 1).at(0) {
    k += 1
  }
  let a = stops.at(k)
  let b = stops.at(k + 1)
  let f = (tt - a.at(0)) / (b.at(0) - a.at(0))
  let ca = a.at(1)
  let cb = b.at(1)
  rgb(
    int(calc.round(ca.at(0) + (cb.at(0) - ca.at(0)) * f)),
    int(calc.round(ca.at(1) + (cb.at(1) - ca.at(1)) * f)),
    int(calc.round(ca.at(2) + (cb.at(2) - ca.at(2)) * f)),
  )
}

// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 筒体几何常量（与原图轮廓一致：上下边界向右倾斜） ----------
  let xL = 148    // 筒体左端（接左封头）
  let xR = 704    // 筒体右端
  let yT0 = 22    // 左端顶
  let yT1 = 38    // 右端顶
  let yB0 = 190   // 左端底
  let yB1 = 243   // 右端底

  // 沿高度方向取色比例 t：上部蓝，过渡带 0.45~0.64，下部红
  let band-t(f) = if f < 0.50 { 0.02 + f * 0.05 } else if f < 0.62 { 0.045 + (f - 0.50) * 4.2 } else if f < 0.70 { 0.55 + (f - 0.62) * 5.6 } else { 1.0 }

  // ---------- 筒体（倾斜四边形色带） ----------
  let n = 70
  for i in range(n) {
    let f0 = i / n
    let f1 = (i + 1.25) / n
    let t = band-t((f0 + f1) / 2)
    draw.line(
      P(xL, yT0 + f0 * (yB0 - yT0)),
      P(xR, yT1 + f0 * (yB1 - yT1)),
      P(xR, yT1 + f1 * (yB1 - yT1)),
      P(xL, yT0 + f1 * (yB0 - yT0)),
      close: true, fill: jet(t), stroke: none,
    )
  }
  // ---------- 左端封头（浅灰半椭圆，空的玻璃端部） ----------
  let ecx = xL
  let ecy = (yT0 + yB0) / 2
  let ery = (yB0 - yT0) / 2
  let erx = 55
  let epts = ()
  for k in range(19) {
    let th = 90deg + k * 10deg
    epts.push(P(ecx + erx * calc.cos(th), ecy + ery * calc.sin(th)))
  }
  draw.line(..epts, close: true, fill: rgb("#D9D8D5"), stroke: stroke(paint: rgb("#B8B8B4"), thickness: 0.8pt))
  // ---------- 右端封头（半椭圆，按高度同样着色） ----------
  let n3 = 60
  let rcx = xR
  let rcy = (yT1 + yB1) / 2
  let rry = (yB1 - yT1) / 2
  let rrx = 27
  for i in range(n3) {
    let f0 = i / n3
    let f1 = (i + 1.25) / n3
    let y0 = rcy - rry + (2 * rry) * f0
    let y1 = rcy - rry + (2 * rry) * f1
    let t = band-t((f0 + f1) / 2)
    let xw0 = rrx * calc.sqrt(calc.max(0, 1 - calc.pow((y0 - rcy) / rry, 2)))
    let xw1 = rrx * calc.sqrt(calc.max(0, 1 - calc.pow((y1 - rcy) / rry, 2)))
    draw.rect(P(rcx - xw0, y0), P(rcx + xw0, y1 + 0.8), fill: jet(t), stroke: none)
  }
  // ---------- 筒体上下边界细线 ----------
  draw.line(P(xL, yT0), P(xR, yT1), stroke: stroke(paint: rgb("#444444"), thickness: 0.9pt))
  draw.line(P(xL, yB0), P(xR, yB1), stroke: stroke(paint: rgb("#444444"), thickness: 0.9pt))

  // ---------- 左侧进料小管（蓝 + 底部绿/红细条，延伸至左封头内） ----------
  draw.rect(P(14, 92), P(150, 107), fill: rgb("#2E7BC4"), stroke: none)
  draw.rect(P(14, 107), P(150, 110), fill: rgb("#7DC242"), stroke: none)
  draw.rect(P(14, 110), P(150, 113), fill: rgb("#E0251E"), stroke: none)
  draw.line(P(14, 92), P(150, 92), stroke: stroke(paint: rgb("#3A4A6A"), thickness: 0.7pt))

  // ---------- 右上出口管（蓝色） ----------
  draw.line(
    P(725, 56), P(941, 65), P(941, 91), P(725, 82),
    close: true, fill: rgb("#2E7BC4"), stroke: stroke(paint: rgb("#3A4A6A"), thickness: 0.8pt),
  )

  // ---------- 右下出口管（红色） ----------
  draw.line(
    P(725, 204), P(925, 221), P(925, 245), P(725, 228),
    close: true, fill: rgb("#D93025"), stroke: stroke(paint: rgb("#8A2A22"), thickness: 0.8pt),
  )
  // ---------- 白色内部挡板 ----------
  draw.rect(P(197, 36), P(280, 160), fill: rgb("#F2F2F2"), stroke: none)
  draw.rect(P(197, 170), P(270, 186), fill: rgb("#F2F2F2"), stroke: none)
  // 挡板侧缘细阴影
  draw.line(P(197, 36), P(197, 160), stroke: stroke(paint: rgb("#C8C8C8"), thickness: 1.0pt))
  draw.line(P(280, 36), P(280, 160), stroke: stroke(paint: rgb("#D8D8D8"), thickness: 1.0pt))

  // ---------- 底部竖直出料管（灰帽 + 黄绿渐变） ----------
  // 管身：橄榄绿渐变（与云图中该管颜色一致，顶端在罐内 y≈153，底端 y≈467）
  let vn = 40
  for i in range(vn) {
    let f = i / (vn - 1)
    let ya = 153 + f * (467 - 153)
    let yb = ya + (467 - 153) / vn + 1
    let col = rgb(int(122 + f * 18), int(158 - f * 4), int(68 - f * 20))
    draw.rect(P(605, ya), P(627, yb), fill: col, stroke: none)
  }
  // 两侧白色高光细边
  draw.line(P(605, 153), P(605, 467), stroke: stroke(paint: rgb("#E8E6DC"), thickness: 1.6pt))
  draw.line(P(627, 153), P(627, 467), stroke: stroke(paint: rgb("#E8E6DC"), thickness: 1.6pt))

  // ---------- 文字注释 ----------
  draw.content(P(356, 336), text(size: 14.5pt)[Time: 113.400000], anchor: "center")
  draw.content(P(358, 369), text(size: 13pt)[alpha.aqueous], anchor: "center")

  // ---------- 色标（colorbar） ----------
  let cbx0 = 204
  let cbx1 = 552
  let cby0 = 425
  let cby1 = 441
  let cn = 90
  for i in range(cn) {
    let f0 = i / cn
    let f1 = (i + 1) / cn
    draw.rect(
      P(cbx0 + f0 * (cbx1 - cbx0), cby0),
      P(cbx0 + f1 * (cbx1 - cbx0) + 0.5, cby1),
      fill: jet(f0), stroke: none,
    )
  }
  // 色标刻度（每 0.05 小刻度，0.25 大刻度）
  for k in range(0, 41) {
    let f = k / 40
    let x = cbx0 + f * (cbx1 - cbx0)
    let len = if calc.rem(k, 5) == 0 { 10 } else { 5 }
    draw.line(P(x, cby0), P(x, cby0 - len), stroke: stroke(paint: rgb("#333333"), thickness: 0.7pt))
  }
  // 刻度数字
  draw.content(P(206, 404), text(size: 11pt)[0.000e+00], anchor: "center")
  draw.content(P(286, 404), text(size: 11pt)[0.25], anchor: "center")
  draw.content(P(360, 404), text(size: 11pt)[0.5], anchor: "center")
  draw.content(P(437, 404), text(size: 11pt)[0.75], anchor: "center")
  draw.content(P(522, 404), text(size: 11pt)[1.000e+00], anchor: "center")
})
