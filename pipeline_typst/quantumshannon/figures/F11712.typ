// F11712：多副本压缩/传输线路：7 路 |φ⟩ 输入 → U_{l_i} → 交叉排列 → 信道 N → 测量 → 交换 → 分组测量
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 12cm * 1224 / 2108, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 2108
#let H = 1224
#let u = 12 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#9a9a9a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 28, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 8, y0 + 8), P(x1 + 8, y1 + 8), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5.5)))
}
// 测量表盘（半圆弧 + 指针）
#let Gauge(cx, cy, r, tipx, tipy) = {
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + r * calc.cos(ang), cy - r * 0.92 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(5)))
  draw.line(P(cx - r * 0.1, cy - r * 0.12), P(tipx, tipy), P(tipx + 8, tipy + 6), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 7 条数据行的高度，及每行上方 105 的辅助蓝线
  let R = (197, 355, 512, 670, 827, 985, 1142)

  // ===== 左侧 7 个 ket 与输入 stub =====
  let kets = ([$|phi_1 angle$], [$|phi_1 angle$], [$|phi_1 angle$], [$|phi_2 angle$], [$|phi_2 angle$], [$|phi_3 angle$], [$|phi_3 angle$])
  for (i, y) in R.enumerate() {
    T(52, y - 122, kets.at(i), sz: 28)
    // 蓝色辅助 stub（斜上后水平）
    draw.line(P(103, y - 58), P(150, y - 105), P(230, y - 105), stroke: (paint: blue, thickness: L(6)), join: "round")
    // 红色输入线（斜下后水平进入 U 箱）
    draw.line(P(103, y - 50), P(215, y), P(292, y), stroke: (paint: red, thickness: L(6.5)), join: "round")
  }

  // ===== 三个 U_{l_i} 编码箱 =====
  Box(292, 180, 439, 527)
  T(366, 353, [$U_(l_1)$], sz: 48)
  Box(292, 652, 439, 845)
  T(366, 748, [$U_(l_2)$], sz: 48)
  Box(292, 967, 439, 1162)
  T(366, 1064, [$U_(l_3)$], sz: 48)
  // 顶部 l_i 标签与短竖刻度
  T(365, 148, [$l_1$], sz: 28)
  draw.line(P(365, 162), P(365, 180), stroke: (paint: bar, thickness: L(8)))
  T(365, 620, [$l_2$], sz: 28)
  draw.line(P(365, 634), P(365, 652), stroke: (paint: bar, thickness: L(8)))
  T(365, 936, [$l_3$], sz: 28)
  draw.line(P(365, 950), P(365, 967), stroke: (paint: bar, thickness: L(8)))

  // ===== 左侧红线与交叉网络（列 2↔4、3↔6 交换）=====
  for y in R {
    draw.line(P(439, y), P(513, y), stroke: (paint: red, thickness: L(6)))
  }
  // 交叉区（x=513..778）
  draw.line(P(513, 355), P(778, 670), stroke: (paint: red, thickness: L(6)))
  draw.line(P(513, 670), P(778, 355), stroke: (paint: red, thickness: L(6)))
  draw.line(P(513, 512), P(778, 985), stroke: (paint: red, thickness: L(6)))
  draw.line(P(513, 985), P(778, 512), stroke: (paint: red, thickness: L(6)))
  // 交叉后各行到达 N 箱前
  for y in (197, 355, 512, 670, 827, 985, 1142) {
    draw.line(P(778, y), P(842, y), stroke: (paint: red, thickness: L(6)))
  }

  // 左虚线框
  draw.rect(P(513, 129), P(780, 1209), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // ===== 7 个信道 N 箱 =====
  let centers = (199, 355, 508, 667, 826, 986, 1143)
  for c in centers {
    Box(842, c - 64, 979, c + 64)
    T(910, c, [$cal(N)$], sz: 50)
  }

  // 顶部 m 控制条（左）
  draw.line(P(646, 38), P(646, 64), stroke: (paint: bar, thickness: L(12)))
  T(678, 24, [$m$], sz: 30)

  // N 箱 → 中央大箱的蓝线
  for y in R {
    draw.line(P(979, y), P(1062, y), stroke: (paint: blue, thickness: L(6)))
  }

  // ===== 中央大箱与表盘 =====
  Box(1062, 142, 1311, 1200)
  Gauge(1186, 720, 58, 1224, 630)

  // 顶部 m 粗线：从大箱顶部折向右上并下行到右虚线框
  draw.line(P(1180, 142), P(1180, 64), P(1515, 64), P(1515, 129), stroke: (paint: bar, thickness: L(14)), join: "round")
  T(1210, 26, [$m$], sz: 30)

  // 大箱 → 交叉区蓝线
  for y in R {
    draw.line(P(1311, y), P(1412, y), stroke: (paint: blue, thickness: L(6)))
  }
  // 右侧交叉网络（x=1412..1610，同样 2↔4、3↔6）
  draw.line(P(1412, 355), P(1610, 670), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(1412, 670), P(1610, 355), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(1412, 512), P(1610, 985), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(1412, 985), P(1610, 512), stroke: (paint: blue, thickness: L(6)))
  // 交叉后到右侧测量箱（各行最终位置）
  let ends = (197, 354, 509, 669, 827, 985, 1142)
  for y in ends {
    draw.line(P(1610, y), P(1849, y), stroke: (paint: blue, thickness: L(6)))
  }
  // 右虚线框
  draw.rect(P(1379, 129), P(1648, 1209), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // 各行上方 105 的辅助蓝 stub（进入右测量箱）
  for y in R {
    draw.line(P(1770, y - 105), P(1849, y - 105), stroke: (paint: blue, thickness: L(6)))
  }
  // 右测量箱之间的辅助 stub 短段（war 到 box2/3 属同一批 stub，已在上方逐行绘制）

  // ===== 右侧三个测量箱 =====
  Box(1849, 76, 1998, 528)
  Gauge(1924, 340, 44, 1958, 268)
  Box(1849, 549, 1998, 845)
  Gauge(1924, 710, 42, 1958, 642)
  Box(1849, 863, 1998, 1159)
  Gauge(1924, 1028, 42, 1958, 960)

  // 输出 l1、l2、l3 粗线
  draw.line(P(1998, 302), P(2086, 302), stroke: (paint: bar, thickness: L(12)))
  T(2040, 266, [$l_1$], sz: 30)
  draw.line(P(1998, 695), P(2086, 695), stroke: (paint: bar, thickness: L(12)))
  T(2040, 658, [$l_2$], sz: 30)
  draw.line(P(1998, 1014), P(2086, 1014), stroke: (paint: bar, thickness: L(12)))
  T(2040, 978, [$l_3$], sz: 30)
})
