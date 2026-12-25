// =====================================================================
//  图 ch06_fig05 —— 三维器件盒内导电细丝的电流密度 J (A/m²) 分布示意
//  （云图为定性矢量近似）及右侧色标
//  原图：figures/ch06_fig05.png（685×295），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 295, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 295 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let rnd(i) = calc.fract(calc.sin(i * 12.9898 + 2.1) * 43758.5453)

#context canvas({
  draw.rect(P(0, 0), P(W, 295), fill: white, stroke: none)

  // ================= 三维线框盒 =================
  let wire = st(ink, 2.4pt)
  // 前面矩形
  draw.line(P(2, 80), P(2, 276), P(420, 276), P(420, 80), close: true, stroke: wire)
  // 后面矩形
  draw.line(P(242, 8), P(630, 8), P(630, 210), P(530, 210), stroke: wire)
  // 连接前后角
  draw.line(P(2, 80), P(242, 8), stroke: wire)
  draw.line(P(420, 80), P(630, 8), stroke: wire)
  draw.line(P(2, 276), P(242, 276), stroke: wire)
  draw.line(P(420, 276), P(630, 210), stroke: wire)

  // ================= 导电细丝云团（定性近似） =================
  // 外层浅蓝光晕
  for k in range(46) {
    let t = k / 45
    let cy = 62 + t * 200
    let cx = 188 + 12 * calc.sin(t * 9) + (rnd(k * 3.7) - 0.5) * 22
    let rr = 13 + 10 * rnd(k * 5.3) + 7 * calc.sin(t * 5)
    circle(cx, cy, rr, fill: rgb(80, 110, 180, 40), stroke: none)
  }
  // 中层蓝紫
  for k in range(38) {
    let t = k / 37
    let cy = 72 + t * 178
    let cx = 189 + 8 * calc.sin(t * 11) + (rnd(k * 7.1) - 0.5) * 14
    let rr = 8 + 9 * rnd(k * 9.7)
    circle(cx, cy, rr, fill: rgb(40, 60, 155, 160), stroke: none)
  }
  // 内层青蓝
  for k in range(26) {
    let t = k / 25
    let cy = 82 + t * 156
    let cx = 190 + 5 * calc.sin(t * 13 + 1) + (rnd(k * 11.3) - 0.5) * 10
    let rr = 4 + 5 * rnd(k * 13.9)
    circle(cx, cy, rr, fill: rgb(40, 150, 190, 200), stroke: none)
  }
  // 顶部与底部高亮（浅白/粉）
  ellipse(190, 66, 34, 14, fill: rgb(200, 205, 230, 140), stroke: none)
  ellipse(192, 258, 28, 10, fill: rgb(70, 60, 160, 170), stroke: none)
  // 高电流红点
  for (x, y, r) in ((182, 102, 4), (192, 120, 5), (186, 148, 4), (196, 168, 3), (188, 190, 3.5)) {
    circle(x, y, r, fill: rgb(210, 40, 40), stroke: none)
  }
  // 细丝中心白色亮线
  draw.catmull(P(188, 80), P(190, 110), P(187, 140), P(192, 170), P(190, 200), P(193, 240), stroke: st(rgb("#e8f4ff"), 1.6pt))

  // ================= 色标 =================
  let cbx0 = 582
  let cbx1 = 606
  let cby0 = 58
  let cby1 = 200
  let cols = (
    rgb("#f0f0f0"), rgb("#e8e0d8"), rgb("#e0c0b0"), rgb("#d8a080"), rgb("#d07040"),
    rgb("#d04020"), rgb("#c82010"), rgb("#c84030"), rgb("#d07020"), rgb("#d0a020"),
    rgb("#c8c040"), rgb("#a8c040"), rgb("#70b840"), rgb("#30a840"), rgb("#20a060"),
    rgb("#20a0a0"), rgb("#2090c0"), rgb("#2070c0"), rgb("#2040b0"), rgb("#101060"), rgb("#080820"),
  )
  let n = cols.len()
  for (i, c) in cols.enumerate() {
    let y0 = cby0 + (cby1 - cby0) * i / n
    let y1 = cby0 + (cby1 - cby0) * (i + 1) / n
    draw.rect(P(cbx0, y0), P(cbx1, y1), fill: c, stroke: none)
  }
  // 色标左侧斜带（示意灰阶）
  pl(((558, 62), (574, 62), (582, 198), (566, 198)), fill: ink, stroke: st(ink, 0.8pt), close: true)

  txt(614, 30, [J (A/m²)], size: 13pt, anchor: "west")
  // 刻度线
  ln((cbx1 + 3, 88), (cbx1 + 12, 88), stroke: st(ink, 1.4pt))
  ln((cbx1 + 3, 132), (cbx1 + 12, 132), stroke: st(ink, 1.4pt))
  ln((cbx1 + 3, 172), (cbx1 + 12, 172), stroke: st(ink, 1.4pt))
  txt(616, 88, [6.5·$10^13$], size: 12pt, anchor: "west")
  txt(616, 132, [4.3·$10^13$], size: 12pt, anchor: "west")
  txt(616, 172, [2.2·$10^13$], size: 12pt, anchor: "west")
})
