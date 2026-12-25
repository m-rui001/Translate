// =====================================================================
// 图 11.4 —— 计算摩阻系数 f_D 的普朗特–科尔布鲁克算法流程图
// 原图：figures/fig11.4.png（1233×967）
// 实线框为必经步骤，虚线框为三个分区对应的公式。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1233
#let H = 967
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let dash-pat = (5pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 输入框 ----------------
  draw.rect(P(186, 20), P(977, 294), stroke: st(ink, 1.1pt))
  draw.line(P(186, 62), P(977, 62), stroke: st(ink, 1.0pt))
  txt(580, 42, [输入], size: 12pt, weight: "bold")

  let rows = (
    ("断面形式（圆形、梯形、抛物线形）：", [$"cs"$], 100),
    ("断面参数 (d, [b, m], a)：", [$"csP"$ [m, -]], 132),
    ("水深：", [$y$ [m]], 165),
    ("流量：", [$Q$ [m³/s]], 196),
    ("等效砂粒粗糙度：", [$k_s$ [m]], 230),
    ("运动黏度：", [$ν$ [m²/s]], 262),
  )
  for (lab, sym, yy) in rows {
    txt(206, yy, lab, size: 8.5pt, anchor: "west")
    txt(810, yy, sym, size: 8.5pt, anchor: "west")
  }

  // ---------------- 雷诺数计算 ----------------
  draw.line(P(580, 294), P(580, 330), stroke: st(ink, 1.1pt))
  draw.rect(P(484, 330), P(668, 418), stroke: st(ink, 1.1pt))
  txt(580, 374, [$"Re" = (u 4 R_"hy") / ν$], size: 9.5pt)

  // 层流分支
  draw.line(P(580, 418), P(580, 462), stroke: st(ink, 1.1pt))
  draw.line(P(580, 462), P(625, 462), stroke: st(ink, 1.1pt))
  draw.rect(P(625, 438), P(935, 486), stroke: st(ink, 1.1pt))
  txt(780, 462, [$"Re" < 2300 → "层流"$], size: 8.8pt)
  draw.line(P(935, 448), P(965, 448), stroke: st(ink, 1.1pt))
  draw.rect(P(965, 418), P(1096, 504), stroke: st(ink, 1.1pt))
  txt(1030, 462, [$f_D = 64 / "Re"$], size: 8.8pt)

  // 湍流分支
  draw.line(P(580, 486), P(580, 500), stroke: st(ink, 1.1pt))
  draw.rect(P(406, 500), P(742, 552), stroke: st(ink, 1.1pt))
  txt(574, 526, [$"Re" > 2300 → "湍流"$], size: 8.8pt)

  // ---------------- 三分支虚线连接 ----------------
  draw.line(P(580, 552), P(580, 596), stroke: st(ink, 1.1pt))
  draw.line(P(190, 596), P(1100, 596), stroke: st(ink, 1.0pt, dash: dash-pat))
  for xx in (190, 580, 1100) {
    draw.line(P(xx, 596), P(xx, 630), stroke: st(ink, 1.0pt, dash: dash-pat))
  }

  // 三个判别条件框
  draw.rect(P(35, 630), P(367, 716), stroke: st(ink, 1.1pt, dash: dash-pat))
  txt(201, 672, [$"Re" dot sqrt(f_D) k_s/(4 R_"hy") <= 5 dot sqrt(8)$], size: 8.8pt)
  draw.rect(P(374, 630), P(828, 716), stroke: st(ink, 1.1pt))
  txt(601, 672, [$5 dot sqrt(8) < "Re" dot sqrt(f_D) k_s/(4 R_"hy") < 70 dot sqrt(8)$], size: 8.8pt)
  draw.rect(P(838, 630), P(1150, 716), stroke: st(ink, 1.1pt, dash: dash-pat))
  txt(994, 672, [$"Re" dot sqrt(f_D) k_s/(4 R_"hy") >= 70 dot sqrt(8)$], size: 8.8pt)

  // 区域名称连接线与方框
  draw.line(P(190, 716), P(190, 755), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(580, 716), P(580, 755), stroke: st(ink, 1.1pt))
  draw.line(P(994, 716), P(994, 755), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.rect(P(84, 755), P(318, 810), stroke: st(ink, 1.1pt, dash: dash-pat))
  txt(201, 782, [光滑], size: 8.8pt)
  draw.rect(P(452, 755), P(706, 810), stroke: st(ink, 1.1pt))
  txt(579, 782, [过渡区], size: 8.8pt)
  draw.rect(P(858, 755), P(1082, 810), stroke: st(ink, 1.1pt, dash: dash-pat))
  txt(970, 782, [粗糙], size: 8.8pt)

  // 底部公式框连接线
  draw.line(P(190, 810), P(190, 848), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(580, 810), P(580, 848), stroke: st(ink, 1.1pt))
  draw.line(P(994, 810), P(994, 848), stroke: st(ink, 1.0pt, dash: dash-pat))

  // 三个摩阻系数公式（虚线框：光滑/粗糙，实线框：过渡区）
  draw.rect(P(18, 848), P(340, 955), stroke: st(ink, 1.1pt, dash: dash-pat))
  txt(179, 900, [$1/sqrt(f_D) = -2 log(2.51 / ("Re" sqrt(f_D)))$], size: 8.8pt)
  draw.rect(P(334, 848), P(830, 955), stroke: st(ink, 1.1pt))
  txt(582, 900, [$1/sqrt(f_D) = -2 log(2.51 / ("Re" sqrt(f_D)) + k_s/(3.71 dot 4 R_"hy"))$], size: 8.8pt)
  draw.rect(P(830, 848), P(1150, 955), stroke: st(ink, 1.1pt, dash: dash-pat))
  txt(990, 900, [$1/sqrt(f_D) = -2 log(k_s/(3.71 dot 4 R_"hy"))$], size: 8.8pt)
})
