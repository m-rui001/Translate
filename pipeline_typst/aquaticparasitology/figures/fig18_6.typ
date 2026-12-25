// =====================================================================
// 图 18.6 —— 寄生虫对宿主相互作用的三种效应途径：直接效应（Direct
// effect）、性状介导间接效应（TMIME）与密度介导间接效应（DMIE）
// 原图：figures/fig18_6.png（1250 × 918 px）
//   · 左栏 Direct effect：宿主内竞争——灰色大圆（入侵或本地宿主）内含
//     本地寄生虫（紫）与外来寄生虫（黄），下行箭头到两寄生虫共存竞争；
//   · 中栏 TMIME（Trait-Mediated Indirect Effect）：寄生虫调节宿主性状
//     （如免疫），使本地宿主（绿圆）与入侵宿主（绿方）之间寄生虫数量
//     与适合度改变，进而影响宿主—资源关系；
//   · 右栏 DMIE（Density-Mediated Indirect Effect）：寄生虫通过致死
//     改变宿主密度，标“R.I.P.”的灰色/淡绿圆表示死亡宿主，入侵寄生虫
//     随宿主死亡释放，改变群落组成；
//   · 绿色 = 本地宿主；灰色 = 入侵或本地宿主；紫 = 本地寄生虫；黄 = 外来寄生虫。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1160
#let u = 10.0 / W
#let S(x) = x * u * 1cm
#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(32), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(32), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

#let green = rgb("#8ccf72")
#let pale = rgb("#cfe8b8")
#let grey = rgb("#bdbdbd")
#let purp = rgb("#6b4a9e")
#let yel = rgb("#f7e04a")
#let gcirc(x, y, r: 36, fill: green, th: 3.4) = draw.circle(P(x, y), radius: S(r), fill: fill, stroke: (paint: black, thickness: S(th)))
#let dot(x, y, col, r: 17) = draw.circle(P(x, y), radius: S(r), fill: col, stroke: (paint: black, thickness: S(2.6)))
#let sq(x, y, h: 48) = draw.rect(P(x - h, y - h), P(x + h, y + h), fill: green, stroke: (paint: black, thickness: S(3.4)))
// 向下的直箭头
#let darrow(x, y0, y1, th: 4, hl: 26, hw: 12) = {
  draw.line(P(x, y0), P(x, y1 - hl), stroke: (paint: black, thickness: S(th)))
  draw.line(P(x, y1), P(x - hw, y1 - hl), P(x + hw, y1 - hl), close: true, fill: black, stroke: none)
}
// 弧线箭头（从 a0 到 a1，屏幕角 0=东，-90=北；此处用 y 向下坐标：point=(cx+rx cos a, cy+ry sin a)，a 以度计）
#let arcarrow(cx, cy, rx, ry, a0, a1) = {
  let pts = ()
  let n = 24
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: S(3.4)))
  let a = a1 * 1deg
  let ex = cx + rx * calc.cos(a); let ey = cy + ry * calc.sin(a)
  let tx = -rx * calc.sin(a); let ty = ry * calc.cos(a)
  let sgn = if a1 >= a0 { 1 } else { -1 }
  let tl = calc.sqrt(tx * tx + ty * ty)
  let dx = sgn * tx / tl; let dy = sgn * ty / tl
  let hl = 22; let hw = 10
  draw.line(P(ex, ey), P(ex - dx * hl + dy * hw, ey - dy * hl - dx * hw),
            P(ex - dx * hl - dy * hw, ey - dy * hl + dx * hw), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 分栏线 =====================
  for x in (341, 435, 869, 1250) { draw.line(P(x, 0), P(x, 800), stroke: (paint: black, thickness: S(4))) }
  draw.line(P(0, 66), P(W, 66), stroke: (paint: black, thickness: S(4)))
  T(172, 33, [直接效应], size: S(38), weight: "bold")
  T(613, 33, [性状介导 TMIME], size: S(34), weight: "bold")
  T(1030, 33, [密度介导 DMIE], size: S(34), weight: "bold")

  // ===================== Direct effect =====================
  T(182, 140, [宿主体内竞争], size: S(35))
  // 上：单一宿主内的本地寄生虫
  gcirc(177, 300, r: 114, fill: grey); dot(177, 300, purp, r: 24)
  darrow(180, 410, 470)
  // 下：本地与外来寄生虫共存竞争
  gcirc(177, 560, r: 114, fill: grey)
  dot(102, 562, purp, r: 24); dot(252, 565, yel, r: 24)
  draw.line(P(150, 563), P(205, 563), stroke: (paint: black, thickness: S(3.4)))
  draw.line(P(150, 563), P(170, 553), P(170, 573), close: true, fill: black, stroke: none)
  draw.line(P(205, 563), P(185, 553), P(185, 573), close: true, fill: black, stroke: none)

  // ===================== TMIME =====================
  T(640, 130, [宿主性状调节], size: S(35))
  T(640, 175, [（如免疫）], size: S(35))
  // 上：寄生虫在本地宿主与入侵宿主间传递
  for p in ((612, 225), (584, 265), (660, 240), (706, 228)) { dot(p.at(0), p.at(1), purp, r: 18) }
  arcarrow(662, 430, 175, 135, 205, 340)
  gcirc(528, 386, r: 41); dot(528, 386, purp, r: 15)
  sq(784, 380, h: 48)
  for (dx, dy) in ((-21, -21), (21, -21), (-21, 21), (21, 21)) { dot(784 + dx, 380 + dy, purp, r: 15) }
  darrow(647, 455, 500)
  // 下：宿主性状改变后，寄生虫数量/适合度变化
  for p in ((612, 557), (584, 596), (660, 550), (706, 540)) { dot(p.at(0), p.at(1), purp, r: 18) }
  arcarrow(662, 760, 175, 135, 205, 340)
  gcirc(528, 693, r: 41); dot(528, 693, purp, r: 15)
  // 爆炸形（性状变化后的宿主）内含外来寄生虫
  let pts = ()
  for i in range(0, 24) {
    let a = i * 15deg
    let rr = if calc.rem(i, 2) == 0 { 52 } else { 40 }
    pts.push(P(772 + rr * calc.cos(a), 693 + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: green, stroke: (paint: black, thickness: S(3.2)))
  dot(772, 693, yel, r: 18)

  // ===================== DMIE =====================
  T(1035, 128, [宿主密度改变], size: S(35))
  T(1035, 172, [（因死亡）], size: S(35))
  // 上：宿主种群（部分带本地寄生虫）
  for p in ((1051, 239), (1221, 219), (1159, 278), (988, 317), (926, 381), (1028, 403), (1159, 390)) {
    gcirc(p.at(0), p.at(1), r: 30); dot(p.at(0), p.at(1), purp, r: 15)
  }
  gcirc(1085, 335, r: 30)
  darrow(1056, 465, 518)
  // 下：R.I.P. 死亡宿主（淡色）与存活宿主
  let rip(x, y, col, r: 34) = {
    draw.circle(P(x, y), radius: S(r), fill: pale, stroke: (paint: rgb("#9a9a9a"), thickness: S(3)))
    T(x, y - r - 12, [死亡], size: S(19), fill: rgb("#9a9a9a"), weight: "bold")
  }
  rip(1047, 579, yel, r: 33); dot(1047, 579, yel, r: 16)
  rip(1161, 636, yel, r: 33); dot(1161, 636, yel, r: 16)
  rip(946, 736, yel, r: 33); dot(946, 736, yel, r: 16)
  rip(1107, 699, yel, r: 33); dot(1107, 699, yel, r: 16)
  rip(1221, 665, yel, r: 40); dot(1221, 665, yel, r: 17)
  // 存活宿主
  gcirc(1011, 670, r: 30)
  gcirc(1153, 744, r: 30); dot(1153, 744, purp, r: 15)
  gcirc(1068, 778, r: 30)

  // ===================== 底部图例 =====================
  // 爆炸形（本地宿主）
  let pts2 = ()
  for i in range(0, 24) {
    let a = i * 15deg
    let rr = if calc.rem(i, 2) == 0 { 38 } else { 28 }
    pts2.push(P(70 + rr * calc.cos(a), 1075 + rr * calc.sin(a)))
  }
  draw.line(..pts2, close: true, fill: green, stroke: (paint: black, thickness: S(3)))
  sq(135, 1075, h: 25)
  gcirc(205, 1075, r: 27)
  T(252, 1063, [本地], size: S(34), anchor: "west"); T(252, 1100, [宿主], size: S(34), anchor: "west")
  draw.circle(P(435, 1075), radius: S(30), fill: grey, stroke: (paint: black, thickness: S(3.4)))
  T(480, 1063, [入侵或], size: S(34), anchor: "west"); T(480, 1100, [本地宿主], size: S(34), anchor: "west")
  dot(700, 1075, purp, r: 26)
  T(745, 1063, [本地], size: S(34), anchor: "west"); T(745, 1100, [寄生虫], size: S(34), anchor: "west")
  dot(895, 1075, yel, r: 26)
  T(935, 1063, [入侵], size: S(34), anchor: "west"); T(935, 1100, [寄生虫], size: S(34), anchor: "west")
})
