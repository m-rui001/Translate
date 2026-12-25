// 图 1.25 说明 CT 思想的更现实例子：X 射线束穿过非均匀介质
#set page(width: 14.8cm, height: 6.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 891
#let Hpx = 462
#let u = 13.2cm / Wpx

#let smooth(pts, n: 12) = {
  let out = ()
  let m = pts.len()
  for i in range(m) {
    let p0 = pts.at(calc.rem(i - 1 + m, m))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, m))
    let p3 = pts.at(calc.rem(i + 2, m))
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out
}

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 介质密度梯度（用多层半透明多边形近似原图的光滑渐变）
  let blob1 = (
    (182, 360), (188, 325), (205, 292), (226, 265), (252, 244), (290, 224), (330, 202),
    (372, 172), (412, 148), (460, 128), (510, 117), (545, 122), (578, 148), (604, 190),
    (613, 230), (604, 278), (578, 315), (548, 342), (515, 360), (480, 386), (445, 397),
    (410, 392), (380, 370), (350, 338), (312, 305), (280, 292), (250, 300), (225, 328),
    (208, 350),
  )
  let pp1 = smooth(blob1, n: 14).map(p => P(p.at(0), p.at(1)))
  draw.line(..pp1, close: true, fill: rgb("#d9c7c9"), stroke: (paint: lgray, thickness: 0.6pt))

  // 内部偏左的绿色高密度区
  let blob2 = (
    (200, 348), (210, 318), (235, 294), (270, 278), (305, 286), (335, 305), (360, 330),
    (390, 350), (420, 358), (448, 356), (470, 340), (488, 315), (495, 282), (486, 252),
    (462, 228), (432, 218), (398, 220), (368, 232), (338, 240), (305, 242), (274, 252),
    (245, 272), (222, 300),
  )
  let b2s = smooth(blob2, n: 14)
  let pp2 = b2s.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp2, close: true, fill: rgb(112, 170, 150, 170), stroke: none)
  let pp3 = b2s.map(p => P(p.at(0) - 4, p.at(1) + 2))
  draw.line(..pp3, close: true, fill: rgb(80, 140, 128, 110), stroke: none)

  // 坐标轴
  arr(170, 362, 648, 362, color: ink, thick: 0.8pt)
  arr(170, 392, 170, 40, color: ink, thick: 0.8pt)
  lbl(632, 382, [$x$], size: 12pt)
  lbl(150, 45, [$y$], size: 12pt)

  // X 射线束（斜线）、方向角与 p(t) 位置
  arr(182, 360, 585, 52, color: ink, thick: 1.6pt, scale: 0.34)
  lbl(330, 105, [X 射线束], size: 12pt, rot: -36deg)
  // θ 角弧
  draw.arc(P(182, 360), start: 0deg, stop: 36deg, radius: 72, stroke: (paint: ink, thickness: 1.0pt))
  lbl(250, 342, [$theta$], size: 12pt)
  // t 方向箭头
  arr(325, 285, 388, 208, color: ink, thick: 1.0pt, scale: 0.3)
  lbl(400, 190, [$t$], size: 12pt, anchor: "west")
  // p(t) 投影点
  circ(342, 280, 4, fill: purple, stroke-color: purple, thick: 0.5pt)
  lbl(285, 315, [$p(t)$], size: 12pt)

  // 右上角公式
  lbl(700, 65, [$b = integral d(p(t)) dif t + nu$], size: 13pt, anchor: "west")
  lbl(780, 32, [噪声], size: 10pt, anchor: "west")
  seg(704, 78, 712, 78, color: red, thick: 0.8pt)
  arr(720, 88, 760, 98, color: red, thick: 0.8pt, scale: 0.25)
  lbl(660, 112, [$nu$: 噪声], size: 11pt, anchor: "west", fill: red)
  lbl(660, 150, [$p(t) = (x_0, y_0) + t(cos theta, sin theta)$], size: 11pt, anchor: "west")
  lbl(660, 190, [时刻 $t$ 的位置坐标], size: 10.5pt, anchor: "west")
})
