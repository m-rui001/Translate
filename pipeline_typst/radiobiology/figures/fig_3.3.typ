// =====================================================================
// 图 3.3 —— 活性氧/活性氮（ROS/RNS）对蛋白质、脂质与 DNA 的氧化损伤
// 原图：pipeline_typst/radiobiology/figures/fig_3.3.png（933×528 px）
// 底部中央 ROS/RNS 向三条分支发出箭头：
// 左：蛋白质（羰基化、S-谷胱甘肽化、酪氨酸硝化）；
// 中：多不饱和脂肪酸（脂质过氧化 → MDA、4-HNE、F2-异前列腺素）；
// 右：DNA（单/双链断裂、8-oxodG、OGG1）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 933
#set page(width: W * 1cm, height: 528 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(120, 70, 150)
#let c-grey = rgb(232, 232, 232)
#let c-blue = rgb(40, 100, 160)

// 灰色半透明椭圆背景（文字衬底）
#let softblob(cx, cy, rx, ry) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: c-grey, stroke: none)
}
// 空心箭头（黑线）
#let arrow(x0, y0, x1, y1, col: rgb(90, 90, 90), w: 1.6pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + col)
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 10 * calc.cos(a), y1 + 10 * calc.sin(a)), stroke: w + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(933, 528), fill: white, stroke: none)

  // ---------- 中央 ROS/RNS 圆 ----------
  draw.circle(P(400, 445), radius: 42 * u, fill: rgb(245, 245, 245), stroke: rgb(120, 120, 120) + 0.8pt)
  for (dx, dy, col) in ((-22, -26, rgb(230, 190, 90)), (22, -24, rgb(230, 190, 90)), (0, 22, rgb(230, 190, 90)), (-28, 8, rgb(230, 190, 90)), (28, 10, rgb(230, 190, 90))) {
    draw.circle(P(400 + dx, 445 + dy), radius: 8 * u, fill: col, stroke: none)
  }
  draw.content(P(400, 445), text(size: 10pt, fill: c-blue, weight: "bold")[RNS/ROS], anchor: "center")

  // 三条黑色折线箭头
  draw.line(P(358, 445), P(70, 445), P(70, 370), stroke: 1.6pt + rgb(90, 90, 90))
  draw.line(P(70, 370), P(64, 382), stroke: 1.6pt + rgb(90, 90, 90))
  draw.line(P(70, 370), P(76, 382), stroke: 1.6pt + rgb(90, 90, 90))
  arrow(400, 402, 400, 360, w: 1.6pt)
  draw.line(P(442, 445), P(660, 445), P(660, 370), stroke: 1.6pt + rgb(90, 90, 90))
  draw.line(P(660, 370), P(654, 382), stroke: 1.6pt + rgb(90, 90, 90))
  draw.line(P(660, 370), P(666, 382), stroke: 1.6pt + rgb(90, 90, 90))

  // ================= 左：蛋白质 =================
  softblob(120, 190, 118, 85)
  draw.content(P(12, 155), text(size: 9pt)[蛋白质羰基化], anchor: "mid-west")
  draw.content(P(40, 195), text(size: 9pt)[S-谷胱甘肽化], anchor: "mid-west")
  draw.content(P(38, 235), text(size: 9pt)[酪氨酸硝化], anchor: "mid-west")
  // 蛋白飘带示意
  let pts = ()
  for i in range(21) {
    let t = i / 20
    pts.push(P(42 + 38 * calc.sin(t * 6 * calc.pi), 258 + 26 * t + 6 * calc.cos(t * 12 * calc.pi)))
  }
  draw.line(..pts, stroke: 1.6pt + rgb(160, 110, 180))
  draw.content(P(58, 325), text(size: 10pt, fill: c-purp, weight: "bold")[蛋白质], anchor: "center")

  // ================= 中：脂质 =================
  softblob(400, 88, 140, 78)
  draw.content(P(400, 32), text(size: 9pt)[丙二醛], anchor: "center")
  draw.content(P(400, 72), text(size: 9pt)[4-羟基-2-壬烯醛], anchor: "center")
  draw.content(P(400, 112), text(size: 9pt)[F₂-异前列腺素], anchor: "center")
  draw.content(P(400, 205), text(size: 10pt, weight: "bold")[脂质过氧化], anchor: "center")
  arrow(400, 230, 400, 172, w: 1.2pt)
  // 脂质分子：紫色球 + 两条尾
  draw.circle(P(400, 275), radius: 16 * u, fill: rgb(190, 150, 200), stroke: rgb(150, 110, 160) + 0.8pt)
  draw.line(P(392, 288), P(388, 315), P(394, 335), stroke: 1.5pt + rgb(205, 180, 215))
  draw.line(P(406, 288), P(410, 315), P(404, 335), stroke: 1.5pt + rgb(205, 180, 215))
  draw.content(P(400, 325), text(size: 10pt, fill: c-purp, weight: "bold")[PUFAs], anchor: "center")

  // ================= 右：DNA =================
  softblob(690, 225, 165, 75)
  draw.content(P(555, 185), text(size: 9pt)[单链或双链断裂], anchor: "mid-west")
  draw.content(P(545, 225), text(size: 9pt)[7,8-二氢-8-氧代-2'-脱氧鸟苷（8-oxodG）], anchor: "mid-west")
  draw.content(P(550, 265), text(size: 9pt)[8-oxo-dG DNA 糖基化酶 1（OGG1）], anchor: "mid-west")
  // DNA 双螺旋
  for ph in (0deg, 180deg) {
    let pts = ()
    for i in range(61) {
      let t = i / 60
      let x = 575 + t * 190
      let y = 300 + 11 * calc.sin(t * 8 * calc.pi * 1deg + ph)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: 1.8pt + rgb(170, 100, 180))
  }
  draw.content(P(690, 325), text(size: 10pt, fill: c-purp, weight: "bold")[DNA], anchor: "center")
})
