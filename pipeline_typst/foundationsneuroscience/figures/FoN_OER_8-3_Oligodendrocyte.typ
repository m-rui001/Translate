// ============================================================
//  图：少突胶质细胞（FoN_OER_8-3_Oligodendrocyte，1281x~560）
//  中央绿色少突胶质细胞伸出多个突起，同时包裹附近多个神经元的
//  轴突形成髓鞘（多节段）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 560 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let neuron(cx, cy, sc: 0.6) = {
  draw.circle(P(cx, cy), radius: (26 * u * sc, 20 * u * sc), fill: white, stroke: 2pt + black)
  draw.circle(P(cx, cy), radius: (9 * u * sc, 7 * u * sc), fill: white, stroke: 1.4pt + black)
  for k in range(10) {
    let a = (k * 36 + 5) * 1deg
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let ex = cx + dx * 70 * sc
    let ey = cy + dy * 70 * sc
    draw.bezier(P(cx + dx * 26 * sc, cy + dy * 26 * sc), P(ex, ey), P(cx + dx * 48 * sc + dy * 10, cy + dy * 48 * sc - dx * 10), P(ex, ey), stroke: 1.6pt + black)
    draw.line(P(ex, ey), P(ex + dx * 18 + dy * 10, ey + dy * 18 - dx * 10), stroke: 1.4pt + black)
    draw.line(P(ex, ey), P(ex + dx * 18 - dy * 10, ey + dy * 18 + dx * 10), stroke: 1.4pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 560), fill: white, stroke: none)

  let green = rgb("#3a9a6a")
  let myel = rgb("#8ac8a0")
  // ---------- 三个神经元 ----------
  neuron(250, 170, sc: 0.95)   // 左上
  neuron(1080, 160, sc: 0.95)  // 右上
  neuron(1050, 440, sc: 0.95)  // 右下
  T(P(180, 70), [神经元], size: 15pt)
  T(P(1160, 470), [神经元], size: 15pt)
  T(P(150, 200), [神经元], size: 15pt)

  // ---------- 轴突（三条，被少突胶质细胞髓鞘包裹） ----------
  // 轴突 1：左上 -> 左下
  draw.line(P(280, 250), P(280, 480), P(320, 510), stroke: 2.2pt + black)
  // 轴突 2：右上 -> 右下（S 形）
  draw.bezier(P(1030, 230), P(900, 300), P(970, 260), P(930, 290), stroke: 2.2pt + black)
  draw.bezier(P(900, 300), P(780, 360), P(840, 330), P(810, 350), stroke: 2.2pt + black)
  // 轴突 3：下（小段）
  draw.bezier(P(760, 430), P(880, 380), P(820, 410), P(850, 390), stroke: 2.2pt + black)
  // 髓鞘节段（绿色小块）
  for (x, y) in ((270, 300), (270, 360), (275, 420), (290, 470), (980, 270), (930, 305), (880, 330), (830, 355), (780, 380), (720, 415), (660, 430)) {
    draw.rect(P(x - 22, y - 12), P(x + 22, y + 12), radius: 0.16, fill: myel, stroke: 1.6pt + black)
  }
  // 少突胶质细胞胞体
  draw.circle(P(580, 300), radius: (34 * u, 28 * u), fill: rgb("#6ab08a"), stroke: 2pt + black)
  draw.circle(P(580, 300), radius: (12 * u, 10 * u), fill: rgb("#3a7a5a"), stroke: 1.4pt + black)
  // 突起
  for (ex, ey) in ((290, 300), (290, 420), (930, 300), (660, 430), (830, 355)) {
    draw.bezier(P(580 + (ex - 580) * 0.15, 300 + (ey - 300) * 0.15), P(ex, ey), P(580 + (ex - 580) * 0.5, 300 + (ey - 300) * 0.5 + 8), P(ex, ey), stroke: 2.6pt + green)
  }
  // 标签
  T(P(580, 440), [少突胶质细胞], size: 15pt)
  draw.line(P(580, 430), P(580, 335), stroke: 1.8pt + black)
  T(P(960, 60), [髓鞘], size: 15pt)
})
