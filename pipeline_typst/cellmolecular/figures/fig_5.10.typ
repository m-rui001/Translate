// =====================================================================
// 图 5.10 —— 初速率 v0 对底物浓度 [S] 的矩形双曲线（米氏方程）
// 原图：figures/fig_5.10.png（892×685）
// 渐近线为 Vmax；曲线上标 1x、2x、3x、4x 四个数据点；图内给出
// v0 = Vmax[S]/(Km+[S])。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 892
#let H = 685
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.18pt, lang: "zh", region: "cn")

#let redc = rgb("#e01010")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(446, 24, [初始酶反应速率和], size: 7.94pt, weight: "bold")
  txt(446, 62, [矩形双曲线], size: 7.94pt, weight: "bold")

  // ---------------- 坐标轴与渐近线 ----------------
  ln((75, 150), (75, 565), stroke: st(ink, 1.3pt))
  ln((75, 565), (815, 565), stroke: st(ink, 1.3pt))
  ln((75, 150), (815, 150), stroke: st(ink, 1pt, dash: (1.2pt, 2pt)))
  txt(720, 128, [渐近线], size: 9.13pt, weight: "bold")
  txt(35, 350, [v#sub[0]], size: 10.32pt, weight: "bold", style: "italic")
  txt(450, 655, [[S]], size: 10.72pt, weight: "bold")

  // 横轴刻度：1x~4x
  for (x, lab) in ((223, [1x]), (384, [2x]), (535, [3x]), (696, [4x])) {
    ln((x, 565), (x, 580), stroke: st(ink, 1.3pt))
    txt(x, 608, lab, size: 8.73pt, weight: "bold")
  }

  // ---------------- 米氏方程曲线 ----------------
  curve(((78, 550), (82, 470), (90, 400), (110, 340), (140, 290), (180, 250),
         (225, 222), (280, 200), (350, 183), (430, 172), (520, 165), (620, 161),
         (720, 158), (810, 157)), stroke: st(ink, 1.2pt))

  // 曲线上的 4 个红色方块数据点
  for (x, y) in ((223, 290), (384, 212), (535, 172), (690, 158)) {
    rect(x - 11, y - 11, x + 11, y + 11, fill: redc, stroke: st(rgb("#801010"), 1pt))
  }

  // ---------------- 米氏方程 ----------------
  txt(450, 430, [$V_0 = frac("Vmax"[S], "Km" + [S])$], size: 10.72pt, fill: ink)
})
