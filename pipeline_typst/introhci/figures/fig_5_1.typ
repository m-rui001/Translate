// ============================================================
// 图 5.1 —— 使用平板编辑图片时的认知活动示例：记忆、注意、控制、
// 推理与决策（Memory / Attention / Control / Reasoning / Decision-making）
// 中央平板与双手照片以简化矢量插画重绘，周围五个标签框完整保留原文
// 原图：figures/fig_5_1.png（1332×780 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1332
#let H = 780
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let skin = rgb("#e2b596")
#let skin2 = rgb("#c99674")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 10pt)

// 认知活动标签框：深色标题条 + 白底正文
#let cbox(x0, y0, x1, y1, title, lines) = {
  draw.rect(P(x0, y0), P(x0 + (x1 - x0), y0 + 68), fill: rgb("#2a2a2a"), stroke: (paint: ink, thickness: 1.6pt))
  draw.content(P((x0 + x1) / 2, y0 + 34), anchor: "center", text(size: 10.8pt, fill: white)[#title])
  draw.rect(P(x0, y0 + 68), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 2pt))
  for (i, ln) in lines.enumerate() {
    draw.content(P(x0 + 12, y0 + 95 + i * 27), anchor: "west", text(size: if lines.len() >= 3 { 9.2pt } else { 10pt })[#ln])
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 中央“照片”示意 =================
  draw.rect(P(322, 206), P(995, 624), fill: rgb("#cfd4d8"), stroke: none)
  draw.rect(P(322, 206), P(995, 330), fill: rgb("#e8eaec"), stroke: none)
  draw.rect(P(322, 520), P(995, 624), fill: rgb("#b89a86"), stroke: none)

  // 平板机身（略带倾斜）
  draw.line(P(430, 238), P(892, 252), P(858, 560), P(398, 536),
    fill: rgb("#2a2a2e"), stroke: (paint: rgb("#111111"), thickness: 2.4pt), close: true)
  // 屏幕（彩色磁贴网格示意）
  draw.line(P(448, 256), P(878, 268), P(846, 534), P(420, 514),
    fill: rgb("#e89a6a"), stroke: none, close: true)
  let tiles = (
    rgb("#3a6ea5"), rgb("#c0504d"), rgb("#e09040"), rgb("#5a8a4a"),
    rgb("#3a8a9a"), rgb("#7a5a9a"), rgb("#b85a7a"), rgb("#4a6a8a"),
  )
  for r in range(5) {
    for c in range(7) {
      let t = tiles.at(calc.rem(r * 3 + c, 8))
      let xx = 462 + c * 58 + r * 2
      let yy = 274 + r * 50
      draw.rect(P(xx, yy), P(xx + 46, yy + 36), fill: t,
        stroke: (paint: rgb("#ffffff"), thickness: 1.2pt))
    }
  }
  // 屏幕反光（左侧窄高光带）
  draw.line(P(486, 260), P(512, 261), P(468, 512), P(452, 511), fill: rgb("#ffffff"), stroke: none, close: true)

  // 红色键盘/保护套（右下）
  draw.line(P(600, 600), P(995, 570), P(995, 624), P(592, 624),
    fill: rgb("#c85a5a"), stroke: (paint: rgb("#8a3838"), thickness: 2pt), close: true)
  for (k) in range(6) {
    draw.line(P(614 + k * 62, 606), P(624 + k * 62, 620), stroke: (paint: rgb("#e08a8a"), thickness: 3pt))
  }

  // 左手（左下，握持）
  let lhand = ((300, 624), (300, 500), (330, 440), (380, 410), (420, 380), (446, 378),
    (458, 412), (440, 446), (420, 470), (450, 500), (520, 540), (560, 580), (590, 624))
  draw.line(..lhand.map(p => P(p.at(0), p.at(1))), fill: skin,
    stroke: (paint: skin2, thickness: 2pt), close: true)
  // 右手（右上，食指指向屏幕）
  let rhand = ((780, 240), (850, 220), (930, 240), (990, 292), (995, 360), (970, 420),
    (930, 430), (880, 390), (820, 350), (770, 340), (742, 332), (742, 312), (780, 300))
  draw.line(..rhand.map(p => P(p.at(0), p.at(1))), fill: skin,
    stroke: (paint: skin2, thickness: 2pt), close: true)
  // 食指（指向屏幕中部）
  draw.line(P(775, 300), P(706, 318), P(672, 322), P(668, 340), P(700, 350), P(760, 345),
    fill: skin, stroke: (paint: skin2, thickness: 2pt), close: true)
  // 指甲/指节小线
  draw.line(P(680, 330), P(678, 342), stroke: (paint: skin2, thickness: 1.4pt))
  draw.line(P(410, 398), P(444, 392), stroke: (paint: skin2, thickness: 1.4pt))

  // ================= 五个认知活动框 =================
  cbox(330, 14, 636, 186, [Memory], ("“Powerpoint has image", "editing capabilities.”"))
  cbox(680, 14, 991, 186, [Attention], ("Searching for the icon,", "guiding finger to press it"))
  cbox(10, 278, 316, 448, [Control], ("“What should I press", "now to edit a photo?”"))
  cbox(1016, 278, 1322, 448, [Reasoning], ("“Could I edit the photo in", "Powerpoint and take a", "screenshot to store it?”"))
  cbox(468, 616, 830, 778, [Decision-making], ("“I don’t have time to learn", "this, can I ask Mary to do it?”"))
}, length: 1cm)
