// =====================================================================
// 图 4.5 —— 光电倍增管（PMT）结构示意
// 入射辐射在闪烁体中产生光子，光子经光电阴极转换为光电子，
// 光电子经各级倍增极二次发射倍增，最后由阳极收集并输出电脉冲。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 800
#set page(width: W * 1cm, height: 640 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(50, 105, 180)
#let c-lblue = rgb(190, 220, 245)
#let c-gray = rgb(120, 125, 135)
#let c-dyn = rgb(80, 85, 95)

// 波浪线（光子）
#let wavy(x0, y0, x1, y1, col: rgb(230, 170, 40), w: 1.6pt) = {
  let pts = ()
  let n = 18
  for i in range(n + 1) {
    let t = i / n
    let off = 4 * calc.sin(t * 5 * calc.pi)
    pts.push(P(x0 + (x1 - x0) * t + off, y0 + (y1 - y0) * t))
  }
  draw.line(..pts, stroke: w + col)
}

#context canvas({
  draw.rect(P(0, 0), P(800, 640), fill: white, stroke: none)

  // ================= 入射辐射与闪烁体 =================
  draw.content(P(120, 32), text(size: 11pt)[入射辐射], anchor: "center")
  // 入射辐射箭头（γ）
  draw.line(P(120, 48), P(245, 48), stroke: 2pt + rgb(150, 60, 60))
  draw.line(P(245, 48), P(231, 42), stroke: 2pt + rgb(150, 60, 60))
  draw.line(P(245, 48), P(231, 54), stroke: 2pt + rgb(150, 60, 60))
  draw.content(P(255, 48), text(size: 11pt, fill: rgb(150, 60, 60))[γ], anchor: "mid-west")
  // 闪烁体
  draw.rect(P(300, 20), P(500, 88), fill: rgb(215, 235, 250), stroke: rgb(90, 130, 170) + 1.4pt, radius: 3pt)
  draw.content(P(400, 54), text(size: 12pt, fill: rgb(40, 80, 120))[闪烁体], anchor: "center")

  // ================= 闪烁光子 =================
  wavy(330, 92, 330, 122)
  wavy(400, 92, 400, 122)
  wavy(470, 92, 470, 122)
  draw.content(P(520, 108), text(size: 10pt, fill: rgb(190, 130, 20))[闪烁光子], anchor: "mid-west")

  // ================= 管壳 =================
  draw.rect(P(255, 132), P(545, 505), fill: rgb(246, 248, 250), stroke: rgb(120, 125, 135) + 2pt, radius: 6pt)

  // ================= 光电阴极 =================
  draw.rect(P(280, 124), P(520, 140), fill: c-blue, stroke: none, radius: 2pt)
  draw.content(P(560, 132), text(size: 11pt, fill: c-blue)[光电阴极], anchor: "mid-west")
  // 光电子
  draw.line(P(400, 142), P(325, 186), stroke: 1.8pt + rgb(40, 90, 170))
  draw.line(P(325, 186), P(337, 180), stroke: 1.8pt + rgb(40, 90, 170))
  draw.line(P(325, 186), P(338, 189), stroke: 1.8pt + rgb(40, 90, 170))
  draw.content(P(180, 160), text(size: 10.5pt, fill: rgb(40, 90, 170))[光电子], anchor: "center")
  draw.line(P(235, 160), P(290, 178), stroke: 1pt + rgb(40, 90, 170))
  draw.line(P(290, 178), P(280, 175), stroke: 1pt + rgb(40, 90, 170))
  draw.line(P(290, 178), P(282, 183), stroke: 1pt + rgb(40, 90, 170))

  // ================= 倍增极（8 级，左右交替） =================
  let dyn = ()
  for i in range(8) {
    let y = 205 + i * 35
    let left = calc.rem(i, 2) == 0
    let x = if left { 325 } else { 475 }
    // 弧形倍增极板
    let pts = ()
    for k in range(9) {
      let t = k / 8
      let xx = x - 28 + t * 56
      let yy = y + 8 - 16 * t * t
      pts.push(P(xx, yy))
    }
    draw.line(..pts, stroke: 6pt + c-dyn, line-cap: "round")
    dyn.push((x, y))
  }
  // 二次电子级联路径
  let prev = (325, 190)
  for (i, d) in dyn.enumerate() {
    let (dx, dy) = d
    draw.line(P(prev.at(0), prev.at(1)), P(dx, dy + 4), stroke: 1.2pt + rgb(70, 120, 190))
    // 到达倍增极的小电子点
    draw.circle(P(dx, dy + 4), radius: 4.5 * u, fill: rgb(240, 200, 70), stroke: none)
    prev = (dx, dy + 4)
  }
  // 末级到阳极
  let last = dyn.at(dyn.len() - 1)
  draw.line(P(last.at(0), last.at(1)), P(475, 493), stroke: 1.4pt + rgb(70, 120, 190))
  draw.line(P(475, 493), P(465, 489), stroke: 1.4pt + rgb(70, 120, 190))
  draw.line(P(475, 493), P(466, 496), stroke: 1.4pt + rgb(70, 120, 190))
  // 倍增极标注
  draw.content(P(590, 330), text(size: 11pt)[倍增极], anchor: "mid-west")
  draw.line(P(575, 335), P(505, 362), stroke: 1pt + black)
  draw.line(P(505, 362), P(516, 360), stroke: 1pt + black)
  draw.line(P(505, 362), P(513, 355), stroke: 1pt + black)

  // ================= 阳极与输出 =================
  draw.rect(P(300, 485), P(500, 500), fill: rgb(60, 70, 90), stroke: none, radius: 2pt)
  draw.content(P(560, 493), text(size: 11pt)[阳极], anchor: "mid-west")
  draw.line(P(500, 493), P(610, 493), P(610, 560), P(640, 560), stroke: 1.8pt + black)
  // 输出脉冲波形
  let pulse = ((640, 560), (670, 560), (680, 535), (690, 590), (700, 550), (715, 560), (770, 560))
  let pp = ()
  for p in pulse { pp.push(P(p.at(0), p.at(1))) }
  draw.line(..pp, stroke: 2pt + rgb(190, 50, 50))
  draw.content(P(705, 615), text(size: 11pt, fill: rgb(190, 50, 50))[输出脉冲], anchor: "center")
})