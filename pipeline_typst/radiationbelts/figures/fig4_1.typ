// =====================================================================
// 图 4.1 —— 辐射带电子最重要的波模在赤道附近的出现区域（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig4_1.png（1161×685 px）
// 内容：黑色弓形线为磁层顶；地球（蓝圆）位于 (585,403)；
// 黑色闭合轮廓为等离子体层；各色块示意不同波模的出现区：
//   浅蓝（左上）= EMIC 波，粉红/鲑色（右侧大区）= 哨声模合唱，
//   绿色（地球周围）= 等离子体层嘶声；左侧紫字 = 磁声噪声；
//   左边界斜排 磁层顶 与 magnetosheath。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 685
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  // ---------- 磁层顶大弓形边界 ----------
  let arch = ((20, 660), (35, 520), (75, 400), (160, 260), (310, 130), (500, 45),
              (690, 55), (860, 130), (1000, 250), (1100, 400), (1145, 660))
  curve(arch, u, color: ink, w: lw(3.2, u))

  // ---------- 各波模出现区色块（柔和的椭圆/曲线色带） ----------
  // 等离子体层嘶声：地球周围绿色区
  oval(585, 400, 195, 180, u, fill: rgb("#d9f0e4"), color: none, w: 0pt)
  // EMIC 波：左上浅蓝大区 + 中部蓝区
  oval(445, 230, 185, 150, u, fill: rgb("#93c4e3"), color: none, w: 0pt)
  oval(560, 280, 150, 110, u, fill: rgb("#b9c9dd"), color: none, w: 0pt)
  // 哨声模合唱：右侧鲑色大区 + 上中部深粉区
  oval(700, 390, 250, 230, u, fill: rgb("#e69c9d"), color: none, w: 0pt)
  oval(610, 220, 150, 110, u, fill: rgb("#cb819c"), color: none, w: 0pt)
  // 下方延伸的鲑色区（原图向下延伸至 y≈650）
  oval(700, 500, 215, 190, u, fill: rgb("#e69c9d"), color: none, w: 0pt)

  // ---------- 等离子体层（黑色闭合轮廓） ----------
  let pl = ((585, 210), (690, 225), (760, 300), (775, 400), (745, 500),
            (660, 585), (560, 598), (475, 540), (430, 450), (420, 360), (460, 265), (520, 220))
  curve(pl, u, color: ink, w: lw(3.0, u), close: true, fill: rgb("#eef5f4"))

  // 地球
  circ(585, 403, 40, u, fill: rgb("#3278bb"), color: none, w: 0pt)

  // ---------- 文字标签 ----------
  let boxlbl(x, y, body, boldbox: false) = {
    draw.rect(P(x - 76, y - 16, u), P(x + 76, y + 16, u), fill: white, stroke: none)
    draw.content(P(x, y, u), anchor: "center", text(font: cfont, size: 9pt)[#body])
  }
  // 等离子体层嘶声（白底）
  boxlbl(588, 205, [等离子体层嘶声])
  // 等离子体层（白底，地球下方）
  boxlbl(565, 500, [等离子体层])
  // 哨声模合唱（白底，右下方）
  boxlbl(740, 485, [哨声模合唱])

  // 磁声噪声（左侧紫字，无底框）
  draw.content(P(225, 410, u), anchor: "center", text(font: cfont, size: 9pt, fill: rgb("#9a3f9e"))[磁声噪声])

  // 斜排 EMIC 波（左上方白色斜框文字）
  draw.content(P(360, 175, u), anchor: "center", rotate(-42deg, reflow: true,
    box(fill: white, inset: 3pt, text(font: cfont, size: 9pt)[EMIC 波])))
  // 斜排 磁层顶 与 magnetosheath（沿左侧边界）
  draw.content(P(128, 300, u), anchor: "center", rotate(-52deg, reflow: true,
    text(font: cfont, size: 9pt)[磁层顶]))
  draw.content(P(105, 385, u), anchor: "center", rotate(-56deg, reflow: true,
    text(font: pfont, size: 8.5pt)[磁鞘]))

  // 紫色箭头：指向等离子体层嘶声区
  arrow((455, 430), (500, 300), u, color: rgb("#a03f9e"), w: lw(1.8, u), scale: 0.8)
  // 底部（原图被裁切）文字
  draw.content(P(160, 632, u), anchor: "center", text(font: cfont, size: 8.5pt)[磁层顶处的 ULF 波])
})
