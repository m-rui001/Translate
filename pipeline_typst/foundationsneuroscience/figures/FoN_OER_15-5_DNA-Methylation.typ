// ============================================================
//  图：DNA 甲基化与转录（FoN_OER_15-5_DNA-Methylation，1281x546）
//  左：甲基化 DNA（带黑色甲基棒）；中：高甲基化→紧密缠绕→聚合酶不能结合；
//  右：低甲基化→松弛→聚合酶结合并转录；去甲基化/甲基化双向箭头。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 546 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 甲基化标记（黑色小圆 + 短棒）
#let methyl(x, y) = {
  draw.line(P(x, y), P(x, y - 14), stroke: 1.4pt + black)
  draw.circle(P(x, y - 18), radius: 0.10, fill: black, stroke: none)
}
#let rnap(cx, cy, w: 120, h: 54) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), radius: 0.26, fill: rgb("#cfe6ee"), stroke: 1.5pt + rgb("#5a8a9a"))
  draw.circle(P(cx - w / 2 + 8, cy - 6), radius: 0.12, fill: PURPLE, stroke: 0.9pt + black)
  draw.circle(P(cx - w / 2 + 22, cy - 14), radius: 0.12, fill: GREEN, stroke: 0.9pt + black)
  draw.circle(P(cx - w / 2 + 22, cy + 8), radius: 0.12, fill: rgb("#2f6fc0"), stroke: 0.9pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 546), fill: white, stroke: none)

  // 左栏：甲基化 DNA
  T(P(105, 300), [甲基化 DNA], size: 10.5pt)
  let n = 30
  let top = range(n + 1).map(i => P(90 + 8 * calc.sin(i / n * 6 * calc.pi), 340 + 180 * i / n))
  let bot = range(n + 1).map(i => P(90 - 8 * calc.sin(i / n * 6 * calc.pi), 340 + 180 * i / n))
  draw.line(..top, stroke: 1.8pt + black)
  draw.line(..bot, stroke: 1.8pt + black)
  for i in range(8) {
    let y = 360 + i * 20
    draw.line(P(84, y), P(96, y), stroke: 0.9pt + black)
  }
  for (mx, my) in ((72, 390), (110, 440), (74, 490)) {
    methyl(mx, my)
  }
  draw.line(P(160, 20), P(160, 530), stroke: 1pt + black)

  // 中栏：高甲基化
  T(P(430, 35), [高甲基化], size: 10.5pt)
  T(P(430, 68), [紧密缠绕], size: 10.5pt)
  T(P(460, 100), [聚合酶无法接近], size: 10.5pt)
  nuc(u, 400, 220, w: 104, h: 52)
  nuc(u, 510, 220, w: 104, h: 52)
  nuc(u, 400, 290, w: 104, h: 52)
  nuc(u, 510, 290, w: 104, h: 52)
  for (mx, my) in ((360, 210), (440, 200), (480, 210), (550, 195), (370, 280), (450, 270), (500, 280), (560, 275)) {
    methyl(mx, my)
  }
  ARR(P(450, 320), P(430, 380), stroke: 1.2pt + black, scale: 0.5)
  rnap(410, 430, w: 130, h: 56)
  T(P(430, 500), [RNA 聚合酶不能结合;], size: 10.5pt)
  T(P(430, 530), [无基因转录], size: 10.5pt)

  // 双向箭头
  T(P(680, 215), [去甲基化], size: 10.5pt)
  draw.line(P(600, 245), P(770, 245), stroke: 3.2pt + black)
  draw.line(..(P(765, 232), P(795, 245), P(765, 258)), close: true, fill: black, stroke: none)
  draw.line(P(770, 280), P(600, 280), stroke: 3.2pt + black)
  draw.line(..(P(605, 267), P(575, 280), P(605, 293)), close: true, fill: black, stroke: none)
  T(P(680, 310), [甲基化], size: 10.5pt)

  // 右栏：低甲基化
  T(P(1010, 35), [低甲基化], size: 10.5pt)
  T(P(1010, 68), [松散缠绕], size: 10.5pt)
  T(P(1010, 100), [聚合酶可接近], size: 10.5pt)
  nuc(u, 950, 220, w: 104, h: 52)
  nuc(u, 1100, 220, w: 104, h: 52)
  methyl(910, 210)
  methyl(1150, 210)
  draw.line(P(1000, 220), P(1050, 220), stroke: 1.6pt + black)
  draw.line(P(870, 235), P(900, 225), stroke: 1.6pt + black)
  draw.line(P(1160, 225), P(1200, 215), stroke: 1.6pt + black)
  rnap(1020, 290, w: 130, h: 56)
  T(P(1020, 420), [RNA 聚合酶结合;], size: 10.5pt)
  T(P(1020, 452), [基因转录发生], size: 10.5pt)
})
