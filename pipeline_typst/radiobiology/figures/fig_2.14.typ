// =====================================================================
// 图 2.14 —— 放射免疫分析（RIA）原理：抗体/抗原/放射性标记抗原混合孵育、
// 分离游离部分与结合部分并测放射性。
// 原图：fig_2.14.png（933×643 px）
// 纯 CeTZ：抗体（绿色 Y）、抗原（紫色星）、标记抗原（星+辐射圆）、试管、
// 右侧游离/结合部分框。图形元素用基本形状近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 643
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#7a4a9e")
#let green = rgb("#2f6b4a")

// 抗体：三叉 Y 形
#let antibody(cx, cy, s: 1.0, rot: 0deg) = {
  // 用两条臂 + 茎
  draw.line(P(cx, cy + 14 * s), P(cx, cy - 6 * s), stroke: (paint: green, thickness: 4pt * s))
  draw.line(P(cx, cy - 6 * s), P(cx - 14 * s, cy - 22 * s), stroke: (paint: green, thickness: 4pt * s))
  draw.line(P(cx, cy - 6 * s), P(cx + 14 * s, cy - 22 * s), stroke: (paint: green, thickness: 4pt * s))
}
// 星形（5 角）
#let star(cx, cy, r: 20, fill: purple) = {
  let pts = ()
  for i in range(10) {
    let a = (i * 36 - 90) * 1deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.45 }
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  // 用从中心出发的粗线模拟填充星形
  for i in range(10) {
    draw.line(P(cx, cy), pts.at(i), stroke: (paint: fill, thickness: calc.max(r * 0.28, 3) * 1pt))
  }
  for i in range(10) {
    draw.line(pts.at(i), pts.at(calc.rem(i + 1, 10)), stroke: (paint: fill, thickness: 2.4pt))
  }
}
// 辐射标志（黄底黑三叶）
#let rad(cx, cy, r: 9) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f5d33f"), stroke: (paint: rgb("#222222"), thickness: 0.8pt))
  for k in range(3) {
    let a = (k * 120 + 30) * 1deg
    draw.line(P(cx, cy), P(cx + r * 0.75 * calc.cos(a), cy + r * 0.75 * calc.sin(a)), stroke: (paint: rgb("#222222"), thickness: 2pt))
  }
  draw.circle(P(cx, cy), radius: 2 * u, fill: rgb("#222222"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧输入 =================
  // 抗体
  antibody(55, 55, s: 0.9)
  antibody(120, 85, s: 0.9)
  antibody(90, 130, s: 0.9)
  antibody(35, 150, s: 0.9)
  T(80, 195, [抗体], size: 12pt)
  // 抗原
  star(55, 265, r: 26)
  star(160, 275, r: 26)
  star(100, 340, r: 26)
  T(95, 405, [抗原], size: 12pt)
  // 放射性标记抗原
  star(50, 505, r: 26)
  star(140, 455, r: 26)
  star(115, 565, r: 26)
  rad(28, 465, r: 10)
  rad(155, 430, r: 10)
  rad(95, 600, r: 10)
  T(95, 625, [放射性标记], size: 12pt)
  T(95, 640, [抗原], size: 12pt)

  // 大括号（三组输入汇合）
  draw.line(P(215, 30), P(235, 35), P(235, 90), P(245, 95), stroke: 1.6pt)
  draw.line(P(215, 180), P(235, 175), P(235, 120), P(245, 115), stroke: 1.6pt)
  draw.line(P(245, 95), P(255, 105), P(255, 615), P(245, 625), stroke: 1.6pt)
  draw.line(P(215, 630), P(235, 625), P(235, 610), stroke: 1.6pt)

  // ================= 中央试管 =================
  T(420, 115, [混合并孵育], size: 13pt)
  // 试管轮廓
  draw.line(P(275, 195), P(275, 410), stroke: 1.6pt)
  draw.line(P(430, 195), P(430, 410), stroke: 1.6pt)
  draw.line(P(265, 195), P(275, 195), stroke: 1.6pt)
  draw.line(P(430, 195), P(440, 195), stroke: 1.6pt)
  // 试管底部 U 形
  for i in range(0, 41) {
    let a = (180 + i * 4.5) * 1deg
    let x = 352.5 + 77.5 * calc.cos(a)
    let y = 410 + 77.5 * calc.sin(a) * 1.0
    let a2 = (180 + (i + 1) * 4.5) * 1deg
    let x2 = 352.5 + 77.5 * calc.cos(a2)
    let y2 = 410 + 77.5 * calc.sin(a2)
    draw.line(P(x, y), P(x2, y2), stroke: 1.6pt)
  }
  // 液体（浅蓝）近似：矩形+圆弧
  for i in range(0, 40) {
    let a0 = (180 + i * 4.5) * 1deg
    let a1 = (180 + (i + 1) * 4.5) * 1deg
    draw.line(P(352.5 + 70 * calc.cos(a0), 410 + 70 * calc.sin(a0)), P(352.5 + 70 * calc.cos(a1), 410 + 70 * calc.sin(a1)), stroke: (paint: rgb("#dbe8f8"), thickness: 6pt))
  }
  draw.rect(P(282, 300), P(423, 410), fill: rgb("#dbe8f8"), stroke: none)
  draw.line(P(282, 300), P(423, 300), stroke: (paint: rgb("#9fb8d8"), thickness: 1pt))
  // 试管内混合物
  antibody(305, 335, s: 0.7)
  star(330, 320, r: 16)
  star(365, 345, r: 16)
  star(320, 375, r: 16)
  star(385, 385, r: 16)
  star(365, 415, r: 16)
  rad(395, 320, r: 7)
  rad(355, 400, r: 7)
  rad(405, 370, r: 7)
  antibody(385, 440, s: 0.7)

  // ================= 分支箭头 =================
  draw.line(P(500, 345), P(560, 345), stroke: 1.4pt)
  draw.line(P(560, 160), P(560, 455), stroke: 1.4pt)
  draw.line(P(560, 160), P(630, 160), stroke: 1.4pt)
  draw.line(P(560, 455), P(630, 455), stroke: 1.4pt)
  // 箭头
  for (ax, ay) in ((630, 160), (630, 455)) {
    draw.line(P(ax, ay), P(ax - 12, ay - 6), stroke: 1.4pt)
    draw.line(P(ax, ay), P(ax - 12, ay + 6), stroke: 1.4pt)
  }

  // ================= 右上：游离部分 =================
  draw.rect(P(635, 55), P(925, 265), fill: rgb("#eef5fb"), stroke: (paint: rgb("#7aa8cc"), thickness: 1.4pt))
  T(780, 90, [游离部分], size: 12pt, weight: "bold", style: "italic")
  star(710, 150, r: 22)
  star(760, 130, r: 22)
  star(815, 140, r: 22)
  star(870, 155, r: 22)
  star(735, 210, r: 22)
  star(795, 215, r: 22)
  star(850, 205, r: 22)

  // ================= 右下：结合部分 =================
  draw.rect(P(635, 350), P(925, 630), fill: rgb("#eef5fb"), stroke: (paint: rgb("#7aa8cc"), thickness: 1.4pt))
  T(780, 385, [结合部分], size: 12pt, weight: "bold", style: "italic")
  // 复合物：抗体 + 抗原 + 标记
  let complexes = ((680, 440), (750, 470), (815, 445), (880, 490), (720, 540), (795, 555), (865, 590))
  for (i, (cx, cy)) in complexes.enumerate() {
    antibody(cx, cy + 10, s: 0.55)
    star(cx + 5, cy - 8, r: 14)
    if calc.rem(i, 2) == 0 {
      rad(cx + 18, cy + 2, r: 6)
    }
  }
  T(780, 615, [测定放射性], size: 11pt)
})
