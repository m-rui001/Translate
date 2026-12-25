// =====================================================================
// 图 7.10 —— 纳米压痕/切削几何示意：(a) 样品截面与压头；(b) 三维样品板与 (0001) 面迹
// 原图：figures/fig_7_10.png（1018×370 px）
// (a) 灰色样品矩形，底边中点为压头尖端位置，与水平成 45° 的 (0001) 迹线；
//     左下角坐标系（⊙ [1̄120]，箭头 [1̄100]、[0001]）。
// (b) 透视板状样品（顶面/前面/右面），虚线表示内部隐藏棱与 (0001) 迹线，
//     左下深色楔形压头、波前弧线、位错符号与 45° 角标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1018
#let H = 370
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "en")

#let ink = rgb("#1a1a1a")
#let grey-fill = rgb("#e9e9e9")

// 折线 / 多边形
#let poly(pts, fill: none, stroke: ink + 1.2pt, closed: false) = {
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), close: closed, fill: fill, stroke: stroke)
}
// 实心三角箭头（tip 处指向 dir 方向）
#let tri(tip, dir, len, hw, c: ink) = {
  let n = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let ux = dir.at(0) / n
  let uy = dir.at(1) / n
  let bx = tip.at(0) - ux * len
  let by = tip.at(1) - uy * len
  let qx = -uy * hw
  let qy = ux * hw
  draw.line(
    P(tip.at(0), tip.at(1)), P(bx - qx, by - qy), P(bx + qx, by + qy),
    close: true, fill: c, stroke: c + 0.3pt,
  )
}
// 单箭头（杆 + 三角头）
#let arrow(a, b, th: 1.4pt, head: 11, hw: 4.5, c: ink) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(a.at(0), a.at(1)), P(b.at(0) - ux * head * 0.8, b.at(1) - uy * head * 0.8), stroke: c + th)
  tri(b, (dx, dy), head, hw, c: c)
}
// 文本
#let txt(x, y, body, size: 12pt, anchor: "center", weight: "regular", style: "normal", rot: 0deg, fill: ink) = {
  if rot == 0deg {
    draw.content(P(x, y), text(size: size, weight: weight, style: style, fill: fill)[#body], anchor: anchor)
  } else {
    draw.content(
      P(x, y),
      box(rotate(rot, reflow: true, text(size: size, weight: weight, style: style, fill: fill)[#body])),
      anchor: anchor,
    )
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =========================== (a) 截面示意 ===========================
  txt(32, 34, [(a)], size: 15pt, weight: "bold")
  // 样品矩形
  draw.rect(P(78, 15), P(494, 269), fill: grey-fill, stroke: rgb("#555555") + 1.6pt)
  txt(286, 50, [样品], size: 12.5pt, weight: "bold")
  // (0001) 迹线：自底边 (228, 269) 到 (377, 126)
  draw.line(P(228, 269), P(377, 126), stroke: rgb("#3a3a3a") + 1.6pt)
  // (0001) 标签（沿线旋转 -44°）
  txt(307, 152, [(0001)], size: 11.5pt, rot: -44deg)
  // 45° 双向弧形箭头（位于迹线与底边之间）
  // 以底边顶点 (228,269) 为圆心、半径 58 的圆弧，张角从 -42°（迹线方向）到 -4°（底边方向）
  let arc45 = ()
  for k in range(0, 17) {
    let a = (-42 + k * 2.375) * 1deg
    arc45.push((228 + 58 * calc.cos(a), 269 + 58 * calc.sin(a)))
  }
  draw.line(..arc45.map(q => P(q.at(0), q.at(1))), stroke: rgb("#222222") + 1.4pt)
  // 两端箭头：上端沿弧切向指向迹线，下端沿切向指向底边
  let a-top = arc45.first()
  let a-top2 = arc45.at(1)
  tri((a-top.at(0), a-top.at(1)), (a-top.at(0) - a-top2.at(0), a-top.at(1) - a-top2.at(1)), 10, 4, c: rgb("#222222"))
  let a-bot = arc45.last()
  let a-bot2 = arc45.at(arc45.len() - 2)
  tri((a-bot.at(0), a-bot.at(1)), (a-bot.at(0) - a-bot2.at(0), a-bot.at(1) - a-bot2.at(1)), 10, 4, c: rgb("#222222"))
  txt(323, 236, [45°], size: 11pt)
  // 压头（黑色三角形）
  poly(((228, 271), (193, 356), (265, 356)), fill: rgb("#1c1c1c"), stroke: rgb("#1c1c1c") + 1.2pt, closed: true)
  txt(286, 327, [压头], size: 12pt, weight: "bold")
  // 左下坐标系：⊙ 表示 [1̄120] 方向垂直纸面向外
  draw.circle(P(77, 266), radius: 11.5 * u, fill: white, stroke: rgb("#111111") + 2.6pt)
  draw.circle(P(77, 266), radius: 4.2 * u, fill: rgb("#111111"), stroke: none)
  txt(48, 306, [$\[overline(1)overline(1)20\]$], size: 11.5pt)
  // [1̄100] 箭头（指向右上）
  arrow((82, 259), (104, 226), th: 2.0pt, head: 11, hw: 4.8)
  txt(150, 236, [$\[overline(1)100\]$], size: 11.5pt)
  // [0001] 箭头（指向右下）
  arrow((82, 273), (104, 309), th: 2.0pt, head: 11, hw: 4.8)
  txt(150, 316, [[0001]], size: 11.5pt)

  // =========================== (b) 三维样品 ===========================
  txt(545, 32, [(b)], size: 15pt, weight: "bold")

  // 板体三面填色（按原图灰度）
  let c-top = rgb("#dcdcdc")
  let c-front = rgb("#d2d2d2")
  let c-side = rgb("#b9b9b9")
  // 前面：上边 (537,189)–(878,172)，下边 y=249
  poly(((537, 189), (878, 172), (880, 249), (537, 249)), fill: c-front, stroke: rgb("#7a7a7a") + 1.3pt, closed: true)
  // 右面：(1007,61)–(1007,121)–(880,249)–(878,172)
  poly(((1007, 61), (1007, 121), (880, 249), (878, 172)), fill: c-side, stroke: rgb("#7a7a7a") + 1.3pt, closed: true)
  // 顶面：(664,61)–(1007,61)–(878,172)–(537,189)
  poly(((664, 61), (1007, 61), (878, 172), (537, 189)), fill: c-top, stroke: rgb("#7a7a7a") + 1.3pt, closed: true)

  // 内部隐藏棱（点线）
  let dotline = (paint: rgb("#8f8f8f"), thickness: 1.3pt, dash: (1.6pt, 2.6pt))
  draw.line(P(664, 61), P(664, 119), stroke: dotline)
  draw.line(P(664, 119), P(1007, 119), stroke: dotline)
  draw.line(P(664, 119), P(537, 247), stroke: dotline)

  // (0001) 面迹：两条平行虚线段（斜率约 -0.44）
  let dashgrey = (paint: rgb("#9d9d9d"), thickness: 1.6pt, dash: (5pt, 4.5pt))
  draw.line(P(690, 183.5), P(985, 61), stroke: dashgrey)
  draw.line(P(690, 240.5), P(945, 128.5), stroke: dashgrey)
  // (0001) 标签（沿虚线方向旋转：屏幕向右上，需逆时针 -22.4°）
  txt(856, 146, [(0001)], size: 11pt, rot: -22.4deg, fill: rgb("#333333"))

  // 波前弧线（近压头处的两条 "((" 弧）
  for (r, c) in ((21, 2.4pt), (35, 2.8pt)) {
    let pts = ()
    // 圆心取压头尖附近 (670, 224)，张角 -55°…+40°
    for k in range(0, 15) {
      let a = (-55 + k * 6.8) * 1deg
      pts.push((670 + r * calc.cos(a), 218 + r * calc.sin(a)))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: rgb("#555555") + c)
  }

  // 位错符号 1：倾斜粗弧线（(735,165)→(737,225)，略向右弯）
  draw.line(P(735, 165), P(739, 195), P(737, 225), stroke: rgb("#3c3c3c") + 3.4pt)
  // 位错符号 2：竖粗线 (782,145)→(782,201) + 指向右的滑移箭头
  draw.line(P(782, 145), P(782, 201), stroke: rgb("#3c3c3c") + 3.4pt)
  draw.line(P(770, 172), P(795, 174), stroke: rgb("#3c3c3c") + 2.0pt)
  tri((803, 174.5), (1, 0.1), 9, 4.2, c: rgb("#3c3c3c"))

  // 45° 双向箭头（虚线下方至前面底边附近）
  arrow((735, 227), (748, 243), th: 2.6pt, head: 9, hw: 4.5, c: rgb("#3c3c3c"))
  arrow((748, 243), (735, 227), th: 2.6pt, head: 9, hw: 4.5, c: rgb("#3c3c3c"))
  txt(779, 233, [45°], size: 9pt)

  // 压头楔块（深灰色三维楔形）
  poly(((553, 275), (672, 225), (676, 278), (560, 278)), fill: rgb("#3a3a3a"), stroke: rgb("#222222") + 1.0pt, closed: true)
  poly(((553, 275), (676, 278), (671, 318), (556, 318)), fill: rgb("#262626"), stroke: rgb("#1a1a1a") + 1.0pt, closed: true)
})
