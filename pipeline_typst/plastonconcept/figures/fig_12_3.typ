// =====================================================================
// 图 12.3 —— Erichsen 杯突试验原理与典型试样形貌
// 原图:figures/fig_12_3.png(955×235)
// (a) 试验前后示意:压边模具、薄板(Sheet)、冲头(Punch)与杯突值 I.E.;
// (b) 纯铝(Pure Al)与 AZ31 镁合金试样宏观照片(矢量化近似)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 955
#let H = 235
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

#let die = rgb("#b5b5b5")
#let die-line = rgb("#888888")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== (a) 示意图 =====================
  txt(10, 18, [(a)], size: 8.8pt)
  // --- Before ---
  // 左右压边模块
  rect(16, 30, 46, 216, fill: die, stroke: die-line + 0.8pt)
  rect(130, 30, 160, 216, fill: die, stroke: die-line + 0.8pt)
  // 薄板
  draw.line(P(10, 106), P(210, 106), stroke: rgb("#3a3a3a") + 2.4pt)
  // 冲头（半球顶）
  let punch = (50, 106, 120, 122, 130, 180, 134, 216, 54, 216, 72, 180, 82, 122)
  // 用半圆近似：圆心 (102,208) 半径 40，顶部到 y=168
  ln(((62, 216), (62, 206), (66, 184), (74, 168), (80, 160), (94, 152), (110, 152), (124, 160), (130, 168), (138, 184), (142, 206), (142, 216)),
     close: true, fill: die, stroke: die-line + 0.8pt)
  // 标注
  txt(30, 56, [板料], size: 6.6pt)
  arrow((78, 60), (86, 100), stroke: black + 1.1pt, fill: black, head: 8, wing: 3.2)
  txt(158, 190, [冲头], size: 6.6pt)
  arrow((156, 186), (116, 162), stroke: black + 1.1pt, fill: black, head: 8, wing: 3.2)
  txt(18, 228, [试验前], size: 6.6pt)

  // 推移箭头
  ln(((172, 108), (200, 108), (194, 104), (194, 112)), close: true, fill: black, stroke: none)
  draw.line(P(172, 100), P(198, 100), stroke: black + 2.6pt)
  draw.line(P(172, 112), P(198, 112), stroke: black + 2.6pt)

  // --- After ---
  rect(214, 30, 246, 216, fill: die, stroke: die-line + 0.8pt)
  rect(316, 30, 348, 216, fill: die, stroke: die-line + 0.8pt)
  // 冲头升起后的杯突（拱形）
  ln(((246, 106), (256, 100), (270, 96), (280, 84), (290, 70), (300, 62), (316, 60)),
     stroke: rgb("#3a3a3a") + 2.4pt)
  ln(((282, 216), (282, 170), (286, 140), (296, 108), (308, 78), (322, 58), (336, 52), (348, 54)),
     stroke: rgb("#3a3a3a") + 2.0pt)
  ln(((276, 216), (276, 176), (282, 144), (292, 112), (306, 80), (320, 62), (334, 58), (348, 60)),
     close: true, fill: die, stroke: die-line + 0.8pt)
  // 杯突高度 I.E. 标注
  draw.line(P(250, 104), P(382, 104), stroke: rgb("#555555") + 0.9pt)
  draw.line(P(348, 54), P(392, 54), stroke: rgb("#555555") + 0.9pt)
  draw.line(P(378, 56), P(378, 104), stroke: black + 1.1pt)
  ln(((378, 56), (374, 65), (382, 65)), fill: black, stroke: none)
  ln(((378, 104), (374, 95), (382, 95)), fill: black, stroke: none)
  txt(398, 78, [I.E.], size: 6.6pt)
  txt(218, 220, [试验后], size: 6.6pt)
  txt(332, 232, [Erichsen 杯突试验], size: 7.2pt)

  // ===================== (b) 照片 =====================
  txt(582, 18, [(b)], size: 8.8pt)
  // 上：Pure Al（黑色背景 + 亮金属穹顶 + 板料边缘）
  rect(590, 10, 948, 108, fill: rgb("#141414"), stroke: none)
  // 穹顶渐变（多层椭圆叠加模拟高光）
  ln(((662, 100), (676, 80), (696, 60), (720, 48), (746, 44), (772, 46), (796, 54),
      (814, 68), (826, 84), (836, 100)), close: true, fill: rgb("#4a4a4a"), stroke: none)
  ln(((686, 100), (698, 82), (714, 66), (734, 56), (752, 54), (770, 58), (788, 68),
      (802, 82), (812, 100)), close: true, fill: rgb("#7a7a7a"), stroke: none)
  ln(((706, 100), (716, 84), (730, 70), (746, 64), (762, 66), (776, 74), (788, 86),
      (796, 100)), close: true, fill: rgb("#b4b4b4"), stroke: none)
  ell(754, 78, 22, 18, fill: rgb("#d8d8d8"), stroke: none)
  ell(748, 72, 9, 7, fill: rgb("#f2f2f2"), stroke: none)
  // 板料（棕褐色薄板）
  rect(590, 100, 948, 108, fill: rgb("#8a6a4e"), stroke: none)
  txt(878, 28, [Pure Al], size: 7.2pt, fill: white)

  // 下：AZ31（黑色背景 + 较小较暗穹顶）
  rect(590, 114, 948, 214, fill: rgb("#141414"), stroke: none)
  ln(((656, 204), (670, 194), (692, 186), (716, 181), (742, 180), (768, 182), (792, 188),
      (818, 196), (838, 204)), close: true, fill: rgb("#3a3a3a"), stroke: none)
  ln(((682, 204), (696, 194), (714, 186), (736, 182), (756, 182), (776, 186), (796, 194),
      (812, 204)), close: true, fill: rgb("#696969"), stroke: none)
  ln(((706, 204), (718, 194), (734, 188), (748, 186), (762, 188), (776, 194), (788, 204)),
     close: true, fill: rgb("#9e9e9e"), stroke: none)
  ell(748, 196, 16, 8, fill: rgb("#c2c2c2"), stroke: none)
  rect(590, 204, 948, 213, fill: rgb("#7a5a40"), stroke: none)
  txt(874, 132, [AZ31], size: 7.2pt, fill: white)
})
