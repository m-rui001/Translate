// ============================================================
//  图：听觉通路（FoN_OER_30-1_Auditory-Pathway，1281x~650）
//  耳蜗 -> 延髓耳蜗核（A）-> 脑桥上橄榄（B）-> 脑桥外侧丘系核（C）
//  -> 中脑下丘（D）-> 丘脑内侧膝状体 -> 大脑皮层听觉区（E）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 脑干/中脑横切面（灰色不规则块）
#let section(cx, cy, w, h) = {
  draw.bezier(P(cx - w / 2, cy), P(cx - w / 4, cy - h / 2), P(cx - w / 2, cy - h / 4), P(cx - w / 2, cy - h / 3), stroke: 2pt + black)
  draw.bezier(P(cx - w / 4, cy - h / 2), P(cx + w / 4, cy - h / 2), P(cx, cy - h / 2), P(cx + w / 8, cy - h / 2), stroke: 2pt + black)
  draw.bezier(P(cx + w / 4, cy - h / 2), P(cx + w / 2, cy), P(cx + w / 2, cy - h / 3), P(cx + w / 2, cy - h / 4), stroke: 2pt + black)
  draw.bezier(P(cx + w / 2, cy), P(cx + w / 4, cy + h / 2), P(cx + w / 2, cy + h / 4), P(cx + w / 2, cy + h / 3), stroke: 2pt + black)
  draw.bezier(P(cx + w / 4, cy + h / 2), P(cx - w / 4, cy + h / 2), P(cx, cy + h / 2), P(cx - w / 8, cy + h / 2), stroke: 2pt + black)
  draw.bezier(P(cx - w / 4, cy + h / 2), P(cx - w / 2, cy), P(cx - w / 2, cy + h / 3), P(cx - w / 2, cy + h / 4), stroke: 2pt + black)
  draw.circle(P(cx, cy), radius: (w * 0.42 * u, h * 0.42 * u), fill: rgb("#cccccc"), stroke: none)
  draw.circle(P(cx + w * 0.1, cy + h * 0.05), radius: (w * 0.13 * u, h * 0.16 * u), fill: rgb("#9a9a9a"), stroke: 1.2pt + black)
  draw.circle(P(cx - w * 0.12, cy + h * 0.08), radius: (w * 0.1 * u, h * 0.12 * u), fill: rgb("#9a9a9a"), stroke: 1.2pt + black)
}
// 核团标记点（橙红）
#let nucleus(x, y) = draw.circle(P(x, y), radius: 0.13, fill: rgb("#e86a2a"), stroke: 1.4pt + black)
// 通路（橙色/紫色曲线）
#let path(pts, col: rgb("#e86a2a")) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 2.4pt + col)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // ---------- 耳蜗（左下） ----------
  draw.bezier(P(70, 520), P(90, 450), P(70, 490), P(80, 465), stroke: 2pt + black)
  draw.bezier(P(90, 450), P(150, 450), P(115, 445), P(135, 450), stroke: 2pt + black)
  draw.bezier(P(150, 450), P(170, 500), P(165, 470), P(170, 490), stroke: 2pt + black)
  draw.bezier(P(170, 500), P(160, 560), P(172, 530), P(170, 550), stroke: 2pt + black)
  draw.bezier(P(160, 560), P(110, 590), P(145, 580), P(130, 590), stroke: 2pt + black)
  draw.bezier(P(110, 590), P(70, 560), P(85, 585), P(75, 575), stroke: 2pt + black)
  draw.bezier(P(70, 560), P(70, 520), P(65, 545), P(66, 532), stroke: 2pt + black)
  // 耳蜗螺旋（粉色）
  for i in range(4) {
    draw.arc(P(120, 520), start: 0deg, stop: 320deg, radius: (30 - i * 6) * u, stroke: 1.8pt + black)
  }
  draw.circle(P(120, 520), radius: 22 * u, fill: none, stroke: 1.6pt + black)

  // 听神经（耳蜗 -> 耳蜗核）
  draw.bezier(P(190, 540), P(260, 535), P(220, 545), P(245, 540), stroke: 2.4pt + black)

  // ---------- 脑干各切面 ----------
  section(340, 520, 180, 150)   // A 延髓
  section(560, 420, 170, 140)   // B 脑桥（上橄榄）
  section(630, 300, 160, 130)   // C 脑桥（外侧丘系核）
  section(740, 180, 170, 130)   // D 中脑（下丘）
  // E 大脑皮层（顶部大脑轮廓）
  draw.bezier(P(800, 90), P(860, 30), P(830, 55), P(845, 40), stroke: 2pt + black)
  draw.bezier(P(860, 30), P(1010, 30), P(930, 20), P(980, 25), stroke: 2pt + black)
  draw.bezier(P(1010, 30), P(1080, 90), P(1050, 50), P(1070, 70), stroke: 2pt + black)
  draw.bezier(P(1080, 90), P(1060, 150), P(1075, 120), P(1070, 140), stroke: 2pt + black)
  draw.bezier(P(1060, 150), P(950, 175), P(1010, 165), P(980, 175), stroke: 2pt + black)
  draw.bezier(P(950, 175), P(850, 150), P(900, 170), P(875, 160), stroke: 2pt + black)
  draw.bezier(P(850, 150), P(800, 90), P(825, 125), P(810, 105), stroke: 2pt + black)
  // 皮层沟回纹理
  for i in range(5) {
    draw.bezier(P(830 + i * 10, 60 + i * 4), P(900 + i * 15, 40 + i * 8), P(870 + i * 12, 45 + i * 6), P(890 + i * 14, 50 + i * 7), stroke: 1.2pt + rgb("#9a7a5a"))
  }

  // ---------- 核团 ----------
  nucleus(300, 530)   // 耳蜗核
  nucleus(520, 430)   // 上橄榄（左）
  nucleus(590, 425)   // 上橄榄（右）
  nucleus(610, 305)   // 外侧丘系核
  nucleus(740, 185)   // 下丘
  nucleus(880, 105)   // 内侧膝状体
  nucleus(900, 80)    // 听觉皮层

  // ---------- 通路 ----------
  // 耳蜗核 -> 上橄榄
  path(((305, 525), (430, 450), (520, 435)), col: rgb("#e86a2a"))
  path(((305, 540), (440, 470), (585, 430)), col: rgb("#e86a2a"))
  // 上橄榄 -> 外侧丘系核
  path(((525, 425), (570, 350), (610, 310)))
  path(((590, 420), (600, 340), (615, 315)))
  // 外侧丘系核 -> 下丘
  path(((615, 300), (680, 230), (740, 190)))
  path(((615, 295), (690, 220), (745, 185)))
  // 下丘 -> 内侧膝状体
  path(((745, 180), (810, 140), (880, 110)))
  // 内侧膝状体 -> 听觉皮层
  path(((880, 100), (890, 85), (900, 75)))
  // 紫色通路（自耳蜗核直达下丘/外侧丘系）
  path(((310, 535), (470, 470), (560, 360), (630, 290), (700, 190), (740, 180)), col: rgb("#8a3a9a"))
  path(((745, 185), (810, 150), (885, 115)), col: rgb("#8a3a9a"))

  // ---------- 标签 ----------
  T(P(1080, 40), [E 皮层], size: 13pt, anchor: "start")
  T(P(700, 50), [听觉皮层], size: 11pt, anchor: "start")
  ARR(P(790, 60), P(880, 75), stroke: 0.9pt + black, scale: 0.42)
  T(P(660, 80), [内侧膝状体], size: 11pt, anchor: "start")
  T(P(660, 108), [丘脑核团], size: 11pt, anchor: "start")
  ARR(P(790, 95), P(865, 100), stroke: 0.9pt + black, scale: 0.42)
  T(P(530, 130), [下丘], size: 11pt, anchor: "start")
  ARR(P(660, 140), P(730, 180), stroke: 0.9pt + black, scale: 0.42)
  T(P(820, 200), [D 中脑], size: 13pt, anchor: "start")
  T(P(540, 300), [核], size: 11pt, anchor: "end")
  T(P(540, 328), [外侧丘系], size: 11pt, anchor: "end")
  ARR(P(545, 312), P(600, 310), stroke: 0.9pt + black, scale: 0.42)
  T(P(720, 420), [C 脑桥], size: 13pt, anchor: "start")
  T(P(520, 490), [上橄榄核], size: 11pt, anchor: "end")
  ARR(P(525, 500), P(530, 500), stroke: 0.9pt + black, scale: 0.42)
  T(P(760, 450), [B 脑桥], size: 13pt, anchor: "start")
  T(P(280, 580), [耳蜗], size: 11pt, anchor: "end")
  T(P(280, 608), [核团], size: 11pt, anchor: "end")
  ARR(P(286, 590), P(296, 540), stroke: 1.1pt + black, scale: 0.42)
  T(P(680, 560), [A 延髓], size: 13pt, anchor: "start")
})
