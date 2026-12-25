// =====================================================================
// 图 3.11 —— 部分向错活动性与晶粒细分（grain subdivision）的判据示意
// 原图：figures/fig_3_11.png（1016×419）
// 左右：高/低晶界迁移率晶界及位错；中央：应变梯度、Frank 矢量 ω 与
// 部分向错迁移率的关系；底部：弱/强部分向错导致的两种结果。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1016
#let H = 419
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.5pt, lang: "en")

// 粗灰色向下箭头
#let garrow(cx, y0, y1, w: 26) = {
  ln(((cx - w / 2, y0), (cx + w / 2, y0), (cx + w / 2, y1 - 16), (cx + w * 0.95, y1 - 16),
      (cx, y1), (cx - w * 0.95, y1 - 16), (cx - w / 2, y1 - 16)), close: true,
     fill: rgb("#9a9a9a"), stroke: rgb("#7a7a7a") + 0.8pt)
}

// “⊥” 符号
#let perp(x, y, rot: 0deg) = {
  draw.line(P(x, y), P(x + 6 * calc.sin(rot), y + 6 * calc.cos(rot)), stroke: black + 1.5pt)
  draw.line(P(x - 4, y + 2), P(x + 4, y - 2), stroke: black + 1.5pt)
}

// 晶界带（灰白渐变带 + 黑色轮廓）
#let gb-band(pts, fill: rgb("#d6d6d6")) = {
  ln(pts, close: true, fill: fill, stroke: black + 1.4pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左侧：高迁移率晶界 ----------
  gb-band(((28, 12), (96, 12), (104, 60), (100, 120), (108, 180), (66, 180), (52, 120), (56, 60)))
  txt(62, 28, [高迁移率], size: 6.1pt)
  // 向上的空心箭头
  ln(((58, 72), (84, 72), (84, 58), (96, 82), (84, 106), (84, 92), (58, 92)), close: true,
     fill: white, stroke: black + 1.2pt)
  // 位错符号
  for (x, y) in ((58, 120), (70, 114), (84, 126), (100, 118), (64, 146), (78, 152), (92, 142), (104, 150)) {
    perp(x, y)
  }

  // ---------- 右侧：低迁移率晶界 ----------
  gb-band(((872, 12), (940, 12), (950, 60), (944, 120), (988, 158), (1004, 196), (900, 196), (872, 150), (870, 90)), fill: rgb("#d0d0d0"))
  txt(912, 28, [低迁移率], size: 6.1pt)
  // 白箭头与黑色箭头
  ln(((884, 58), (910, 58), (910, 44), (922, 68), (910, 92), (910, 78), (884, 78)), close: true,
     fill: white, stroke: black + 1.2pt)
  arrow((892, 126), (928, 108), stroke: black + 1.6pt, fill: black, head: 12, wing: 5)
  arrow((886, 194), (934, 142), stroke: black + 1.6pt, fill: black, head: 12, wing: 5)
  ln(((922, 100), (946, 100), (946, 86), (958, 110), (946, 134), (946, 120), (922, 120)), close: true,
     fill: white, stroke: black + 1.2pt)

  // ---------- 中央关系框 ----------
  rect(214, 54, 772, 204, fill: rgb("#e4e4e4"), stroke: black + 3.2pt)
  txt(238, 78, [小], size: 6.6pt, anchor: "west")
  txt(508, 78, [应变梯度], size: 6.9pt, weight: "bold")
  txt(748, 78, [大], size: 6.6pt, anchor: "east")
  // 灰色渐变区（上浅下深）与斜线
  rect(220, 96, 766, 198, fill: rgb("#b8b8b8"), stroke: none)
  rect(220, 96, 766, 128, fill: rgb("#d6d6d6"), stroke: none)
  draw.line(P(220, 118), P(766, 184), stroke: black + 2.0pt)
  txt(510, 122, [Frank 矢量 $omega$], size: 6.6pt, weight: "bold")
  txt(510, 146, [（晶界取向差角）], size: 5.8pt)
  txt(300, 170, [部分向错迁移率], size: 6.6pt, weight: "bold", anchor: "west")
  txt(300, 191, [（晶界迁移率）], size: 5.8pt, anchor: "west")

  // ---------- 向下箭头与两类结果 ----------
  garrow(256, 208, 266)
  garrow(730, 208, 266)
  // 左：弱部分向错
  txt(256, 292, [弱部分向错], size: 7.2pt, weight: "bold")
  txt(256, 314, [#strong[易于跟随]局部应变梯度的], size: 6.1pt)
  txt(256, 333, [运动], size: 6.1pt)
  garrow(256, 340, 396)
  txt(256, 412, [无晶粒细分], size: 7.2pt)
  // 右：强部分向错
  txt(730, 292, [强部分向错], size: 7.2pt, weight: "bold")
  txt(730, 314, [#strong[难以跟随]局部应变梯度的], size: 6.1pt)
  txt(730, 333, [运动], size: 6.1pt)
  garrow(730, 340, 396)
  txt(730, 412, [晶粒细分], size: 7.2pt, weight: "bold")
})
