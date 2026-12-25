// =====================================================================
// 图 16.2 —— 动力学同位素效应（KIE）与可测量分馏的原理示意
// 原图：figures/fig16_2.png（1670 × 2048 px），上下两部分：
//   上半：势能—反应坐标图。反应物势阱底部与过渡态（交叉点）之间，
//         重同位素与轻同位素的零点能（ZPE）不同，导致活化能 Ea 差异：
//         “Ea heavy isotope”（左，较高）与“Ea light isotope”（右，较低）；
//         虚线标出“ZPE reactants”与“ZPE transition state”两对能级。
//   中间：蓝色粗箭头向下，表示由机理过渡到可测量量。
//   下半：四组 ¹²C/¹³C 比值柱形（¹³R_diet、¹³R_standard、¹³R_consumer、
//         ¹³R_standard），柱高与分馏幅度对应；大括号下给出 δ¹³C 定义式，
//         底部为营养级分化公式 Δ = δ¹³C_con − δ¹³C_diet。
// 注：原文两处拼写（“Zero-Piont”、“fractiontions”）照原图保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 2048
#let u = 13.0 / W
#let S(x) = x * u * 1cm
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(32), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(32), anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 上下标简写（原文中的 ¹³C、R_diet 等）
#let sup13 = [#super[13]]
#let Rsub(sub) = [R#sub[#sub]]


// 手绘虚线（由于 SVG 渲染器对 stroke-dasharray 支持不稳定，直接分段绘制）
#let dashline(x0, y0, x1, y1, th: 4, col: black, on: 22, off: 12) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let t = 0
  while t < L {
    let t2 = calc.min(t + on, L)
    draw.line(P(x0 + ux * t, y0 + uy * t), P(x0 + ux * t2, y0 + uy * t2),
              stroke: (paint: col, thickness: S(th)))
    t += on + off
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 上半：势能曲线 =====================
  // 坐标轴（带开放式箭头）
  draw.line(P(596, 845), P(596, 18), stroke: (paint: black, thickness: S(3.5)))
  draw.line(P(578, 44), P(596, 18), P(614, 44), fill: none, stroke: (paint: black, thickness: S(3.5)))
  draw.line(P(596, 845), P(1530, 845), stroke: (paint: black, thickness: S(3.5)))
  draw.line(P(1504, 827), P(1530, 845), P(1504, 863), fill: none, stroke: (paint: black, thickness: S(3.5)))
  T(542, 100, [势能], size: S(40), ang: -90deg, weight: "bold")
  T(1370, 878, [反应坐标], size: S(42), weight: "bold")

  // 反应物势阱 + 上升至过渡态 + 产物下降的交叉曲线
  // 1) 反应物一侧：左上 → 阱底 → 上升到交叉点 → 右上升
  draw.bezier(P(690, 470), P(785, 815), P(722, 590), P(754, 812), stroke: (paint: black, thickness: S(3.5)))
  draw.bezier(P(785, 815), P(1045, 190), P(820, 815), P(965, 420), stroke: (paint: black, thickness: S(3.5)))
  draw.bezier(P(1045, 190), P(1145, 28), P(1072, 145), P(1112, 80), stroke: (paint: black, thickness: S(3.5)))
  // 2) 交叉下降的另一支：左上 → 交叉点 → 右下
  draw.bezier(P(962, 48), P(1045, 190), P(986, 96), P(1015, 145), stroke: (paint: black, thickness: S(3.5)))
  draw.bezier(P(1045, 190), P(1140, 420), P(1076, 248), P(1112, 340), stroke: (paint: black, thickness: S(3.5)))

  // 零点能虚线（过渡态与反应物）
  let dashcol = rgb("#2a2a2a")
  dashline(650, 152, 1300, 152, th: 2.6, col: dashcol, on: 24, off: 14)
  dashline(650, 180, 1300, 180, th: 2.6, col: dashcol, on: 24, off: 14)
  draw.line(P(1300, 152), P(1300, 180), stroke: (paint: dashcol, thickness: S(2.2)))
  dashline(700, 715, 1300, 715, th: 2.6, col: dashcol, on: 24, off: 14)
  dashline(700, 750, 1300, 750, th: 2.6, col: dashcol, on: 24, off: 14)
  draw.line(P(1300, 715), P(1300, 750), stroke: (paint: dashcol, thickness: S(2.2)))

  // 活化能箭头（双头细箭）与旋转标签
  draw.line(P(735, 748), P(735, 165), stroke: (paint: rgb("#3a3a5a"), thickness: S(3.2)), mark: (start: "stealth", end: "stealth", fill: rgb("#3a3a5a"), size: S(10)))
  draw.line(P(805, 752), P(805, 124), stroke: (paint: rgb("#3a3a5a"), thickness: S(3.2)), mark: (start: "stealth", end: "stealth", fill: rgb("#3a3a5a"), size: S(10)))
  T(700, 392, [E#sub[a] 重同位素], size: S(32), ang: -90deg, weight: "bold")
  T(770, 392, [E#sub[a] 轻同位素], size: S(32), ang: -90deg, weight: "bold")

  // ZPE 标注
  T(1320, 168, [ZPE 过渡态], size: S(33), anchor: "west", weight: "bold")
  T(1320, 738, [ZPE 反应物], size: S(33), anchor: "west", weight: "bold")

  // 左上说明文字
  draw.content(P(14, 210), text(size: S(28))[动力学同位素效应源于], anchor: "north-west")
  draw.content(P(14, 240), text(size: S(28))[反应物与其过渡态], anchor: "north-west")
  draw.content(P(14, 270), text(size: S(28))[零点能（ZPE）的差异。], anchor: "north-west")

  // 中部蓝色向下粗箭头
  draw.rect(P(798, 902), P(874, 960), fill: rgb("#42648f"), stroke: none)
  draw.line(P(786, 958), P(886, 958), P(836, 1002), close: true, fill: rgb("#42648f"), stroke: none)

  // 左下说明文字
  draw.content(P(14, 992), text(size: S(28))[可测定的分馏程度], anchor: "north-west")
  draw.content(P(14, 1022), text(size: S(28))[与相应同位素效应], anchor: "north-west")
  draw.content(P(14, 1052), text(size: S(28))[的大小成正比。], anchor: "north-west")

  // ===================== 下半：四组碳同位素柱形 =====================
  let barcol = rgb("#3a3a3a")
  let bar(x, ytop, w: 48) = draw.rect(P(x, ytop), P(x + w, 1712), fill: white, stroke: (paint: barcol, thickness: S(3.2)))
  let base(x0, x1) = draw.line(P(x0, 1712), P(x1, 1712), stroke: (paint: black, thickness: S(8)))
  let brace(x0, x1) = {
    let xm = (x0 + x1) / 2
    draw.svg-path(
      ("M", P(x0, 1728)),
      ("C", P(x0 + 6, 1762), P(xm - 40, 1752), P(xm, 1778)),
      ("C", P(xm + 40, 1752), P(x1 - 6, 1762), P(x1, 1728)),
      stroke: (paint: rgb("#47586a"), thickness: S(4.5)), fill: none)
  }

  // 第 1 组：diet（¹³R_diet）
  T(572, 1118, [¹³R#sub[食物]], size: S(34))
  bar(530, 1162); bar(610, 1552)
  T(560, 1230, [¹²C], size: S(30)); T(646, 1588, [¹³C], size: S(30))
  base(508, 748); brace(510, 745)

  // 第 2 组：standard（¹³R_standard）
  T(878, 1118, [¹³R#sub[标准]], size: S(34))
  bar(836, 1168); bar(916, 1448)
  T(866, 1232, [¹²C], size: S(30)); T(952, 1490, [¹³C], size: S(30))
  base(814, 1040); brace(816, 1036)

  // 第 3 组：consumer（¹³R_consumer）
  T(1218, 1122, [¹³R#sub[消费者]], size: S(34))
  bar(1176, 1182); bar(1262, 1388)
  T(1206, 1248, [¹²C], size: S(30)); T(1298, 1452, [¹³C], size: S(30))
  base(1154, 1384); brace(1156, 1380)

  // 第 4 组：standard（¹³R_standard）
  T(1518, 1122, [¹³R#sub[标准]], size: S(34))
  bar(1470, 1152); bar(1560, 1512)
  T(1500, 1212, [¹²C], size: S(30)); T(1596, 1554, [¹³C], size: S(30))
  base(1452, 1670); brace(1454, 1668)

  // ===================== 分馏定义式（手工排版分式） =====================
  // 左式：δ¹³C_diet = (¹³R_diet − ¹³R_std) / ¹³R_std × 1000‰
  T(410, 1836, [δ¹³C#sub[食物] =], size: S(38), anchor: "west")
  T(640, 1812, [¹³R#sub[食物] − ¹³R#sub[标准]], size: S(31))
  draw.line(P(526, 1842), P(760, 1842), stroke: (paint: black, thickness: S(3)))
  T(642, 1872, [¹³R#sub[标准]], size: S(31))
  T(784, 1840, [× 1000‰], size: S(38), anchor: "west")

  // 右式：δ¹³C_con = (¹³R_con − ¹³R_std) / ¹³R_std × 1000‰
  T(1042, 1836, [δ¹³C#sub[消费] =], size: S(38), anchor: "west")
  T(1268, 1812, [¹³R#sub[消费] − ¹³R#sub[标准]], size: S(31))
  draw.line(P(1158, 1842), P(1380, 1842), stroke: (paint: black, thickness: S(3)))
  T(1270, 1872, [¹³R#sub[标准]], size: S(31))
  T(1402, 1840, [× 1000‰], size: S(38), anchor: "west")

  // 两支斜向箭头（汇合指向底部公式）
  draw.line(P(1072, 1858), P(1128, 1932), stroke: (paint: rgb("#47586a"), thickness: S(6)), mark: (end: "stealth", fill: rgb("#47586a"), size: S(14)))
  draw.line(P(1214, 1858), P(1158, 1932), stroke: (paint: rgb("#47586a"), thickness: S(6)), mark: (end: "stealth", fill: rgb("#47586a"), size: S(14)))

  // 底部营养级分化式：Δ = δ¹³C_con − δ¹³C_diet
  T(980, 2008, [Δ = δ¹³C#sub[消费] − δ¹³C#sub[食物]], size: S(42), weight: "bold")
})
