// =====================================================================
// 图 9.16 —— 过冷度对沸腾曲线的影响：ln q 对 ln(T_w − T_sat)
// 原图：figures/fig09-16.png（1341×1464）
// 说明：对比饱和沸腾（实线）与过冷沸腾（虚线）的核态、过渡与膜态段，
//       并给出低过热度下的 5/4 次方关系与 q_min 变化。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1341
#let H = 1464
#let wcm = 11.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  arr((110, 1170), (110, 20), t: 1.3pt, scale: 0.7)
  arr((110, 1170), (1320, 1170), t: 1.3pt, scale: 0.7)
  txt(55, 640, rotate(-90deg, reflow: true)[ln(热流密度 $q$)], size: 8pt)
  txt(1145, 1235, [ln $(T_w - T_"sat")$], size: 8pt)

  // ================= 过冷沸腾（虚线） =================
  // 低过热度 5/4 次方段
  curve(((115, 1150), (200, 1125), (270, 1085), (320, 1020), (360, 900)), stroke: st(ink, 1.3pt, dash: (9pt, 5pt)))
  // 核态段（虚线，峰更高）
  curve(((360, 900), (400, 700), (450, 470), (490, 280), (530, 110), (555, 92), (590, 110),
    (640, 170), (690, 250), (730, 305)), stroke: st(ink, 1.3pt, dash: (9pt, 5pt)))
  // 过渡/膜态段（虚线）：由最低点上升
  curve(((790, 860), (850, 825), (900, 790), (950, 700), (1000, 560), (1050, 400),
    (1085, 260), (1100, 200)), stroke: st(ink, 1.3pt, dash: (9pt, 5pt)))

  // ================= 饱和沸腾（实线） =================
  curve(((115, 1175), (200, 1150), (270, 1105), (320, 1020), (360, 900)), stroke: st(ink, 1.5pt))
  curve(((360, 900), (400, 700), (450, 480), (500, 360), (530, 330), (560, 340), (610, 380),
    (670, 440), (710, 480)), stroke: st(ink, 1.5pt))
  curve(((855, 1010), (920, 980), (980, 920), (1030, 780), (1080, 600), (1120, 440),
    (1150, 330)), stroke: st(ink, 1.5pt))

  // ================= 图例 =================
  pl(((720, 70), (780, 70)), stroke: st(ink, 1.2pt, dash: (9pt, 5pt)))
  txt(790, 70, [过冷], size: 7pt, anchor: "west")
  pl(((720, 115), (780, 115)), stroke: st(ink, 1.4pt))
  txt(790, 115, [饱和], size: 7pt, anchor: "west")

  // ================= 标注 =================
  // q_max 受 subcooling 强烈影响
  txt(210, 150, [$q_"max"$ 受], size: 7pt, anchor: "west")
  txt(210, 200, [过冷度], size: 7pt, anchor: "west")
  txt(210, 250, [影响显著], size: 7pt, anchor: "west")
  pl(((160, 80), (450, 80)), stroke: st(ink, 0.9pt, dash: (8pt, 4pt)))
  pl(((160, 320), (450, 320)), stroke: st(ink, 0.9pt, dash: (8pt, 4pt)))

  // 相对影响小
  txt(430, 790, [影响], size: 7pt, anchor: "west")
  txt(430, 835, [相对较小], size: 7pt, anchor: "west")
  txt(430, 880, [], size: 7pt, anchor: "west")
  pl(((425, 820), (370, 760)), stroke: st(ink, 0.8pt))
  pl(((425, 870), (360, 890)), stroke: st(ink, 0.8pt))

  // 过渡段未知
  txt(690, 620, rotate(-68deg, reflow: true)[过渡沸腾行为], size: 7pt)
  txt(760, 760, rotate(-68deg, reflow: true)[尚不清楚], size: 7pt)

  // q_min 被强烈提高
  txt(990, 1040, [$q_"min"$], size: 7pt, anchor: "west")
  txt(990, 1085, [强烈], size: 7pt, anchor: "west")
  txt(990, 1130, [增加], size: 7pt, anchor: "west")
  pl(((790, 830), (990, 830)), stroke: st(ink, 0.9pt, dash: (8pt, 4pt)))
  pl(((850, 1000), (1130, 1000)), stroke: st(ink, 0.9pt, dash: (8pt, 4pt)))
  pl(((900, 930), (960, 1045)), stroke: st(ink, 0.8pt))
  pl(((800, 1010), (900, 1060)), stroke: st(ink, 0.8pt))

  // 低过热度 5/4 次方
  txt(370, 1290, [$q prop (T_w - T_"bulk")^(5 \/ 4)$], size: 8pt, anchor: "west")
  txt(430, 1400, [$= [$(T_w - T_"sat") + Delta T_"sub"$]^(5 \/ 4)$], size: 8pt, anchor: "west")
  pl(((150, 1180), (250, 1260), (360, 1290)), stroke: st(ink, 0.8pt))
})
