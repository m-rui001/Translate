// =====================================================================
// 图 5.6 —— 压边力 F_Bh 与拉深比 β 的可接受工艺窗口示意
// 原图：figures/fig05-06.png（574×433）
// 说明：左上原点像素坐标；上灰区=破裂，下灰区=起皱；虚线为可接受边界，
//       右上/右下两张实物照片用灰度矢量图形示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 574
#let H = 433
#let wcm = 11.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let gray1 = rgb("#b4b4b4")
#let gray2 = rgb("#9e9e9e")

#context canvas({
  // 白色满幅底板固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 破裂区（上部灰区）----------
  draw.line(
    P(88, 17), P(447, 17), P(447, 172),
    P(400, 175), P(350, 171), P(300, 163), P(250, 151),
    P(200, 130), P(150, 87), P(110, 45), close: true,
    fill: gray1, stroke: none,
  )
  // ---------- 起皱区（下部灰区）----------
  draw.line(
    P(55, 385), P(447, 385), P(447, 186),
    P(400, 194), P(350, 217), P(300, 243), P(250, 271),
    P(200, 295), P(150, 318), P(100, 334), P(55, 340), close: true,
    fill: gray1, stroke: none,
  )

  // ---------- 右上角压制件照片（灰度示意近似）----------
  draw.line(
    P(392, 22), P(445, 22), P(470, 30), P(500, 44), P(520, 62), P(548, 72),
    P(548, 108), P(515, 120), P(470, 132), P(410, 148), P(398, 130),
    P(390, 100), P(405, 70), close: true,
    fill: rgb("#777777"), stroke: st(0.3pt, rgb("#555555")),
  )
  draw.line(
    P(405, 40), P(445, 36), P(478, 50), P(495, 70), P(470, 86), P(430, 78), P(410, 60),
    close: true, fill: rgb("#a9a9a9"), stroke: none,
  )
  draw.line(
    P(420, 60), P(460, 66), P(470, 86), P(435, 94), P(415, 80), close: true,
    fill: rgb("#6a6a6a"), stroke: none,
  )

  // ---------- 右下角起皱件照片（灰度示意近似）----------
  draw.rect(P(384, 246), P(556, 360), fill: rgb("#5c5c5c"), stroke: st(0.3pt, rgb("#444444")))
  draw.line(
    P(400, 256), P(520, 248), P(552, 264), P(552, 322), P(480, 348), P(410, 342), P(388, 310),
    close: true, fill: rgb("#8c8c8c"), stroke: st(0.4pt, rgb("#3a3a3a")),
  )
  // 起皱放射状条纹
  for i in range(14) {
    let a = (i / 13) * 0.9 - 0.45
    draw.line(P(470, 300), P(470 + 75 * calc.cos(a), 300 + 48 * calc.sin(a)), stroke: st(0.25pt, rgb("#b0b0b0")))
  }
  draw.line(
    P(430, 262), P(500, 256), P(540, 272), P(530, 296), P(465, 300), P(425, 286), close: true,
    fill: rgb("#d2d2d2"), stroke: none,
  )

  // ---------- 坐标轴 ----------
  draw.line(P(50, 385), P(50, 22), stroke: st(1.2pt, black))
  draw.line(P(50, 385), P(512, 385), stroke: st(1.2pt, black))
  draw.line(P(50, 25), P(43, 42), stroke: st(1.2pt, black))
  draw.line(P(50, 25), P(57, 42), stroke: st(1.2pt, black))
  draw.line(P(508, 385), P(492, 379), stroke: st(1.2pt, black))
  draw.line(P(508, 385), P(492, 391), stroke: st(1.2pt, black))

  // ---------- 可接受边界（虚线）与稳健点、最最大点 ----------
  draw.line(
    P(55, 300), P(120, 272), P(190, 242), P(250, 220), P(292, 205),
    P(340, 196), P(390, 189), P(444, 185),
    stroke: (paint: black, thickness: 0.7pt, dash: "dashed"),
  )
  draw.circle(P(292, 205), radius: 5 * u, fill: white, stroke: st(1pt, black))
  draw.circle(P(444, 185), radius: 5 * u, fill: white, stroke: st(1pt, black))
  // 标注箭头：稳健
  draw.line(P(168, 150), P(285, 198), stroke: st(1.2pt, black))
  draw.line(P(285, 198), P(270, 190), stroke: st(1.2pt, black))
  draw.line(P(285, 198), P(269, 200), stroke: st(1.2pt, black))
  // 标注箭头：最最大
  draw.line(P(478, 145), P(448, 180), stroke: st(1.2pt, black))
  draw.line(P(448, 180), P(452, 166), stroke: st(1.2pt, black))
  draw.line(P(448, 180), P(461, 176), stroke: st(1.2pt, black))

  // ---------- 文字 ----------
  txt(22, 205, rotate(-90deg, reflow: true)[压边力], size: 10pt)
  txt(22, 118, [$F_"Bh"$], size: 9pt)
  txt(258, 420, [拉深    比  $beta$], size: 10pt)
  txt(262, 66, [破裂], size: 10pt, fill: white)
  txt(262, 337, [起皱], size: 10pt, fill: white)
  txt(150, 125, [稳健], size: 10pt)
  txt(505, 122, [最最大], size: 10pt)
  txt(75, 185, [可接受], size: 10pt, anchor: "west")
  txt(75, 215, [产品], size: 10pt, anchor: "west")
})
