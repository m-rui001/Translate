// =====================================================================
// 图（第 19 章 图 4）—— via Nomentana 上的犹太“Torlonia”地下墓穴
// 原图：pipeline_typst/livedreligion/figures/bo_p428.jpg（787×610）
// 平面图：各独立地下墓室与扩展阶段（A–F 区，E1–E8 阶段/墓室），
// 比例尺 0–50 m，右上指北针。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 787
#set page(width: W * 1cm, height: 610 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let wall = rgb("#333333")
#let gal = rgb("#9e9e9e")

// 画一段走廊：灰色粗带 + 两侧墙线
#let corridor(pts, w: 7) = {
  for i in range(pts.len() - 1) {
    draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: w * 1pt + gal)
    draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: 1pt + wall)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(787, 610), fill: white, stroke: none)

  // ===== D 区（左上网格状廊道）=====
  corridor(((78, 84), (330, 96), (330, 118)), w: 9)
  corridor(((92, 46), (92, 124)), w: 7)
  corridor(((128, 38), (128, 126)), w: 7)
  corridor(((186, 42), (186, 82), (246, 82), (262, 34)), w: 7)
  corridor(((300, 28), (300, 76), (360, 86)), w: 7)
  corridor(((340, 42), (360, 96), (392, 100)), w: 7)
  corridor(((104, 100), (270, 108)), w: 7)
  draw.content(P(172, 38), text(size: 10pt, weight: "bold")[D], anchor: "center")

  // ===== E 区（左中向下）=====
  corridor(((84, 164), (250, 170), (372, 186), (480, 194)), w: 8)
  corridor(((112, 220), (96, 184)), w: 6)
  corridor(((126, 204), (170, 192)), w: 6)
  corridor(((150, 258), (196, 266), (214, 276)), w: 6)
  corridor(((196, 196), (196, 260), (260, 286)), w: 6)
  corridor(((260, 170), (286, 300), (206, 356)), w: 7)
  corridor(((360, 186), (360, 290)), w: 6)
  corridor(((96, 320), (150, 390), (126, 458)), w: 7)
  corridor(((126, 458), (160, 470)), w: 7)
  for (x, y, t) in ((150, 150, "E1"), (84, 190, "E2"), (134, 216, "E3"), (156, 250, "E4"),
    (118, 268, "E5"), (238, 194, "E6"), (284, 200, "E8"), (134, 290, "E7"), (238, 324, "E7")) {
    draw.content(P(x, y), text(size: 8pt)[#t], anchor: "center")
  }
  draw.content(P(224, 274), text(size: 11pt, weight: "bold")[E], anchor: "center")

  // ===== F 区（左下斜向线）=====
  draw.line(P(198, 480), P(300, 580), stroke: 1pt + wall)
  draw.line(P(210, 478), P(312, 578), stroke: 1pt + wall)
  draw.content(P(212, 520), text(size: 11pt, weight: "bold")[F], anchor: "center")

  // ===== C 区（右上）=====
  corridor(((384, 196), (404, 160), (460, 70)), w: 7)
  corridor(((470, 150), (506, 150), (544, 190)), w: 7)
  corridor(((384, 204), (472, 222), (490, 270)), w: 8)
  corridor(((430, 184), (444, 246)), w: 6)
  corridor(((520, 160), (520, 206)), w: 6)
  draw.rect(P(414, 118), P(432, 150), fill: rgb("#9e9e9e"), stroke: 0.6pt + wall)
  draw.rect(P(432, 120), P(446, 140), fill: rgb("#9e9e9e"), stroke: 0.6pt + wall)
  draw.content(P(530, 164), text(size: 11pt, weight: "bold")[C], anchor: "center")

  // ===== A 区（右下复杂墓室群）=====
  corridor(((486, 260), (530, 300), (660, 334), (742, 250)), w: 8)
  corridor(((700, 250), (700, 400), (600, 520)), w: 8)
  corridor(((560, 500), (640, 540)), w: 8)
  corridor(((600, 356), (690, 312)), w: 7)
  corridor(((520, 350), (520, 430)), w: 6)
  corridor(((470, 380), (600, 398)), w: 6)
  // 墓室小方块（带细部）
  for (x, y) in ((520, 296), (552, 310), (580, 360), (556, 372), (512, 396), (530, 420), (582, 424), (610, 444), (686, 374), (706, 326), (736, 344)) {
    draw.rect(P(x, y), P(x + 20, y + 16), fill: rgb("#c8c8c8"), stroke: 0.7pt + wall)
  }
  draw.content(P(672, 406), text(size: 11pt, weight: "bold")[A], anchor: "center")

  // ===== B 区（中下）=====
  corridor(((392, 428), (430, 470), (420, 534)), w: 7)
  corridor(((430, 440), (490, 460)), w: 6)
  corridor(((466, 400), (450, 500)), w: 6)
  draw.rect(P(452, 466), P(472, 482), fill: rgb("#c8c8c8"), stroke: 0.7pt + wall)
  draw.content(P(428, 480), text(size: 11pt, weight: "bold")[B], anchor: "center")

  // 比例尺
  draw.line(P(8, 590), P(390, 590), stroke: 1.4pt)
  for (k, lab) in ((0, "0"), (1, "10"), (2, "20"), (3, "30"), (4, "40"), (5, "50m")) {
    let xx = 10 + k * 76
    draw.line(P(xx, 582), P(xx, 600), stroke: 1pt)
    draw.content(P(xx, 572), text(size: 9pt)[#lab], anchor: "center")
  }
  // 指北针
  draw.content(P(726, 32), text(size: 10pt, weight: "bold")[N], anchor: "center")
  draw.line(P(732, 46), P(724, 90), stroke: 1.2pt)
  draw.line(P(724, 90), P(724, 74), stroke: 1.2pt)
  draw.line(P(724, 90), P(734, 70), stroke: 1.2pt)
})
