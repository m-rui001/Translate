// ============================================================
//  图：单眼视野（FoN_OER_23-2_Single-Eye-Fields，1281x~601）
//  左：左眼视野（绿色）；右：右眼视野（蓝色）；下方分别为左、
//  右眼示意，L/R 标出鼻侧与颞侧视网膜。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 601 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 单眼视野：左侧椭圆（黑色边界）+ 彩色视区（覆盖大部分，留出鼻侧月牙白区）
#let eye-field(cx, cy, col, side: -1) = {
  // 黑色外轮廓（两个相交椭圆构成视野外形）
  draw.circle(P(cx, cy), radius: (250 * u, 105 * u), fill: white, stroke: 1.6pt + black)
  draw.circle(P(cx + side * 120, cy), radius: (190 * u, 100 * u), fill: white, stroke: 1.6pt + black)
  // 彩色视野区（椭圆覆盖）
  draw.circle(P(cx, cy), radius: (245 * u, 100 * u), fill: col.transparentize(25%), stroke: none)
  // 白色月牙（鼻侧盲区）：用白色椭圆覆盖一侧
  draw.circle(P(cx + side * 175, cy), radius: (150 * u, 85 * u), fill: white, stroke: none)
  // 重描边界
  draw.circle(P(cx, cy), radius: (250 * u, 105 * u), fill: none, stroke: 2pt + black)
}
// 眼睛（下方小圆，带彩色视网膜弧）
#let eye-mini(cx, cy, col, arc-start: 180deg, arc-stop: 360deg) = {
  draw.circle(P(cx, cy), radius: 46 * u, fill: white, stroke: 1.4pt + black)
  draw.arc(P(cx, cy), start: arc-start, stop: arc-stop, radius: 46 * u, stroke: 9pt + col)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 601), fill: white, stroke: none)

  // ---------- 左：左眼视野（绿色） ----------
  T(P(300, 40), [左眼视野], size: 11pt)
  eye-field(300, 190, rgb("#5ad88a"), side: -1)
  // 下方：左眼对应的两只眼（左眼与右眼）
  eye-mini(260, 480, rgb("#1f9b4f"), arc-start: 180deg, arc-stop: 340deg)
  eye-mini(480, 480, rgb("#2f9fd8"), arc-start: 200deg, arc-stop: 360deg)
  T(P(185, 430), [L], size: 11pt)
  T(P(505, 430), [R], size: 11pt)
  // 投影连线
  draw.line(P(270, 285), P(255, 440), stroke: 1.4pt + black)
  draw.line(P(350, 285), P(450, 445), stroke: 1.4pt + black)

  // ---------- 右：右眼视野（蓝色） ----------
  T(P(900, 40), [右眼视野], size: 11pt)
  eye-field(900, 190, rgb("#6ab8f0"), side: 1)
  eye-mini(830, 480, rgb("#1f9b4f"), arc-start: 200deg, arc-stop: 360deg)
  eye-mini(1050, 480, rgb("#2f9fd8"), arc-start: 180deg, arc-stop: 340deg)
  T(P(755, 430), [L], size: 11pt)
  T(P(1075, 430), [R], size: 11pt)
  draw.line(P(860, 285), P(860, 440), stroke: 1.4pt + black)
  draw.line(P(950, 285), P(1045, 445), stroke: 1.4pt + black)
})
