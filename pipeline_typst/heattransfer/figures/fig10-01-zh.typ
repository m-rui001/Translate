// =====================================================================
// 图 10.1 —— 两个表面之间的辐射换热（Q1→2 与 Q2→1）
// 原图：figures/fig10-01-zh.png（1221×1067）
// 说明：表面 1 温度 T1、表面 2 温度 T2，净热流 Q_net = Q1→2 − Q2→1。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1221
#let H = 1067
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上方表面 1（倾斜椭圆盘） =================
  let plate1 = ((620, 210), (700, 115), (800, 90), (930, 95), (1040, 150), (1120, 230),
    (1170, 320), (1160, 390), (1080, 420), (950, 390), (820, 330), (710, 270))
  pl(plate1, fill: white, stroke: st(ink, 1.4pt), close: true)
  // 内部阴影短线
  for i in range(0, 10) {
    pl(((760 + i * 14, 160 + i * 3), (840 + i * 16, 230 + i * 8)), stroke: st(ink, 0.6pt))
  }
  for i in range(0, 10) {
    pl(((900 + i * 15, 330 - i * 2), (980 + i * 16, 390 + i * 2)), stroke: st(ink, 0.6pt))
  }
  // 中心交叉标记与短竖线
  draw.line(P(760, 240), P(790, 285), stroke: st(ink, 0.8pt))
  draw.line(P(760, 285), P(790, 240), stroke: st(ink, 0.8pt))
  pl(((990, 300), (980, 350)), stroke: st(ink, 1.2pt))
  // T1 引线
  pl(((600, 75), (660, 85), (720, 105)), stroke: st(ink, 0.9pt))
  txt(580, 70, [$T_1$], size: 8pt)

  // ================= 下方表面 2（平行四边形平板） =================
  let plate2 = ((25, 795), (390, 795), (650, 990), (270, 985))
  pl(plate2, fill: white, stroke: st(ink, 1.4pt), close: true)
  // 平板厚度边
  pl(((25, 795), (270, 985), (270, 1000), (20, 810)), stroke: st(ink, 1.2pt))
  // 表面阴影短线
  for i in range(0, 8) {
    pl(((180 + i * 14, 800), (215 + i * 14, 815)), stroke: st(ink, 0.6pt))
  }
  for i in range(0, 10) {
    pl(((380 + i * 16, 920), (440 + i * 16, 955)), stroke: st(ink, 0.6pt))
  }
  // 大方块数字 2
  txt(360, 930, [2], size: 26pt, weight: "bold")
  // T2 引线
  pl(((270, 950), (200, 995), (170, 1000)), stroke: st(ink, 0.9pt))
  txt(150, 1015, [$T_2$], size: 8pt)

  // ================= 两表面间的辐射热流箭头 =================
  // Q1→2：粗实线箭头向下
  arr((790, 260), (400, 840), t: 2.2pt, scale: 0.9)
  txt(620, 480, [$Q_(1 -> 2)$], size: 9pt)
  // Q2→1：粗实线箭头向上
  arr((940, 350), (480, 900), t: 2.2pt, scale: 0.9)
  txt(790, 680, [$Q_(2 -> 1)$], size: 9pt)
  // 净热流公式
  txt(850, 800, [$Q_"net" = Q_(1 -> 2) - Q_(2 -> 1)$], size: 9pt)
})
