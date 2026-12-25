// =====================================================================
// 图 2.4 —— 悬挂质量弹簧系统及其势能曲线（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_4.png（809×337 px）
//
// 左：天花板下悬挂弹簧 k 与质量块 m，标出 +z 方向与参考平衡位置；
// 右：势能（Potential Energy）随 z - z_o 的变化：实线为真实势能（非对称），
//     虚线为抛物线近似（谐和近似），点线为线性项切线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 809
#let H = 337
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.3pt)

// 垂直螺旋弹簧
#let spring-v(x0, y0, y1, n, r: 19) = {
  let lead = 8
  let ya = y0 + lead
  let yb = y1 - lead
  let pts = ((x0, y0),)
  let steps = n * 40
  for i in range(steps + 1) {
    let t = i / steps
    let th = 2 * calc.pi * n * t
    let y = ya + (yb - ya) * t - r * 0.60 * calc.sin(th)
    let x = x0 + r * calc.cos(th)
    pts.push((x, y))
  }
  pts.push((x0, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 采样曲线生成折线
#let plot-curve(x-min, x-max, y-f, n: 120, dash: none, width: 1.3pt) = {
  let pts = ()
  for i in range(n + 1) {
    let x = x-min + (x-max - x-min) * i / n
    pts.push(P(x, y-f(x)))
  }
  if dash == none {
    draw.line(..pts, stroke: stroke(paint: ink, thickness: width))
  } else {
    draw.line(..pts, stroke: (paint: ink, thickness: width, dash: dash))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左：悬挂系统 ----------
  // 天花板横梁 + 斜剖面线
  draw.line(P(4, 12), P(236, 12), stroke: st)
  for i in range(10) {
    let xx = 12 + i * 24
    draw.line(P(xx, 12), P(xx - 14, 0), stroke: st)
  }
  // 弹簧 k：从天花板到质量块顶
  draw.line(P(105, 12), P(105, 38), stroke: st)
  spring-v(105, 38, 195, 5)
  draw.line(P(105, 195), P(105, 198), stroke: st)
  draw.content(P(56, 108), text(size: 11pt, fill: ink, $k$), anchor: "center")

  // 质量块（实线框 + 中心虚线）
  draw.rect(P(75, 198), P(165, 287), stroke: st, fill: white)
  draw.line(P(78, 244), P(162, 244), stroke: (paint: ink, thickness: 1pt, dash: "dashed"))
  draw.content(P(120, 244), text(size: 10pt, fill: ink, $m$), anchor: "center")
  // 下方虚线块（运动后的位置）
  draw.line(P(75, 287), P(75, 337), stroke: (paint: ink, thickness: 1pt, dash: "dashed"))
  draw.line(P(165, 287), P(165, 337), stroke: (paint: ink, thickness: 1pt, dash: "dashed"))
  draw.line(P(75, 335), P(165, 335), stroke: (paint: ink, thickness: 1pt, dash: "dashed"))

  // +z 坐标轴：竖直向上箭头
  draw.line(P(225, 190), P(225, 100), stroke: st, mark: (end: "stealth", scale: 0.75))
  draw.content(P(248, 92), text(size: 10pt, fill: ink, $+z$), anchor: "center")
  // 参考高度标记（水平短横 + 向下的箭头）
  draw.line(P(185, 190), P(215, 190), stroke: st)
  draw.line(P(205, 178), P(205, 204), stroke: st, mark: (end: "stealth", scale: 0.5))
  // 平衡位置三角形图标
  draw.line(P(205, 225), P(185, 250), P(225, 250), close: true, stroke: st, fill: white)
  draw.line(P(185, 225), P(225, 225), stroke: st)
  draw.line(P(205, 268), P(205, 250), stroke: st, mark: (end: "stealth", scale: 0.5))
  draw.line(P(185, 270), P(225, 270), stroke: st)

  // ---------- 右：势能曲线 ----------
  // 坐标轴：横轴 y=211（z - z_o），纵轴 x=542（Potential Energy）
  draw.line(P(315, 211), P(760, 211), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.line(P(542, 300), P(542, 8), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.content(P(742, 234), text(size: 10pt, fill: ink, $z - z_o$), anchor: "center")
  draw.content(P(468, 112), text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[势能]), anchor: "center")

  // 虚线：谐和（抛物线）近似，顶点 (542,211)
  plot-curve(332, 752, x => 211 - 0.00175 * (x - 542) * (x - 542), dash: "dashed", width: 1.15pt)
  // 点线：线性项切线，过 (542,211) 斜向上
  draw.line(P(325, 313), P(755, 103), stroke: (paint: ink, thickness: 1.15pt, dash: (1.6pt, 1.6pt)))
  // 实线：真实势能（左端在轴上、经浅极小值后右端陡升的非对称曲线）
  // 四次多项式拟合原图实线：y(t) = -3.8 t^4 - 1.5 t^3 - 104.2 t^2 - 97.3 t + 208.9
  let pts = ()
  for i in range(0, 201) {
    let t = -1.0 + 2.0 * i / 200
    let x = 542 + t * 240
    let y = 1.6 - 3.8 * calc.pow(t, 4) - 1.5 * calc.pow(t, 3) - 104.2 * t * t - 97.3 * t + 209.3
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: stroke(paint: ink, thickness: 1.5pt))
})
