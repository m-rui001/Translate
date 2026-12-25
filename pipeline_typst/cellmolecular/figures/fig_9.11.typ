// =====================================================================
// 图 9.11 -- 冈崎片段引物的去除:一种 DNA 修复形式
// 原图:figures/fig_9.11.png(1095×973)
// 解旋酶(绿三角)打开复制叉;DNA 聚合酶 I(蓝)边水解引物 NMPs
// 边在 3' 端补加 dNTPs;DNA 连接酶(红)缝合片段。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1095
#let H = 973
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let purp = rgb("#8a2be2")
#let lpurp = rgb("#c08ae8")
#let greenc = rgb("#10a040")
#let bluec = rgb("#0022ee")
#let redc = rgb("#dd1111")

// 用折线近似平滑曲线
#let poly(pts, col, w: 3pt, dash: none) = {
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
      stroke: (paint: col, thickness: w, dash: dash))
  }
}

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部标题 2 行
  draw.content(P(550, 30), text(size: 27.47pt, weight: "bold")[去除冈崎片段引物：])
  draw.content(P(550, 78), text(size: 27.47pt, weight: "bold")[一种形式的DNA修复])

  // 上链(黑色实线)
  poly(((95, 240), (300, 248), (500, 262), (700, 285), (840, 310), (870, 335), (980, 340)), black)
  // 上链内侧紫色模板/新链
  poly(((95, 275), (300, 280), (500, 292), (700, 310), (840, 332)), purp)
  // 下链(黑色实线)
  poly(((95, 548), (300, 540), (500, 530), (700, 512), (840, 490), (870, 465), (980, 462)), black)
  // 下链内侧紫色链(含冈崎片段)
  poly(((95, 520), (300, 515), (500, 505), (700, 490), (840, 470)), purp)

  // 解旋酶(绿色三角,向右)
  draw.line(P(868, 332), P(868, 472), stroke: (paint: greenc, thickness: 3pt))
  draw.line(P(868, 332), P(970, 400), stroke: (paint: greenc, thickness: 3pt))
  draw.line(P(868, 472), P(970, 400), stroke: (paint: greenc, thickness: 3pt))
  draw.content(P(940, 365), anchor: "west", text(size: 22.27pt, weight: "bold", fill: greenc)[解旋酶])

  // 3'/5' 端点标注
  draw.content(P(50, 245), text(size: 23.76pt, weight: "bold")[3'])
  draw.content(P(50, 555), text(size: 23.76pt, weight: "bold")[5'])
  draw.content(P(800, 345), text(size: 20.79pt, weight: "bold")[3'])
  draw.content(P(800, 465), text(size: 20.79pt, weight: "bold")[5'])

  // 标签:leading strand / lagging strand
  draw.content(P(790, 180), anchor: "west", text(size: 17.82pt, weight: "bold")[前导])
  draw.content(P(790, 210), anchor: "west", text(size: 17.82pt, weight: "bold")[链])
  draw.line(P(760, 225), P(700, 295), stroke: (paint: black, thickness: 2pt), mark: (end: "stealth", scale: 0.7))

  draw.content(P(30, 410), anchor: "west", text(size: 17.82pt, weight: "bold")[后随])
  draw.content(P(30, 440), anchor: "west", text(size: 17.82pt, weight: "bold")[链])
  draw.line(P(110, 455), P(190, 545), stroke: (paint: black, thickness: 2pt), mark: (end: "stealth", scale: 0.7))

  draw.content(P(835, 555), anchor: "west", text(size: 17.82pt, weight: "bold")[后随])
  draw.content(P(835, 585), anchor: "west", text(size: 17.82pt, weight: "bold")[链])
  draw.line(P(830, 550), P(760, 505), stroke: (paint: black, thickness: 2pt), mark: (end: "stealth", scale: 0.7))

  // 左侧:正在被降解的 RNA 引物,释放 NMPs(紫色小块 + 对勾)
  draw.content(P(105, 360), anchor: "west", text(size: 19.3pt, weight: "bold", fill: purp)[NMPs])
  for i in range(4) {
    let x = 195 + i * 25
    let y = 330 + i * 14
    draw.line(P(x, y), P(x + 12, y - 12), stroke: (paint: lpurp, thickness: 2.5pt))
    draw.line(P(x + 12, y - 12), P(x + 26, y + 6), stroke: (paint: lpurp, thickness: 2.5pt))
  }
  // 紫色弯箭头:引物 NMPs 被释放
  draw.line(P(360, 435), P(520, 390), stroke: (paint: purp, thickness: 3pt), mark: (end: "stealth", scale: 0.8, paint: purp))
  draw.line(P(520, 390), P(620, 430), stroke: (paint: purp, thickness: 3pt))

  // dNTPs 对勾(黑色)
  draw.content(P(430, 390), anchor: "west", text(size: 19.3pt, weight: "bold")[dNTPs])
  for i in range(3) {
    let x = 400 + i * 35
    let y = 360 - (if calc.even(i) { 0 } else { 12 })
    draw.line(P(x, y), P(x + 10, y + 12), stroke: (paint: black, thickness: 2.5pt))
    draw.line(P(x + 10, y + 12), P(x + 24, y - 10), stroke: (paint: black, thickness: 2.5pt))
  }
  draw.line(P(560, 380), P(590, 455), stroke: (paint: black, thickness: 2.5pt), mark: (end: "stealth", scale: 0.8))

  // DNA pol I(蓝色团块)
  let blob(cx, cy, r, col) = {
    draw.circle(P(cx, cy), radius: r, fill: col, stroke: none)
  }
  blob(560, 480, 22pt, bluec)
  blob(590, 472, 18pt, bluec)
  blob(575, 462, 16pt, bluec)
  draw.content(P(625, 560), anchor: "west", text(size: 17.82pt, weight: "bold", fill: bluec)[DNA])
  draw.content(P(625, 590), anchor: "west", text(size: 17.82pt, weight: "bold", fill: bluec)[pol I])

  // DNA 连接酶(红色团块)
  blob(240, 525, 22pt, redc)
  blob(250, 548, 18pt, redc)
  blob(225, 548, 16pt, redc)
  draw.content(P(230, 620), anchor: "west", text(size: 17.82pt, weight: "bold", fill: redc)[DNA])
  draw.content(P(230, 650), anchor: "west", text(size: 17.82pt, weight: "bold", fill: redc)[连接酶])

  // 下方三条要点
  draw.content(P(100, 710), anchor: "west", text(size: 18.56pt, weight: "bold", fill: bluec)[• DNA聚合酶1与引物的5'端结合])
  draw.content(P(100, 755), anchor: "west", text(size: 18.56pt, weight: "bold", fill: bluec)[• DNA聚合酶1将dNMP添加到较新的冈崎片段的3'端])
  draw.content(P(100, 795), anchor: "west", text(size: 18.56pt, weight: "bold")[片段，因为它从......将NMP从5'水解至3'])
  draw.content(P(100, 835), anchor: "west", text(size: 18.56pt, weight: "bold")[前一个冈崎片段。])
  draw.content(P(100, 885), anchor: "west", text(size: 18.56pt, weight: "bold", fill: redc)[• DNA 连接酶])
  draw.content(P(290, 885), anchor: "west", text(size: 18.56pt, weight: "bold")[“缝合”冈崎片段])
  draw.content(P(100, 930), anchor: "west", text(size: 18.56pt, weight: "bold")[一起。])
})
