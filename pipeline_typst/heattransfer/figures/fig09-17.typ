// =====================================================================
// 图 9.17 —— 平板上的流动沸腾（照片与 ln q − ln(T_w − T_sat) 曲线）
// 原图：figures/fig09-17.png（1423×1600）
// 说明：上半为饱和来流掠过加热平板时的沸腾照片（矢量灰阶示意近似），
//       下半为沸腾起始点 q_i、单相强制对流与池沸腾热流密度的对比曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1423
#let H = 1600
#let wcm = 11.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上半：沸腾照片（灰阶矢量示意） =================
  rect(170, 25, 1000, 580, fill: rgb("#101010"), stroke: st(ink, 1.0pt))
  // 白色汽羽/射流纹理（随机白线，示意湍流沸腾结构）
  let streaks = 90
  for i in range(0, streaks) {
    let xx = 190 + calc.rem(i * 137, 790)
    let yy = 90 + calc.rem(i * 53, 240)
    let ll = 40 + calc.rem(i * 29, 90)
    let hh = 6 + calc.rem(i * 7, 22)
    curve(((xx, yy), (xx + ll * 0.4, yy - hh), (xx + ll * 0.8, yy + hh * 0.4), (xx + ll, yy - 4)),
      stroke: st(rgb("#e8e8e8"), 0.7pt))
  }
  // 底部较亮的加热壁面
  pl(((180, 355), (980, 355)), stroke: st(rgb("#d0d0d0"), 1.2pt))
  for i in range(0, 30) {
    let xx = 200 + i * 26
    curve(((xx, 350), (xx + 8, 330 - calc.rem(i * 17, 25)), (xx + 20, 348)), stroke: st(rgb("#bbbbbb"), 0.6pt))
  }

  // 左侧尺寸 4.7 cm
  pl(((80, 80), (80, 360)), stroke: st(ink, 1.0pt))
  pl(((70, 80), (100, 80)), stroke: st(ink, 1.0pt))
  pl(((70, 360), (100, 360)), stroke: st(ink, 1.0pt))
  arr((80, 80), (80, 215), t: 0.9pt, scale: 0.45)
  arr((80, 360), (80, 225), t: 0.9pt, scale: 0.45)
  txt(35, 205, [4.7 cm], size: 7pt)
  txt(35, 245, [], size: 6pt)

  // 右侧饱和来流箭头
  for yy in (55, 100, 145, 190, 235, 280, 325) {
    arr((1140, yy), (1010, yy), t: 0.9pt, scale: 0.5)
  }
  txt(1155, 80, [饱和], size: 6.8pt, anchor: "west")
  txt(1155, 125, [流动], size: 6.8pt, anchor: "west")
  txt(1155, 185, [$u_infinity$], size: 7pt, anchor: "west")

  // 图注
  txt(590, 625, [平板上的流动沸腾], size: 7.2pt)
  txt(590, 675, [$q = 480,000 "W/m"^2, u_infinity = 0.52 "m/s"$], size: 7pt)
  // Leading edge 指示
  arr((1000, 700), (1000, 640), t: 1.0pt, scale: 0.55)
  txt(1000, 770, [前缘], size: 6.8pt)
  txt(1000, 805, [], size: 6.8pt)

  // ================= 下半：曲线图 =================
  arr((190, 1480), (190, 730), t: 1.1pt, scale: 0.6)
  arr((190, 1480), (1120, 1480), t: 1.1pt, scale: 0.6)
  txt(150, 760, [ln $q$], size: 7.2pt)
  txt(1060, 1545, [ln $(T_w - T_"sat")$], size: 7.2pt)

  // q 曲线（实线粗）
  curve(((250, 1165), (300, 1160), (330, 1140), (380, 1120), (430, 1105), (500, 1060),
    (570, 1000), (640, 940), (700, 880), (750, 830), (800, 780)), stroke: st(ink, 2.0pt))
  // 沸腾起始点
  draw.circle(P(330, 1140), radius: 5 * u, fill: ink, stroke: none)
  txt(390, 970, [沸腾], size: 7pt)
  txt(390, 1010, [起始], size: 7pt)
  pl(((390, 1030), (340, 1135)), stroke: st(ink, 0.9pt))

  // q_FC 单相强制对流（虚线）
  curve(((255, 1175), (330, 1150), (420, 1125), (520, 1090), (620, 1050), (700, 1015),
    (760, 985), (820, 960)), stroke: st(ink, 1.1pt, dash: (8pt, 5pt)))
  txt(830, 1055, [$q_"FC"$，单相], size: 7pt, anchor: "west")
  txt(830, 1095, [强迫对流], size: 7pt, anchor: "west")
  pl(((830, 1045), (760, 990)), stroke: st(ink, 0.8pt))

  // q_B 池沸腾热流（实线）
  curve(((430, 1370), (480, 1320), (560, 1260), (640, 1190), (720, 1090), (800, 960),
    (870, 840), (920, 790)), stroke: st(ink, 1.3pt))
  txt(580, 1310, [$q_"B"$，池沸腾热流密度], size: 7pt, anchor: "west")
  pl(((640, 1300), (600, 1270)), stroke: st(ink, 0.8pt))

  // q 标签与引线
  txt(640, 830, [$q$], size: 7.5pt)
  arr((650, 845), (760, 900), t: 0.9pt, scale: 0.5)

  // q_i 与虚线段
  draw.circle(P(430, 1410), radius: 5 * u, fill: ink, stroke: none)
  pl(((190, 1410), (600, 1410)), stroke: st(ink, 0.9pt, dash: (8pt, 5pt)))
  pl(((430, 1145), (430, 1410)), stroke: st(ink, 0.9pt, dash: (8pt, 5pt)))
  txt(470, 1415, [$q_i$], size: 7.2pt, anchor: "west")
})
