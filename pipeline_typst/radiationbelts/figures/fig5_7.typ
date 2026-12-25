// =====================================================================
// 图 5.7 —— 电子空穴与电子丘的形成示意（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig5_7.png（787×1521 px）
// (a) 一维分布 F(v_∥)：共振频率处的 hill / hole 两个局部起伏，
//     蓝色虚线 V_R(ω-Δ ω) 对应 Falling tone，红色虚线 V_R(ω+Δ ω) 对应 Rising tone；
// (b) 相空间 (v_∥, ξ)：在 ξ=π 处自上而下为 Electron hole、Electron-trap、
//     Electron hill 三个非线性捕获结构，两组相空间涡旋以浅灰渐变背景与等值线表示。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 787
#let H = 1521
#let u = 8 / W
#set page(width: 8cm, height: H * u * 1cm, margin: 0pt)

#let cblu = rgb("#2f4fc0")
#let cred = rgb("#d02020")

#canvas({
  bg(W, H, u)

  // ================= (a) 一维分布 F(v_∥) =================
  draw.content(P(45, 60, u), anchor: "center", text(font: pfont, size: 18pt)[(a)])
  // 坐标轴
  arrow((115, 425), (765, 425), u, color: ink, w: lw(1.5, u), scale: 0.9)
  arrow((455, 425), (455, 30), u, color: ink, w: lw(1.5, u), scale: 0.9)
  draw.content(P(750, 405, u), anchor: "center", text(font: sfont, size: 15pt)[$V_∥$])
  draw.content(P(470, 440, u), anchor: "center", text(font: sfont, size: 13pt)[0])

  // 分布曲线
  let pts = (
    (120, 400), (160, 340), (190, 270), (205, 215), (215, 250), (232, 300),
    (270, 285), (300, 245), (322, 225), (338, 260), (350, 300), (362, 190),
    (380, 130), (410, 95), (450, 105), (520, 170), (600, 290), (680, 385), (745, 420),
  )
  curve(pts, u, color: ink, w: lw(1.6, u))
  // hill/hole 标注与箭头
  draw.content(P(180, 185, u), anchor: "center", text(font: pfont, size: 11pt)[凸起])
  draw.content(P(395, 185, u), anchor: "center", text(font: pfont, size: 11pt)[凹陷])
  // 双向水平箭头（蓝/红）
  arrow((265, 232), (218, 232), u, color: cblu, w: lw(1.4, u), scale: 0.7)
  arrow((265, 232), (338, 232), u, color: cred, w: lw(1.4, u), scale: 0.7)

  // 三条竖直虚线
  draw.line(P(205, 245, u), P(205, 425, u), stroke: (paint: cblu, thickness: lw(1.2, u), dash: (4pt, 3pt)))
  draw.line(P(280, 300, u), P(280, 425, u), stroke: (paint: ink, thickness: lw(1.2, u), dash: (4pt, 3pt)))
  draw.line(P(338, 260, u), P(338, 425, u), stroke: (paint: cred, thickness: lw(1.2, u), dash: (4pt, 3pt)))
  // 频率标签
  draw.content(P(160, 460, u), anchor: "center", text(font: pfont, size: 10pt, fill: cblu)[$V_R(ω-Δ ω)$])
  draw.content(P(230, 490, u), anchor: "center", text(font: pfont, size: 10pt, fill: cblu)[下降音])
  draw.content(P(305, 460, u), anchor: "center", text(font: pfont, size: 10pt)[$V_R(ω)$])
  draw.content(P(400, 460, u), anchor: "center", text(font: pfont, size: 10pt, fill: cred)[$V_R(ω+Δ ω)$])
  draw.content(P(440, 490, u), anchor: "center", text(font: pfont, size: 10pt, fill: cred)[上升音])

  // ================= (b) 相空间 (v_∥, ξ) =================
  draw.content(P(45, 620, u), anchor: "center", text(font: pfont, size: 18pt)[(b)])
  let bx0 = 205
  let bx1 = 590
  let by0 = 635
  let by1 = 1440
  // 背景灰度渐变（上深下浅）
  for k in range(0, 40) {
    let t = k / 40
    let g = int(60 + 160 * t)
    draw.rect(P(bx0, by0 + k * (by1 - by0) / 40, u), P(bx1, by0 + (k + 1) * (by1 - by0) / 40, u),
      fill: rgb(g, g, g), stroke: none)
  }
  draw.rect(P(bx0, by0, u), P(bx1, by1, u), fill: none, stroke: (paint: ink, thickness: lw(1.4, u)))
  // 坐标轴
  arrow((bx0, by1), (bx1 + 25, by1), u, color: ink, w: lw(1.4, u), scale: 0.9)
  arrow((bx0, by1), (bx0, by0 - 55), u, color: ink, w: lw(1.4, u), scale: 0.9)
  draw.content(P(bx0 - 30, by0 - 42, u), anchor: "center", text(font: sfont, size: 14pt)[$V_∥$])
  draw.content(P((bx0 + bx1) / 2, by1 + 42, u), anchor: "center", text(font: sfont, size: 14pt)[$ξ$])
  draw.content(P(bx0, by1 + 22, u), anchor: "center", text(font: pfont, size: 11pt)[0])
  draw.content(P((bx0 + bx1) / 2, by1 + 22, u), anchor: "center", text(font: pfont, size: 11pt)[π])
  draw.content(P(bx1, by1 + 22, u), anchor: "center", text(font: pfont, size: 11pt)[2π])
  draw.content(P(bx0 - 26, by0 + 6, u), anchor: "east", text(font: pfont, size: 11pt)[0])
  // 中央竖虚线 ξ=π
  let mid = (bx0 + bx1) / 2
  draw.line(P(mid, by0, u), P(mid, by1, u), stroke: (paint: ink, thickness: lw(1.0, u), dash: (4pt, 3pt)))

  // 三个捕获结构：分别为 hole（上）、trap（中）、hill（下）
  let structure(cy, label, lab-y, dark-center: true, levels: 4) = {
    // 外层椭圆 + 内层嵌套等高线（等值线用椭圆近似）
    for k in range(0, levels) {
      let rx = (bx1 - bx0) * 0.48 * (1 - k * 0.18)
      let ry = 55 - k * 9
      oval(mid, cy, rx, ry, u, fill: none, color: ink, w: lw(1.1 - k * 0.1, u))
    }
    draw.content(P(bx1 + 18, cy, u), anchor: "west", text(font: sfont, size: 12pt, style: "italic")[#label])
  }
  structure(760, "电子凹陷", 0, levels: 5)
  structure(1040, "电子陷阱", 0, levels: 4)
  structure(1300, "电子凸起", 0, levels: 5)
  // 左轴三个共振位置标签
  draw.content(P(bx0 - 26, 760, u), anchor: "east", text(font: sfont, size: 10pt)[$V_R(ω+Δ ω)$])
  draw.content(P(bx0 - 26, 1040, u), anchor: "east", text(font: sfont, size: 10pt)[$V_R(ω)$])
  draw.content(P(bx0 - 26, 1300, u), anchor: "east", text(font: sfont, size: 10pt)[$V_R(ω-Δ ω)$])
  // 升降调箭头
  arrow((mid + 8, 1080), (mid - 4, 890), u, color: white, w: lw(2.2, u), scale: 0.8)
  draw.content(P(mid + 105, 935, u), anchor: "center", text(font: sfont, size: 12pt, fill: white)[上升音])
  arrow((mid + 8, 1140), (mid + 30, 1240), u, color: white, w: lw(2.2, u), scale: 0.8)
  draw.content(P(mid - 120, 1215, u), anchor: "center", text(font: sfont, size: 12pt, fill: white)[下降音])
})
