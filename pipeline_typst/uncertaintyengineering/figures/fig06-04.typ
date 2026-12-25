// =====================================================================
// 图 6.4 —— 三个桁架实例的杆件截面积/应力灰度分布 (a)
// 原图：figures/fig06-04.png（997×245）
// 说明：左图为均匀细杆（带白节点圆与载荷箭头），中/右图为灰度编码杆件
//       （深色=粗/大值，浅色=细/小值，灰色波浪线为屈曲/细杆示意）；
//       右侧附 0~300 灰度色标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 997
#let H = 245
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm + 0.35 * 1cm, height: H * u * 1cm + 0.50 * 1cm + 0.35 * 1cm, margin: 0.43cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))

// 顶部三角形桁架（局部坐标）
#let nodes = ((10, 38), (110, 34), (210, 34), (310, 38), (58, 92), (158, 92), (258, 92),
  (108, 146), (208, 146), (158, 200))
#let members = ((0, 1), (1, 2), (2, 3), (0, 4), (1, 4), (1, 5), (2, 5), (2, 6), (3, 6),
  (4, 5), (5, 6), (4, 7), (5, 7), (5, 8), (6, 8), (7, 8), (7, 9), (8, 9), (5, 9))

// 杆件灰度/粗细（中图）
#let gray-member(a, b, level, ox, oy, style) = {
  let p = (ox + a.at(0), oy + a.at(1))
  let q = (ox + b.at(0), oy + b.at(1))
  let w = 1.2 + level * 5.1
  let g = int(210 - level * 190)
  ln(p, q, t: w, paint: rgb(g, g, g))
}
// 灰色波浪线（细杆/屈曲）
#let wavy(a, b, ox, oy, amp: 6) = {
  let p = (ox + a.at(0), oy + a.at(1))
  let q = (ox + b.at(0), oy + b.at(1))
  let pts = ()
  for i in range(0, 40) {
    let t = i / 39
    let x = p.at(0) + (q.at(0) - p.at(0)) * t
    let y = p.at(1) + (q.at(1) - p.at(1)) * t + amp * calc.sin(t * 3 * calc.pi * 2)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: st(0.9pt, rgb("#a8a8a8")))
}

#let panel(ox, mode) = {
  let oy = 16
  if mode == "a" {
    // 均匀深灰粗杆
    for (ia, ib) in members {
      ln((ox + nodes.at(ia).at(0), oy + nodes.at(ia).at(1)), (ox + nodes.at(ib).at(0), oy + nodes.at(ib).at(1)),
        t: 5.5pt, paint: rgb("#8a8a8a"))
    }
    for (nx, ny) in nodes {
      draw.circle(P(ox + nx, oy + ny), radius: 9 * u, fill: white, stroke: st(0.9pt, rgb("#555555")))
      draw.circle(P(ox + nx, oy + ny), radius: 3 * u, fill: rgb("#bcbcbc"), stroke: none)
    }
    // 斜向浅灰箭头
    draw.line(P(ox + 144, oy + 214), P(ox + 112, oy + 178), stroke: st(2pt, rgb("#d0d0d0")), mark: (end: "stealth", fill: rgb("#d0d0d0"), scale: 0.55))
  } else {
    // 水平细灰连线（上层被动态）
    for (ia, ib) in ((0, 1), (1, 2), (2, 3), (4, 5), (5, 6), (4, 7), (5, 7), (5, 8), (6, 8), (7, 9), (8, 9)) {
      ln((ox + nodes.at(ia).at(0), oy + nodes.at(ia).at(1) - 1), (ox + nodes.at(ib).at(0), oy + nodes.at(ib).at(1) - 1),
        t: 2.6pt, paint: rgb("#777777"))
    }
    // 后层波浪线（细/屈曲杆）
    for (ia, ib) in ((0, 4), (1, 5), (2, 6), (3, 6)) {
      wavy(nodes.at(ia), nodes.at(ib), ox, oy, amp: 5)
    }
    // 前层粗黑/深灰杆
    let levels = ((0, 4, 0.95), (4, 7, 0.8), (7, 9, 0.6), (8, 9, 0.5), (1, 4, 0.85), (2, 3, 0.7),
      (4, 5, 0.9), (5, 6, 0.9), (5, 7, 0.45), (5, 8, 0.4), (2, 5, 0.55), (1, 2, 0.2))
    for (ia, ib, lv) in levels {
      gray-member(nodes.at(ia), nodes.at(ib), lv, ox, oy, mode)
    }
    // 节点（深灰实心）
    for (nx, ny) in nodes {
      draw.circle(P(ox + nx, oy + ny), radius: 8 * u, fill: rgb("#3a3a3a"), stroke: none)
    }
  }
  txt(ox + 160, 234, [(a)], size: 13pt)
}

// 色标
#let colorbar(ox) = {
  let y0 = 20
  let y1 = 212
  for k in range(30) {
    let t = k / 29
    let g = int(245 - t * 235)
    let ya = y1 - t * (y1 - y0)
    let yb = y1 - (t + 1 / 29) * (y1 - y0)
    draw.rect(P(ox, ya), P(ox + 28, yb + 1), fill: rgb(g, g, g), stroke: none)
  }
  for (v, label) in ((300, "300"), (200, "200"), (100, "100"), (0, "0")) {
    let yy = y1 - v / 320 * (y1 - y0) + 4
    txt(ox + 46, yy, label, size: 12.5pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(0, "a")
  panel(330, "b")
  colorbar(668)
  panel(742, "b")
  colorbar(962)
})
