// =====================================================================
//  图 ch10_fig01 —— 半导体纳米颗粒的光激发与界面电荷转移示意：
//  价带（VB）空穴 h^+、导带（CB）电子 e^-；电子还原 M^n+→M(s)，
//  空穴氧化 D→D^n+；紫色波浪箭头表示入射光
//  原图：figures/ch10_fig01.png（591×568），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 591
#let kit = kit(591, 568, wcm: 12.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 12.0cm, height: 568 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let partc = rgb("#9a8fc8")
#let partl = rgb("#b0a6d8")
#let purple = rgb("#8f6fc8")
#let pinkc = rgb("#d87a9a")
#let bluec = rgb("#2f7fb8")

#context canvas({
  draw.rect(P(0, 0), P(W, 568), fill: white, stroke: none)

  // ================= 大颗粒（半导体） =================
  circle(448, 246, 240, fill: partc, stroke: none)
  // 上左高光层（叠加浅色半透明圆，示意球面光照）
  circle(430, 230, 215, fill: rgb(176, 166, 216, 120), stroke: none)
  circle(400, 200, 170, fill: rgb(190, 182, 226, 90), stroke: none)
  // 白色高光点
  circle(300, 195, 9, fill: rgb("#f4f0ff"), stroke: none)
  circle(248, 285, 5, fill: rgb("#f4f0ff"), stroke: none)

  // ================= 小金属颗粒 M =================
  circle(72, 96, 58, fill: rgb("#c96a66"), stroke: none)
  circle(58, 80, 40, fill: rgb(224, 140, 130, 150), stroke: none)
  txt(58, 70, [M], size: 32pt, weight: "bold")
  txt(82, 108, [(s)], size: 16pt)

  // ================= 能级与载流子 =================
  // 导带电子
  circle(256, 88, 22, fill: pinkc, stroke: none)
  txt(256, 88, [e⁻], size: 18pt, weight: "bold")
  txt(306, 126, [CB], size: 26pt, weight: "bold")
  // 价带空穴
  circle(250, 458, 23, fill: bluec, stroke: none)
  txt(250, 458, [h⁺], size: 18pt, weight: "bold")
  txt(202, 450, [VB], size: 26pt, weight: "bold", fill: rgb("#5a4a8a"))
  // 竖直虚线激发箭头
  draw.line(P(250, 430), P(250, 114), stroke: st(ink, 2.6pt, dash: "dashed"))
  arr((250, 170), (250, 118), col: ink, t: 2.6pt, scale: 0.45)

  // ================= 电子转移支路（上） =================
  // 从 e^- 到 M(s) 的弯箭头
  bez(((234, 96), (190, 96), (150, 120), (104, 112)), stroke: st(ink, 2.4pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(174, 130, [n x], size: 18pt, weight: "bold")
  // M(s) → M^n+(aq) 的上升弯箭头
  bez(((60, 62), (66, 30), (104, 36), (128, 44)), stroke: st(ink, 2.4pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(118, 22, [M#super[n+]], size: 24pt, weight: "bold")
  txt(128, 54, [(aq)], size: 16pt)

  // ================= 空穴转移支路（下） =================
  draw.line(P(272, 462), P(446, 462), stroke: st(ink, 2.4pt))
  arr((392, 462), (446, 462), col: ink, t: 2.4pt, scale: 0.45)
  txt(324, 452, [n x], size: 18pt, weight: "bold")
  // D → D^n+ 弯箭头
  bez(((350, 540), (368, 500), (420, 492), (458, 480)), stroke: st(ink, 2.4pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(350, 554, [D], size: 24pt, weight: "bold")
  txt(462, 462, [D#super[n+]], size: 24pt, weight: "bold")

  // ================= 入射光（紫色波浪箭头） =================
  let wavy(x0, y0, x1, y1) = {
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / len
    let ny = dx / len
    let pts = ()
    for k in range(19) {
      let t = k / 18
      let off = 8 * calc.sin(t * 4.5 * calc.pi)
      pts.push((x0 + dx * t + nx * off, y0 + dy * t + ny * off))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(purple, 3.0pt), mark: (end: "stealth", scale: 0.5, fill: purple))
  }
  wavy(560, 52, 512, 130)
  wavy(560, 118, 468, 252)
  wavy(505, 162, 402, 222)
  wavy(548, 188, 438, 318)
  wavy(452, 108, 358, 168)
  wavy(470, 232, 420, 300)
  txt(536, 114, [光], size: 30pt, fill: purple)
})
