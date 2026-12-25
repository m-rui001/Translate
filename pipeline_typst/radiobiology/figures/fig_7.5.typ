// =====================================================================
// 图 7.5 —— 患者来源模型（PDX/PDO）与免疫组化（IHC）指导的放疗预测流程
// 原图：fig_7.5.png（1248×1395 px）
// 纯 CeTZ 手绘：顶部肿瘤取材；左/中/右三列 PDXs、PDOs、IHC 步骤；
// 下部流式、基因组热图、成像、放射生物学检测四联；底部预测标志物
// 与疗效分支。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 1395
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let purple = rgb("#7a3a7a")
#let lp = rgb("#c9a0c9")
#let lpp = rgb("#e6d2e6")
#let bluep = rgb("#cfe4f2")

// 编号圆
#let num(cx, cy, n) = {
  draw.circle(P(cx, cy), radius: 18 * u, fill: white, stroke: (paint: black, thickness: 1.8pt))
  T(cx, cy, str(n), size: 7.54pt)
}

// 向下小箭头
#let darr(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: (paint: black, thickness: 2pt))
  draw.line(P(x, y2), P(x - 8, y2 - 14), stroke: 2pt)
  draw.line(P(x, y2), P(x + 8, y2 - 14), stroke: 2pt)
}

// 紫色肿瘤团块
#let blob(cx, cy, r, col: purple) = {
  let pts = ()
  for i in range(28) {
    let a = i / 28 * 360deg
    let rr = r * (1 + 0.15 * calc.sin(5 * a + 10deg) + 0.08 * calc.cos(8 * a))
    pts.push(P(cx + rr * calc.cos(a), cy + rr * 0.92 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: col, stroke: col.darken(20%))
}

// 培养皿（椭圆 + 液面）
#let dish(cx, cy, rx, ry) = {
  let p1 = ()
  let p2 = ()
  for i in range(40) {
    let a = i / 40 * 360deg
    p1.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    p2.push(P(cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  draw.line(..p1, close: true, fill: bluep.transparentize(40%), stroke: (paint: rgb("#5a9ac0"), thickness: 1.6pt))
  draw.line(..p2, stroke: (paint: rgb("#5a9ac0"), thickness: 1.6pt))
  draw.line(P(cx - rx, cy), P(cx - rx, cy - 34), stroke: (paint: rgb("#5a9ac0"), thickness: 1.6pt))
  draw.line(P(cx + rx, cy), P(cx + rx, cy - 34), stroke: (paint: rgb("#5a9ac0"), thickness: 1.6pt))
}

// 小鼠
#let mouse(cx, cy, s: 1) = {
  let body = (P(cx - 70 * s, cy), P(cx - 40 * s, cy - 32 * s), P(cx + 24 * s, cy - 36 * s), P(cx + 66 * s, cy - 18 * s), P(cx + 74 * s, cy + 8 * s), P(cx + 30 * s, cy + 25 * s), P(cx - 40 * s, cy + 22 * s))
  draw.line(..body, close: true, fill: rgb("#b8a8c8"), stroke: rgb("#7a6a98"))
  draw.circle(P(cx + 66 * s, cy - 14 * s), radius: 16 * s * u, fill: rgb("#b8a8c8"), stroke: rgb("#7a6a98"))
  draw.circle(P(cx + 56 * s, cy - 30 * s), radius: 10 * s * u, fill: rgb("#b8a8c8"), stroke: rgb("#7a6a98"))
  draw.circle(P(cx + 74 * s, cy - 16 * s), radius: 3 * s * u, fill: rgb("#3a2a5a"), stroke: none)
  draw.line(P(cx - 64 * s, cy + 2 * s), P(cx - 112 * s, cy + 20 * s), P(cx - 136 * s, cy + 4 * s), stroke: (paint: rgb("#b8a8c8"), thickness: 12pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：取材 =================
  T(400, 118, [患者来源 3D 模型], size: 7.54pt)
  // 括号
  draw.line(P(146, 146), P(146, 176), P(540, 176), P(540, 146), stroke: (paint: rgb("#4a4a8a"), thickness: 2pt))
  T(168, 204, [PDXs], size: 7.54pt)
  T(532, 204, [PDOs], size: 7.54pt)
  // 取样肿瘤 + 注射器
  blob(832, 122, 66)
  draw.line(P(736, 8), P(792, 70), stroke: (paint: rgb("#3a5a9a"), thickness: 12pt))
  draw.line(P(716, 2), P(740, 14), stroke: (paint: rgb("#8aa8d0"), thickness: 8pt))
  draw.line(P(792, 70), P(808, 84), stroke: (paint: rgb("#3a5a9a"), thickness: 6pt))
  T(940, 132, [采集患者], size: 7.54pt)
  T(940, 158, [肿瘤样本], size: 7.54pt)
  darr(832, 202, 254)

  // 水平蓝线
  draw.line(P(10, 236), P(1236, 236), stroke: (paint: rgb("#2a4a8a"), thickness: 3pt))
  T(1030, 204, [IHC], size: 7.54pt)

  // ================= 左列：PDXs =================
  num(94, 284, 1)
  T(184, 284, [肿瘤剪碎], size: 6.96pt)
  dish(170, 356, 108, 44)
  // 培养皿内肿瘤块与剪刀
  for (dx, dy, r) in ((-46, -8, 12), (-18, 6, 10), (10, -6, 13), (38, 10, 11), (-30, 24, 8), (22, 26, 9), (52, -16, 10), (-4, -20, 8)) {
    blob(170 + dx, 350 + dy, r)
  }
  blob(226, 346, 28)
  draw.line(P(182, 300), P(248, 336), stroke: (paint: rgb("#3a4a8a"), thickness: 4pt))
  draw.line(P(248, 336), P(232, 326), stroke: 4pt)
  draw.line(P(248, 336), P(230, 346), stroke: 4pt)
  draw.circle(P(262, 328), radius: 12 * u, fill: none, stroke: (paint: rgb("#3a4a8a"), thickness: 4pt))
  draw.circle(P(268, 346), radius: 12 * u, fill: none, stroke: (paint: rgb("#3a4a8a"), thickness: 4pt))
  darr(170, 412, 470)
  num(94, 488, 2)
  T(176, 488, [肿瘤移植], size: 6.96pt)
  mouse(160, 570, s: 1.0)
  // 注射器
  draw.line(P(232, 500), P(290, 532), stroke: (paint: rgb("#3a5a9a"), thickness: 8pt))
  draw.line(P(290, 532), P(318, 548), stroke: (paint: rgb("#8aa8d0"), thickness: 3pt))
  darr(170, 610, 660)
  num(94, 678, 3)
  T(170, 678, [PDX 模型], size: 6.96pt)
  mouse(160, 768, s: 1.0)
  // 肿瘤移植部位（蓝色）
  draw.circle(P(258, 736), radius: 26 * u, fill: rgb("#5a9ac8"), stroke: rgb("#2a6a98"))

  // ================= 中列：PDOs =================
  num(424, 284, 1)
  T(516, 284, [解离细胞], size: 6.96pt)
  dish(480, 356, 108, 44)
  for (dx, dy, r) in ((-50, -10, 8), (-22, 8, 7), (8, -12, 8), (36, 8, 7), (56, -12, 6), (-38, 18, 6), (-4, 16, 7), (26, 22, 6)) {
    draw.circle(P(480 + dx, 350 + dy), radius: r * u, fill: rgb("#a85aa8"), stroke: rgb("#7a3a7a"))
  }
  darr(480, 412, 470)
  num(430, 488, 2)
  T(516, 488, [3D 培养], size: 6.96pt)
  dish(500, 574, 108, 44)
  // 球状体（环状细胞团）
  for (dx, dy) in ((-38, -12), (0, -18), (36, -10), (-22, 14), (22, 16)) {
    let pts = ()
    for i in range(12) {
      let a = i / 12 * 360deg
      pts.push(P(500 + dx + 17 * calc.cos(a), 566 + dy + 15 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: lpp, stroke: rgb("#8a4a8a"))
  }
  darr(480, 610, 660)
  num(424, 678, 3)
  T(500, 678, [PDOs], size: 6.96pt)
  blob(500, 760, 64, col: rgb("#d8b4d8"))

  // ================= 右列：IHC =================
  num(916, 284, 1)
  T(1032, 284, [组织切片置于载玻片], size: 6.96pt)
  // 载玻片
  draw.line(P(950, 350), P(1100, 344), P(1100, 372), P(950, 378), close: true, fill: bluep, stroke: rgb("#5a9ac0"))
  draw.circle(P(1034, 354), radius: 22 * u, fill: rgb("#cfe0f0"), stroke: rgb("#7aa8c8"))
  darr(1034, 400, 450)
  num(916, 470, 2)
  T(1010, 470, [IHC 检测], size: 6.96pt)
  // 组织层（粉紫）
  draw.rect(P(916, 544), P(1132, 566), fill: rgb("#a85aa8"), stroke: rgb("#6a2a6a"))
  T(1150, 542, [组织层], size: 5.22pt, anchor: "west")
  // 抗原 + 一抗/二抗/酶/底物/信号
  draw.line(P(980, 544), P(980, 520), stroke: (paint: rgb("#5a2a8a"), thickness: 8pt))
  draw.line(P(980, 520), P(980, 490), stroke: (paint: rgb("#c08a2a"), thickness: 6pt))
  draw.line(P(980, 490), P(980, 462), stroke: (paint: rgb("#3a8a3a"), thickness: 6pt))
  draw.circle(P(980, 452), radius: 9 * u, fill: rgb("#3a8a8a"), stroke: none)
  T(934, 512, [抗原], size: 4.93pt)
  T(940, 448, [一抗], size: 4.64pt)
  T(1040, 470, [二抗], size: 4.64pt)
  T(1040, 440, [酶], size: 4.93pt)
  draw.line(P(984, 452), P(1000, 444), stroke: 1pt)
  for (dx, dy) in ((20, -16), (30, -8), (26, -24)) {
    draw.circle(P(1060 + dx, 430 + dy), radius: 4 * u, fill: rgb("#8ab0d8"), stroke: none)
  }
  T(1110, 414, [底物], size: 4.93pt)
  for (dx, dy) in ((4, 0), (14, 6), (24, 0)) {
    draw.circle(P(1096 + dx, 456 + dy), radius: 4 * u, fill: rgb("#4a4a8a"), stroke: none)
  }
  T(1120, 456, [信号], size: 4.93pt)
  darr(1034, 576, 626)
  num(916, 648, 3)
  T(1036, 648, [镜检与数据分析], size: 6.96pt)
  // 显微镜简化
  draw.rect(P(940, 700), P(1004, 760), fill: rgb("#c9a0c9"), stroke: rgb("#7a3a7a"), radius: 4pt)
  draw.line(P(972, 700), P(972, 664), stroke: (paint: rgb("#8a4a8a"), thickness: 12pt))
  draw.line(P(972, 700), P(972, 760), stroke: (paint: rgb("#7a3a7a"), thickness: 20pt))
  draw.rect(P(930, 760), P(1020, 782), fill: rgb("#b48ab4"), stroke: rgb("#7a3a7a"))
  // 圆形细胞视野
  draw.circle(P(1088, 706), radius: 54 * u, fill: rgb("#e8d8ec"), stroke: (paint: rgb("#4a2a6a"), thickness: 2.4pt))
  for k in range(14) {
    let a = k * 26deg
    let rr = 14 + calc.rem(k * 13, 34)
    draw.circle(P(1088 + rr * calc.cos(a), 706 + rr * calc.sin(a)), radius: 9 * u, fill: rgb("#b48ab4"), stroke: rgb("#7a4a8a"))
    draw.circle(P(1088 + rr * calc.cos(a), 706 + rr * calc.sin(a)), radius: 4 * u, fill: rgb("#8a4a8a"), stroke: none)
  }
  T(1088, 786, [细胞染色], size: 6.38pt)

  // 左右两列底部承接括号
  draw.line(P(34, 824), P(34, 862), P(792, 862), P(792, 824), stroke: (paint: rgb("#2a4a8a"), thickness: 3pt))

  // ================= 下部：四种检测 =================
  // 1 Flow cytometry 流式散点图
  let fx0 = 40
  let fy0 = 914
  let fx1 = 236
  let fy1 = 1084
  draw.line(P(fx0, fy1), P(fx0, fy0), stroke: (paint: black, thickness: 2pt))
  draw.line(P(fx0, fy1), P(fx1, fy1), stroke: (paint: black, thickness: 2pt))
  for (lab, yy) in (("0", 1084), ("200", 1034), ("400", 988), ("600", 950), ("800", 924), ("1000", 910)) {
    T(fx0 - 8, yy, lab, size: 5.95pt, anchor: "east")
  }
  for (lab, xx) in (("0", 40), ("200", 88), ("400", 136), ("600", 184), ("800", 228)) {
    T(xx, fy1 + 14, lab, size: 5.95pt)
  }
  // 三团散点
  for k in range(80) {
    let a = k * 137deg
    let r1 = 10 + calc.rem(k * 7, 30)
    draw.circle(P(120 + r1 * 0.7 * calc.cos(a), 1010 - r1 * 0.8 * calc.sin(a)), radius: 2 * u, fill: rgb("#4a2a6a"), stroke: none)
    draw.circle(P(178 + r1 * 0.45 * calc.cos(a + 30deg), 984 - r1 * 0.6 * calc.sin(a + 30deg)), radius: 2 * u, fill: rgb("#8a4a9a"), stroke: none)
    draw.circle(P(200 + r1 * 0.35 * calc.cos(a + 80deg), 1052 - r1 * 0.4 * calc.sin(a + 80deg)), radius: 2 * u, fill: rgb("#5a9ac8"), stroke: none)
  }
  draw.content(P(8, 990), text(size: 4.93pt, rotate(-90deg, reflow: true)[侧向散射光（SSC）]), anchor: "center")
  T(136, 1132, [前向散射光], size: 4.93pt)
  T(136, 1150, [（FSC）], size: 4.93pt)
  T(136, 1184, [流式细胞术], size: 6.38pt)

  // 2 Genomic analysis 热图
  T(350, 902, [样本], size: 5.22pt)
  draw.content(P(276, 990), text(size: 5.22pt, rotate(-90deg, reflow: true)[基因]), anchor: "center")
  let hcols = 8
  let hrows = 12
  let hx = 296
  let hy = 916
  let cw = 15
  let ch = 13
  let palette = (rgb("#1a3a7a"), rgb("#3a6ab5"), rgb("#8ab0d8"), rgb("#cfe0f0"), rgb("#e8e0f0"), rgb("#c08ab8"), rgb("#8a3a8a"))
  for r in range(hrows) {
    for c in range(hcols) {
      let v = calc.rem(r * 5 + c * 3 + r * c, 7)
      draw.rect(P(hx + c * cw, hy + r * ch), P(hx + (c + 1) * cw, hy + (r + 1) * ch), fill: palette.at(v), stroke: none)
    }
  }
  T(356, 1184, [基因组分析], size: 6.38pt)

  // 3 Imaging techniques：显微镜 + 屏幕 + 细胞
  draw.rect(P(508, 900), P(628, 944), fill: rgb("#2a3a6a"), stroke: none, radius: 4pt)
  for k in range(12) {
    draw.circle(P(524 + calc.rem(k, 4) * 28, 912 + calc.quo(k, 4) * 12), radius: 4 * u, fill: rgb("#5a9ad8"), stroke: none)
  }
  draw.rect(P(508, 958), P(560, 1000), fill: rgb("#d8d8e2"), stroke: rgb("#555555"))
  T(534, 976, [0.3 μm], size: 5.1pt)
  // 显微镜
  draw.rect(P(446, 952), P(494, 1000), fill: rgb("#c9a0c9"), stroke: rgb("#7a3a7a"))
  draw.line(P(470, 952), P(470, 918), stroke: (paint: rgb("#8a4a8a"), thickness: 10pt))
  draw.line(P(470, 952), P(470, 1000), stroke: (paint: rgb("#7a3a7a"), thickness: 16pt))
  draw.rect(P(442, 1000), P(500, 1012), fill: rgb("#b48ab4"), stroke: rgb("#7a3a7a"))
  // 小细胞视野
  draw.circle(P(560, 1076), radius: 50 * u, fill: rgb("#e8d8ec"), stroke: (paint: rgb("#4a2a6a"), thickness: 2pt))
  for k in range(16) {
    let a = k * 22.5deg
    let rr = 8 + calc.rem(k * 9, 30)
    draw.circle(P(560 + rr * calc.cos(a), 1076 + rr * calc.sin(a)), radius: 8 * u, fill: rgb("#b48ab4"), stroke: rgb("#7a4a8a"))
  }
  T(590, 1184, [成像技术], size: 6.38pt)

  // 4 Radiobiology assays：存活曲线
  let rx0 = 680
  let ry0 = 1084
  let rx1 = 900
  let ry1 = 914
  draw.line(P(rx0, ry0), P(rx0, ry1), stroke: (paint: black, thickness: 2pt))
  draw.line(P(rx0, ry0), P(rx1, ry0), stroke: (paint: black, thickness: 2pt))
  for (lab, yy) in (("0", 1084), ("5", 1048), ("10", 1008), ("15", 968), ("20", 928), ("25", 900)) {
    T(rx0 - 8, yy, lab, size: 5.95pt, anchor: "east")
  }
  for (lab, xx) in (("0", 680), ("0.1", 726), ("0.2", 780), ("0.3", 832), ("0.4", 886)) {
    T(xx, ry0 + 14, lab, size: 5.95pt)
  }
  draw.content(P(652, 1004), text(size: 4.93pt, rotate(-90deg, reflow: true)[存活率（%）]), anchor: "center")
  T(790, 1132, [辐射剂量], size: 4.93pt)
  draw.line(P(686, 1068), P(730, 1028), P(780, 1014), P(840, 978), P(886, 934), stroke: (paint: rgb("#8a3a8a"), thickness: 2pt))
  draw.line(P(686, 1082), P(730, 1070), P(780, 1066), P(840, 1054), P(886, 1046), stroke: (paint: rgb("#3a5a9a"), thickness: 2pt))
  for (x, y) in ((686, 1068), (730, 1028), (780, 1014), (840, 978), (886, 934), (686, 1082), (730, 1070), (780, 1066), (840, 1054), (886, 1046)) {
    draw.circle(P(x, y), radius: 3.4 * u, fill: rgb("#333333"), stroke: none)
  }
  T(790, 1184, [放射生物学检测], size: 6.38pt)

  // 底部长括号与结局
  draw.line(P(44, 1214), P(44, 1244), P(1208, 1244), P(1208, 1214), stroke: (paint: rgb("#2a4a8a"), thickness: 3pt))
  // 预测标志物
  draw.circle(P(640, 1292), radius: 26 * u, fill: rgb("#8a6a9a"), stroke: rgb("#5a3a6a"))
  for k in range(3) {
    let a = (-90 + k * 120) * 1deg
    draw.rect(P(640 + 12 * calc.cos(a) - 5, 1292 + 12 * calc.sin(a) - 5), P(640 + 12 * calc.cos(a) + 5, 1292 + 12 * calc.sin(a) + 5), fill: rgb("#4a2a5a"), stroke: none)
  }
  T(676, 1294, [预测性生物标志物], size: 6.96pt, anchor: "west")
  darr(640, 1324, 1362)
  // 两组人形（蓝：响应；紫：不良反应）
  for (x, col) in ((560, rgb("#5a9ac8")), (800, rgb("#7a3a7a"))) {
    for k in range(3) {
      let xx = x + k * 46
      draw.circle(P(xx, 1374), radius: 12 * u, fill: col, stroke: none)
      draw.circle(P(xx, 1384), radius: 16 * u, fill: col, stroke: none)
    }
  }
  T(466, 1356, [治疗反应], size: 6.38pt, anchor: "west")
  T(466, 1380, [改善], size: 6.38pt, anchor: "west")
  T(466, 1404, [], size: 6.38pt, anchor: "west")
  T(980, 1356, [不良反应或], size: 6.38pt, anchor: "west")
  T(980, 1380, [治疗无效], size: 6.38pt, anchor: "west")
  T(980, 1404, [], size: 6.38pt, anchor: "west")
})
