// =====================================================================
// 图 3.10 —— 圆筒截面与等效平壁的几何量（L = r_o − r_i）
// 原图：figures/fig03-10.png（1341×699 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 699
#let u = W / 1341
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1341, 699), fill: white, stroke: none)

  // ================= 左：圆筒截面 =================
  let cx = 500
  let cy = 310
  let R = 195
  let r = 100
  draw.circle(P(cx, cy), radius: R * u * 1cm, fill: white, stroke: 2.4pt)
  draw.circle(P(cx, cy), radius: r * u * 1cm, fill: white, stroke: 2.4pt)
  // 中心十字
  draw.line(P(cx - 15, cy), P(cx + 15, cy), stroke: 1.8pt)
  draw.line(P(cx, cy - 15), P(cx, cy + 15), stroke: 1.8pt)
  // rmean 弧（壁厚中线）
  draw.arc(P(cx, cy), radius: 148 * u * 1cm, start: 70deg, stop: 110deg, stroke: 1.2pt)

  // L = ro - ri 标注
  draw.content(P(200, 100), text(size: fs(24))[$L = r_o - r_i$], anchor: "west")
  draw.line(P(360, 130), P(430, 160), stroke: 1.6pt)
  draw.line(P(430, 160), P(412, 160), stroke: 1.6pt)
  draw.line(P(430, 160), P(418, 144), stroke: 1.6pt)

  // ro 标注
  draw.line(P(cx - 20, cy + 20), P(cx - 185, cy + 145), stroke: 1.6pt)
  draw.line(P(cx - 185, cy + 145), P(cx - 225, cy + 145), stroke: 1.6pt)
  draw.content(P(cx - 240, cy + 145), text(size: fs(24))[$r_o$], anchor: "east")
  // ri 标注
  draw.line(P(cx + 10, cy + 10), P(cx + 80, cy + 90), stroke: 1.6pt)
  draw.line(P(cx + 80, cy + 90), P(cx + 120, cy + 90), stroke: 1.6pt)
  draw.content(P(cx + 130, cy + 90), text(size: fs(24))[$r_i$], anchor: "west")
  // rmean 标注
  draw.line(P(cx + 60, cy - 105), P(cx + 180, cy - 190), stroke: 1.6pt)
  draw.line(P(cx + 180, cy - 190), P(cx + 230, cy - 190), stroke: 1.6pt)
  draw.content(P(cx + 245, cy - 190), text(size: fs(24))[$r_("mean")$], anchor: "west")
  // Ti / To 点标注
  draw.circle(P(cx, cy + r), radius: 6 * u * 1cm, fill: black, stroke: none)
  draw.line(P(cx - 6, cy + r), P(cx - 80, cy + r + 70), stroke: 1.4pt)
  draw.line(P(cx - 80, cy + r + 70), P(cx - 110, cy + r + 70), stroke: 1.4pt)
  draw.content(P(cx - 120, cy + r + 70), text(size: fs(22))[$T_i$], anchor: "east")
  draw.circle(P(cx + 140, cy + 136), radius: 6 * u * 1cm, fill: black, stroke: none)
  draw.line(P(cx + 140, cy + 136), P(cx + 200, cy + 190), stroke: 1.4pt)
  draw.line(P(cx + 200, cy + 190), P(cx + 235, cy + 190), stroke: 1.4pt)
  draw.content(P(cx + 245, cy + 190), text(size: fs(22))[$T_o$], anchor: "west")

  draw.content(P(cx, 600), text(size: fs(23))[截面], anchor: "center")
  draw.content(P(cx, 635), text(size: fs(23))[圆柱], anchor: "center")

  // ================= 右：等效平壁 =================
  let sx0 = 990
  let sx1 = 1150
  let sy0 = 100
  let sy1 = 500
  draw.line(P(sx0, sy0), P(sx0, sy1), stroke: 4pt)
  draw.line(P(sx1, sy0), P(sx1, sy1), stroke: 4pt)
  // 中心虚线
  draw.line(P((sx0 + sx1) / 2, sy0 + 10), P((sx0 + sx1) / 2, sy1 - 10), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 顶部 L 尺寸线
  draw.line(P(sx0, 70), P(sx1, 70), stroke: 1.4pt)
  draw.line(P(sx0, 70), P(sx0 + 18, 62), stroke: 1.4pt)
  draw.line(P(sx0, 70), P(sx0 + 18, 78), stroke: 1.4pt)
  draw.line(P(sx1, 70), P(sx1 - 18, 62), stroke: 1.4pt)
  draw.line(P(sx1, 70), P(sx1 - 18, 78), stroke: 1.4pt)
  draw.content(P((sx0 + sx1) / 2, 45), text(size: fs(24))[$L$], anchor: "center")

  // Ti / To 标注
  draw.circle(P(sx0, 220), radius: 6 * u * 1cm, fill: black, stroke: none)
  draw.line(P(sx0 - 6, 220), P(930, 170), stroke: 1.4pt)
  draw.line(P(930, 170), P(900, 170), stroke: 1.4pt)
  draw.content(P(890, 170), text(size: fs(22))[$T_i$], anchor: "east")
  draw.circle(P(sx1, 260), radius: 6 * u * 1cm, fill: black, stroke: none)
  draw.line(P(sx1 + 6, 260), P(1210, 210), stroke: 1.4pt)
  draw.line(P(1210, 210), P(1240, 210), stroke: 1.4pt)
  draw.content(P(1250, 210), text(size: fs(22))[$T_o$], anchor: "west")

  // 左侧轴线（带“+”号的刻度线）
  draw.line(P(850, 300), P(850, 540), stroke: 1.4pt)
  for i in range(5) {
    draw.line(P(840, 340 + i * 44), P(860, 340 + i * 44), stroke: 1.2pt)
  }
  draw.content(P(850, 575), text(size: fs(20))[+], anchor: "center")

  // rmean 水平箭头
  draw.line(P(890, 380), P(sx0 + 5, 380), stroke: 1.6pt)
  draw.line(P(sx0 + 5, 380), P(sx0 - 15, 372), stroke: 1.6pt)
  draw.line(P(sx0 + 5, 380), P(sx0 - 15, 388), stroke: 1.6pt)
  draw.content(P(935, 355), text(size: fs(22))[$r_("mean")$], anchor: "center")
  // ri 和 ro 水平箭头/标注
  draw.line(P(890, 440), P(sx0, 440), stroke: 1.2pt)
  draw.content(P(915, 415), text(size: fs(22))[$r_i$], anchor: "center")
  draw.line(P(890, 485), P(sx1, 485), stroke: 1.2pt)
  draw.content(P(915, 510), text(size: fs(22))[$r_o$], anchor: "center")

  draw.content(P(1070, 600), text(size: fs(23))[等效平板], anchor: "center")
})
