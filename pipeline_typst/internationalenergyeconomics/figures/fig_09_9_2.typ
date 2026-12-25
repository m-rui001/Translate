// ============================================================
// 图 9.2：四种聚光太阳能热发电技术示意（矢量简化插图）
// 原图 880×523 px；左上 Solar towers、右上 Parabolic troughs、
// 左下 Dish engines、右下 Linear Fresnel reflectors
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 9.51cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 880
#let H = 523

#canvas(length: 16cm / 880, {
  rect(0, 0, W, H, fill: white)
  let sunc = rgb("#f7b500")
  let suno = rgb("#e89a00")
  let blue = rgb("#35b5e5")
  let blue2 = rgb("#1e9fd2")
  let green = rgb("#6fae3a")
  let grey = rgb("#8f989e")
  let dgrey = rgb("#6b747a")
  let maroon = rgb("#8b3a62")

  // 负 y 坐标多边形线框 helper
  let dl(..args) = {
    let pts = args.pos().map(p => (p.at(0), -p.at(1)))
    draw.line(..pts, close: true, fill: args.named().at("fill", default: none), stroke: args.named().at("stroke", default: (paint: dgrey, thickness: 1pt)))
  }
  // 太阳绘制 helper
  let sun(x, y, r) = {
    circ(x, y, r, fill: sunc, stroke: suno, sw: 1pt)
    for k in range(0, 12) {
      let a = k * 30deg
      let x1 = x + (r + 4) * calc.cos(a)
      let y1 = y + (r + 4) * calc.sin(a)
      let x2 = x + (r + 11) * calc.cos(a)
      let y2 = y + (r + 11) * calc.sin(a)
      seg(x1, y1, x2, y2, col: sunc, w: 2pt)
    }
  }
  // 带引线标注 helper
  let callout(tx, ty, x1, y1, x2, y2, label, anchor: "west") = {
    txt(tx, ty, label, size: 8.5pt, fill: dgrey, anchor: anchor)
    seg(x1, y1, x2, y2, col: grey, w: 0.8pt)
    circ(x2, y2, 2.2, fill: grey)
  }

  // ============ 左上：Solar towers ============
  txt(18, 18, "太阳能塔式", size: 10pt, fill: dgrey, anchor: "west")
  sun(150, 108, 20)
  // 塔架（A 字形桁架）
  let tx = 246.0
  dl((tx - 12, 262), (tx - 4, 96), (tx + 4, 96), (tx + 12, 262), close: true, stroke: (paint: grey, thickness: 1.2pt), fill: rgb("#f2f2f2"))
  for k in range(0, 8) {
    let y = 120 + k * 18
    let w = 4 + k * 1.0
    seg(tx - w, y, tx + w, y + 10, col: grey, w: 0.8pt)
    seg(tx + w, y, tx - w, y + 10, col: grey, w: 0.8pt)
  }
  // 吸热器（绿色竖纹圆柱）
  rect(tx - 13, 72, 26, 30, fill: green, stroke: (paint: rgb("#4d7f22"), thickness: 0.8pt), radius: 0.15)
  for k in range(0, 4) { seg(tx - 9 + k * 6, 74, tx - 9 + k * 6, 100, col: rgb("#d9ead0"), w: 1.4pt) }
  // 定日镜阵列
  let hx = (168, 204, 292, 326, 358)
  for x in hx {
    seg(x, 255, x, 270, col: grey, w: 1.6pt)
    dl((x - 11, 250), (x + 11, 244), (x + 11, 256), (x - 11, 262), close: true, fill: blue, stroke: (paint: blue2, thickness: 0.7pt))
  }
  // 反射光线箭头
  arrow(204, 244, tx - 8, 108, col: maroon, w: 1.2pt, markscale: 0.32)
  arrow(292, 244, tx + 10, 108, col: maroon, w: 1.2pt, markscale: 0.32)
  arrow(358, 244, tx + 14, 110, col: maroon, w: 1.2pt, markscale: 0.32)
  callout(288, 82, 280, 82, tx + 13, 88, "太阳能接收器")
  callout(310, 190, 310, 196, 330, 248, "定日镜")

  // ============ 右上：Parabolic troughs ============
  txt(435, 18, "抛物槽式", size: 10pt, fill: dgrey, anchor: "west")
  sun(812, 76, 21)
  // 三排槽式抛物面镜（透视平行四边形，蓝色）
  let rows = ((455, 190, 700, 132), (472, 228, 742, 164), (492, 266, 786, 198))
  for (x0, y0, x3, y3) in rows {
    dl((x0, y0), (x3, y3), (x3 + 28, y3 + 26), (x0 + 28, y0 + 26), close: true, fill: blue, stroke: (paint: blue2, thickness: 0.8pt))
    // 镜面分段线（白色）
    for k in range(1, 5) {
      let t = k / 5
      seg(x0 + (x3 - x0) * t, y0 + (y3 - y0) * t, x0 + 28 + (x3 - x0) * t, y0 + 26 + (y3 - y0) * t, col: white, w: 0.8pt)
    }
    // 绿色支架与吸热管
    seg(x0, y0 + 26, x3, y3 + 26, col: green, w: 2.6pt)
    seg(x0, y0, x0, y0 + 38, col: green, w: 2.4pt)
    seg(x3, y3, x3, y3 + 38, col: green, w: 2.4pt)
    seg(x0, y0 + 2, x3, y3 + 2, col: dgrey, w: 2pt)
  }
  // 反射箭头
  arrow(520, 210, 566, 176, col: maroon, w: 1.2pt, markscale: 0.32)
  arrow(590, 232, 640, 196, col: maroon, w: 1.2pt, markscale: 0.32)
  arrow(680, 244, 730, 212, col: maroon, w: 1.2pt, markscale: 0.32)
  callout(462, 196, 462, 204, 540, 198, "吸热管", anchor: "west")
  callout(782, 228, 784, 234, 760, 232, "曲面镜", anchor: "east")
  callout(790, 302, 788, 296, 694, 262, "导热流体管道", anchor: "east")

  // ============ 左下：Dish engines ============
  txt(18, 285, "碟式发动机", size: 10pt, fill: dgrey, anchor: "west")
  sun(150, 348, 22)
  // 碟式反射面（椭圆 + 网格）
  dl((232, 372), (286, 342), (320, 400), (266, 430), close: true, fill: blue, stroke: (paint: blue2, thickness: 1pt))
  dl((244, 382), (292, 356), (302, 404), (258, 424), close: true, stroke: (paint: rgb("#bfe9f7"), thickness: 0.8pt), fill: none)
  // 支架
  seg(276, 430, 276, 495, col: grey, w: 2pt)
  seg(276, 452, 232, 500, col: grey, w: 1.6pt)
  seg(276, 452, 318, 500, col: grey, w: 1.6pt)
  seg(276, 452, 240, 498, col: grey, w: 1pt)
  seg(276, 452, 310, 498, col: grey, w: 1pt)
  // 焦点处的接收器/发动机
  rect(194, 376, 20, 16, fill: green, stroke: (paint: rgb("#4d7f22"), thickness: 0.8pt), radius: 0.15)
  seg(214, 384, 276, 410, col: grey, w: 1.4pt)
  seg(214, 384, 236, 376, col: grey, w: 1.4pt)
  // 反射箭头
  arrow(228, 398, 246, 394, col: maroon, w: 1.2pt, markscale: 0.32)
  arrow(250, 420, 240, 392, col: maroon, w: 1.2pt, markscale: 0.32)
  callout(238, 330, 222, 342, 204, 376, "接收器/发动机")
  callout(300, 365, 292, 368, 274, 398, "反射镜")

  // ============ 右下：Linear Fresnel reflectors ============
  txt(472, 290, "线性菲涅尔", size: 10pt, fill: dgrey, anchor: "west")
  txt(446, 304, "反射镜", size: 10pt, fill: dgrey, anchor: "west")
  sun(678, 352, 21)
  // 地面镜场：多排细长蓝色镜条（透视收缩）
  for k in range(0, 11) {
    let t = k / 10.0
    let xl = 478 + (570 - 478) * t
    let xr = 866 - (866 - 812) * t
    let y = 502 - 56 * t
    dl((xl, y), (xr, y - 6), (xr + 6, y + 2), (xl + 6, y + 8), close: true, fill: (if calc.rem(k, 2) == 0 { blue } else { rgb("#7fd3ee") }), stroke: (paint: blue2, thickness: 0.5pt))
  }
  // 集热管与支撑立柱
  seg(560, 412, 798, 396, col: green, w: 5pt)
  seg(568, 412, 568, 452, col: grey, w: 2pt)
  seg(794, 396, 794, 432, col: grey, w: 2pt)
  // 反射箭头
  arrow(590, 470, 606, 418, col: maroon, w: 1.2pt, markscale: 0.32)
  arrow(690, 455, 678, 414, col: maroon, w: 1.2pt, markscale: 0.32)
  arrow(760, 442, 728, 410, col: maroon, w: 1.2pt, markscale: 0.32)
  callout(536, 398, 566, 400, 600, 406, "吸热管与", anchor: "east")
  callout(536, 412, 566, 412, 600, 412, "二次聚光器", anchor: "east")
  callout(850, 380, 848, 386, 792, 398, "曲面镜", anchor: "east")
})
