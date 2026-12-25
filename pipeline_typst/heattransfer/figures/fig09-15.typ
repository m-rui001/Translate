// =====================================================================
// 图 9.15 —— 池沸腾曲线示意：q 随壁面过热度 ΔT 的变化
// 原图：figures/fig09-15.png（1745×1152）
// 说明：标出 q_max、q_min 以及核态-过渡沸腾、液-固接触膜态沸腾、
//       无接触膜态沸腾的分段与转折。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1745
#let H = 1152
#let wcm = 14.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(140, 0), P(140, 1000), stroke: st(ink, 1.4pt))
  draw.line(P(140, 1000), P(1720, 1000), stroke: st(ink, 1.4pt))
  txt(120, 40, [$q_"max"$], size: 7pt, anchor: "east")
  txt(115, 900, [$q_"min"$], size: 7pt, anchor: "east")
  txt(120, 1010, [0], size: 7pt, anchor: "east")
  txt(170, 1030, [0], size: 7pt)
  txt(95, 520, rotate(-90deg, reflow: true)[热流密度 $q$], size: 8.2pt)
  txt(980, 1100, [壁面过热度 $Delta T$], size: 8.2pt)
  // q_max / q_min 水平虚线
  pl(((150, 70), (390, 70)), stroke: st(ink, 0.8pt, dash: (10pt, 5pt)))
  pl(((150, 890), (1040, 890)), stroke: st(ink, 0.8pt, dash: (10pt, 5pt)))

  // 核态沸腾段（急剧上升后到最大热流）
  curve(((160, 995), (165, 960), (175, 700), (195, 350), (230, 150), (280, 85), (360, 68),
    (420, 70), (470, 85), (520, 105), (580, 130), (640, 160), (700, 200), (760, 245),
    (800, 275)), stroke: st(ink, 2.0pt))
  // 核态-过渡沸腾的延长虚线
  curve(((700, 195), (800, 285), (860, 330)), stroke: st(ink, 1.3pt, dash: (10pt, 5pt)))
  // 过渡沸腾（液-固接触）
  curve(((600, 610), (680, 680), (760, 740), (850, 790), (960, 825), (1070, 835),
    (1160, 830), (1250, 805), (1330, 765)), stroke: st(ink, 1.5pt))
  // 膜态沸腾（无接触）与接触分支
  curve(((850, 920), (960, 875), (1070, 835), (1180, 790), (1300, 730), (1420, 670),
    (1550, 620), (1680, 570)), stroke: st(ink, 2.0pt))
  curve(((990, 895), (1070, 855), (1160, 830), (1260, 800), (1360, 760)), stroke: st(ink, 1.2pt, dash: (8pt, 5pt)))

  // 文字标注与引线
  txt(700, 130, [核态—过渡沸腾], size: 8.2pt, anchor: "west")
  arr((690, 150), (585, 175), t: 0.9pt, scale: 0.55)
  txt(800, 545, [膜态—过渡沸腾], size: 8.2pt)
  txt(800, 590, [有液固接触], size: 8.2pt)
  arr((1100, 610), (1175, 790), t: 0.9pt, scale: 0.55)
  txt(1070, 945, [无接触的], size: 8.2pt)
  txt(1070, 990, [膜态沸腾], size: 8.2pt)
  arr((1045, 920), (970, 890), t: 0.9pt, scale: 0.55)
})
