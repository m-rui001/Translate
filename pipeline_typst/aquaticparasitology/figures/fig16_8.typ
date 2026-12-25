// =====================================================================
// 图 16.8 —— 高/低感染强度下宿主（或寄生虫）对三类饵料来源的
//            食性贡献（Dietary contribution %）分层分位数图
// 原图：figures/fig16_8.png（1670 × 1019 px），由中间竖线分成左右两幅：
//   左：High infection intensity（高感染强度）；
//   右：Low infection intensity（低感染强度）。
// 每幅含 3 个来源：Corophium curvispinum、zooplankton、Dikerogammarus villosus；
// 每个来源用三层嵌套矩形表示分位数范围：
//   深蓝宽矩形 = 核心四分位区间（50% 区间），
//   青绿中矩形 = 上/下扩展区间，浅青窄矩形 = 极端范围（须段）。
// 纵轴：Dietary contribution (%)，刻度 0–100，每 20 一标。
// 所有矩形边界按原图逐块量取（像素坐标）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1019
#let u = 13.5 / W
#let S(x) = x * u * 1cm
#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(28), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(28), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

#let pale = rgb("#cfe8e8")
#let teal = rgb("#50c3b9")
#let dark = rgb("#465f96")
#let ol = (paint: black, thickness: S(3))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 数据块（直接以色块 + 黑边逐段绘制） =====================
  // 每段：(x0, x1, y0, y1, 颜色)
  let segs = (
    // ---- 左：High infection intensity ----
    // Corophium curvispinum
    (277, 348, 567, 631, pale), (261, 365, 636, 664, teal), (240, 385, 668, 873, dark),
    (261, 365, 877, 885, teal), (277, 348, 891, 907, pale),
    // zooplankton
    (479, 550, 705, 749, pale), (463, 567, 754, 796, teal), (442, 587, 800, 892, dark),
    (463, 567, 897, 899, teal), (479, 550, 904, 907, pale),
    // Dikerogammarus villosus
    (679, 749, 218, 249, pale), (662, 767, 253, 269, teal), (642, 786, 273, 350, dark),
    (662, 767, 354, 388, teal), (680, 748, 393, 454, pale),
    // ---- 右：Low infection intensity ----
    // Corophium curvispinum
    (1051, 1119, 243, 364, pale), (1032, 1138, 368, 458, teal), (1013, 1157, 462, 665, dark),
    (1032, 1138, 670, 728, teal), (1051, 1119, 734, 849, pale),
    // zooplankton
    (1251, 1322, 450, 526, pale), (1234, 1339, 531, 563, teal), (1214, 1359, 567, 707, dark),
    (1234, 1339, 711, 777, teal), (1251, 1322, 782, 852, pale),
    // Dikerogammarus villosus
    (1452, 1522, 567, 604, pale), (1434, 1539, 608, 632, teal), (1415, 1559, 636, 709, dark),
    (1434, 1539, 714, 741, teal), (1453, 1521, 747, 792, pale),
  )
  for s in segs {
    draw.rect(P(s.at(0), s.at(2)), P(s.at(1), s.at(3)), fill: s.at(4), stroke: (paint: black, thickness: S(3.2)))
  }

  // ===================== 坐标框、分隔线、刻度 =====================
  draw.rect(P(105, 4), P(1665, 951), fill: none, stroke: (paint: black, thickness: S(5)))
  draw.line(P(885, 4), P(885, 951), stroke: (paint: black, thickness: S(6)))
  // 纵轴刻度（y：100→41，80→215，60→390，40→564，20→738，0→907）
  for (y, lab) in ((41, "100"), (215, "80"), (390, "60"), (564, "40"), (738, "20"), (907, "0")) {
    draw.line(P(105, y), P(88, y), stroke: (paint: black, thickness: S(4)))
    T(80, y, lab, size: S(28), anchor: "east", weight: "bold")
  }
  T(24, 470, [食物贡献率 (%)], size: S(36), ang: -90deg, weight: "bold")
  // 横轴刻度与组标签
  for (x, lab) in ((514, "高感染强度"), (1289, "低感染强度")) {
    draw.line(P(x, 951), P(x, 968), stroke: (paint: black, thickness: S(4)))
    T(x, 992, lab, size: S(34), weight: "bold")
  }

  // ===================== 竖排来源名称 =====================
  // 名称位于各堆叠块左侧，旋转 −90°（自下而上阅读）
  let names = (
    (180, 737, "Corophium curvispinum"), (415, 806, "浮游动物"), (612, 336, "Dikerogammarus villosus"),
    (953, 546, "Corophium curvispinum"), (1188, 642, "浮游动物"), (1388, 670, "Dikerogammarus villosus"),
  )
  for n in names {
    T(n.at(0), n.at(1), n.at(2), size: S(28), ang: -90deg, weight: "bold")
  }
})
