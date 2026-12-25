// =============================================================
// 图 ch13_fig1 —— ON/OFF 视网膜神经节细胞形态重建与 21×21 群体阵列模型
// 原图：ch13_fig1.jpg（1200×539）
// 说明：散点/曲线按原图分布手工编码；表格数值逐格录入原图。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 539
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let on = rgb("#c94a45"); let off = rgb("#3f7fbf")
  txt(10, 36, "A", size: 26pt); txt(745, 36, "B", size: 26pt)
  txt(430, 95, "ON", size: 26pt, fill: on); txt(430, 135, "OFF", size: 26pt, fill: off)
  // A：单细胞形态（星状树突与轴突）
  for i in range(28) {
    let ph = i * 2.2 / 28.0 * 3.14159 * 2
    let col = if calc.rem(i, 2) == 0 { on } else { off }
    let pts = ()
    for j in range(12) {
      let t = j / 11.0
      let x = 155 + 125 * t * calc.cos(ph) + 18 * t * calc.sin(ph * 3 + i)
      let y = 190 + 125 * t * calc.sin(ph) + 18 * t * calc.cos(ph * 2 + i)
      pts.push((k.P)(x, y))
    }
    draw.line(..pts, stroke: st(col, 0.9pt))
    for j in (5, 9, 11) { let t = j / 11.0; circle(155 + 125*t*calc.cos(ph), 190 + 125*t*calc.sin(ph), 3, fill: white, stroke: st(col, 0.8pt)) }
  }
  ell(k, 155, 190, 9, 8, fill: rgb("#888888"), stroke: st(ink, 0.7pt))
  // 分层的 ON/OFF 平面
  for i in range(45) { circle(55 + i*7, 365 + 4*calc.sin(i*0.3), 3, fill: white, stroke: st(if calc.rem(i,2)==0 {on} else {off}, 0.8pt)) }
  for i in range(45) { circle(40 + i*7, 395 + 3*calc.sin(i*0.27), 3, fill: white, stroke: st(if calc.rem(i,3)==0 {off} else {on}, 0.8pt)) }
  txt(390, 388, "100 µm", size: 22pt); rect(395, 398, 470, 406, fill: ink, stroke: none)
  // B：群体模型，21×21 细胞阵列
  let cx = 900; let cy = 290
  for i in range(240) {
    let ph = i * 1.73
    let col = if calc.rem(i, 2) == 0 { on } else { off }
    let pts = ()
    let x0 = cx + 240 * calc.sin(ph * 0.7)
    let y0 = cy + 190 * calc.cos(ph * 1.1)
    for j in range(8) {
      let t = j / 7.0
      pts.push((k.P)(x0 + 55 * (t - 0.5) * calc.sin(ph) + 18 * calc.sin(t*9+ph), y0 + 45 * (t - 0.5) * calc.cos(ph) + 15 * calc.cos(t*7+ph)))
    }
    draw.line(..pts, stroke: st(col, 0.45pt))
  }
  // 中心电极盘
  ell(k, 900, 150, 105, 70, fill: rgb("#f2f2f2"), stroke: st(rgb("#aaaaaa"), 0.8pt))
  ell(k, 900, 175, 95, 60, fill: rgb("#dadada"), stroke: st(rgb("#999999"), 0.8pt))
  // 圈定范围
  for i in range(24) { let a1 = 10 + i * 14.5; ell(k, 0, 0, 0, 0, stroke: none); circle(880 + 140 * calc.cos(a1 * 1deg), 320 + 100 * calc.sin(a1 * 1deg), 3, fill: ink) }
  // 红蓝细胞体
  for i in range(45) {
    let a = i * 1.7
    let xx = 900 + 150 * calc.sin(a) * (0.5 + 0.35*calc.sin(i*2.1))
    let yy = 300 + 110 * calc.cos(a * 1.3)
    pl(((xx, yy - 4),(xx - 5, yy+5),(xx+5, yy+5)), fill: if calc.rem(i,3)==0 {on} else {off}, stroke: none, close: true)
  }
  txt(1020, 470, "100 µm", size: 22pt); rect(1085, 480, 1190, 488, fill: ink, stroke: none)
})
