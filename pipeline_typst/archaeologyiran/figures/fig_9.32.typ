// =====================================================================
// 图 9.32 —— 铭文砖与砖砌纹样
// 原图：figures/fig_9.32.jpg（830×515）
// 左：残砖上的女性像与树木/器皿线描；右：两块“篮纹/回纹”砖面；
// 底部 0–30 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 830
#let H = 515
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.1pt)

// 斜线网格砖纹（右）
#let weave(x1, y1, x2, y2, rows: 9, cols: 5, diag: true) = {
  let dx = (x2 - x1) / cols
  let dy = (y2 - y1) / rows
  for j in range(rows) {
    for i in range(cols) {
      let x = x1 + i * dx; let y = y1 + j * dy
      if diag { draw.line(P(x, y), P(x + dx, y + dy), stroke: (paint: ink, thickness: 2.2pt)) }
      if diag { draw.line(P(x + dx, y), P(x, y + dy), stroke: (paint: ink, thickness: 0.7pt)) }
    }
  }
}
// 阶梯回纹（右下）
#let meander(x1, y1, x2, y2, rows: 6, cols: 4) = {
  let dx = (x2 - x1) / cols
  let dy = (y2 - y1) / rows
  for j in range(rows) {
    for i in range(cols) {
      let x = x1 + i * dx; let y = y1 + j * dy
      draw.line(P(x, y + dy), P(x, y), P(x + dx * 0.8, y), P(x + dx * 0.8, y + dy * 0.7), P(x + dx * 0.35, y + dy * 0.7), P(x + dx * 0.35, y + dy * 0.35), stroke: (paint: ink, thickness: 1.6pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：残砖与线描 =================
  // 碎砖轮廓
  draw.line(P(30, 60), P(90, 20), P(180, 12), P(300, 26), P(360, 64), P(386, 150), P(376, 250), P(398, 330), P(370, 390), P(300, 420), P(200, 412), P(140, 444), P(110, 520), P(80, 420), P(40, 340), P(42, 220), P(22, 140), close: true, stroke: lw)
  // 左上角几何直线装饰
  for i in range(4) {
    draw.line(P(40 + i * 12, 70 + i * 8), P(150 + i * 10, 40 + i * 8), stroke: (paint: ink, thickness: 3.2pt))
  }
  draw.line(P(150, 40), P(190, 90), P(190, 170), stroke: lw)
  // 斜向点带（网格/珠串）
  draw.line(P(130, 50), P(160, 80), P(120, 220), P(100, 300), stroke: (paint: ink, thickness: 4pt))
  for i in range(10) { draw.circle(P(128 + i * 1.5, 70 + i * 22), radius: 4 * u, fill: white, stroke: none) }
  // 女性人像：头/发/身躯
  draw.circle(P(250, 160), radius: 30 * u, fill: rgb("#f4f4f4"), stroke: lw)
  // 发辫
  draw.line(P(228, 140), P(214, 170), P(206, 220), P(198, 270), stroke: (paint: ink, thickness: 6pt))
  draw.line(P(270, 142), P(284, 172), P(288, 230), P(280, 300), stroke: (paint: ink, thickness: 4pt))
  // 五官
  draw.line(P(238, 156), P(250, 156), stroke: lw); draw.line(P(266, 156), P(280, 156), stroke: lw)
  draw.line(P(244, 168), P(250, 172), stroke: thin); draw.line(P(264, 172), P(270, 168), stroke: thin)
  draw.line(P(250, 184), P(264, 184), stroke: lw)
  // 身躯
  draw.line(P(232, 190), P(210, 220), P(196, 290), P(190, 370), P(220, 386), P(270, 380), P(292, 350), P(284, 270), P(272, 194), stroke: lw)
  // 手臂
  draw.line(P(220, 230), P(200, 264), P(192, 300), stroke: lw)
  draw.line(P(272, 230), P(292, 276), P(306, 316), stroke: lw)
  // 腰间手/器
  draw.line(P(216, 320), P(250, 336), P(284, 322), stroke: lw); draw.line(P(250, 330), P(256, 296), stroke: lw)
  // 右侧树/柱（棕榈）
  draw.line(P(320, 130), P(320, 330), stroke: lw)
  for i in range(5) { draw.line(P(320, 130), P(290, 110 + i * 10), stroke: thin); draw.line(P(320, 130), P(350, 110 + i * 10), stroke: thin) }
  draw.line(P(314, 160), P(300, 250), stroke: thin); draw.line(P(326, 160), P(342, 250), stroke: thin)
  // 右侧云纹/叶
  for (x, y) in ((360, 130), (376, 160), (364, 190), (374, 220)) { draw.line(P(x - 12, y), P(x, y - 8), P(x + 12, y), P(x, y + 8), close: true, stroke: thin) }
  // 左下几何器座/双叶
  draw.line(P(86, 330), P(126, 326), P(128, 400), P(88, 404), close: true, stroke: lw)
  draw.line(P(92, 370), P(106, 340), P(120, 370), close: true, stroke: lw)
  draw.line(P(100, 330), P(100, 306), P(114, 306), P(114, 330), stroke: lw)
  // 下部残砖边界
  draw.line(P(150, 390), P(240, 372), P(330, 384), P(386, 360), stroke: thin)

  // ================= 右上：篮纹砖 =================
  draw.line(P(570, 30), P(710, 26), P(770, 40), P(790, 84), P(776, 150), P(740, 204), P(640, 214), P(580, 190), P(566, 140), P(556, 90), close: true, fill: rgb("#f6f6f6"), stroke: lw)
  weave(576, 46, 760, 198, rows: 9, cols: 6, diag: true)
  // 边界锯齿/缺口
  for i in range(8) { draw.line(P(566 + i * 22, 44), P(572 + i * 22, 38), P(578 + i * 22, 44), stroke: thin) }

  // ================= 右下：阶梯回纹砖 =================
  draw.line(P(390, 260), P(480, 216), P(560, 230), P(640, 300), P(660, 380), P(650, 460), P(580, 500), P(500, 486), P(430, 430), P(388, 350), close: true, fill: rgb("#f6f6f6"), stroke: lw)
  meander(402, 276, 648, 482, rows: 7, cols: 5)
  // 顶部斜线纹
  for i in range(10) { draw.line(P(400 + i * 16, 260), P(410 + i * 16, 238), stroke: (paint: ink, thickness: 2pt)) }

  // ================= 比例尺 0–30 cm =================
  draw.line(P(16, 500), P(400, 500), stroke: (paint: ink, thickness: 0.9pt))
  for (i, s) in ((0, "0"), (1, "5"), (2, "10"), (3, "15"), (4, "20"), (5, "25"), (6, "30 cm")) {
    let x = 16 + i * 64
    draw.line(P(x, 495), P(x, 505), stroke: thin)
    draw.content(P(x, 488), text(size: 5.6pt)[#s], anchor: "center")
  }
})