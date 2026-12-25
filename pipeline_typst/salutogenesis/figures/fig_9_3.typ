// =====================================================================
// 图 9.3 —— 安康/不适连续体（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_9_3.png（1500×788 px）
//
// 橙色水平轴从左端 H- 延伸到右端 H+；顶部 STRESSOR 黑色箭头向下指向
// 轴上的蓝点（外有橙色圆环）。由该点引出橙色分支：
//   → TENSION
//   TENSION 右上方分出橙色路径，经蓝色小环通向 SALUTOGENESIS 与右上箭头；
//   TENSION 下方另一条橙色路径经蓝色小环弯向左下，指向 BREAKDOWN。
// 蓝点、橙色曲线与文字坐标均按原图量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 788
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-orange = rgb("#F3902A")
#let c-blue = rgb("#319ACA")
#let c-ink = rgb("#1A1A1A")

#let orange-curve = stroke(paint: c-orange, thickness: 3.4pt)
#let blue-curve = stroke(paint: c-blue, thickness: 3.2pt)
#let label(body) = text(font: ("Calibri", "Arial"), size: 10.5pt, fill: c-ink, body)

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 1. 顶部 STRESSOR 与黑色向下箭头 ----
  draw.content(P(747, 17.5), label[应激源], anchor: "center")
  draw.line(
    P(736, 60), P(758, 60), P(758, 108), P(777, 108),
    P(747, 151), P(717, 108), P(736, 108),
    close: true, fill: c-ink, stroke: none,
  )

  // ---- 2. 橙色连续体轴、两端 H- / H+ ----
  draw.line(P(63, 215), P(1421, 215), stroke: stroke(paint: c-orange, thickness: 3.1pt))
  draw.content(P(6, 216), text(font: ("Calibri", "Arial"), size: 16pt, fill: c-ink)[H-], anchor: "west")
  draw.content(P(1437, 216), text(font: ("Calibri", "Arial"), size: 16pt, fill: c-ink)[H+], anchor: "west")

  // ---- 3. 轴上的压力点：橙色圆环 + 蓝色实心圆 ----
  draw.circle(P(749, 215), radius: 33 * u, stroke: stroke(paint: c-orange, thickness: 2.9pt), fill: none)
  draw.circle(P(749, 215), radius: 23.5 * u, fill: c-blue, stroke: none)

  // ---- 4. 压力点 → TENSION 的橙色弯箭头 ----
  draw.catmull(
    P(770, 236), P(810, 262), P(845, 300), P(870, 345), P(880, 360),
    stroke: orange-curve,
  )
  draw.line(
    P(886, 390), P(850, 362), P(897, 340),
    close: true, fill: c-orange, stroke: none,
  )

  // ---- 5. TENSION 文字 ----
  draw.content(P(891, 428.5), label[紧张], anchor: "center")

  // ---- 6. TENSION 右上：通向 SALUTOGENESIS 的橙色弯箭头 ----
  draw.catmull(
    P(994, 418), P(1035, 405), P(1075, 385), P(1110, 355),
    P(1145, 318), P(1172, 288),
    stroke: orange-curve,
  )
  // 巨大箭头：指向右上 (1200,264)
  draw.line(
    P(1200, 264), P(1141, 278), P(1173, 318),
    close: true, fill: c-orange, stroke: none,
  )

  // ---- 7. 蓝色小环 + 尾线（指向 SALUTOGENESIS）----
  draw.circle(P(1108, 358), radius: 14 * u, stroke: blue-curve, fill: none)
  draw.catmull(
    P(1112, 372), P(1124, 402), P(1142, 428), P(1162, 448),
    stroke: blue-curve,
  )
  draw.content(P(1303, 455), label[健康生成], anchor: "center")

  // ---- 8. TENSION 下方：通向 PATHOGENESIS / BREAKDOWN 的橙色曲线 ----
  draw.catmull(
    P(998, 451), P(1005, 490), P(1015, 525), P(1030, 575),
    P(1048, 615), P(1042, 658), P(1005, 692), P(950, 708),
    stroke: orange-curve,
  )
  // 指向左下的箭头
  draw.line(
    P(905, 725), P(958, 733), P(942, 685),
    close: true, fill: c-orange, stroke: none,
  )

  // ---- 9. 蓝色小环 + 尾线（指向 PATHOGENESIS）----
  draw.circle(P(1021, 538), radius: 14 * u, stroke: blue-curve, fill: none)
  draw.catmull(
    P(1007, 540), P(990, 558), P(972, 574), P(958, 582),
    stroke: blue-curve,
  )
  draw.content(P(816, 585.5), label[病理发生], anchor: "center")

  // ---- 10. BREAKDOWN 文字 ----
  draw.content(P(1030, 768.5), label[崩溃], anchor: "center")
})
