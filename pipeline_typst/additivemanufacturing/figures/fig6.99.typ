// =====================================================================
// 图 6.99 —— 不锈钢 3D 打印座椅支撑件（左）与拓扑优化后设计（右）
// 原图：figures/fig6.99.jpg（677×356）
// 结构：左右两个灰色金属支撑件轴测图，中间黑色“>”号表示优化前后对比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 356
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let metal = rgb("#b8b8b8")
#let metal2 = rgb("#8a8a8a")
#let metal3 = rgb("#d0d0d0")
#let dark = rgb("#3a3a3a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：原始支架 =================
  // 底板（平行四边形）
  pl(((30, 286), (286, 306), (320, 284), (78, 264)), close: true, fill: metal3, stroke: 0.8pt + metal2)
  pl(((30, 286), (286, 306), (286, 318), (30, 298)), close: true, fill: metal2, stroke: 0.8pt + metal2)
  // 底板圆孔
  ell(196, 288, 12, 6, fill: white, stroke: 0.7pt + metal2)

  // 竖直背板
  pl(((184, 90), (280, 104), (280, 286), (184, 272)), close: true, fill: metal, stroke: 0.8pt + metal2)
  // 背板圆孔与槽
  circle(240, 130, 9, fill: metal3, stroke: 0.7pt + metal2)
  circle(246, 168, 8, fill: metal3, stroke: 0.7pt + metal2)
  draw.rect(P(218, 196), P(227, 240), fill: metal3, stroke: 0.6pt + metal2)
  draw.rect(P(246, 200), P(255, 242), fill: metal3, stroke: 0.6pt + metal2)
  // 背板顶部圆角凸耳
  ell(218, 94, 18, 14, fill: metal, stroke: 0.8pt + metal2)
  circle(218, 94, 7, fill: metal3, stroke: 0.6pt + metal2)
  // 侧向立板（左）
  pl(((104, 120), (184, 90), (184, 272), (104, 250)), close: true, fill: metal3, stroke: 0.8pt + metal2)
  // 顶部支架耳（多孔）
  pl(((126, 96), (156, 62), (196, 74), (200, 110), (172, 118), (128, 112)), close: true, fill: metal, stroke: 0.8pt + metal2)
  circle(142, 88, 9, fill: white, stroke: 0.7pt + metal2)
  circle(180, 86, 9, fill: white, stroke: 0.7pt + metal2)
  // 左侧黑色电机/执行器（两个）
  for (x, y) in ((52, 30), (74, 36)) {
    draw.rect(P(x, y), P(x + 24, y + 64), fill: dark, stroke: 0.8pt + rgb("#111111"), radius: 2pt)
    draw.rect(P(x + 2, y + 2), P(x + 22, y + 12), fill: rgb("#c83a2a"), stroke: none)
    draw.rect(P(x + 4, y + 64), P(x + 20, y + 84), fill: metal2, stroke: 0.8pt + metal2)
  }
  // 执行器连杆
  draw.rect(P(60, 94), P(72, 168), fill: metal3, stroke: 0.7pt + metal2)
  circle(66, 170, 9, fill: metal, stroke: 0.7pt + metal2)
  // 底部铰接块
  pl(((44, 174), (96, 178), (96, 200), (44, 196)), close: true, fill: metal, stroke: 0.8pt + metal2)
  // 连接臂
  pl(((66, 170), (130, 112), (146, 126), (86, 184)), close: true, fill: metal3, stroke: 0.8pt + metal2)

  // ================= 中间：">" 号 =================
  pl(((322, 148), (364, 148), (364, 128), (400, 190), (364, 252), (364, 232), (322, 232)), close: true, fill: black, stroke: none)

  // ================= 右：拓扑优化后支架 =================
  // 有机形状的底环（三脚）
  let base = ((468, 300), (520, 318), (590, 310), (628, 284), (622, 260), (592, 276), (548, 288), (496, 276), (470, 272))
  pl(base, close: true, fill: metal, stroke: 0.9pt + metal2)
  // 三根弯曲支腿（用宽折线）
  // 左腿 → 左上圆耳
  pl(((468, 284), (470, 210), (486, 150), (508, 112), (540, 108), (552, 130), (520, 138), (510, 172), (508, 250), (498, 296)), close: true, fill: metal3, stroke: 0.8pt + metal2)
  // 中腿 → 中间圆耳
  pl(((500, 296), (520, 240), (554, 196), (588, 166), (612, 158), (616, 182), (600, 200), (566, 226), (548, 280), (536, 306)), close: true, fill: metal, stroke: 0.8pt + metal2)
  // 右腿 → 右上大圆耳
  pl(((552, 306), (592, 250), (618, 190), (632, 132), (650, 104), (668, 108), (664, 140), (640, 172), (624, 234), (602, 286), (598, 316)), close: true, fill: metal3, stroke: 0.8pt + metal2)
  // 三个圆耳带孔
  circle(524, 108, 17, fill: metal, stroke: 0.9pt + metal2)
  circle(524, 108, 8, fill: white, stroke: 0.8pt + metal2)
  circle(608, 160, 13, fill: metal, stroke: 0.9pt + metal2)
  circle(608, 160, 5, fill: white, stroke: 0.8pt + metal2)
  circle(654, 106, 18, fill: metal, stroke: 0.9pt + metal2)
  circle(654, 106, 8, fill: white, stroke: 0.8pt + metal2)
  // 加强筋（细杆）
  ln((546, 270), (600, 208), stroke: st(metal2, 3.5pt))
  ln((498, 230), (560, 180), stroke: st(metal2, 3.0pt))
  ln((560, 290), (622, 250), stroke: st(metal2, 3.0pt))
  // 底部小脚
  pl(((466, 288), (500, 302), (504, 316), (474, 306)), close: true, fill: metal2, stroke: 0.6pt + metal2)
})
