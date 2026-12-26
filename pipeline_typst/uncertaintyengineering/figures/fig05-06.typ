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
#set text(font: ("Noto Sans SC", "Arial"), size: 11pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 11pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 实心箭头：from→to，箭头三角长 len、半宽 hw
#let arrow(from, to, len: 30, hw: 6.5) = {
  let (x0, y0) = from
  let (x1, y1) = to
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let ex = dx / d
  let ey = dy / d
  let bx = x1 - ex * len
  let by = y1 - ey * len
  let px = -ey
  let py = ex
  draw.line(P(x0, y0), P(bx, by), stroke: st(1.3pt, black))
  draw.line(
    P(x1, y1), P(bx + px * hw, by + py * hw), P(bx - px * hw, by - py * hw),
    close: true, fill: black, stroke: none,
  )
}
#let gray = rgb("#aeaeae")

#context canvas({
  // 白色满幅底板固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 破裂区（上部灰区，边界按原图逐点量取）----------
  draw.line(
    P(122, 18), P(448, 18), P(448, 177),
    P(410, 174), P(390, 172), P(370, 170), P(350, 168), P(330, 166),
    P(310, 163), P(290, 159), P(270, 154), P(250, 149), P(230, 139),
    P(210, 132), P(190, 121), P(170, 105), P(150, 83), P(130, 46),
    close: true, fill: gray, stroke: none,
  )
  // ---------- 起皱区（下部灰区，边界按原图逐点量取）----------
  draw.line(
    P(55, 342), P(78, 340), P(98, 337), P(118, 331), P(138, 324),
    P(158, 316), P(178, 309), P(198, 298), P(218, 289), P(238, 280),
    P(258, 268), P(278, 257), P(298, 246), P(318, 237), P(338, 225),
    P(358, 216), P(378, 205), P(398, 197), P(418, 190), P(438, 186),
    P(448, 185), P(448, 385), P(55, 385),
    close: true, fill: gray, stroke: none,
  )

  // ---------- 右上角压制件照片（灰度示意近似，外框 382–533 × 14–179）----------
  // 杯体（深灰）
  draw.line(
    P(383, 44), P(394, 24), P(424, 11), P(464, 14), P(494, 31), P(511, 54),
    P(520, 80), P(530, 90), P(531, 98), P(510, 108), P(476, 128), P(440, 141),
    P(412, 148), P(388, 145), P(384, 95),
    close: true, fill: rgb("#555555"), stroke: st(0.3pt, rgb("#444444")),
  )
  // 顶部高光
  draw.line(
    P(392, 38), P(403, 21), P(430, 13), P(460, 18), P(482, 31),
    P(455, 33), P(424, 39), P(401, 50),
    close: true, fill: rgb("#8d8d8d"), stroke: none,
  )
  // 杯身中部暗带
  draw.line(
    P(404, 70), P(450, 56), P(495, 62), P(514, 84), P(500, 102), P(455, 116), P(410, 112),
    close: true, fill: rgb("#464646"), stroke: none,
  )
  // 底部翻边高光
  draw.line(
    P(383, 138), P(415, 146), P(454, 135), P(492, 116), P(530, 93),
    P(531, 99), P(494, 122), P(456, 143), P(420, 153), P(383, 149),
    close: true, fill: rgb("#bdbdbd"), stroke: none,
  )

  // ---------- 右下角起皱件照片（灰度示意近似，外框 378–518 × 246–351）----------
  draw.rect(P(378, 246), P(518, 351), fill: rgb("#5c5c5c"), stroke: st(0.3pt, rgb("#444444")))
  // 压边圈外的放射状起皱纹（右下部亮条）
  for i in range(13) {
    let a = (i / 12) * 1.15 + 0.12
    let cx = 392
    let cy = 268
    let r0 = 20
    // 末端限制在照片框内（y ≤ 349, x ≤ 516）
    let r1 = calc.min(
      96,
      (349 - cy) / calc.max(calc.sin(a), 0.01),
      (516 - cx) / calc.max(calc.cos(a), 0.01),
    )
    draw.line(
      P(cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)),
      P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)),
      stroke: st(0.9pt, rgb("#c8c8c8")),
    )
  }
  // 杯形内凹暗区（左上部）
  draw.line(
    P(378, 252), P(462, 248), P(486, 260), P(484, 286), P(448, 308),
    P(400, 318), P(378, 312),
    close: true, fill: rgb("#3f3f3f"), stroke: st(0.4pt, rgb("#2e2e2e")),
  )
  // 凹区上缘亮带
  draw.line(
    P(380, 254), P(458, 251), P(478, 260), P(474, 268), P(440, 264), P(380, 266),
    close: true, fill: rgb("#9a9a9a"), stroke: none,
  )

  // ---------- 坐标轴（x=54 竖轴，y=385 横轴，实心箭头）----------
  draw.line(P(54, 385), P(54, 26), stroke: st(1.2pt, black))
  draw.line(P(54, 15), P(47, 31), P(61, 31), close: true, fill: black, stroke: none)
  draw.line(P(54, 385), P(503, 385), stroke: st(1.2pt, black))
  draw.line(P(513, 385), P(496, 379), P(496, 391), close: true, fill: black, stroke: none)

  // ---------- 可接受边界（虚线）与稳定点、最最大点 ----------
  draw.line(
    P(55, 302), P(80, 291), P(100, 282), P(120, 273), P(140, 263),
    P(160, 254), P(180, 244), P(200, 235), P(220, 227), P(240, 219),
    P(260, 213), P(280, 206), P(292, 201), P(340, 194), P(360, 191),
    P(400, 185), P(420, 182), P(442, 180),
    stroke: (paint: black, thickness: 0.7pt, dash: "dashed"),
  )
  draw.circle(P(292, 201), radius: 5.5 * u, fill: white, stroke: st(0.9pt, black))
  draw.circle(P(442, 180), radius: 5.5 * u, fill: white, stroke: st(0.9pt, black))
  // 标注箭头：稳健 → 稳定点；最最大 → 最最大点
  arrow((192, 150), (286, 198), len: 32, hw: 6.5)
  arrow((482, 146), (448, 174), len: 26, hw: 6)

  // ---------- 文字 ----------
  txt(23, 205, rotate(-90deg, reflow: true)[压边力], size: 11.5pt)
  txt(23.5, 94, [$F_"Bh"$], size: 10.5pt)
  txt(270, 412.5, [拉深#h(18pt)比#h(9pt)$beta$], size: 11.5pt)
  txt(272.5, 62, [破裂], size: 11pt, fill: white)
  txt(272.5, 331.5, [起皱], size: 11pt, fill: white)
  txt(153, 141, [稳健], size: 11.5pt)
  txt(498, 131, [最最大], size: 12pt)
  txt(87, 189.5, [可接受], size: 11.5pt, anchor: "west")
  txt(87, 214.5, [产品], size: 11pt, anchor: "west")
})
