// 图：植物通过根际质子置换与黏粒进行阳离子交换（BioRender 风格示意）
// 原图：figures/p210_1.jpg（943×566 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15
#let PW = 943
#let PH = 566
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let ink = rgb(25, 25, 25)
#let green = rgb(90, 180, 95)
#let yellow = rgb(247, 196, 70)
#let red = rgb(235, 112, 62)
#let brown = rgb(128, 88, 68)
// 阳离子小球：填充色 + 标签
#let cat(x, y, lab, col, r: 17) = {
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: 0.8pt + col.darken(30%))
  draw.content(P(x, y), text(size: 7.6pt, fill: ink)[#lab], anchor: "center")
}
// 箭头辅助
#let arrow(a, b, bend: 0, th: 1.6pt) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let mx = (x0 + x1) / 2 + bend
  let my = (y0 + y1) / 2
  draw.bezier(P(x0, y0), P(mx, my), P(mx, my), P(x1, y1), stroke: th + ink)
  let dx = x1 - mx
  let dy = y1 - my
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1 - ux * 10 - uy * 5, y1 - uy * 10 + ux * 5), P(x1, y1), P(x1 - ux * 10 + uy * 5, y1 - uy * 10 - ux * 5), stroke: th + ink)
}
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左侧：土壤剖面与植物 ----------
  // 土层
  draw.rect(P(0, 305), P(225, 380), fill: rgb(160, 125, 112), stroke: none)
  draw.rect(P(0, 380), P(225, 470), fill: rgb(125, 95, 85), stroke: none)
  draw.rect(P(0, 470), P(225, 520), fill: rgb(150, 122, 110), stroke: none)
  draw.rect(P(0, 520), P(225, 560), fill: rgb(175, 150, 130), stroke: none)
  // 植物茎与叶
  draw.line(P(105, 305), P(105, 150), stroke: 3pt + rgb(105, 165, 65))
  draw.line(P(105, 200), P(66, 160), stroke: 2.5pt + rgb(105, 165, 65))
  draw.line(P(105, 220), P(150, 180), stroke: 2.5pt + rgb(105, 165, 65))
  draw.line(P(105, 250), P(62, 228), stroke: 2.5pt + rgb(105, 165, 65))
  for (cx, cy, rx, ry) in ((66, 155, 30, 14), (150, 176, 30, 14), (60, 225, 27, 12), (118, 140, 14, 22)) {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: rgb(140, 190, 80), stroke: none)
  }
  // 根系（土壤中的深褐色分支）
  draw.line(P(105, 305), P(105, 380), stroke: 3pt + rgb(80, 45, 35))
  for k in range(0, 7) {
    let y = 318 + k * 13
    draw.line(P(105, y), P(105 - 18 - 4 * k, y + 28), stroke: 1.8pt + rgb(80, 45, 35))
    draw.line(P(105, y), P(105 + 16 + 3 * k, y + 24), stroke: 1.8pt + rgb(80, 45, 35))
  }
  // 取样框与放大虚线
  draw.rect(P(82, 360), P(128, 402), stroke: 1pt + ink)
  draw.line(P(128, 360), P(228, 118), stroke: (paint: rgb(120, 120, 120), thickness: 0.8pt, dash: (2pt, 2pt)))
  draw.line(P(128, 402), P(228, 556), stroke: (paint: rgb(120, 120, 120), thickness: 0.8pt, dash: (2pt, 2pt)))

  // ---------- 右侧放大面板 ----------
  draw.rect(P(228, 118), P(934, 556), fill: rgb(235, 226, 220), stroke: 1pt + rgb(90, 90, 90))
  // 根（粗褐色主干 + 侧根）
  draw.line(P(312, 118), P(334, 160), P(330, 250), P(330, 330), P(345, 390), P(338, 405), P(318, 405), P(300, 330), P(300, 200), P(300, 150), P(284, 118), close: true, fill: rgb(100, 62, 48), stroke: none)
  for (y, ex, ey) in ((210, 255, 190), (250, 260, 250), (285, 250, 315), (330, 265, 350), (345, 270, 390)) {
    draw.line(P(302, y), P(ex, ey), stroke: 2.6pt + rgb(100, 62, 48))
  }
  draw.content(P(352, 383), text(size: 8pt, fill: white, weight: "bold")[CO₂], anchor: "center")

  // 黏粒（棕褐色团块 + 白色短划）
  let clay = ((535, 300), (555, 255), (620, 235), (690, 240), (735, 275), (735, 330), (700, 370), (630, 385), (565, 360), (535, 330))
  draw.line(..clay.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(150, 104, 78), stroke: 1pt + rgb(100, 65, 45))
  for (j, yy) in ((0, 290), (1, 315), (2, 340)) {
    for i in range(0, 5) {
      let x = 560 + i * 28 + j * 8
      draw.line(P(x, yy), P(x + 14, yy), stroke: 1.8pt + white)
    }
  }
  draw.content(P(632, 305), text(size: 8.6pt, fill: white, weight: "bold")[黏土#linebreak()颗粒], anchor: "center")

  // 黏粒表面吸附的阳离子
  cat(573, 248, [K#super[+]], green)
  cat(640, 240, [钙#super[2+]], yellow)
  cat(703, 270, [镁#super[2+]], yellow)
  cat(565, 300, [K#super[+]], green)
  cat(578, 323, [H#super[+]], red)
  cat(586, 360, [钙#super[2+]], yellow, r: 20)
  cat(612, 386, [镁#super[2+]], yellow)
  cat(688, 368, [H#super[+]], red)
  cat(752, 360, [K#super[+]], green)

  // 根部释放的离子与交换箭头
  cat(450, 242, [K#super[+]], green)
  cat(444, 288, [H#super[+]], red)
  arrow((548, 252), (478, 243), bend: -18)
  arrow((462, 306), (566, 326), bend: 28)
  // 右侧释放到土壤溶液的 K⁺
  cat(815, 272, [K#super[+]], green)
  arrow((714, 292), (797, 274), bend: 18)

  // 根际 CO₂ → 碳酸 → H⁺ 的反应链
  draw.line(P(352, 398), P(360, 425), P(380, 440), stroke: 1.6pt + ink)
  draw.line(P(380, 440), P(368, 435), stroke: 1.6pt + ink)
  draw.line(P(380, 440), P(372, 428), stroke: 1.6pt + ink)
  draw.content(P(527, 446), text(size: 8.2pt, fill: ink, weight: "bold")[CO₂ + H₂O → H₂CO₃ → HCO₃⁻ + H⁺], anchor: "center")
  draw.line(P(620, 430), P(645, 408), P(678, 392), stroke: 1.6pt + ink)
  draw.line(P(678, 392), P(666, 396), stroke: 1.6pt + ink)
  draw.line(P(678, 392), P(670, 404), stroke: 1.6pt + ink)

  // 文字说明
  draw.circle(P(487, 190), radius: 12 * u, fill: white, stroke: 1.2pt + ink)
  draw.content(P(487, 190), text(size: 9pt, fill: ink, weight: "bold")[1], anchor: "center")
  draw.content(P(506, 178), text(size: 8.6pt, fill: ink, weight: "bold")[带负电的黏土颗粒#linebreak()将阳离子结合到其表面], anchor: "west")
  draw.circle(P(373, 487), radius: 12 * u, fill: white, stroke: 1.2pt + ink)
  draw.content(P(373, 487), text(size: 9pt, fill: ink, weight: "bold")[2], anchor: "center")
  draw.content(P(392, 478), text(size: 8.6pt, fill: ink, weight: "bold")[阳离子与来自 H₂CO₃ 或植物的质子#linebreak()发生交换], anchor: "west")
  draw.circle(P(750, 355), radius: 12 * u, fill: white, stroke: 1.2pt + ink)
  draw.content(P(750, 355), text(size: 9pt, fill: ink, weight: "bold")[3], anchor: "center")
  draw.content(P(768, 338), text(size: 8.6pt, fill: ink, weight: "bold")[营养物阳离子 #linebreak() 释放到土壤 #linebreak() 溶液中], anchor: "west")
  draw.content(P(296, 305), text(size: 7.2pt, fill: ink)[根#linebreak()毛], anchor: "east")
  draw.line(P(258, 305), P(298, 305), stroke: 0.8pt + ink)
  draw.content(P(396, 372), text(size: 8pt, fill: ink, style: "italic")[#linebreak() 植物持续产生 H#super[+] 和 #linebreak() 二氧化碳], anchor: "west")
  draw.content(P(895, 535), text(size: 8.5pt, fill: rgb(150, 150, 150))[土壤], anchor: "center")

  // 标题
  draw.rect(P(6, 12), P(20, 46), fill: rgb(80, 80, 80), stroke: none)
  draw.content(P(28, 24), text(size: 15pt, fill: ink, weight: "bold")[阳离子交换], anchor: "west")
  draw.content(P(22, 56), text(size: 11pt, fill: ink, weight: "bold")[通过质子置换在土壤颗粒和根之间], anchor: "west")
})
