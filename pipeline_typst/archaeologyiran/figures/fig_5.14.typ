// =====================================================================
// 图 5.14 —— 房间 1010 及相关墙体、灶与墓葬平面图
// 原图：figures/fig_5.14.jpg（413×382）
// 说明：灰色宽带为土坯墙体（Wall A/B/C/D/G），浅灰为灰泥面/灶/墓葬，
//       虚线为复原或遮挡边界；坐标按原图像素量取，y 轴翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 413
#let H = 382
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.6pt, lang: "zh", region: "cn")

// 灰色墙体
#let wall = rgb("#9a9a9a")
#let wall-edge = rgb("#6e6e6e")
#let plaster = rgb("#d9d9d9")

// 多边形填充（points 为像素坐标数组）
#let poly(pts, fill: wall, stroke: (paint: wall-edge, thickness: 0.35pt)) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(..arr, close: true, fill: fill, stroke: stroke)
}
// 文字标签
#let t(x, y, s, s1: 4.6pt, anchor: "center") = {
  draw.content(P(x, y), text(size: s1)[#s], anchor: anchor)
}
// 虚线
#let dash(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 0.35pt, dash: (2pt, 1.6pt)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左侧外墙（截断的墙体） ----------------
  draw.rect(P(0, 100), P(28, 275), fill: wall, stroke: (paint: wall-edge, thickness: 0.35pt))
  draw.rect(P(0, 330), P(25, 355), fill: wall, stroke: (paint: wall-edge, thickness: 0.35pt))

  // ---------------- 上部 Wall A 及墙体转角 ----------------
  poly(((35, 24), (300, 36), (322, 46), (322, 62), (296, 58), (36, 46)))
  // 右侧转角至 Wall B
  poly(((312, 44), (338, 52), (354, 92), (364, 140), (352, 160), (332, 155), (344, 138), (334, 96), (320, 66)))
  // 底部弯曲的 Wall B
  poly(((60, 285), (230, 268), (290, 258), (335, 228), (362, 180), (382, 168), (388, 188), (356, 246), (308, 280), (240, 296), (62, 316)))
  // Wall C（竖向）
  poly(((86, 286), (112, 250), (130, 160), (152, 166), (135, 256), (125, 292)))
  // Wall G（中上部竖向）
  poly(((224, 18), (250, 20), (250, 160), (222, 150)))

  // ---------------- 灰泥面 Plaster facing ----------------
  poly(((145, 32), (220, 36), (228, 58), (150, 54)), fill: plaster, stroke: (paint: rgb("#8c8c8c"), thickness: 0.3pt))
  poly(((160, 96), (300, 118), (330, 140), (282, 170), (152, 118)), fill: plaster, stroke: (paint: rgb("#8c8c8c"), thickness: 0.3pt))

  // ---------------- 砖块 Bricks ----------------
  draw.line(P(150, 12), P(200, 18), P(198, 32), P(148, 26), close: true, fill: rgb("#e6e6e6"), stroke: (paint: rgb("#777777"), thickness: 0.3pt))
  for i in range(0, 5) {
    draw.line(P(154 + i * 9, 14), P(153 + i * 9, 27), stroke: (paint: rgb("#888888"), thickness: 0.25pt))
  }
  t(174, 22, "砖", s1: 3.8pt)

  // ---------------- 灶 10013 ----------------
  draw.circle(P(30, 12), radius: 13 * u, fill: rgb("#efefef"), stroke: (paint: rgb("#666666"), thickness: 0.35pt))
  draw.circle(P(30, 12), radius: 7 * u, fill: white, stroke: (paint: rgb("#888888"), thickness: 0.25pt))
  t(30, 11, "火塘\n10013", s1: 3.6pt)
  t(30, 30, "墙 D", s1: 4.2pt)

  // ---------------- 灶 10030 ----------------
  draw.circle(P(112, 118), radius: (15 * u, 10 * u), fill: rgb("#f2f2f2"), stroke: (paint: rgb("#555555"), thickness: 0.4pt))
  draw.circle(P(112, 118), radius: (8 * u, 5 * u), fill: white, stroke: (paint: rgb("#888888"), thickness: 0.25pt))
  t(112, 117, "火塘\n10030", s1: 3.6pt)

  // ---------------- 泥灰环 Mortar 与 Mud surround ----------------
  draw.circle(P(250, 34), radius: 17 * u, fill: rgb("#ececec"), stroke: (paint: rgb("#666666"), thickness: 0.35pt))
  draw.circle(P(250, 34), radius: 11 * u, fill: white, stroke: (paint: rgb("#888888"), thickness: 0.25pt))
  t(250, 34, "臼", s1: 4.0pt)
  t(262, 66, "泥 surround", s1: 3.8pt)

  // ---------------- 墓葬 10054 与灶 10027 ----------------
  draw.circle(P(320, 30), radius: (16 * u, 11 * u), fill: rgb("#bdbdbd"), stroke: (paint: rgb("#555555"), thickness: 0.4pt))
  t(320, 30, "墓葬\n10054", s1: 3.5pt)
  draw.line(P(310, 62), P(338, 66), P(350, 100), P(326, 108), P(314, 88), close: true, fill: rgb("#e2e2e2"), stroke: (paint: rgb("#666666"), thickness: 0.35pt))
  t(329, 86, "火塘\n10027", s1: 3.5pt)
  t(333, 18, "门道封堵\nin 房间 1010", s1: 3.5pt)

  // ---------------- 墙内文字 ----------------
  t(95, 60, "墙 A\n10029", s1: 3.8pt)
  t(150, 42, "灰泥抹面", s1: 3.8pt)
  t(230, 64, "墙 G", s1: 3.8pt)
  t(215, 112, "灰泥抹面", s1: 3.8pt)
  t(112, 222, "墙 C", s1: 4.0pt)
  t(200, 292, "墙 B", s1: 4.0pt)

  // ---------------- 左侧标签与刻度线 ----------------
  t(30, 22, "墙 D", s1: 4.2pt)
  draw.line(P(5, 185), P(26, 185), stroke: (paint: black, thickness: 0.35pt))
  draw.line(P(15, 180), P(15, 190), stroke: (paint: black, thickness: 0.35pt))
  t(30, 185, "墙 T2", s1: 4.2pt)
  draw.line(P(5, 338), P(26, 338), stroke: (paint: black, thickness: 0.35pt))
  t(30, 335, "墙 S", s1: 4.2pt)

  // ---------------- 虚线（复原/遮挡） ----------------
  dash(70, 66, 52, 84)
  dash(88, 96, 104, 130)
  dash(100, 140, 100, 158)
  dash(100, 158, 132, 178)
  dash(100, 158, 112, 176)

  // ---------------- 比例尺与指北针 ----------------
  draw.line(P(280, 368), P(376, 368), stroke: (paint: black, thickness: 0.5pt))
  for i in range(0, 5) {
    let xx = 280 + i * 24
    draw.line(P(xx, 364), P(xx, 372), stroke: (paint: black, thickness: 0.4pt))
  }
  draw.line(P(280, 364), P(280, 372), stroke: (paint: black, thickness: 0.5pt))
  draw.line(P(376, 364), P(376, 372), stroke: (paint: black, thickness: 0.5pt))
  t(282, 356, "0", s1: 4.5pt)
  t(376, 356, "1 m", s1: 4.5pt)
  // 指北针
  draw.line(P(397, 356), P(391, 372), P(397, 367), P(403, 372), close: true, fill: black, stroke: none)
  t(397, 378, "N", s1: 5pt)
})