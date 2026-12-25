// =====================================================================
// 图 20.1 —— 环境物理化学性质、寄生虫与宿主/中间宿主之间的直接与间接效应
// 原图：figures/fig20_1.png（1670 × 936 px）
//   · 上方浅青椭圆 Environment：Physico-chemical properties（T、O₂、pH、
//     Conductivity 与 metals、organic comp.、organometallic comp.、
//     susp./dis. solids、salts、nutrients），两组之间以粉色双向箭头连接；
//   · 中间黄色椭圆：污染物吸收（pollutant uptake）、适合度、行为、生理、
//     免疫应答、种群动态与群落结构等受影响层次；
//   · 下方青绿椭圆 parasites：寄生虫群落结构与组成；
//   · 左侧“direct effects”弧箭头指向自由生活幼体与体外寄生虫（左侧小图），
//     “effects on ectoparasites and free-living larval stages”；
//     右侧“indirect effects”弧箭头指向中间宿主（右侧纵列：螺、桡足类、
//     端足类、双壳类），标注“effects on intermediate host(s)”；
//   · 红色手绘轮廓线为鱼体与寄生虫群落的示意轮廓。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 936
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(32), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(32), fill: black, anchor: "center", ang: 0deg, weight: "regular", style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, style: style, rotate(ang, reflow: true, body)), anchor: anchor)

#let redp = rgb("#d98a8a")
#let pinkline = rgb("#e58a8a")
// 平滑折线（Catmull-Rom → 贝塞尔）
#let curve(pts, th: 4, col: black, dash: false) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i); let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= n { pts.at(n - 1) } else { pts.at(i + 2) }
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  draw.svg-path(..cmds, stroke: (paint: col, thickness: S(th)), fill: none)
}
// 空心三角形箭头
#let trihead(x, y, ang: 0deg, sz: 28, col: black) = {
  let ca = calc.cos(ang); let sa = calc.sin(ang)
  let pts = ((-sz, -sz * 0.8), (sz, 0), (-sz, sz * 0.8))
  let rp = pts.map(p => P(x + p.at(0) * ca - p.at(1) * sa, y + p.at(0) * sa + p.at(1) * ca))
  draw.line(..rp, close: true, fill: white, stroke: (paint: col, thickness: S(4)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 三个主要椭圆 =====================
  // 环境椭圆（浅青）
  draw.circle(P(830, 290), radius: (S(412), S(272)), fill: rgb("#cfe9e8"), stroke: (paint: black, thickness: S(4)))
  // 寄生虫椭圆（青绿）
  draw.circle(P(816, 723), radius: (S(406), S(192)), fill: rgb("#4db8b0"), stroke: (paint: black, thickness: S(4)))
  // 黄色受影响层次椭圆
  draw.circle(P(813, 446), radius: (S(328), S(115)), fill: rgb("#f2c55a"), stroke: (paint: black, thickness: S(4)))

  // ===================== 环境椭圆内文字 =====================
  T(827, 62, [环境], size: S(36))
  T(827, 120, [理化], size: S(42), weight: "bold")
  T(827, 166, [性质], size: S(42), weight: "bold")
  T(554, 225, [T、O₂、pH、], size: S(36), weight: "bold")
  T(554, 268, [电导率], size: S(36), weight: "bold")
  let lx = 905
  T(lx, 180, [金属、有机化合物], size: S(28), anchor: "west")
  T(lx, 216, [有机金属化合物], size: S(28), anchor: "west")
  T(lx, 252, [悬浮/溶解固体], size: S(28), anchor: "west")
  T(lx, 288, [盐类、营养盐], size: S(28), anchor: "west")
  // 粉色双向箭头
  draw.line(P(710, 197), P(850, 197), stroke: (paint: pinkline, thickness: S(5)))
  draw.line(P(690, 197), P(718, 183), P(718, 211), close: true, fill: none, stroke: (paint: pinkline, thickness: S(5)))
  draw.line(P(870, 197), P(842, 183), P(842, 211), close: true, fill: none, stroke: (paint: pinkline, thickness: S(5)))

  // ===================== 黄色椭圆内文字 =====================
  let yl = ("污染物吸收", "适合度", "行为", "生理", "免疫应答", "种群动态", "群落结构")
  for i in range(0, yl.len()) {
    T(813, 370 + i * 28, yl.at(i), size: S(22), weight: "bold")
  }

  // ===================== 寄生虫椭圆内文字 =====================
  T(860, 740, [群落结构/组成], size: S(32), fill: white, weight: "bold")
  T(860, 815, [寄生虫], size: S(46), fill: white, weight: "bold")

  // ===================== 红色手绘示意轮廓 =====================
  // 左侧鱼体轮廓
  curve(((320, 392), (368, 372), (430, 400), (472, 446), (448, 490), (392, 514), (330, 502), (292, 470), (298, 428), (320, 392)),
        th: 4, col: redp)
  // 左侧鱼尾/鳍线
  curve(((298, 470), (262, 520), (270, 570), (330, 570), (382, 600), (362, 640), (318, 620)), th: 3.4, col: redp)
  // 右侧鱼体轮廓（含眼）
  curve(((1152, 420), (1190, 380), (1250, 372), (1300, 420), (1318, 500), (1300, 548), (1250, 560), (1200, 540), (1168, 492), (1150, 460), (1152, 420)),
        th: 4, col: redp)
  draw.circle(P(1215, 462), radius: S(15), fill: none, stroke: (paint: redp, thickness: S(4)))
  draw.circle(P(1215, 462), radius: S(5), fill: redp, stroke: none)
  // 黄色椭圆左缘红色弧与顶部红色曲线（污染物吸收路径）
  curve(((480, 380), (560, 345), (640, 330), (700, 330), (760, 340)), th: 3.4, col: redp)
  curve(((830, 290), (845, 260), (860, 240), (880, 270), (940, 330)), th: 3.4, col: redp)
  curve(((1160, 400), (1180, 360), (1210, 380)), th: 3.4, col: redp)
  // 寄生虫椭圆上部红色波浪线（群落轮廓）
  curve(((500, 590), (540, 560), (600, 565), (660, 590), (720, 600), (780, 585), (830, 610), (880, 640), (940, 620),
         (1000, 600), (1060, 610), (1120, 600), (1160, 570)), th: 3.4, col: redp)

  // ===================== 左右弧形效应箭头 =====================
  // 左侧 direct effects 弧线
  curve(((398, 248), (300, 330), (248, 450), (272, 560), (348, 636)), th: 5, col: black)
  trihead(352, 642, ang: 55deg, sz: 30)
  // 右侧 indirect effects 弧线
  curve(((1252, 248), (1360, 300), (1420, 420), (1420, 520), (1376, 598), (1272, 650)), th: 5, col: black)
  trihead(1268, 652, ang: 160deg, sz: 30)

  // ===================== 左侧标注文字 =====================
  T(118, 490, [对体外寄生虫及], size: S(29), ang: -90deg, weight: "bold")
  T(160, 490, [自由生活幼期的影响], size: S(29), ang: -90deg, weight: "bold")
  T(252, 485, [直接效应], size: S(32), ang: -90deg, weight: "bold")
  T(1396, 490, [间接效应], size: S(32), ang: -90deg, weight: "bold")
  T(1486, 430, [对中间宿主的影响], size: S(31), ang: -90deg, weight: "bold")

  // ===================== 左缘：自由生活幼体 / 体外寄生虫小图 =====================
  let cx = 48; let cy = 440
  let Q(x, y) = P(cx + x, cy + y)
  // 头胸部
  draw.line(Q(0, -70), Q(-18, -20), Q(-8, 30), Q(0, 45), Q(14, 30), Q(20, -20), Q(10, -70), close: true,
            fill: rgb("#dcecec"), stroke: (paint: black, thickness: S(3)))
  // 触角
  draw.line(Q(-10, -60), Q(-34, -88), stroke: (paint: black, thickness: S(2.4)))
  draw.line(Q(8, -62), Q(30, -92), stroke: (paint: black, thickness: S(2.4)))
  // 尾叉
  draw.line(Q(-6, 45), Q(-14, 78), stroke: (paint: black, thickness: S(2.4)))
  draw.line(Q(6, 45), Q(16, 80), stroke: (paint: black, thickness: S(2.4)))

  // ===================== 右缘：中间宿主纵列小图 =====================
  // 1) 螺（y≈205..285）
  let c1x = 1600; let c1y = 240
  let Q1(x, y) = P(c1x + x, c1y + y)
  draw.line(Q1(-48, 8), Q1(-20, -30), Q1(20, -38), Q1(46, -14), Q1(40, 22), Q1(8, 36), Q1(-24, 32), close: true,
            fill: rgb("#bfe8e0"), stroke: (paint: black, thickness: S(3)))
  draw.line(Q1(22, -4), Q1(8, -14), Q1(-8, -4), Q1(-6, 12), Q1(12, 12), Q1(18, 0), Q1(6, -6), Q1(-2, 2), stroke: (paint: black, thickness: S(2.6)))
  draw.line(Q1(-48, 8), Q1(-74, 22), Q1(-70, 34), Q1(-40, 26), stroke: (paint: black, thickness: S(3)))
  // 2) 桡足类（y≈340..420）
  let c2x = 1585; let c2y = 372
  let Q2(x, y) = P(c2x + x, c2y + y)
  draw.circle(P(c2x, c2y - 10), radius: (S(15), S(34)), fill: rgb("#9ad4d4"), stroke: (paint: black, thickness: S(3)))
  draw.line(Q2(0, 24), Q2(0, 62), stroke: (paint: black, thickness: S(3)))
  for k in (-1, 1) {
    draw.line(Q2(k * 12, -22), Q2(k * 42, -44), stroke: (paint: black, thickness: S(2.4)))
    draw.line(Q2(k * 14, 0), Q2(k * 42, 8), stroke: (paint: black, thickness: S(2.4)))
    draw.line(Q2(k * 12, 18), Q2(k * 38, 34), stroke: (paint: black, thickness: S(2.4)))
    draw.line(Q2(k * 4, 62), Q2(k * 20, 84), stroke: (paint: black, thickness: S(2.4)))
  }
  // 3) 端足类（y≈450..560）
  let c3x = 1590; let c3y = 495
  let Q3(x, y) = P(c3x + x, c3y + y)
  draw.line(Q3(-46, -30), Q3(-8, -36), Q3(28, -20), Q3(44, 12), Q3(30, 44), Q3(-6, 54), Q3(-36, 36), Q3(-52, 6), close: true,
            fill: rgb("#a9d8d8"), stroke: (paint: black, thickness: S(3)))
  for i in range(0, 6) {
    draw.line(Q3(-38 + i * 13, -30 + i * 12), Q3(-38 + i * 13, 44), stroke: (paint: black, thickness: S(2.2)))
  }
  draw.line(Q3(-6, -36), Q3(-16, -64), stroke: (paint: black, thickness: S(2.4)))
  draw.line(Q3(10, -32), Q3(24, -58), stroke: (paint: black, thickness: S(2.4)))
  // 4) 双壳类（y≈610..695）
  let c4x = 1590; let c4y = 650
  let Q4(x, y) = P(c4x + x, c4y + y)
  draw.line(Q4(-46, 0), Q4(-28, -36), Q4(10, -44), Q4(46, -26), Q4(50, 4), Q4(28, 34), Q4(-12, 40), Q4(-40, 24), close: true,
            fill: rgb("#2e4a7a"), stroke: (paint: black, thickness: S(3)))
  draw.line(Q4(-30, 2), Q4(-10, -14), Q4(16, -16), Q4(36, 0), Q4(20, 16), Q4(-8, 18), close: true,
            fill: rgb("#f2d98a"), stroke: (paint: black, thickness: S(2.4)))
})
