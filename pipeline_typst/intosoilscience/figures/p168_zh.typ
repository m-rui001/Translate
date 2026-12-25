// =====================================================================
// 图：地壳中最丰富的矿物（按体积/质量百分比；中文重绘）
// 原图：figures/p168_zh.png（1387×1353 px）
// 饼图圆心 (754,691)、半径 554 px，扇区角度按原图逐条量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PW = 1387
#let PH = 1353
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, lang: "zh", region: "cn")

#let CX = 754
#let CY = 691
#let R = 554
// 扇区颜色（原图取样）
#let c-plag = rgb(43, 108, 212)
#let c-nonsil = rgb(31, 42, 107)
#let c-other = rgb(169, 163, 35)
#let c-clay = rgb(142, 68, 173)
#let c-mica = rgb(63, 169, 184)
#let c-amph = rgb(232, 92, 26)
#let c-pyx = rgb(46, 139, 87)
#let c-qtz = rgb(240, 160, 0)
#let c-alk = rgb(214, 39, 40)

// 扇区：颜色、起止角（度，逆时针自 +x 轴）
#let slices = (
  (c-nonsil, 90.4, 119.2),
  (c-other, 119.2, 130.0),
  (c-clay, 130.0, 148.0),
  (c-mica, 148.0, 166.0),
  (c-amph, 166.0, 184.0),
  (c-pyx, 184.0, 223.6),
  (c-qtz, 223.6, 266.8),
  (c-alk, 266.8, 310.0),
  (c-plag, 310.0, 450.4),
)

// 生成扇区多边形顶点（每 2° 取一点，保证弧线平滑）
#let wedge(a0, a1) = {
  let pts = ((CX, CY),)
  let a = a0
  while a <= a1 {
    let th = a * 1deg
    pts.push((CX + R * calc.cos(th), CY - R * calc.sin(th)))
    a = a + 2
  }
  let th = a1 * 1deg
  pts.push((CX + R * calc.cos(th), CY - R * calc.sin(th)))
  pts
}

#let white = white
#let gray = rgb(85, 85, 85)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 9 个扇区（白色细缝用白色描边实现）
  for s in slices {
    let (col, a0, a1) = s
    draw.line(..wedge(a0, a1).map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: 1.4pt + white)
  }

  // 扇区内部的白色名称与百分比（按原图两行排版）
  draw.content(P(1057, 559), text(size: 8.3pt, fill: white)[斜长石], anchor: "center")
  draw.content(P(1057, 600), text(size: 8.3pt, fill: white)[39%], anchor: "center")
  draw.content(P(853, 975), text(size: 8.3pt, fill: white)[碱性长石], anchor: "center")
  draw.content(P(853, 1017), text(size: 8.3pt, fill: white)[12%], anchor: "center")
  draw.content(P(616, 961), text(size: 8.3pt, fill: white)[石英], anchor: "center")
  draw.content(P(616, 1002), text(size: 8.3pt, fill: white)[12%], anchor: "center")
  draw.content(P(457, 797), text(size: 8.3pt, fill: white)[辉石], anchor: "center")
  draw.content(P(457, 838), text(size: 8.3pt, fill: white)[11%], anchor: "center")

  // 扇区外部的灰色名称（左对齐）
  draw.content(P(516, 30), text(size: 6.5pt, fill: rgb(105, 105, 105))[非硅酸盐 8%], anchor: "west")
  draw.content(P(291, 127), text(size: 6.5pt, fill: rgb(105, 105, 105))[其他硅酸盐 3%], anchor: "west")
  draw.content(P(175, 240), text(size: 6.5pt, fill: rgb(105, 105, 105))[黏土矿物 5%], anchor: "west")
  draw.content(P(86, 420), text(size: 6.5pt, fill: rgb(105, 105, 105))[云母 5%], anchor: "west")
  draw.content(P(22, 625), text(size: 6.5pt, fill: rgb(105, 105, 105))[角闪石 5%], anchor: "west")
})
