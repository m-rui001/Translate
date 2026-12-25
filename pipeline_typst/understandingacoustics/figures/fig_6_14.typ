// =====================================================================
// 图 6.14 —— 电容传声器（驻极体/电容话筒）结构爆炸剖面图
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_14.png（473×532 px）
// 上方：带径向声孔的保护罩；下方：传声器内部剖面（振膜、背极板、背腔、毛细管等）
// 说明：复杂剖面以矢量线框示意重绘，保留全部英文标注与引线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 473
#let Hp = 532
#let Wc = 10
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.8pt, lang: "en")

#let ink = luma(20)
// 椭圆弧/整椭圆采样绘制（像素坐标，角度用弧度，屏幕 y 向下）
#let ell(cx, cy, rx, ry, a0, a1, stroke, n: 72) = {
  for i in range(0, n) {
    let t1 = a0 + (a1 - a0) * i / n
    let t2 = a0 + (a1 - a0) * (i + 1) / n
    draw.line(
      P(cx + rx * calc.cos(t1), cy - ry * calc.sin(t1)),
      P(cx + rx * calc.cos(t2), cy - ry * calc.sin(t2)),
      stroke: stroke,
    )
  }
}


#let thin = 0.55pt + ink
#let mid = 0.85pt + ink

// 引线 + 文字
#let callout(tx, ty, lx, ly, s, anchor: "start") = {
  draw.line(P(tx, ty), P(lx, ly), stroke: 0.6pt + ink)
  draw.content(P(lx, ly), text(size: 7.6pt)[#s], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ============== 上方：带径向槽的圆柱保护罩 ==============
  let cx = 236
  let ty = 14
  let ry = 28
  // 顶部椭圆与侧壁
  // 顶部整椭圆
  ell(cx, 48, 168, 30, 0, 2 * calc.pi, mid)
  draw.line(P(cx - 168, 48), P(cx - 168, 150), stroke: mid)
  draw.line(P(cx + 168, 48), P(cx + 168, 150), stroke: mid)
  // 底部椭圆弧
  ell(cx, 150, 168, 30, 0, 2 * calc.pi, mid)
  // 顶部径向槽（从内圆 r=38 到外圆 r=155，按椭圆投影）
  let nslot = 24
  for i in range(0, nslot) {
    let a = 360deg * i / nslot
    let x_in = cx + 38 * calc.cos(a)
    let y_in = 48 + 38 * 0.18 * calc.sin(a)
    let x_out = cx + 152 * calc.cos(a)
    let yout = 48 + 152 * 0.18 * calc.sin(a)
    draw.line(P(x_in, y_in), P(x_out, yout), stroke: 1.3pt + ink)
  }
  // 中心圆孔
  ell(cx, 48, 36, 7, 0, 2 * calc.pi, 1.2pt + ink)
  // 圆柱侧壁上的竖向阴影线
  for i in range(0, 14) {
    let x = cx - 140 + i * 20
    draw.line(P(x, 154), P(x, 262), stroke: (paint: luma(165), thickness: 0.45pt))
  }
  // 下方圆柱底边弧（连接到剖面体顶部）
  ell(cx, 268, 168, 22, calc.pi, 2 * calc.pi, 0.45pt + luma(150))

  // ============== 下方：传声器内部剖面 ==============
  // 外壳（左右两壁 + 底）
  draw.line(P(52, 300), P(52, 500), P(410, 500), P(410, 300), stroke: 1.1pt + ink)
  // 顶面椭圆边（振膜环）
  ell(cx, 300, 179, 24, 0, 2 * calc.pi, 1.0pt + ink)
  ell(cx, 300, 179, 24, 0, 2 * calc.pi, 0.6pt + ink)
  // 外壳壁厚（左右剖面内的斜线）
  for (xw, xo) in ((52, 72), (410, 390)) {
    let k = 0
    while k < 12 {
      let y = 310 + k * 16
      draw.line(P(xw, y), P(xo, y + 10), stroke: 0.4pt + luma(120))
      k += 1
    }
  }

  // 振膜圆片（顶部内侧，带小孔）
  ell(cx, 316, 130, 19, 0, 2 * calc.pi, 1.0pt + ink)
  ell(cx, 316, 118, 17, 0, 2 * calc.pi, 0.7pt + ink)
  // 振膜上的小孔
  for a in (30deg, 90deg, 150deg, 210deg, 270deg, 330deg) {
    draw.circle(P(cx + 80 * calc.cos(a), 316 + 14 * calc.sin(a)), radius: 3.5 * u, stroke: 0.6pt + ink, fill: white)
    draw.circle(P(cx + 45 * calc.cos(a), 316 + 8 * calc.sin(a)), radius: 3.0 * u, stroke: 0.6pt + ink, fill: white)
  }
  // 中间极柱（锥形）
  draw.line(P(208, 340), P(192, 416), P(280, 416), P(264, 340), stroke: mid, close: true, fill: white)
  ell(cx, 340, 28, 8, 0, calc.pi, 0.8pt + ink)
  // 极柱下方绝缘环（大椭圆环）
  ell(cx, 432, 152, 28, 0, 2 * calc.pi, 0.9pt + ink)
  ell(cx, 432, 100, 20, 0, 2 * calc.pi, 0.8pt + ink)
  // 毛细管（底部细弯管）
  draw.bezier(P(240, 452), P(270, 470), P(310, 468), P(330, 492), stroke: 0.8pt + ink)
  draw.bezier(P(244, 448), P(274, 466), P(314, 464), P(334, 488), stroke: 0.8pt + ink)
  // 电气端子（底部水平多层片）
  for i in range(0, 5) {
    let y = 470 + i * 6
    draw.line(P(120, y), P(255, y - 4), stroke: 0.9pt + ink)
  }
  draw.line(P(120, 470), P(120, 494), stroke: 0.9pt + ink)
  // 底部内侧弧
  ell(cx, 494, 158, 26, calc.pi, 2 * calc.pi, 0.8pt + ink)

  // ============== 标注（英文 + 引线） ==============
  callout(200, 318, 20, 208, "孔", anchor: "start")
  callout(110, 405, 4, 292, "槽", anchor: "start")
  callout(84, 452, 2, 416, "绝缘体", anchor: "start")
  callout(290, 300, 300, 190, "振膜", anchor: "start")
  callout(285, 330, 300, 214, "间隙", anchor: "start")
  callout(300, 352, 300, 238, "背极板", anchor: "start")
  callout(330, 396, 300, 318, "后腔", anchor: "start")
  callout(322, 470, 300, 402, "毛细管", anchor: "start")
  callout(330, 472, 300, 420, "通气孔", anchor: "start")
  callout(250, 492, 300, 472, "电气", anchor: "start")
  callout(250, 500, 300, 490, "端子", anchor: "start")
})
