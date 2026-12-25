// =====================================================================
// 图 6.1 —— 不同作动器/载荷路径布置下的三维桁架构型 (a)–(f)
// 原图：figures/fig06-01.png（998×516）
// 说明：三维桁架渲染以线框+节点圆盘示意近似（定性重绘）；
//       粗黑杆件为主动/主承载杆，细灰杆为被动态连接，顶部小灰块为作动器支座。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 998
#let H = 516
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.78 * 1cm + 0.45 * 1cm, height: H * u * 1cm + 0.78 * 1cm + 0.45 * 1cm, margin: 0.61cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 节点：小圆
#let node(x, y, r: 4.5, fill: white) = draw.circle(P(x, y), radius: r * u, fill: fill, stroke: st(0.8pt, black))
// 支座小灰块（三维作动器基座）
#let pad(x, y, w: 26, h: 11) = draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: rgb("#9a9a9a"), stroke: st(0.5pt, rgb("#555555")))
// 杆：粗黑或细灰
#let bar(a, b, w: 2.2, col: rgb("#111111")) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(w, col))

// 通用三维桁架（(b)–(f)）：boids 为粗黑杆索引集合
// 节点坐标（局部，原点在面板左上）
#let joints = (
  (16, 46),   // 0 左上支座
  (92, 18),   // 1 顶部左
  (174, 8),   // 2 顶部中
  (256, 28),  // 3 顶部右
  (96, 132),  // 4 中左
  (150, 148), // 5 中
  (196, 154), // 6 中右
  (106, 214), // 7 底左
  (176, 204), // 8 底右
)
// 全连接（细灰）
#let links = ((0, 1), (1, 2), (2, 3), (1, 4), (2, 5), (3, 6), (0, 4), (4, 5), (5, 6),
  (4, 7), (5, 7), (5, 8), (6, 8), (7, 8), (4, 6), (1, 5), (2, 6), (5, 5))
// 粗黑结构杆（默认：左下→底左→中→底右→右中→右上 + 中竖）
#let bold-links = ((0, 4), (4, 7), (7, 5), (5, 8), (8, 6), (6, 3), (2, 5))
// 顶部四块作动器支座
#let pads = ((16, 34), (92, 6), (256, 16), (338, 34))
#let pad-anchor = ((0, 0), (0, 1), (0, 3), (3, 3))

#let truss(ox, oy, bold: bold-links, hide: (), sc: 1.0) = {
  // 支座到顶部节点的细连线
  for (px, py) in pads {
    let p = (ox + px, oy + py)
    // 最近节点
    let near = if px < 40 { (ox + 16, oy + 46) } else if px < 120 { (ox + 92, oy + 18) } else if px < 300 { (ox + 256, oy + 28) } else { (ox + 300, oy + 24) }
    draw.line(P(..p), P(..near), stroke: st(0.9pt, rgb("#555555")))
    pad(p.at(0), p.at(1))
  }
  // 细灰全连接
  for (ia, ib) in links {
    let a = joints.at(ia)
    let b = joints.at(ib)
    if ia != ib {
      draw.line(P(ox + a.at(0), oy + a.at(1)), P(ox + b.at(0), oy + b.at(1)), stroke: st(0.55pt, rgb("#999999")))
    }
  }
  // 粗黑结构杆
  for (ia, ib) in bold {
    let a = joints.at(ia)
    let b = joints.at(ib)
    bar((ox + a.at(0), oy + a.at(1)), (ox + b.at(0), oy + b.at(1)), w: 2.4)
  }
  // 内部竖直杆（中间向上略倾）作为作动器
  bar((ox + 150, oy + 150), (ox + 166, oy + 40), w: 2.2)
  // 节点圆
  for (jx, jy) in joints {
    node(ox + jx, oy + jy, r: 4.5)
  }
  // 底部小灰球 + 向下小箭头（载荷）
  draw.circle(P(ox + 140, oy + 176), radius: 7 * u, fill: rgb("#8a8a8a"), stroke: st(0.5pt, rgb("#555555")))
  draw.line(P(ox + 140, oy + 184), P(ox + 140, oy + 212), stroke: st(0.9pt, rgb("#555555")), mark: (end: "stealth", fill: rgb("#555555"), scale: 0.4))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 复杂三维框架（左上）============
  // 密集线框：左塔架 + 右侧桁架
  let ox = 8
  let oy = 10
  // 左侧塔架
  let tower = ((30, 30), (96, 14), (150, 40), (60, 78), (124, 70), (176, 92), (36, 118), (102, 128),
    (158, 140), (30, 156), (90, 170), (148, 180), (78, 218), (86, 232))
  for i in range(tower.len()) {
    for j in range(i + 1, tower.len()) {
      let a = tower.at(i)
      let b = tower.at(j)
      let d = calc.sqrt((a.at(0) - b.at(0)) * (a.at(0) - b.at(0)) + (a.at(1) - b.at(1)) * (a.at(1) - b.at(1)))
      if d < 88 {
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(0.5pt, rgb("#666666")))
      }
    }
  }
  for (px, py) in tower { node(px, py, r: 3.2) }
  // 右侧桁架
  let rt = ((186, 56), (232, 34), (282, 62), (250, 96), (212, 118), (270, 128), (306, 120),
    (196, 146), (242, 160), (292, 170), (220, 190), (268, 198))
  for i in range(rt.len()) {
    for j in range(i + 1, rt.len()) {
      let a = rt.at(i)
      let b = rt.at(j)
      let d = calc.sqrt((a.at(0) - b.at(0)) * (a.at(0) - b.at(0)) + (a.at(1) - b.at(1)) * (a.at(1) - b.at(1)))
      if d < 82 {
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(0.5pt, rgb("#666666")))
      }
    }
  }
  for (px, py) in rt { node(px, py, r: 3.2) }
  txt(166, 256, [(a)], size: 13pt)

  // ============ (b)–(f) ============
  let origin = ((508, 10), (846, 10), (190, 268), (528, 268), (856, 268))
  for (k, (px, py)) in origin.enumerate() {
    // 各面板粗杆布置差异
    let bl = bold-links
    if k == 0 { bl = ((0, 4), (4, 7), (7, 5), (5, 8), (8, 6), (6, 3)) }
    if k == 1 { bl = ((0, 4), (4, 7), (7, 5), (5, 8), (8, 6), (6, 3), (1, 2)) }
    if k == 2 { bl = ((0, 4), (4, 7), (7, 5), (5, 8), (8, 6), (6, 3), (2, 5), (1, 4)) }
    if k == 3 { bl = ((0, 4), (4, 7), (7, 5), (5, 8), (8, 6), (6, 3), (2, 5), (4, 5), (5, 6)) }
    if k == 4 { bl = ((0, 4), (4, 7), (7, 5), (5, 8), (8, 6), (6, 3), (2, 5), (5, 7), (5, 6)) }
    truss(px, py, bold: bl)
    txt(px + 166, py + 252, [(#("abcdef".at(k + 1)))], size: 13pt)
  }
})
