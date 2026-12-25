// =====================================================================
// 图 4.11 —— 纯弯曲梁的几何与截面（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_11.png（953×577 px）
//
// 左：固定端受弯矩的梁弯成圆弧扇形，标出曲率半径 R、转角 φ、梁高 h、
// 轴向坐标 x（x=0, x=dx）及变形量 δx、δh；右上：矩形截面（h,t,δh,w）；
// 右下：圆形截面（2a,h,δh,θ）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 953
#let H = 577
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)
#let thin = stroke(paint: ink, thickness: 0.9pt)
#let dash = (paint: ink, thickness: 1.0pt, dash: (4pt, 3.5pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：弯曲梁 =================
  // 固定墙（阴影）
  draw.line(P(128, 28), P(128, 212), stroke: st)
  for i in range(0, 12) {
    let y = 34 + i * 15
    draw.line(P(128, y), P(100, y - 14), stroke: thin)
  }
  // 圆心与圆弧参数
  let cx = 146
  let cy = 515
  let R1 = 423
  let R2 = 300
  // 梁外弧（上）与内弧（下）
  let a0 = 90
  let a1 = 56
  let outer = ()
  let inner = ()
  for i in range(0, 41) {
    let a = (a0 + (a1 - a0) * i / 40) * 1deg
    outer.push(P(cx + R1 * calc.cos(a), cy - R1 * calc.sin(a)))
    inner.push(P(cx + R2 * calc.cos(a), cy - R2 * calc.sin(a)))
  }
  // 右端斜截面（连接外弧与内弧）
  draw.line(..(outer + inner.rev()), close: true, stroke: st, fill: white)
  // 内部虚线弧（中性层等）
  for rr in (395, 368, 340) {
    let arc = ()
    for i in range(0, 41) {
      let a = (a0 + (a1 - a0) * i / 40) * 1deg
      arc.push(P(cx + rr * calc.cos(a), cy - rr * calc.sin(a)))
    }
    draw.line(..arc, stroke: dash)
  }

  // 中性轴水平虚线
  draw.line(P(0, 172), P(150, 172), stroke: dash)
  // 径向虚线（从圆心穿过梁并延伸到右上）
  let radial = ()
  for i in range(0, 30) {
    let a = (a0 + (a1 - a0) * i / 29) * 1deg
    radial.push(P(cx + 560 * calc.cos(a), cy - 560 * calc.sin(a)))
  }
  draw.line(..radial, stroke: dash)
  // 半径标注 R
  draw.content(P(26, 352), text(size: 11pt, fill: ink, style: "italic", $R$), anchor: "center")
  // h 标注
  draw.line(P(0, 92), P(128, 92), stroke: thin)
  draw.line(P(0, 172), P(128, 172), stroke: thin)
  draw.line(P(56, 96), P(56, 168), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.8))
  draw.content(P(74, 122), text(size: 11pt, fill: ink, style: "italic", $h$), anchor: "center")

  // 角度 φ（底部圆心处）
  let arc-phi = ()
  for i in range(0, 21) {
    let a = (90 + (56 - 90) * i / 20) * 1deg
    arc-phi.push(P(cx + 100 * calc.cos(a), cy - 100 * calc.sin(a)))
  }
  draw.line(..arc-phi, stroke: thin)
  draw.content(P(178, 438), text(size: 11pt, fill: ink, $phi$), anchor: "center")

  // 右端角度标注与 δx、δh
  draw.content(P(362, 30), text(size: 10pt, fill: ink, $phi$), anchor: "center")
  draw.line(P(336, 74), P(392, 82), stroke: thin, mark: (end: "stealth", scale: 0.7))
  draw.content(P(358, 96), text(size: 9pt, fill: ink, $delta x$), anchor: "center")
  draw.content(P(382, 190), text(size: 9pt, fill: ink, $delta h$), anchor: "center")
  // δh 小箭头
  draw.line(P(372, 132), P(372, 170), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.line(P(386, 210), P(386, 178), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(436, 228), text(size: 10pt, fill: ink, $phi$), anchor: "center")
  draw.line(P(400, 172), P(430, 200), stroke: thin)

  // 坐标 x=0, x=dx
  draw.line(P(150, 205), P(150, 515), stroke: thin)
  draw.line(P(345, 92), P(345, 515), stroke: thin)
  draw.content(P(176, 542), text(size: 10pt, fill: ink, font: ("Arial",))[x = 0], anchor: "center")
  draw.content(P(348, 542), text(size: 10pt, fill: ink, font: ("Arial",))[x = dx], anchor: "center")
  draw.content(P(36, 220), text(size: 11pt, fill: ink, style: "italic", $h$), anchor: "center")

  // ================= 右上：矩形截面 =================
  draw.rect(P(637, 37), P(890, 156), stroke: st, fill: white)
  // 顶部灰色条带
  draw.rect(P(637, 37), P(890, 66), fill: rgb("#999999"), stroke: thin)
  // 虚线（中性轴）
  draw.line(P(620, 85), P(920, 85), stroke: (paint: rgb("#cc4444"), thickness: 1pt, dash: (4pt, 3pt)))
  draw.line(P(768, 37), P(768, 156), stroke: (paint: rgb("#cc4444"), thickness: 1pt, dash: (4pt, 3pt)))
  // 尺寸 t（全高）、h（顶条）、w（宽）、δh
  draw.line(P(606, 39), P(606, 154), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.6))
  draw.content(P(586, 104), text(size: 10pt, fill: ink, $t$), anchor: "center")
  draw.line(P(628, 39), P(628, 64), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.6))
  draw.content(P(608, 56), text(size: 10pt, fill: ink, style: "italic", $h$), anchor: "center")
  draw.line(P(637, 180), P(890, 180), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.7))
  draw.line(P(637, 168), P(637, 196), stroke: thin)
  draw.line(P(890, 168), P(890, 196), stroke: thin)
  draw.content(P(762, 180), text(size: 10pt, fill: ink, style: "italic", $w$), anchor: "center")
  draw.line(P(900, 39), P(900, 64), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.55))
  draw.content(P(916, 54), text(size: 9pt, fill: ink, $delta h$), anchor: "center")

  // ================= 右下：圆形截面 =================
  let ox = 762
  let oy = 425
  let rr = 105
  // 圆轮廓
  let circ = ()
  for i in range(0, 100) {
    let a = 2 * calc.pi * i / 100
    circ.push(P(ox + rr * calc.cos(a), oy + rr * calc.sin(a)))
  }
  draw.line(..circ, close: true, stroke: st, fill: white)
  // 顶部灰色条带（弦与弧之间）
  let strip = ()
  for i in range(0, 71) {
    let x = 660 + i * 3.1
    let dy = calc.sqrt(calc.max(0, rr * rr - (x - ox) * (x - ox)))
    strip.push(P(x, oy - dy))
  }
  strip.push(P(877, 350))
  strip.push(P(660, 350))
  draw.line(..strip, close: true, fill: rgb("#999999"), stroke: thin)
  // 水平中心虚线
  draw.line(P(628, oy), P(910, oy), stroke: dash)
  // 截面倾斜线（过顶部条带下缘）
  draw.line(P(660, 350), P(877, 350), stroke: thin)
  // θ 角
  draw.line(P(ox, oy), P(858, 338), stroke: thin)
  draw.content(P(810, 404), text(size: 10pt, fill: ink, $theta$), anchor: "center")
  // 尺寸 h, δh, 2a
  draw.line(P(640, 320), P(620, 320), stroke: thin)
  draw.line(P(650, 425), P(620, 425), stroke: thin)
  draw.line(P(632, 324), P(632, 421), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.7))
  draw.content(P(604, 382), text(size: 10pt, fill: ink, style: "italic", $h$), anchor: "center")
  draw.line(P(920, 320), P(920, 350), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.55))
  draw.content(P(934, 334), text(size: 9pt, fill: ink, $delta h$), anchor: "center")
  draw.line(P(650, 548), P(870, 548), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.7))
  draw.line(P(655, 530), P(655, 562), stroke: thin)
  draw.line(P(870, 530), P(870, 562), stroke: thin)
  draw.content(P(762, 548), text(size: 10pt, fill: ink, $2 a$), anchor: "center")
})
