// 图 1.7：光源位于无穷远时圆的反射焦散线（左）与折射焦散线（右）
// 左：圆内壁画出的反射光线；右：折射光线与红色焦散线（包络）。
// 仅保留原图主体（裁去底部英文图注）。
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图主体 (1101, 290)
#let W = 14.0
#let H = 14.0 * 290 / 1101
#let u = W / 1101
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#let ink = rgb("#1c1c1b")
#let blue = rgb("#009ee3")
#let red = rgb("#e30513")
#let white = rgb("#ffffff")

// ---------------- 左图几何 ----------------
#let cL = (274.0, 152.0)
#let RL = 119.0

// ---------------- 右图几何 ----------------
#let cR = (648.0, 152.0)
#let RR = 119.0
#let focus = (952.0, 152.0)

// 右侧 17 条入射水平光线的参数：(y, 入射点 x, 出射点 x, 出射点 y)
#let rays = (
  (33, 648.0, 766.3, 165.2), (48, 590.2, 765.1, 130.6), (63, 569.0, 764.6, 128.5),
  (77, 555.6, 765.0, 130.1), (92, 545.2, 765.5, 133.4), (107, 537.8, 766.1, 137.5),
  (122, 532.8, 766.6, 142.1), (136, 530.1, 766.9, 146.7), (151, 529.0, 767.0, 151.7),
  (166, 529.8, 766.9, 156.7), (181, 532.6, 766.6, 161.5), (196, 537.4, 766.2, 166.2),
  (211, 544.7, 765.6, 170.4), (226, 554.8, 765.0, 173.8), (240, 567.9, 764.7, 175.5),
  (256, 590.2, 765.1, 173.4), (271, 648.0, 766.3, 138.8),
)

// 红色折射焦散线（上支与下支，关于 y = 152 对称）
#let causticUp = (
  (648, 33), (675, 56), (700, 76), (725, 95), (750, 109), (775, 119), (800, 127),
  (825, 133), (850, 138), (875, 142), (900, 146), (925, 148.5), (952, 152),
)
#let causticDn = (
  (648, 271), (675, 248), (700, 228), (725, 209), (750, 195), (775, 185), (800, 177),
  (825, 171), (850, 166), (875, 162), (900, 158), (925, 155.5), (952, 152),
)

// 小箭头（实心三角形），方向向右
#let arrowhead(x, y, len: 9.0, wid: 5.0) = {
  draw.line(P(x - len, y), P(x, y), P(x - len, y - wid / 2), P(x - len, y + wid / 2), close: true,
    fill: ink, stroke: none)
}

#let polyline(pts, col, thick: 0.9pt) = {
  let ps = ()
  for p in pts { ps.push(P(p.at(0), p.at(1))) }
  draw.line(..ps, stroke: (paint: col, thickness: thick))
}

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1101, 290), fill: white, stroke: none)

  // ================= 左：反射 =================
  // 29 条水平入射光线（左侧为虚线，随后实线到镜面）
  for k in range(29) {
    let y = 41.5 + 7.96 * k
    let dx = calc.sqrt(RL * RL - (y - cL.at(1)) * (y - cL.at(1)))
    let xh = cL.at(0) + dx
    // 左侧三段虚线
    for j in range(3) {
      let x0 = 154.0 + 8.0 * j
      draw.line(P(x0, y), P(x0 + 5.5, y), stroke: (paint: blue, thickness: 0.85pt))
    }
    // 实线：x = 179 到镜面
    draw.line(P(179, y), P(xh, y), stroke: (paint: blue, thickness: 0.85pt))
    // 反射光线：从镜面到焦散线（长度 t = R cosθ / 2）
    let th = calc.asin((y - cL.at(1)) / RL)
    let dir = (-calc.cos(2 * th), -calc.sin(2 * th))
    let t = RL * calc.cos(th) / 2
    let q = (xh + t * dir.at(0), y + t * dir.at(1))
    draw.line(P(xh, y), P(q.at(0), q.at(1)), stroke: (paint: blue, thickness: 0.85pt))
  }
  // 右半圆弧镜面（从顶部到底部）
  let arc = ()
  for i in range(73) {
    let th = -calc.pi / 2 + calc.pi * i / 72
    arc.push(P(cL.at(0) + RL * calc.cos(th), cL.at(1) + RL * calc.sin(th)))
  }
  draw.line(..arc, stroke: (paint: ink, thickness: 1.5pt))

  // ================= 右：折射 =================
  for r in rays {
    let y = r.at(0)
    let xin = r.at(1)
    let xout = r.at(2)
    let yout = r.at(3)
    // 入射水平线
    draw.line(P(486, y), P(xin, y), stroke: (paint: ink, thickness: 0.85pt))
    arrowhead(512, y)
    // 圆内折射光线
    draw.line(P(xin, y), P(xout, yout), stroke: (paint: ink, thickness: 0.85pt))
    // 圆内箭头（约 40% 处）
    let qx = xin + 0.4 * (xout - xin)
    let qy = y + 0.4 * (yout - y)
    arrowhead(qx, qy, len: 8.0, wid: 4.5)
    // 出射光线，向焦点汇聚
    draw.line(P(xout, yout), P(focus.at(0), focus.at(1)), stroke: (paint: ink, thickness: 0.85pt))
  }
  // 圆
  draw.circle(P(cR.at(0), cR.at(1)), radius: RR * u * 1cm, stroke: (paint: ink, thickness: 1.5pt))
  // 红色焦散线（上下两支）
  polyline(causticUp, red, thick: 1.3pt)
  polyline(causticDn, red, thick: 1.3pt)
})
