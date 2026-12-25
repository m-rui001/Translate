// 三维回归球面示意：H3K4me3、H3K27me3 与基因表达（Gene exp.）的蓝色回归平面与残差棒。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let cr(x) = int(calc.round(x))

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 三维盒子的斜投影：
  // 原点 O(305, 610) 沿 x(H3K4me3) 向右下到 (525, 770)，沿 y(H3K27me3) 向右上到 (785, 350)，z(Gene exp.) 向上到 (245, 360)
  let O = (305, 610)
  let ax = (220, 160)    // H3K4me3 方向（像素）
  let ay = (480, -260)   // H3K27me3 方向
  let az = (-40, -250)   // Gene exp. 方向
  let Q(ou, ov, w) = P(O.at(0) + ou * ax.at(0) + ov * ay.at(0) + w * az.at(0), O.at(1) + ou * ax.at(1) + ov * ay.at(1) + w * az.at(1))
  // 三个背景灰色平面（左侧/后侧/底面）
  draw.line(Q(0, 0, 0), Q(0, 0, 1), Q(0, 1, 1), Q(0, 1, 0), close: true, fill: rgb("#e6e6e6"), stroke: 0.8pt + rgb("#999999"))
  draw.line(Q(0, 1, 0), Q(0, 1, 1), Q(1, 1, 1), Q(1, 1, 0), close: true, fill: rgb("#ededed"), stroke: 0.8pt + rgb("#999999"))
  draw.line(Q(0, 0, 0), Q(1, 0, 0), Q(1, 1, 0), Q(0, 1, 0), close: true, fill: rgb("#e0e0e0"), stroke: 0.8pt + rgb("#999999"))
  // 灰色网格线
  for k in range(1, 5) {
    let t = k / 5
    draw.line(Q(t, 0, 0), Q(t, 1, 0), stroke: 0.6pt + white)
    draw.line(Q(0, t, 0), Q(1, t, 0), stroke: 0.6pt + white)
    draw.line(Q(t, 0, 0), Q(t, 0, 1), stroke: 0.6pt + white)
    draw.line(Q(t, 1, 0), Q(t, 1, 1), stroke: 0.6pt + white)
    draw.line(Q(0, t, 0), Q(0, t, 1), stroke: 0.6pt + white)
  }
  // 蓝色回归平面（由沿两个方向的细网格线组成）
  // 平面 z = 0.25 + 0.35*u + 0.25*v（限制在盒内）
  for k in range(21) {
    let t = k / 20
    let pts = range(21).map(j => {
      let s = j / 20
      // u = s, v = t (沿 H3K4me3 方向的线)
      let z = 0.26 + 0.30 * s + 0.22 * t
      Q(s, t, z)
    })
    draw.line(..pts, stroke: 1.0pt + rgb("#1a2ae0"))
  }
  for k in range(21) {
    let t = k / 20
    let pts = range(21).map(j => {
      let s = j / 20
      let z = 0.26 + 0.30 * t + 0.22 * s
      Q(t, s, z)
    })
    draw.line(..pts, stroke: 1.0pt + rgb("#1a2ae0"))
  }
  // 三维数据点：平面之上红色（+残差），之下品红（-残差）
  for i in range(34) {
    let uu = 0.12 + 0.76 * rnd(i, 1)
    let vv = 0.12 + 0.76 * rnd(i, 2)
    let zplane = 0.26 + 0.30 * uu + 0.22 * vv
    let sign = if rnd(i, 3) > 0.45 { 1 } else { -1 }
    let resid = (0.05 + 0.22 * rnd(i, 4)) * sign
    let zz = calc.max(0.05, calc.min(0.95, zplane + resid))
    // 竖直线（残差棒）
    draw.line(Q(uu, vv, zplane), Q(uu, vv, zz), stroke: 1.6pt + (if sign > 0 { rgb("#e01010") } else { rgb("#e020c0") }))
    draw.circle(Q(uu, vv, zz), radius: 4.4 * u, fill: (if sign > 0 { rgb("#e01010") } else { rgb("#e020c0") }), stroke: none)
  }
  // 轴箭头与标签
  let arr(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: 1.8pt + black, mark: (end: "stealth"))
  arr(456, 742, 660, 890)     // H3K4me3 方向
  arr(734, 452, 878, 318)     // H3K27me3 方向
  arr(282, 508, 232, 300)     // Gene exp. 方向
  draw.content(P(670, 925), text(size: 15pt)[H3K4me3], anchor: "center")
  draw.content(P(810, 292), text(size: 15pt, rot(-55deg, reflow: true)[H3K27me3]), anchor: "center")
  draw.content(P(200, 410), text(size: 15pt, rot(-100deg, reflow: true)[基因表达], ), anchor: "center")
})
