// =====================================================================
// 图 10.4 —— 漫辐射的立体角与投影面积
// 原图：figures/fig10-04-zh.png（1561×1358）
// 说明：(a) 单个面积元向所有方向以相同强度辐射，dAa 看到的投影面积为
//       dA cosθ；(b) 球坐标下微元 dAa 张开的立体角 dω = sinθ dθ dφ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1561
#let H = 1358
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：半球方向辐射 =================
  // 地面
  pl(((10, 300), (345, 300)), stroke: st(ink, 1.5pt))
  for x in range(12, 340, step: 12) {
    pl(((x, 300), (x - 8, 312)), stroke: st(ink, 0.7pt))
  }
  // 面积元 dA（粗黑条）
  pl(((105, 300), (155, 300)), stroke: st(ink, 5pt))
  pl(((130, 300), (130, 360), (190, 360)), stroke: st(ink, 0.9pt))
  txt(195, 365, [dA], size: 8pt)
  // 半球弧（虚线）
  let hemi = ()
  for i in range(0, 30) {
    let a = i * 6deg
    hemi.push((130 + 175 * calc.cos(a), 300 - 175 * calc.sin(a)))
  }
  pl(hemi, stroke: st(ink, 0.9pt, dash: (6pt, 4pt)))
  // 各方向等强度射线
  for a in (45deg, 70deg, 90deg, 120deg, 145deg) {
    arr((130, 300), (130 + 180 * calc.cos(a), 300 - 180 * calc.sin(a)), t: 1.2pt, scale: 0.5)
  }
  // dΩ 微元小段（弧上粗线）
  pl(((212, 145), (250, 130)), stroke: st(ink, 6pt))
  pl(((185, 115), (220, 55), (300, 40)), stroke: st(ink, 0.9pt))
  txt(255, 30, [d$omega$], size: 8pt)
  // 角度 i 标记
  txt(100, 130, [$i$], size: 8pt)
  txt(175, 130, [$i$], size: 8pt)
  txt(185, 190, [$i$], size: 8pt)
  pl(((160, 200), (230, 190)), stroke: st(ink, 0.7pt))
  pl(((160, 200), (230, 230)), stroke: st(ink, 0.7pt))
  txt(270, 230, [$i$], size: 8pt)
  // 说明
  txt(210, 485, [单个面积元向所有方向], size: 8pt)
  txt(210, 525, [以相同强度辐射], size: 8pt)

  // ================= 右上：投影面积 =================
  // 俯视图：圆
  draw.circle(P(710, 195), radius: 38 * u, fill: ink, stroke: none)
  txt(710, 290, [俯视图], size: 8pt)
  txt(710, 330, [面积 = dA], size: 8pt)
  // 从 20° 方向看：椭圆
  let ell = ()
  for i in range(0, 24) {
    let a = i * 15deg
    ell.push((1055 + 38 * calc.cos(a), 190 + 38 * 0.34 * calc.sin(a)))
  }
  pl(ell, fill: ink, stroke: none, close: true)
  txt(1055, 290, [从 20° 方向看], size: 8pt)
  txt(1055, 330, [面积 = dA cos20°], size: 8pt)
  // 水平方向看：细线
  pl(((1345, 190), (1410, 190)), stroke: st(ink, 4pt))
  txt(1395, 290, [水平方向看], size: 8pt)
  txt(1395, 330, [面积 = dA cos90°], size: 8pt)
  // 大括号（汇总三图）
  pl(((620, 480), (620, 500)), stroke: st(ink, 1.0pt))
  curve(((620, 500), (700, 515), (1000, 515), (1050, 495)), stroke: st(ink, 1.0pt))
  curve(((1050, 495), (1100, 515), (1400, 515), (1460, 500)), stroke: st(ink, 1.0pt))
  pl(((1460, 480), (1460, 500)), stroke: st(ink, 1.0pt))
  txt(1040, 560, [dAa 看到的面积 = dA cos$theta$], size: 8.6pt)

  // ================= 下半：球坐标与立体角 =================
  let cx = 970.0
  let cy = 1130.0
  let R = 285.0
  // 球轮廓（实线外圈 + 虚线赤道）
  draw.arc(P(cx, cy), start: 0deg, stop: 180deg, radius: R * u, stroke: st(ink, 1.3pt))
  let eq = ()
  for i in range(0, 40) {
    let a = i * 9deg
    eq.push((cx + R * calc.cos(a), cy + 45 * calc.sin(a)))
  }
  pl(eq, stroke: st(ink, 1.1pt, dash: (10pt, 5pt)), close: true)
  // 中心水平线与竖轴
  pl(((340, 1160), (1520, 1160)), stroke: st(ink, 1.0pt, dash: (12pt, 5pt)))
  pl(((970, 640), (970, 1510)), stroke: st(ink, 1.0pt, dash: (12pt, 5pt)))
  // 中心小椭圆（光源）
  pl(((920, 1130), (1020, 1130)), stroke: st(ink, 6pt))
  // 向上辐射的若干射线
  for a in (42deg, 62deg, 75deg, 100deg, 122deg, 140deg) {
    arr((cx, cy), (cx + R * 0.95 * calc.cos(a), cy - R * 0.95 * calc.sin(a)), t: 1.1pt, scale: 0.5)
  }
  // 微元面元（球面上阴影小块）
  let patch = ((710, 940), (760, 900), (835, 925), (820, 985), (755, 1005), (710, 975))
  pl(patch, fill: white, stroke: st(ink, 1.2pt), close: true)
  for i in range(0, 8) {
    pl(((720 + i * 12, 950 + i * 2), (750 + i * 10, 975 + i * 2)), stroke: st(ink, 0.7pt))
  }
  // 从中心到面元及边界的连线
  pl(((cx, cy), (720, 950)), stroke: st(ink, 1.0pt))
  pl(((cx, cy), (820, 980)), stroke: st(ink, 1.0pt))
  pl(((cx, cy), (830, 700)), stroke: st(ink, 1.0pt))
  pl(((cx, cy), (700, 1250)), stroke: st(ink, 1.0pt))
  // r = 1 标注
  txt(1450, 790, [$r = 1$], size: 8pt)
  arr((1430, 810), (1260, 955), t: 1.0pt, scale: 0.55)
  // θ、dθ
  txt(935, 880, [$theta$], size: 8pt)
  pl(((825, 1000), (850, 1040), (830, 1070)), stroke: st(ink, 0.8pt))
  txt(845, 1085, [d$theta$], size: 8pt)
  // 文字公式
  txt(500, 830, [微元 dAa 张立体角], size: 8.6pt)
  txt(470, 890, [$d omega = sin theta d theta d phi$], size: 9pt)
  txt(420, 935, [其面积 = $r^2$ sin$theta$ d$theta$ d$phi$], size: 7.6pt)
  pl(((570, 820), (640, 820), (705, 930)), stroke: st(ink, 0.9pt))
  // φ、dφ
  txt(520, 1180, [$phi$], size: 8pt)
  arr((510, 1250), (600, 1270), t: 1.0pt, scale: 0.5)
  txt(610, 1340, [d$phi$], size: 8pt)
  pl(((395, 1230), (430, 1260), (510, 1310)), stroke: st(ink, 0.8pt))
  pl(((610, 1310), (640, 1300), (600, 1270)), stroke: st(ink, 0.8pt))
})
