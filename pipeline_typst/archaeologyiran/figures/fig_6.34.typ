// =====================================================================
// 图 6.34 —— 刻符泥板/陶片（象形符号、圆点与 U 形刻痕）
// 原图：figures/fig_6.34.jpg（361×382）
// 说明：外轮廓为泥板，板上刻有圆点、U 形器形符号、植物/人形与折线符号；
//       下方为黑白相间 0–5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 361
#let H = 382
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.7pt)
#let bold = (paint: ink, thickness: 1.6pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 泥板外轮廓 ----------------
  let outline = ((8, 18), (70, 9), (150, 6), (260, 4), (312, 10), (332, 30), (346, 72),
    (340, 112), (341, 160), (335, 200), (296, 226), (200, 235), (100, 232), (40, 225),
    (15, 200), (8, 150), (6, 90), (6, 50))
  draw.line(..outline.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)

  // ---------------- 顶部三个实心圆点 ----------------
  for c in (170, 213, 255) {
    draw.circle(P(c, 35), radius: 10 * u, fill: ink, stroke: none)
  }

  // ---------------- 三个 U 形（器形）刻痕 ----------------
  let ushape(x, top, bottom, w) = {
    draw.line(P(x - w, top), P(x - w, bottom - 8), P(x - w * 0.6, bottom), P(x + w * 0.6, bottom),
      P(x + w, bottom - 8), P(x + w, top), stroke: ln)
    // 顶部黑色椭圆
    draw.line(P(x - w, top), P(x, top - 5), P(x + w, top), P(x, top + 5), close: true, fill: ink, stroke: none)
  }
  ushape(142, 72, 128, 10)
  ushape(171, 72, 118, 10)
  ushape(217, 74, 118, 10)

  // ---------------- 左上：三条竖线与手掌/植物形 ----------------
  draw.line(P(20, 38), P(20, 86), stroke: ln)
  draw.line(P(26, 32), P(26, 82), stroke: ln)
  draw.line(P(32, 36), P(32, 78), stroke: ln)
  // 手形（五指朝上）
  draw.line(P(48, 78), P(42, 68), P(48, 60), P(44, 52), P(52, 48), P(56, 30), P(62, 42),
    P(68, 28), P(74, 42), P(78, 30), P(84, 42), P(88, 34), P(94, 48), P(90, 62), P(92, 74),
    P(84, 82), P(72, 78), P(66, 84), P(56, 82), close: true, stroke: ln)

  // ---------------- 右上：楔形/尖叶形符号 ----------------
  draw.line(P(270, 46), P(302, 40), P(300, 76), P(290, 60), close: true, stroke: ln)
  draw.line(P(274, 58), P(298, 72), P(304, 100), P(298, 130), P(286, 158), P(272, 146),
    P(268, 110), P(268, 80), close: true, stroke: ln)

  // ---------------- 下排刻符 ----------------
  // 左：弯曲波浪 + 竖线
  draw.line(P(16, 150), P(24, 158), P(18, 170), P(26, 180), P(20, 194), stroke: ln)
  draw.line(P(30, 168), P(28, 200), stroke: ln)
  // 岔枝/人形
  draw.line(P(48, 180), P(52, 192), P(44, 210), stroke: ln)
  draw.line(P(52, 192), P(68, 178), stroke: ln)
  draw.line(P(52, 192), P(66, 204), stroke: ln)
  draw.line(P(68, 178), P(74, 168), stroke: ln)
  // 平行短线
  draw.line(P(92, 158), P(94, 200), stroke: ln)
  draw.line(P(102, 156), P(104, 198), stroke: ln)
  draw.line(P(112, 160), P(112, 200), stroke: ln)
  // 中部人形/植物形 1
  draw.line(P(145, 180), P(150, 160), P(164, 152), P(178, 160), P(180, 176),
    P(170, 168), P(160, 166), P(156, 182), P(168, 190), P(180, 182), P(186, 198),
    P(172, 210), P(156, 214), P(148, 228), P(140, 220), P(138, 200), close: true, stroke: ln)
  // 中部人形 2
  draw.line(P(196, 184), P(204, 166), P(218, 160), P(224, 172), P(214, 180),
    P(222, 192), P(212, 208), P(200, 216), P(196, 204), P(202, 190), close: true, stroke: ln)
  draw.line(P(224, 200), P(236, 186), P(242, 190), P(232, 210), P(222, 220), stroke: ln)
  // 右：草本/枝状
  draw.line(P(286, 150), P(296, 140), P(306, 148), P(316, 140), P(326, 150),
    P(320, 166), P(312, 174), P(316, 200), P(304, 204), P(298, 180), P(290, 170), stroke: ln)
  draw.line(P(330, 150), P(338, 162), P(342, 180), P(336, 200), P(328, 190), stroke: ln)

  // ---------------- 比例尺 ----------------
  let sx = 40
  let sy = 340
  let sw = 280
  for k in range(0, 5) {
    let fillc = if calc.rem(k, 2) == 0 { ink } else { white }
    draw.rect(P(sx + k * sw / 5, sy), P(sx + (k + 1) * sw / 5, sy + 22), fill: fillc,
      stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.content(P(sx, sy - 16), text(size: 9pt)[0], anchor: "center")
  draw.content(P(sx + sw / 2, sy - 16), text(size: 9pt)[cm], anchor: "center")
  draw.content(P(sx + sw, sy - 16), text(size: 9pt)[5], anchor: "center")
})