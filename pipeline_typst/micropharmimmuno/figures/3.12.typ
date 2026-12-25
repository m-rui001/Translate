// ============================================================
// 图 3.12：化脓性链球菌（Streptococcus pyogenes）链状排列球菌
// 原图 3.12.jpg（936×650）：亮场紫色染色显微照片，淡紫背景上
// 多条长短不一的深紫色球菌链（每链 5～20 个球菌），带黑色细边框。
// 照片类图像，以矢量圆链作示意近似。
// ============================================================
#set page(width: 936pt, height: 650pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 椭圆（多边形近似）
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt) = {
  let pts = ()
  for i in range(24) {
    let t = i / 24 * 2 * calc.pi
    pts += (P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 一条球菌链：从 (x0,y0) 出发，初始方向 ang（度），共 n 个球菌，
// 间距 spacing（像素），每步方向按 curv（度）递增；r 为单个球菌半径。
#let chain(x0, y0, ang, n, spacing, curv, r, col, col2) = {
  let x = x0
  let y = y0
  let a = ang
  for i in range(n) {
    // 球菌主体：深紫圆 + 稍浅内圈 + 高光点
    draw.circle(P(x, y), radius: r * 0.82, fill: col, stroke: 0.8pt + col2)
    draw.circle(P(x - r * 0.15, y - r * 0.16), radius: r * 0.5, fill: color.lighten(col, 18%), stroke: none)
    draw.circle(P(x - r * 0.25, y - r * 0.26), radius: r * 0.2, fill: color.lighten(col2, 45%), stroke: none)
    let ar = a * calc.pi / 180
    x += spacing * 0.84 * calc.cos(ar)
    y += spacing * 0.84 * calc.sin(ar)
    a += curv
  }
}

#context canvas(length: 1pt, {
  // 淡紫背景
  draw.rect(P(0, 0), P(936, 650), fill: rgb(248, 238, 253), stroke: none)
  // 背景淡淡的染色深浅（浅粉/浅紫云雾）
  for b in (
    (160, 120, 150, 80, rgb(242, 226, 250)), (520, 90, 160, 70, rgb(250, 230, 246)),
    (760, 180, 120, 90, rgb(240, 228, 250)), (300, 360, 170, 80, rgb(250, 232, 248)),
    (660, 430, 150, 90, rgb(242, 228, 250)), (140, 520, 130, 70, rgb(244, 232, 250)),
    (820, 560, 110, 70, rgb(248, 234, 248)), (430, 560, 140, 70, rgb(246, 230, 246)),
  ) {
    oval(b.at(0), b.at(1), b.at(2), b.at(3), color.mix((b.at(4), 55%), (rgb(248, 238, 253), 45%)))
  }
  // 极淡的失焦球菌阴影（增加显微照片景深）
  for d in ((240, 180), (520, 270), (760, 420), (380, 470), (120, 300), (860, 80), (600, 590)) {
    draw.circle(P(d.at(0), d.at(1)), radius: 16, fill: color.mix((rgb(232, 208, 240), 45%), (rgb(248, 238, 253), 55%)), stroke: none)
  }

  // ===== 球菌链（按原图分布与走向布置） =====
  let c1 = rgb(84, 34, 112)
  let c2 = rgb(44, 14, 68)
  let c3 = rgb(104, 48, 132)
  let c4 = rgb(64, 24, 92)
  // 顶部与左上
  chain(66, 66, 62, 14, 17, -4.0, 8.2, c1, c2)
  chain(180, 40, 18, 17, 16, 5.2, 8.0, c3, c4)
  chain(300, 44, 74, 12, 17, -3.2, 8.4, c1, c2)
  chain(430, 26, 10, 15, 16, 4.4, 7.8, c4, c2)
  chain(600, 42, 48, 16, 17, -2.8, 8.6, c1, c2)
  chain(770, 60, 86, 13, 16, 4.8, 8.0, c3, c4)
  // 中上部
  chain(100, 158, 105, 12, 17, 3.4, 8.4, c4, c2)
  chain(390, 128, 118, 12, 17, 4.2, 8.0, c3, c4)
  chain(710, 164, 68, 11, 17, 5.0, 8.2, c4, c2)
  chain(870, 140, 126, 10, 16, -4.4, 7.8, c1, c2)
  // 中部
  chain(50, 280, 68, 15, 16, 3.4, 8.2, c1, c2)
  chain(340, 262, 92, 13, 16, 5.0, 8.0, c1, c2)
  chain(636, 298, 72, 14, 16, 4.4, 8.2, c1, c2)
  chain(796, 286, 22, 12, 17, -5.2, 7.8, c3, c4)
  // 中下部
  chain(86, 422, 84, 14, 16, -3.8, 8.4, c1, c2)
  chain(368, 392, 118, 15, 16, -4.2, 8.2, c1, c2)
  chain(838, 432, 108, 13, 17, -4.8, 8.0, c4, c2)
  // 底部
  chain(56, 566, 26, 13, 16, 4.2, 8.2, c3, c4)
  chain(330, 566, 40, 14, 16, 4.4, 8.4, c4, c2)
  chain(636, 568, 18, 15, 16, 5.0, 8.6, c3, c4)
  chain(790, 552, 62, 12, 17, -4.0, 8.0, c1, c2)

  // 少量散在的单个/成对球菌
  for d in ((126, 96, 8), (166, 102, 7.6), (320, 202, 8.2), (450, 330, 8),
    (588, 180, 7.8), (742, 220, 8.2), (920, 360, 8), (300, 470, 8.2),
    (400, 502, 7.8), (750, 500, 8), (110, 610, 8), (560, 610, 8.2),
    (246, 306, 7.6), (694, 356, 8)) {
    draw.circle(P(d.at(0), d.at(1)), radius: d.at(2), fill: c1, stroke: 0.8pt + c2)
    draw.circle(P(d.at(0) - 2, d.at(1) - 2), radius: d.at(2) * 0.5, fill: color.lighten(c1, 22%), stroke: none)
  }

  // 照片四周的黑色细边框（原图约 2px）
  draw.rect(P(0, 0), P(936, 650), stroke: 2.2pt + rgb(6, 2, 6), fill: none)
})
