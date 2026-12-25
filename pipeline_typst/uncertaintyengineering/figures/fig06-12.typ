// =====================================================================
// 图 6.12 —— 偏心驱动与运动学关系：(a) 角速度响应曲线；
//             (b) 连杆机构；(c) 位移 x 与导数 ∂x/∂φ 随 φ 的变化
// 原图：figures/fig06-12.png（871×364）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 364
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let arr(a, b, t: 0.9pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.42),
)
#let pi = calc.pi

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 角速度响应曲线 ============
  ln((34, 272), (248, 272), t: 1pt)
  ln((34, 272), (34, 60), t: 1pt)
  arr((244, 272), (252, 272))
  arr((34, 64), (34, 56))
  txt(258, 276, [$t$], size: 13pt, style: "italic")
  txt(24, 52, [$dot(phi)$], size: 13pt, style: "italic")
  // 载荷曲线族（3 条，趋近同一平台）
  for (tau, col) in ((0.32, rgb("#999999")), (0.42, rgb("#777777")), (0.52, rgb("#444444"))) {
    let pts = ()
    for i in range(0, 80) {
      let tt = i / 79 * 0.86
      let v = 0.145 * (1 - calc.exp(-tt / tau))
      pts.push(P(34 + tt / 0.9 * 190, 272 - v / 0.16 * 170))
    }
    draw.line(..pts, stroke: st(0.9pt, col))
  }
  // 平台虚线
  let ypl = 272 - 0.145 / 0.16 * 170
  draw.line(P(34, ypl), P(240, ypl), stroke: (paint: black, thickness: 0.6pt, dash: (4pt, 3pt)))
  txt(120, ypl - 16, [$dot(phi)_"ctrl"$], size: 13pt)
  // τ 竖虚线
  let xtau = 34 + 0.25 / 0.9 * 190
  draw.line(P(xtau, 272), P(xtau, ypl), stroke: (paint: black, thickness: 0.6pt, dash: (3pt, 3pt)))
  txt(xtau, 292, [$tau$], size: 13pt)
  // 标记点
  draw.circle(P(xtau, 272 - 0.10 / 0.16 * 170), radius: 4 * u, fill: white, stroke: st(0.8pt, black))
  txt(124, 352, [(a)], size: 14pt)

  // ============ (b) 连杆机构 ============
  // 节点（按原图布局）
  let n1 = (352, 46)     // 顶部
  let n2 = (444, 106)    // 右上
  let n3 = (466, 138)    // 右中
  let n4 = (382, 120)    // 中上
  let n5 = (424, 194)    // 中
  let n6 = (288, 204)    // 左中
  let n7 = (346, 214)    // 中下
  let n8 = (308, 290)    // 左下
  let n9 = (436, 252)    // 右下连接
  let n10 = (482, 284)   // 右端
  // 杆件
  for (a, b) in ((n1, n2), (n1, n4), (n2, n3), (n3, n9), (n4, n5), (n4, n6), (n6, n7), (n5, n7),
      (n5, n9), (n7, n8), (n9, n10)) {
    ln(a, b, t: 1.2pt)
  }
  // 支座（三角形）
  let support(cx, cy, dir) = {
    draw.line(P(cx - dir * 16, cy - 12), P(cx + dir * 16, cy), P(cx - dir * 16, cy + 12), close: true, fill: white, stroke: st(0.9pt, black))
    ln((cx - dir * 20, cy), (cx + dir * 20, cy), t: 0.8pt)
  }
  support(342, 244, 1)
  support(342, 322, 1)
  support(462, 100, -1)
  support(462, 304, -1)
  // 节点小圆
  for p in (n1, n2, n3, n4, n5, n6, n7, n8, n9, n10) {
    draw.circle(P(..p), radius: 4.5 * u, fill: white, stroke: st(1pt, black))
  }
  // 左下凸轮/偏心轮（带支座与旋转弧箭头）
  draw.circle(P(286, 286), radius: 14 * u, fill: white, stroke: st(1pt, black))
  draw.circle(P(286, 286), radius: 3 * u, fill: black, stroke: none)
  support(268, 300, 1)
  ln((290, 298), (306, 306), t: 1.1pt)
  draw.line(P(268, 312), P(250, 300), stroke: st(1.1pt, black), mark: (end: "stealth", fill: black, scale: 0.5))
  // 文字与位移 x 箭头
  txt(300, 128, [偏心], size: 13pt, style: "italic")
  txt(300, 152, [驱动], size: 13pt, style: "italic")
  txt(306, 186, [$phi, dot(phi)$], size: 13pt, style: "italic")
  draw.line(P(436, 268), P(436, 334), stroke: st(1.1pt, black), mark: (end: "stealth", fill: black, scale: 0.5))
  txt(462, 338, [$x$], size: 13pt, style: "italic")
  txt(396, 352, [(b)], size: 14pt)

  // ============ (c) 位移与导数 ============
  // 上图：x vs φ
  ln((590, 160), (846, 160), t: 1pt)
  ln((590, 160), (590, 26), t: 1pt)
  arr((842, 160), (850, 160))
  arr((590, 30), (590, 22))
  txt(574, 22, [$x$], size: 13pt, style: "italic")
  txt(846, 176, [$phi$], size: 13pt, style: "italic")
  // 曲线：从 φ0 到 TDC 峰 到 BDC 谷 再上升
  let x0 = 590
  let xtdc = 672
  let xbdc = 786
  let ymid = 96
  let amp = 56
  let curve1 = ()
  for i in range(0, 220) {
    let xx = 598 + i * 1.1
    let ph = (xx - xtdc) / 114 * 2 * pi / 2 + (pi / 2)
    // 在 TDC 处 cos 峰、BDC 处谷：x = ymid - amp*cos(...)
    let yy = ymid - amp * calc.cos((xx - xtdc) / (xbdc - xtdc) * pi) * 1.0
    curve1.push(P(xx, yy))
  }
  draw.line(..curve1, stroke: st(1pt, black))
  // 灰色曲线（另一条几乎重合）
  let curve1b = ()
  for i in range(0, 220) {
    let xx = 598 + i * 1.1
    let yy = 98 - 55 * calc.cos((xx - xtdc) / (xbdc - xtdc) * pi)
    curve1b.push(P(xx, yy))
  }
  draw.line(..curve1b, stroke: st(0.7pt, rgb("#888888")))
  // TDC/BDC 竖虚线
  draw.line(P(xtdc, 30), P(xtdc, 160), stroke: (paint: black, thickness: 0.5pt, dash: (3pt, 3pt)))
  draw.line(P(xbdc, 94), P(xbdc, 160), stroke: (paint: black, thickness: 0.5pt, dash: (3pt, 3pt)))
  txt(xtdc, 24, [上止点], size: 13pt)
  txt(xbdc, 90, [下止点], size: 13pt)
  txt(xtdc, 176, [$phi_"TDC"$], size: 13pt)
  txt(xbdc, 176, [$phi_"BDC"$], size: 13pt)
  // 下图：∂x/∂φ vs φ
  ln((590, 306), (846, 306), t: 1pt)
  ln((590, 306), (590, 188), t: 1pt)
  arr((842, 306), (850, 306))
  arr((590, 192), (590, 184))
  txt(560, 190, [$partial x / partial phi$], size: 13pt, style: "italic")
  txt(846, 322, [$phi$], size: 13pt, style: "italic")
  // 导数曲线：在 TDC 处 0，BDC 处 0，中间负谷、两端正峰
  let curve2 = ()
  for i in range(0, 220) {
    let xx = 598 + i * 1.1
    let yy = 306 - 50 * calc.sin((xx - xtdc) / (xbdc - xtdc) * pi) * 1.0
    curve2.push(P(xx, yy))
  }
  draw.line(..curve2, stroke: st(1pt, black))
  let curve2b = ()
  for i in range(0, 220) {
    let xx = 598 + i * 1.1
    let yy = 306 - 48 * calc.sin((xx - xtdc) / (xbdc - xtdc) * pi)
    curve2b.push(P(xx, yy))
  }
  draw.line(..curve2b, stroke: st(0.7pt, rgb("#888888")))
  draw.line(P(xtdc, 160), P(xtdc, 306), stroke: (paint: black, thickness: 0.5pt, dash: (3pt, 3pt)))
  draw.line(P(xbdc, 160), P(xbdc, 306), stroke: (paint: black, thickness: 0.5pt, dash: (3pt, 3pt)))
  // 零点标记三角
  let tri(x, y) = draw.line(P(x - 7, y - 9), P(x + 7, y - 9), P(x, y), close: true, fill: white, stroke: st(0.8pt, black))
  tri(xtdc, 160)
  tri(xbdc, 160)
  tri(xtdc, 306)
  txt(750, 352, [(c)], size: 14pt)
})
