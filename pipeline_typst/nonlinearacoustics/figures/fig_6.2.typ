// =====================================================================
// 图 6.2 —— 声驻波中液滴所受声压振幅随液滴位置的变化
// 原图：figures/fig_6.2.png（1044×716 px）
//   纵轴 ACOUSTIC PRESSURE AMPLITUDE AT ANTINODE (BARS)（0.2–2.4）
//   横轴 DROPLET POSITION：λZ/32, λZ/16, 3λZ/32, λZ/8, 5λZ/32, 3λZ/16, 7λZ/32
//   实线为理论曲线（左半），虚线为另一分支（右半），圆圈为实验点（MTP）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按抛物线近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1044
#let H = 716
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.6pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.5pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// 绘图框：u∈[0,1]（对应位置 0–7λZ/32） → px 118..1040；y∈[0.2,2.4] → px 640..22
#let X(t) = 118 + (1040 - 118) * t
#let Y(v) = 640 - (640 - 22) * (v - 0.2) / 2.2
// 位置 t（单位 λZ/32）与 y 关系：最低点 t=4.5 附近 y=0.95；y=0.95+0.36*(t-4.6)^2
#let curve(t) = 0.95 + 0.36 * calc.pow(t - 4.6, 2)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(118, 22), P(1040, 640), stroke: 1.4pt)
  // 横轴刻度（λZ/32 ... 7λZ/32，共 7 个）
  let labs = ("λZ/32", "λZ/16", "3λZ/32", "λZ/8", "5λZ/32", "3λZ/16", "7λZ/32")
  for (i, lab) in labs.enumerate() {
    let xp = X((i + 1) / 8)
    draw.line(P(xp, 640), P(xp, 655), stroke: 1pt)
    // 取字面显示（用字符 λ、Z 与分母文字）
    draw.content(P(xp, 682), text(size: 11pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(585, 710), text(size: 12pt, weight: "bold")[液滴位置], anchor: "center")
  // 纵轴刻度 0.4–2.4，步长 0.4
  for i in range(0, 6) {
    let v = 0.4 + i * 0.4
    let yp = Y(v)
    draw.line(P(118, yp), P(132, yp), stroke: 1pt)
    draw.content(P(108, yp), text(size: 10.5pt, weight: "bold")[#(if v == 0.4 {0.4} else if v == 0.8 {0.8} else if v == 1.2 {1.2} else if v == 1.6 {1.6} else if v == 2.0 {2.0} else {2.4})], anchor: "east")
  }
  draw.content(P(38, 330), rotate(-90deg, reflow: true, text(size: 11.5pt, weight: "bold")[波腹声压幅值（bar）]), anchor: "center")

  // 实线：左半理论曲线（t 从 1 到 4.45）
  let left = ()
  for i in range(0, 201) {
    let t = 1.0 + 3.45 * i / 200
    left.push((X(t / 8), Y(curve(t))))
  }
  pline(left, stroke: 1.7pt)
  // 虚线：右半分支（t 从 4.55 到 8，对称上升）
  let right = ()
  for i in range(0, 201) {
    let t = 4.55 + 3.45 * i / 200
    right.push((X(t / 8), Y(curve(t))))
  }
  pline(right, stroke: 1.6pt, dash: (7pt, 5pt))

  // 实验点（空心圆，沿横轴大致等距，位置 t 逐个给）
  let ptsT = (0.85, 1.28, 1.70, 2.12, 2.54, 2.96, 3.32, 3.72, 4.10, 4.42, 4.74, 5.05, 5.30)
  for (i, t) in ptsT.enumerate() {
    let v = curve(t) + 0.06 * calc.sin(i * 1.3) + 0.05
    if t > 5.2 { v = 1.25 }
    draw.circle(P(X(t / 8), Y(v)), radius: 7 * u, fill: white, stroke: 1.7pt)
    draw.circle(P(X(t / 8), Y(v)), radius: 2.2 * u, fill: black, stroke: none)
  }

  // 标注：THEORY 与 MTP
  draw.content(P(760, 245), text(size: 11.5pt, weight: "bold")[理论], anchor: "center")
  // 折线箭头：从 THEORY 左端向下指到实线
  draw.line(P(545, 245), P(545, 415), stroke: 1.4pt)
  draw.line(P(545, 415), P(540, 398), stroke: 1.4pt)
  draw.line(P(545, 415), P(550, 398), stroke: 1.4pt)
  draw.content(P(760, 305), text(size: 11.5pt, weight: "bold")[MTP], anchor: "center")
  // 折线箭头：指向右侧实验点
  draw.line(P(620, 305), P(620, 340), stroke: 1.4pt)
  draw.line(P(620, 340), P(615, 324), stroke: 1.4pt)
  draw.line(P(620, 340), P(625, 324), stroke: 1.4pt)
})
