// =====================================================================
// 图 4.40 —— 基于本体的 CAD 几何点/拓扑关系网络与三维夹具模型
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-40.png（977×456 px）
// (a) 本体实例网络：墙、owl:Thing、有序列表、长度度量、笛卡尔点/有序列表、
//     派生笛卡尔、派生二维点 1–4、三维点（2083854…）及三个坐标点 X/Y/Z=0.0；
// (b) 夹具三维 CAD 模型（灰阶示意）及表面点云。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 977
#set page(width: 14cm, height: 456 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-box = rgb("#ededed")
#let c-box2 = rgb("#d8d8d8")
#let c-gray = rgb("#9a9a9a")

// 本体实例节点：灰底圆角框 + 左上小图标 + 文字行
#let node(x0, y0, x1, y1, lines, icon: "circle") = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 4 * u, fill: c-box, stroke: 0.8pt + c-gray)
  // 左上角小图标
  if icon == "circle" {
    draw.circle(P(x0 + 16, y0 + 14), radius: 7 * u, fill: rgb("#2a2a2a"), stroke: none)
    draw.line(P(x0 + 10, y0 + 8), P(x0 + 19, y0 + 8), stroke: 0.8pt + c-ink)
    draw.line(P(x0 + 14.5, y0 + 3), P(x0 + 14.5, y0 + 12), stroke: 0.8pt + c-ink)
  } else {
    draw.line(..((x0 + 16, y0 + 4), (x0 + 24, y0 + 14), (x0 + 16, y0 + 24), (x0 + 8, y0 + 14)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#2a2a2a"), stroke: none)
  }
  for (i, s) in lines.enumerate() {
    draw.content(P(x0 + 32, y0 + 14 + i * 17), text(size: 8.5pt)[#s], anchor: "west")
  }
}

// 空心三角箭头（指向 xb,yb，从 xa,ya）
#let tri-arrow(xa, ya, xb, yb, dashed: true, size: 7) = {
  let dx = xb - xa
  let dy = yb - ya
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let hx = xb - ux * size
  let hy = yb - uy * size
  let st = if dashed {
    (paint: c-gray, thickness: 0.7pt, dash: (3pt, 3pt))
  } else {
    0.8pt + c-gray
  }
  draw.line(P(xa, ya), P(hx, hy), stroke: st)
  draw.line(
    ..((xb, yb), (hx - uy * size * 0.65, hy + ux * size * 0.65), (hx + uy * size * 0.65, hy - ux * size * 0.65)).map(p => P(p.at(0), p.at(1))),
    close: true, fill: white, stroke: 0.8pt + c-gray,
  )
}

#canvas({
  draw.rect(P(0, 0), P(977, 456), fill: white, stroke: none)

  // ===================== (a) 本体实例网络 =====================
  // 节点
  node(14, 39, 80, 66, ("墙",))
  node(122, 37, 220, 67, ("owl:Thing",))
  node(120, 96, 228, 124, ("有序列表",))
  node(23, 137, 142, 168, ("长度度量",))
  node(108, 199, 243, 246, ("笛卡尔点", "有序列表"))
  node(240, 51, 373, 90, ("派生", "笛卡尔"))
  node(406, 110, 532, 150, ("派生二维点", "1"), icon: "diamond")
  node(406, 163, 532, 203, ("派生三维点", "2"), icon: "diamond")
  node(406, 222, 532, 262, ("派生三维点", "3"), icon: "diamond")
  node(406, 277, 532, 316, ("派生二维点", "4"), icon: "diamond")
  node(183, 285, 312, 324, ("三维点", "2083854…"), icon: "diamond")
  node(28, 362, 160, 396, ("三维点", "X = 0.0"), icon: "diamond")
  node(185, 362, 316, 396, ("三维点", "Y = 0.0"), icon: "diamond")
  node(343, 362, 473, 396, ("三维点", "Z = 0.0"), icon: "diamond")

  // 连线（虚线 + 空心箭头）
  tri-arrow(55, 66, 150, 96)               // 墙 → 有序列表
  tri-arrow(170, 67, 152, 96)              // owl:Thing → 有序列表
  tri-arrow(165, 124, 168, 198, dashed: false) // 有序列表 → 笛卡尔点
  tri-arrow(108, 168, 150, 200)            // 长度度量 → 笛卡尔点
  tri-arrow(252, 90, 205, 198)             // 派生笛卡尔 → 笛卡尔点
  tri-arrow(305, 90, 450, 110)             // 派生笛卡尔 → 派生二维点 1
  tri-arrow(300, 90, 442, 163)             // → 2
  tri-arrow(295, 90, 450, 222)             // → 3
  tri-arrow(290, 90, 450, 277)             // → 4
  tri-arrow(180, 246, 215, 285)            // 笛卡尔点 → 三维点
  tri-arrow(430, 203, 305, 292)            // 2 → 三维点
  tri-arrow(430, 262, 305, 300)            // 3 → 三维点
  tri-arrow(430, 316, 310, 306)            // 4 → 三维点
  tri-arrow(238, 324, 130, 362)            // 三维点 → X
  tri-arrow(246, 324, 260, 362)            // 三维点 → Y
  tri-arrow(268, 324, 385, 362)            // 三维点 → Z

  draw.content(P(270, 430), text(size: 12pt)[(a)], anchor: "center")

  // ===================== (b) 三维夹具 CAD 模型（灰阶示意） =====================
  // 底座与立板
  draw.line(..((610, 230), (760, 180), (890, 210), (890, 260), (760, 230), (610, 290)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c8c8c8"), stroke: 1.0pt + rgb("#6a6a6a"))
  draw.line(..((610, 230), (610, 290), (760, 340), (890, 310), (890, 260), (760, 230)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#a8a8a8"), stroke: 1.0pt + rgb("#6a6a6a"))
  draw.line(..((610, 230), (760, 180), (890, 210), (760, 230)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#dcdcdc"), stroke: 0.9pt + rgb("#6a6a6a"))
  // 上部立耳
  draw.line(..((700, 150), (820, 120), (850, 135), (850, 215), (820, 225), (700, 250)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d0d0d0"), stroke: 1.0pt + rgb("#6a6a6a"))
  // 中间开口
  draw.line(..((730, 185), (790, 170), (790, 225), (730, 240)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#8f8f8f"), stroke: 0.8pt + rgb("#5a5a5a"))
  // 圆孔（上下两个，椭圆近似）
  draw.circle(P(770, 160), radius: 10 * u, fill: rgb("#f4f4f4"), stroke: 0.9pt + rgb("#6a6a6a"))
  draw.circle(P(770, 258), radius: 12 * u, fill: rgb("#f4f4f4"), stroke: 0.9pt + rgb("#6a6a6a"))
  draw.circle(P(660, 250), radius: 8 * u, fill: rgb("#f4f4f4"), stroke: 0.8pt + rgb("#6a6a6a"))
  // 边缘散点（点云）
  let dots = ((615, 225), (625, 260), (650, 215), (700, 195), (735, 180), (800, 165), (835, 175), (880, 250), (855, 285), (820, 300), (760, 310), (700, 300), (640, 285), (770, 118), (810, 150), (842, 205), (730, 228))
  for (i, p) in dots.enumerate() {
    draw.circle(P(p.at(0), p.at(1)), radius: 2.4 * u, fill: rgb("#222222"), stroke: none)
  }
  draw.content(P(900, 430), text(size: 12pt)[(b)], anchor: "center")
})
