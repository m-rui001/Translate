// 图 5.1：质子交换膜（PEM）电解池/燃料电池的三维层状结构示意。
// 从左到右：H₂ 流场、阳极（橙）、PEM 膜、阴极（浅蓝）、O₂/水 流场；
// 顶部为外电路与灯泡，橙色箭头表示 H₂ 流入/流出，蓝色箭头表示 O₂ 与水流动。
// 原图 864 × 910 px
#set page(width: 13cm, height: 13 * 910 / 864 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 22pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 864
#let H = 910
#let CW = 13
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-g204 = rgb("#cccccc")
#let c-g163 = rgb("#a3a3a3")
#let c-g233 = rgb("#e9e9e9")
#let c-g126 = rgb("#7e7e7e")
#let c-lblue = rgb("#bcd6ed")
#let c-orange = rgb("#f4b68c")
#let c-arrow-o = rgb("#db6d00")
#let c-arrow-b = rgb("#3f90ff")
#let c-arrow-lb = rgb("#9dc0ef")
#let c-wire = rgb("#969696")
#let c-bulb = rgb("#fff1cc")

// 多边形面（像素坐标点列，闭合）
#let _face(pts, fill, stroke: 1.4pt + c-ink) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), close: true, fill: fill, stroke: stroke)
}

// 旋转椭圆采样点（像素坐标）
#let _ell-pts(cx, cy, rx, ry, n: 40) = {
  let pts = ()
  for i in range(n) {
    let t = 2 * calc.pi * i / n
    pts.push(P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
  }
  pts
}

// 细长实心箭头（由箭尾 a 指向箭尖 b；像素坐标）
#let _fat-arrow(a, b, sw: 7, hw: 22, hl: 34, color: c-arrow-o) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let bx = x1 - ux * hl
  let by = y1 - uy * hl
  // 箭头由箭杆矩形与箭头三角形组成（并成一个多边形）
  let pts = (
    (x0 + nx * sw / 2, y0 + ny * sw / 2),
    (bx + nx * sw / 2, by + ny * sw / 2),
    (bx + nx * hw / 2, by + ny * hw / 2),
    (x1, y1),
    (bx - nx * hw / 2, by - ny * hw / 2),
    (bx - nx * sw / 2, by - ny * sw / 2),
    (x0 - nx * sw / 2, y0 - ny * sw / 2),
  )
  draw.line(..pts.map(((x, y)) => P(x, y)), close: true, fill: color, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 外电路导线（绕在装置后方的大椭圆弧） ============
  let arc = ()
  for i in range(61) {
    let t = (158 + (410 - 158) * i / 60) * 1deg
    arc.push(P(497.5 + 300.5 * calc.cos(t), 309 + 211 * calc.sin(t)))
  }
  draw.line(..arc, stroke: 1.3pt + c-wire)

  // ============ 流场顶面（阶梯状沟槽，位于装置后上方） ============
  // 左侧 H₂ 流场顶面主体与沟槽台阶（按原图轮廓逐块描绘）
  _face(((316, 260), (221, 388), (291, 388), (313, 358), (308, 342), (316, 337)), c-g204)
  _face(((334, 237), (322, 252), (326, 333), (333, 331), (326, 358), (353, 358),
    (365, 341), (331, 339), (350, 313), (345, 296), (353, 292), (353, 237)), c-g204)
  _face(((389, 237), (363, 237), (363, 287), (368, 285), (386, 264), (381, 249), (389, 245)), c-g204)
  _face(((400, 263), (424, 263), (443, 237), (399, 237), (399, 240), (406, 238)), c-g204)
  _face(((364, 311), (388, 311), (401, 293), (369, 293)), c-g204)
  // 沟槽内壁（深灰）与侧壁（中灰）
  _face(((421, 267), (399, 267), (394, 285), (392, 284), (389, 272), (389, 289), (405, 289)), c-g126)
  _face(((385, 315), (363, 315), (358, 333), (354, 322), (354, 337), (369, 337)), c-g126)
  _face(((311, 367), (294, 390), (294, 692), (311, 677)), c-g163)
  _face(((348, 362), (325, 362), (321, 378), (315, 363), (323, 675), (331, 387)), c-g126)

  // ============ 各功能层的顶面（向右上方倾斜的平行四边形） ============
  // 阳极支撑层（中灰）
  _face(((483, 236), (446, 240), (337, 386), (372, 385)), c-g163)
  // 阳极（橙）
  _face(((522, 236), (487, 237), (376, 386), (410, 386)), c-orange)
  // PEM 膜（浅灰白）
  _face(((561, 236), (525, 238), (414, 386), (451, 383)), c-g233)
  // 阴极（浅蓝）
  _face(((601, 236), (563, 239), (453, 386), (490, 385)), c-lblue)
  // 阴极支撑层（中灰）
  _face(((639, 235), (605, 237), (494, 386), (529, 385)), c-g163)
  // 右侧 O₂ 流场顶面
  _face(((756, 235), (685, 235), (572, 386), (642, 386)), c-g204)
  _face(((641, 239), (533, 385), (531, 400), (547, 374), (550, 385), (641, 259)), c-g126)

  // ============ 各层正面（竖直矩形）与右侧面 ============
  // 最左 H₂ 流场块正面
  _face(((216, 392), (290, 392), (290, 694), (216, 694)), c-g204)
  // 阳极支撑层 / 阳极 / PEM / 阴极 / 阴极支撑层
  _face(((335, 391), (369, 391), (369, 697), (335, 697)), c-g163)
  _face(((373, 391), (408, 391), (408, 696), (373, 696)), c-orange)
  _face(((412, 391), (449, 391), (449, 696), (412, 696)), c-g233)
  _face(((453, 391), (488, 391), (488, 696), (453, 696)), c-lblue)
  _face(((492, 391), (527, 391), (527, 697), (492, 697)), c-g163)
  // 右侧 O₂ 流场块的正面（左缘带三个凹槽）
  _face(((531, 390), (641, 390), (641, 696), (531, 696)), c-g204)
  // 三个凹槽（中灰底色）
  _face(((531, 463), (570, 463), (570, 501), (531, 501)), c-g163)
  _face(((531, 539), (570, 539), (570, 584), (531, 584)), c-g163)
  _face(((531, 616), (570, 616), (570, 659), (531, 659)), c-g163)
  // 最右侧面（斜向右下的平行四边形）
  _face(((641, 390), (756, 235), (756, 543), (641, 669)), c-g204)

  // ============ 气体/水流动箭头 ============
  // H₂ 入口：三条橙色箭头由上方进入左侧流场沟槽
  _fat-arrow((321, 253), (321, 375), sw: 8, hw: 24, hl: 40)
  _fat-arrow((358, 208), (358, 330), sw: 8, hw: 24, hl: 40)
  _fat-arrow((394, 160), (394, 281), sw: 8, hw: 24, hl: 40)
  // H₂ 出口：底部一条橙色箭头向下
  _fat-arrow((318.5, 633), (318.5, 755), sw: 8, hw: 24, hl: 40)
  // O₂ 入口：右上方浅蓝箭头斜向进入右侧流场
  _fat-arrow((690, 178), (661, 244), sw: 9, hw: 24, hl: 30, color: c-arrow-lb)
  // 水/氧在右侧流场凹槽内输运：四条亮蓝箭头斜向左下
  _fat-arrow((545, 380), (517, 445), sw: 9, hw: 26, hl: 32, color: c-arrow-b)
  _fat-arrow((542, 478), (514, 544), sw: 9, hw: 26, hl: 32, color: c-arrow-b)
  _fat-arrow((540, 559), (512, 624), sw: 9, hw: 26, hl: 32, color: c-arrow-b)
  _fat-arrow((541, 630), (513, 695), sw: 9, hw: 26, hl: 32, color: c-arrow-b)

  // ============ 顶部灯泡（外电路负载） ============
  // 玻璃泡（淡黄椭圆）
  draw.line(.._ell-pts(507, 55, 27, 32), close: true, fill: c-bulb, stroke: 1.6pt + c-ink)
  // 灯丝（两条折线）
  draw.line(..((492, 88), (491, 72), (494, 59), (502, 50), (509, 52), (511, 60),
    (504, 64), (500, 74), (503, 88)).map(((x, y)) => P(x, y)), stroke: 1.4pt + c-ink)
  draw.line(P(511, 60), P(515, 74), P(513, 88), stroke: 1.4pt + c-ink)
  // 灯座（圆角灰色矩形）
  draw.rect(P(492, 90), P(523, 121), radius: 7 * u, fill: c-g163, stroke: 1.6pt + c-ink)

  // ============ 文字标注与指引线 ============
  draw.content(P(334, 178), text(size: 22pt)[H#sub[2]], anchor: "center")
  draw.content(P(490, 145), text(size: 22pt)[阳极], anchor: "center")
  draw.content(P(733, 165), text(size: 22pt)[O#sub[2]], anchor: "center")
  // Anode 指引线（竖直指向堆叠顶部）
  draw.line(P(490, 172), P(490, 200), stroke: 1.2pt + c-ink)
  // Water 指引线（水平）
  draw.line(P(645, 656), P(688, 656), stroke: 1.5pt + c-ink)
  draw.content(P(757, 656), text(size: 22pt)[水], anchor: "center")
  // 底部各层名称与竖直指引线
  draw.line(P(253.5, 696), P(253.5, 822), stroke: 1.2pt + c-ink)
  draw.line(P(431.5, 698), P(431.5, 822), stroke: 1.2pt + c-ink)
  draw.line(P(471, 698), P(471, 732), stroke: 1.2pt + c-ink)
  draw.line(P(642.5, 691), P(642.5, 821), stroke: 1.2pt + c-ink)
  draw.content(P(176, 847), text(size: 22pt)[H#sub[2]流场], anchor: "center")
  draw.content(P(426, 845), text(size: 22pt)[PEM], anchor: "center")
  draw.content(P(525, 765), text(size: 22pt)[阴极], anchor: "center")
  draw.content(P(680, 847), text(size: 22pt)[O#sub[2]流场], anchor: "center")
})
