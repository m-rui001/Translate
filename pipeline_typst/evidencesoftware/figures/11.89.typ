// =====================================================================
// 图 11.89 —— 人工/Dynodroid 测试覆盖源码行的三元图
// 原图：figures/11.89.png（759×618）
// 三角顶点：上=人工与 Dynodroid，左下=Dynodroid，右下=人工；
// 蓝 + 为测量值；绿色/红色直线为不同总代码行数的回归与预测点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 759
#let H = 618
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, circle, txt, mark, bg, st) = (K.P, K.L, K.line, K.circle, K.txt, K.mark, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(34), lang: "zh", region: "cn")

#context canvas({
  bg()
  let blu = rgb("#1020f0")
  let grnc = rgb("#10e010")
  let redc = rgb("#f01818")
  let A = (388, 82)
  let B = (92, 520)
  let C = (650, 520)
  // 三角形边框
  line((A, B, C), close: true, c: ink, w: 3.8)
  // 顶点标签
  txt(378, 52, [人工与 Dynodroid], px: 38)
  txt(118, 572, [Dynodroid], px: 38)
  txt(640, 572, [人工], px: 38)

  // 沿右侧边（人工+Dynodroid 与 人工 的混合）分布的蓝 + 点
  let along = ((0.04, 0.02), (0.07, 0.02), (0.10, 0.03), (0.13, 0.03), (0.16, 0.03), (0.19, 0.04), (0.10, 0.10), (0.15, 0.05), (0.22, 0.04), (0.26, 0.05), (0.31, 0.06), (0.36, 0.07), (0.40, 0.07), (0.47, 0.08), (0.56, 0.10), (0.64, 0.12), (0.77, 0.13), (0.88, 0.13))
  // 沿顶点与右顶点之间的边上按比例取点：P = A*(1-t) + C*t
  for (t, off) in along {
    let px = A.at(0) * (1 - t) + C.at(0) * t - off * 90
    let py = A.at(1) * (1 - t) + C.at(1) * t + off * 20
    mark(px, py, kind: "plus", r: 10, c: blu, w: 3.2)
  }
  // 内部少量蓝 + 点（偏左上）
  let inner = ((0.16, 0.80), (0.12, 0.70), (0.28, 0.72), (0.34, 0.60), (0.22, 0.52), (0.42, 0.50), (0.30, 0.38))
  for (a, b) in inner {
    // 以 (A,B,C) 重心坐标线性组合
    let px = A.at(0) * a + B.at(0) * b + C.at(0) * (1 - a - b)
    let py = A.at(1) * a + B.at(1) * b + C.at(1) * (1 - a - b)
    mark(px, py, kind: "plus", r: 10, c: blu, w: 3.2)
  }
  // 绿色回归线：沿右边界从顶点附近到右下顶点
  line(((A.at(0) + 26, A.at(1) + 8), (C.at(0) - 4, C.at(1) + 2)), c: grnc, w: 5.0)
  // 红色短段：顶点附近与右下角附近
  line(((A.at(0) - 18, A.at(1) - 4), (A.at(0) + 12, A.at(1) + 12)), c: redc, w: 4.0)
  line(((430, 175), (460, 205)), c: redc, w: 4.0)
  line(((592, 512), (626, 512)), c: redc, w: 4.0)
  // 黑色数字标签（总源码行数）
  txt(330, 172, [1097], px: 29)
  txt(400, 212, [0110], px: 29)
  txt(410, 292, [5987], px: 29)
  txt(478, 382, [44241], px: 29)
  txt(520, 448, [326901], px: 29)
})
