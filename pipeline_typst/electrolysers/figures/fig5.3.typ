// 图 5.3：左：PEM 燃料电池碳载催化剂颗粒（黑点为催化剂，浅蓝为碳/离聚物/黏结剂混合相）；
// 右：阴极催化剂层（CL）产生的水以液滴/蒸气形式经气相扩散离开，进入气体扩散层/流道。
// 原图 1267 × 667 px
#set page(width: 14cm, height: 14 * 667 / 1267 * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Noto Sans SC"), size: 15pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1267
#let H = 667
#let CW = 14
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-lblue = rgb("#bcd6ed")
#let c-dblue = rgb("#1b5d8e")
#let c-mblue = rgb("#6ea6ce")
#let c-gray = rgb("#cccccc")
#let c-lgray = rgb("#eaeaea")

// 波浪线（正弦扰动折线）采样成点列；a→b 为两端点，amp 为振幅，n 为半波数
#let _wave(a, b, amp: 10, n: 6, pts-per: 8) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let out = ()
  for i in range(n * pts-per + 1) {
    let t = i / (n * pts-per)
    let off = amp * calc.sin(2 * calc.pi * n * t)
    out.push(P(x0 + dx * t + nx * off, y0 + dy * t + ny * off))
  }
  out
}

#let _wavy-arrow(a, b, amp: 10, n: 6, thickness: 1.4pt) = {
  let pts = _wave(a, b, amp: amp, n: n)
  draw.line(..pts, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 0.9)))
}

// 粗折线（浅蓝网络分支）
#let _branch(pts, thickness: 2.2pt) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: thickness + c-mblue)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左图：催化剂颗粒 ====================
  draw.circle(P(236, 390), radius: 190 * u, fill: c-lblue, stroke: 5pt + c-dblue)

  // 内部黑色催化剂颗粒（半径约 23 px）
  for (x, y) in ((284, 283), (198, 322), (325, 357), (102, 402), (211, 411),
                 (399, 439), (307, 441), (148, 504), (341, 538), (238, 576)) {
    draw.circle(P(x, y), radius: 23 * u, fill: c-ink, stroke: none)
  }

  // 反应物/产物与电子
  draw.content(P(327, 300), text(size: 17pt)[H#super[+]], anchor: "center")
  draw.content(P(315, 472), text(size: 17pt)[e#super[−]], anchor: "center")
  draw.content(P(560, 330), text(size: 15pt)[O#sub[2]], anchor: "center")
  draw.content(P(585, 540), text(size: 15pt)[H#sub[2]O], anchor: "center")
  // H⁺ 进入、e⁻ 转移的波浪箭头（圆内）
  _wavy-arrow((358, 324), (378, 410), amp: 8, n: 4)
  _wavy-arrow((350, 472), (382, 447), amp: 7, n: 3)
  // O₂ 进入、H₂O 离开的波浪箭头
  _wavy-arrow((513, 332), (432, 415), amp: 11, n: 4)
  _wavy-arrow((430, 480), (520, 555), amp: 11, n: 4)

  // ==================== 右图：膜/催化层/扩散层 ====================
  // 三层背景带
  draw.rect(P(675, 30), P(748, 640), fill: c-lblue, stroke: none)
  draw.rect(P(752, 30), P(822, 640), fill: c-gray, stroke: none)
  draw.rect(P(826, 30), P(1105, 640), fill: c-lgray, stroke: none)

  // 膜与催化层中的文字
  draw.content(P(720, 300), rotate(-90deg, reflow: true, text(size: 15pt)[膜]), anchor: "center")
  draw.content(P(795, 55), text(size: 16pt)[CL], anchor: "center")
  draw.content(P(1000, 55), text(size: 16pt)[O#sub[2]扩散], anchor: "center")
  draw.content(P(1010, 625), text(size: 16pt)[H#sub[2]O 扩散], anchor: "center")

  // 阴极 CL 中的碳载催化剂颗粒
  for (x, y) in ((800, 106), (827, 118), (780, 130), (823, 157), (796, 184), (798, 217),
                 (826, 233), (774, 241), (770, 279), (800, 302), (772, 317), (833, 319),
                 (816, 365), (827, 399), (776, 407), (804, 419), (827, 435), (772, 450),
                 (804, 465), (820, 497), (780, 504), (813, 533), (772, 544), (818, 567),
                 (783, 588), (816, 598), (805, 620)) {
    draw.circle(P(x, y), radius: 12.5 * u, fill: c-ink, stroke: none)
  }

  // 碳/离聚物网络（浅蓝粗曲线网络）与右侧大团聚体
  _branch(((760, 330), (790, 310), (810, 270), (840, 240), (880, 245), (905, 225),
    (930, 210), (950, 235), (960, 270), (1000, 300), (1040, 300), (1080, 290)))
  _branch(((775, 360), (810, 340), (850, 350), (890, 380), (920, 390), (950, 380),
    (980, 400), (1010, 430), (1040, 450), (1070, 420), (1090, 380), (1100, 320)))
  _branch(((800, 430), (840, 420), (880, 440), (920, 430), (960, 440), (1000, 470),
    (1030, 490), (1060, 480), (1080, 440)))
  _branch(((850, 390), (870, 420), (900, 450), (930, 490), (950, 520), (920, 540), (880, 520)))
  _branch(((950, 320), (980, 360), (1010, 370), (1040, 360), (1070, 340)))
  draw.circle(P(1160, 285), radius: 55 * u, fill: c-mblue, stroke: none)

  // 氧气向右？不——O₂ 由右向左扩散进入（橙色粗箭头）
  draw.line(..((1070, 120), (945, 120), (945, 103), (900, 140), (945, 177), (945, 160), (1070, 160))
    .map(((x, y)) => P(x, y)), close: true, fill: rgb("#f4b68c"), stroke: none)
  // 水由左向右扩散出去（淡黄粗箭头）
  draw.line(..((860, 520), (1005, 520), (1005, 506), (1055, 535), (1005, 564), (1005, 550), (860, 550))
    .map(((x, y)) => P(x, y)), close: true, fill: rgb("#fff1cc"), stroke: none)
})
