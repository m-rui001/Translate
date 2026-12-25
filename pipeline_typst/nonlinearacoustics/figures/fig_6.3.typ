// =====================================================================
// 图 6.3 —— 不同声级下液滴周围对流/声流条纹的干涉照片（矢量示意近似）
// 原图：figures/fig_6.3.png（942×708 px，黑白照片）
//   顶部标题 X_sp = 0.5 L；六幅：(a) FREE CONVECTION、(b) 130 dB、
//   (c) 134 dB、(d) 140 dB、(e) 143 dB、(f) 150 dB
//   每幅为亮背景上的圆形/椭圆形暗视场，内部有中心暗圆与弯曲明暗条纹。
// 说明：照片类图像用灰阶椭圆、同心条纹与高光折线作示意近似（纯矢量，无位图）。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 942
#let H = 708
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

#let ell(cx, cy, rx, ry, fill: none, stroke: none) = {
  let pts = ()
  for i in range(0, 48) {
    let th = 2 * calc.pi * i / 48
    pts.push((cx + rx * calc.cos(th), cy + ry * calc.sin(th)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}

// 画一条平滑亮/暗条纹（给定控制点）
#let stripe(pts, color: gray, thick: 8pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: color, thickness: thick, join: "round", cap: "round"))
}

// 单个视场：cx, cy 中心，rx, ry 半轴；kind 控制内部条纹形态
#let cell(cx, cy, rx, ry, kind) = {
  // 亮背景圆盘（略亮于纸底）
  ell(cx, cy, rx, ry, fill: rgb(238, 238, 238), stroke: none)
  // 外围暗环/暗区（用粗椭圆描边表示暗边界）
  ell(cx, cy, rx, ry, fill: none, stroke: (paint: rgb(190, 190, 190), thickness: 9pt))
  // 内部大面积灰阴影（上部/侧边）
  ell(cx - rx * 0.12, cy - ry * 0.18, rx * 0.72, ry * 0.58, fill: rgb(210, 210, 210), stroke: none)
  // 左上暗区（对流尾迹）
  ell(cx - rx * 0.55, cy - ry * 0.45, rx * 0.35, ry * 0.42, fill: rgb(150, 150, 150), stroke: none)
  // 中心暗核
  let r0 = ry * (if kind == 0 { 0.16 } else { 0.20 })
  ell(cx + rx * 0.02, cy + ry * 0.10, r0 * 0.95, r0, fill: rgb(55, 55, 55), stroke: none)
  // 水平暗线（左侧来流）
  draw.line(P(cx - rx * 0.92, cy + ry * 0.08), P(cx - rx * 0.12, cy + ry * 0.08), stroke: (paint: rgb(70, 70, 70), thickness: 4pt))

  if kind == 0 {
    // (a) 自由对流：较均匀的暗圆盘 + 细小弧纹
    ell(cx, cy, rx * 0.86, ry * 0.86, fill: rgb(145, 145, 145), stroke: none)
    ell(cx, cy, rx * 0.86, ry * 0.86, fill: none, stroke: (paint: rgb(100, 100, 100), thickness: 10pt))
    // 中心亮弧
    stripe(((cx - rx * 0.10, cy + ry * 0.42), (cx + rx * 0.10, cy + ry * 0.16), (cx + rx * 0.42, cy - ry * 0.05)), color: rgb(210, 210, 210), thick: 5pt)
    stripe(((cx - rx * 0.22, cy + ry * 0.05), (cx, cy - ry * 0.10), (cx + rx * 0.35, cy - ry * 0.22)), color: rgb(180, 180, 180), thick: 4pt)
  } else if kind == 1 {
    // (b) 130 dB：上部两条 V 形亮纹与中心核
    ell(cx - rx * 0.10, cy - ry * 0.30, rx * 0.48, ry * 0.40, fill: rgb(175, 175, 175), stroke: none)
    stripe(((cx - rx * 0.42, cy - ry * 0.78), (cx - rx * 0.08, cy - ry * 0.15), (cx + rx * 0.02, cy - ry * 0.20)), color: rgb(250, 250, 250), thick: 7pt)
    stripe(((cx - rx * 0.36, cy - ry * 0.80), (cx + rx * 0.10, cy + ry * 0.02), (cx + rx * 0.28, cy + ry * 0.04)), color: rgb(245, 245, 245), thick: 6pt)
    stripe(((cx - rx * 0.62, cy - ry * 0.72), (cx - rx * 0.22, cy + ry * 0.05), (cx + rx * 0.28, cy + ry * 0.14)), color: rgb(235, 235, 235), thick: 5pt)
  } else if kind == 2 {
    // (c) 134 dB：右上 V 形亮纹，左侧暗腔
    ell(cx - rx * 0.40, cy - ry * 0.25, rx * 0.42, ry * 0.58, fill: rgb(120, 120, 120), stroke: none)
    stripe(((cx - rx * 0.15, cy - ry * 0.65), (cx + rx * 0.15, cy - ry * 0.10), (cx + rx * 0.20, cy + ry * 0.05)), color: rgb(248, 248, 248), thick: 8pt)
    stripe(((cx + rx * 0.10, cy - ry * 0.58), (cx + rx * 0.42, cy + ry * 0.05)), color: rgb(240, 240, 240), thick: 6pt)
    stripe(((cx - rx * 0.30, cy - ry * 0.30), (cx + rx * 0.02, cy + ry * 0.10), (cx + rx * 0.36, cy + ry * 0.16)), color: rgb(230, 230, 230), thick: 5pt)
  } else if kind == 3 {
    // (d) 140 dB：宽 U 形亮纹包住中心暗核
    ell(cx - rx * 0.15, cy - ry * 0.30, rx * 0.50, ry * 0.40, fill: rgb(185, 185, 185), stroke: none)
    stripe(((cx - rx * 0.65, cy - ry * 0.55), (cx - rx * 0.30, cy - ry * 0.10), (cx - rx * 0.12, cy + ry * 0.22), (cx + rx * 0.22, cy + ry * 0.30), (cx + rx * 0.45, cy + ry * 0.10)), color: rgb(246, 246, 246), thick: 8pt)
    stripe(((cx - rx * 0.55, cy - ry * 0.35), (cx - rx * 0.12, cy + ry * 0.05), (cx + rx * 0.32, cy + ry * 0.14)), color: rgb(238, 238, 238), thick: 6pt)
    stripe(((cx - rx * 0.22, cy - ry * 0.50), (cx + rx * 0.12, cy - ry * 0.06)), color: rgb(230, 230, 230), thick: 5pt)
  } else if kind == 4 {
    // (e) 143 dB：多层水平亮弧
    ell(cx - rx * 0.05, cy - ry * 0.28, rx * 0.60, ry * 0.42, fill: rgb(188, 188, 188), stroke: none)
    for j in range(0, 3) {
      let oy = j * 14
      stripe(((cx - rx * 0.72, cy - ry * 0.20 + oy), (cx - rx * 0.35, cy - ry * 0.02 + oy), (cx, cy + ry * 0.08 + oy), (cx + rx * 0.30, cy + ry * 0.02 + oy)), color: rgb(244, 244, 244), thick: 5pt)
    }
    stripe(((cx - rx * 0.50, cy - ry * 0.42), (cx - rx * 0.10, cy - ry * 0.15), (cx + rx * 0.24, cy - ry * 0.02)), color: rgb(236, 236, 236), thick: 5pt)
  } else {
    // (f) 150 dB：水平窄缝与两侧亮翼
    ell(cx, cy - ry * 0.28, rx * 0.62, ry * 0.40, fill: rgb(190, 190, 190), stroke: none)
    stripe(((cx - rx * 0.78, cy + ry * 0.03), (cx - rx * 0.30, cy - ry * 0.02), (cx, cy + ry * 0.04), (cx + rx * 0.32, cy - ry * 0.01), (cx + rx * 0.50, cy - ry * 0.10)), color: rgb(246, 246, 246), thick: 7pt)
    stripe(((cx - rx * 0.42, cy - ry * 0.14), (cx - rx * 0.10, cy - ry * 0.02), (cx + rx * 0.25, cy - ry * 0.05)), color: rgb(238, 238, 238), thick: 5pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题
  draw.content(P(455, 24), text(size: 13pt, weight: "bold")[X#sub[sp] = 0.5 L], anchor: "center")

  // 上排三幅
  cell(128, 195, 92, 96, 0)
  cell(445, 180, 112, 130, 1)
  cell(740, 178, 108, 128, 2)
  // 下排三幅
  cell(128, 545, 115, 108, 3)
  cell(450, 545, 132, 102, 4)
  cell(740, 545, 130, 98, 5)

  // 标签
  draw.content(P(128, 328), text(size: 10.5pt, weight: "bold")[自由对流], anchor: "center")
  draw.content(P(128, 346), text(size: 11pt, weight: "bold")[(a)], anchor: "center")
  draw.content(P(452, 332), text(size: 11pt, weight: "bold")[130dB], anchor: "center")
  draw.content(P(452, 350), text(size: 11pt, weight: "bold")[(b)], anchor: "center")
  draw.content(P(748, 330), text(size: 11pt, weight: "bold")[134dB], anchor: "center")
  draw.content(P(748, 348), text(size: 11pt, weight: "bold")[(c)], anchor: "center")
  draw.content(P(128, 670), text(size: 11pt, weight: "bold")[140dB], anchor: "center")
  draw.content(P(128, 688), text(size: 11pt, weight: "bold")[(d)], anchor: "center")
  draw.content(P(458, 668), text(size: 11pt, weight: "bold")[143dB], anchor: "center")
  draw.content(P(458, 686), text(size: 11pt, weight: "bold")[(e)], anchor: "center")
  draw.content(P(748, 668), text(size: 11pt, weight: "bold")[150dB], anchor: "center")
  draw.content(P(748, 686), text(size: 11pt, weight: "bold")[(f)], anchor: "center")
})
