// =====================================================================
// 图 11.7 —— 氮氧自由基（nitroxide radical）的抗氧化作用及其与
// 羟胺（hydroxylamines）、氧铵（oxoammonium）之间的两电子氧化还原循环：
// 上：氮氧自由基结构与超氧/过氧自由基淬灭反应示意；
// 下：羟胺 ⇄ 氧铵（2e⁻）互变，两侧画化学结构。
// 原图：fig_11.7.png（933×742 px）
// 有机结构用 typed-smiles（SMILES → 骨架式）；其余为 CeTZ 图形与文字。
// 画布单位按“键长 bond_px=55 px”归一，P(x,y) 把像素换算为键长单位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 933
#let H = 742
#let wcm = 14
#let u = wcm / W          // 每像素对应 cm
#let bond = 48            // 一个键长对应的像素数
#let L = bond * u         // 画布长度单位（cm）
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.85pt, lang: "zh", region: "cn")
#let P(x, y) = (x / bond, -y / bond)
#let T(x, y, s, size: 5.85pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#1a1a1a")
#let purple = rgb("#5a1a6a")
#let lpblue = rgb("#9ad4ec")
#let lblue = rgb("#c8ecf8")
#let gray = rgb("#b8b8c8")

// 圆形
#let circ(cx, cy, r, fill: none, stroke: none, th: 1pt) = draw.circle(P(cx, cy), radius: r / bond, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
// 矩形
#let rectp(x1, y1, x2, y2, fill: none, stroke: none, th: 1pt, radius: 0) = draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) }, radius: radius / bond)
// 线段
#let Ln(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
// 箭头（细）
#let arw(x1, y1, x2, y2, fill: ink, th: 1.4pt, s: 12) = {
  Ln(x1, y1, x2, y2, fill: fill, th: th)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  Ln(x2, y2, x2 - ux * s - uy * s * 0.55, y2 - uy * s + ux * s * 0.55, fill: fill, th: th)
  Ln(x2, y2, x2 - ux * s + uy * s * 0.55, y2 - uy * s - ux * s * 0.55, fill: fill, th: th)
}
// 分子结构（typed-smiles）
#let mol(smi, cx, cy, rot: 0deg, fs: 8pt) = smiles-cetz(smi, origin: P(cx, cy), color: false, font-size: fs, bond-stroke: 1.0pt, rotation: rot)

#let canvas_ = canvas.with(length: L * 1cm)

#context canvas_({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 结构 1：氮氧自由基（TEMPO 类，顶部紫框内） =================
  // 紫框 x 358..565，y 8..228
  rectp(358, 8, 565, 228, fill: none, stroke: purple, th: 1.2pt)
  mol("CC1(C)CCCC(C)(C)N1[O]", 462, 118, rot: 90deg, fs: 8pt)
  // 自由基黑点（O 右上方）
  circ(480, 198, 3.5, fill: ink)

  // ================= 标注：Nitroxide radical / ANTIOXIDANT =================
  rectp(343, 232, 570, 268, fill: lpblue, stroke: none, radius: 18)
  T(456, 250, [氮氧自由基], size: 6.83pt, weight: "bold")
  // 紫色点线圆角框
  draw.rect(P(290, 255), P(620, 322), fill: none, stroke: (paint: purple, thickness: 1.6pt, dash: (array: (2pt, 3pt), phase: 0pt)), radius: 24 / bond)
  T(456, 300, [抗氧化剂], size: 6.83pt, fill: purple, weight: "bold")

  // ================= 左：自由基淬灭示意（灰色云 + 紫色 e⁻ 圆点） =================
  // 灰色椭圆云
  circ(222, 352, 34, fill: gray)
  circ(222, 352, 20, fill: rgb("#9a9ab8"))
  // 紫色电子点（e⁻）
  circ(222, 340, 8, fill: purple)
  circ(222, 365, 8, fill: purple)
  // 双向斜箭头（自由基互相转化）+ 指向 O2 / H2O2 的小箭头
  arw(184, 408, 264, 310, fill: ink, th: 1.5pt, s: 9)
  arw(266, 310, 186, 408, fill: ink, th: 1.5pt, s: 9)
  arw(196, 348, 152, 340, fill: ink, th: 1.4pt, s: 8)
  arw(236, 352, 262, 362, fill: ink, th: 1.4pt, s: 8)
  arw(238, 315, 258, 332, fill: ink, th: 1.4pt, s: 8)
  // 文字
  T(232, 282, [HO2], size: 7.8pt)
  circ(264, 274, 2.5, fill: ink)  // 上标自由基点
  T(140, 335, [O2], size: 7.8pt)
  circ(162, 325, 2.5, fill: ink)
  T(272, 366, [H2O2], size: 7.8pt)
  T(198, 414, [HO2], size: 7.8pt)
  circ(232, 406, 2.5, fill: ink)

  // ================= 右：自由基淬灭示意 =================
  circ(700, 358, 34, fill: gray)
  circ(700, 358, 20, fill: rgb("#9a9ab8"))
  circ(700, 346, 8, fill: purple)
  circ(700, 370, 8, fill: purple)
  arw(716, 404, 794, 310, fill: ink, th: 1.5pt, s: 9)
  arw(796, 310, 718, 404, fill: ink, th: 1.5pt, s: 9)
  arw(690, 352, 654, 344, fill: ink, th: 1.4pt, s: 8)
  arw(724, 352, 748, 362, fill: ink, th: 1.4pt, s: 8)
  arw(726, 318, 746, 334, fill: ink, th: 1.4pt, s: 8)
  T(695, 282, [HO2], size: 7.8pt)
  circ(728, 274, 2.5, fill: ink)
  T(620, 375, [O2], size: 7.8pt)
  circ(640, 365, 2.5, fill: ink)
  T(790, 345, [H2O2], size: 7.8pt)
  T(712, 410, [O2], size: 7.8pt)
  T(730, 418, [-], size: 5.85pt)
  circ(748, 402, 2.5, fill: ink)

  // ================= 下左：羟胺（Hydroxylamines） =================
  rectp(20, 435, 222, 600, fill: none, stroke: purple, th: 1.2pt)
  mol("CC1(C)CCCC(C)(C)N1O", 118, 512, rot: 90deg, fs: 8pt)
  rectp(5, 668, 232, 710, fill: lpblue, stroke: none, radius: 18)
  T(118, 688, [羟胺], size: 6.83pt, weight: "bold")

  // ================= 下右：氧铵（Oxoammonium） =================
  rectp(700, 435, 905, 600, fill: none, stroke: purple, th: 1.2pt)
  mol("CC1(C)CCCC(C)(C)[N+]1=O", 806, 516, rot: 90deg, fs: 8pt)
  rectp(712, 692, 928, 732, fill: lpblue, stroke: none, radius: 18)
  T(820, 712, [氧铵], size: 6.83pt, weight: "bold")

  // ================= 中间：2e⁻ 可逆箭头 =================
  arw(685, 560, 250, 560, fill: ink, th: 2pt, s: 14)   // 左向
  arw(250, 572, 685, 572, fill: ink, th: 2pt, s: 14)   // 右向
  // 灰色圆与 2e⁻
  circ(456, 568, 34, fill: gray)
  T(456, 555, [2e], size: 8.45pt, fill: purple, weight: "bold")
  // 上标负号（小短横）
  Ln(474, 540, 486, 540, fill: purple, th: 2pt)
})
