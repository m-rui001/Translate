// =====================================================================
// 图 11.42 —— 刻铭骨/角棒（残断为两段）的铭文摹本
// 原图：figures/fig_11.42.jpg（1039×106）
// 说明：长条形器物轮廓，中央有断裂缺口，表面刻有若干线性符号与圆圈；
//       符号以简化楔形/短线组合示意（与原图符号排列位置对应）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1039
#let H = 106
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")

// 折线
#let pl(pts, th: 0.5pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(..arr, stroke: (paint: ink, thickness: th))
}
// 闭合轮廓
#let out(pts, th: 0.7pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(..arr, close: true, fill: white, stroke: (paint: ink, thickness: th))
}
// 小楔
#let wg(x, y, dx: 6, dy: 3) = {
  draw.line(P(x - dx, y - dy), P(x + dx, y), P(x - dx, y + dy), close: true, fill: ink, stroke: none)
}
// 符号：竖线 + 楔 + 分枝
#let sg(x, y, kind) = {
  if kind == 0 {
    // Y 形（双楔上指）
    wg(x - 4, y - 4, dx: 4, dy: 2.5)
    wg(x + 4, y - 4, dx: 4, dy: 2.5)
    pl(((x, y + 2), (x, y + 10)), th: 0.55pt)
  } else if kind == 1 {
    // 竖线 + 两横楔
    pl(((x, y - 9), (x, y + 9)), th: 0.55pt)
    wg(x - 2, y - 3, dx: 5, dy: 2.5)
    wg(x - 2, y + 4, dx: 5, dy: 2.5)
  } else if kind == 2 {
    // 横线 + 下垂枝
    pl(((x - 9, y - 5), (x + 9, y - 5)), th: 0.55pt)
    pl(((x - 3, y - 5), (x - 5, y + 5)), th: 0.5pt)
    pl(((x + 4, y - 5), (x + 5, y + 7)), th: 0.5pt)
  } else if kind == 3 {
    // 角形
    pl(((x - 7, y + 6), (x - 7, y - 6), (x + 6, y - 6)), th: 0.55pt)
    wg(x + 2, y + 2, dx: 4, dy: 2.5)
  } else if kind == 4 {
    // 短横 + 小楔
    pl(((x - 6, y), (x + 6, y)), th: 0.5pt)
    wg(x - 2, y - 5, dx: 4, dy: 2.5)
    pl(((x + 2, y), (x + 2, y + 8)), th: 0.5pt)
  } else {
    // 点状小楔
    wg(x - 3, y, dx: 4, dy: 2.5)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 器物轮廓（两段，中央断口） ----------------
  // 左段
  out(((10, 40), (30, 30), (180, 26), (360, 28), (410, 32), (425, 38), (428, 42),
       (428, 78), (420, 86), (400, 82), (360, 82), (300, 84), (260, 82), (230, 84),
       (190, 78), (160, 82), (150, 90), (140, 84), (60, 88), (20, 82), (10, 68)))
  // 右段
  out(((432, 38), (442, 32), (600, 28), (760, 26), (900, 24), (980, 22), (1010, 30),
       (1022, 44), (1024, 60), (1016, 76), (990, 82), (900, 84), (760, 80), (600, 84),
       (450, 86), (436, 80), (432, 66)))
  // 断口斜线
  for i in range(0, 6) {
    pl(((428 + i * 1.5, 40 + i * 7), (436 + i * 1.5, 37 + i * 7)), th: 0.45pt)
  }

  // ---------------- 左段符号 ----------------
  // 起始处密集小符号
  sg(36, 55, 1)
  sg(60, 56, 3)
  sg(86, 52, 0)
  sg(106, 58, 4)
  sg(128, 54, 2)
  sg(152, 58, 0)
  // 中段符号
  sg(235, 60, 0)
  sg(255, 56, 1)
  sg(272, 64, 4)
  sg(342, 56, 4)
  sg(372, 54, 0)
  sg(386, 60, 3)
  // 圆圈
  draw.circle(P(397, 54), radius: 10 * u, fill: white, stroke: (paint: ink, thickness: 0.55pt))
  // 缺口上方分枝符号
  pl(((160, 80), (166, 58)), th: 0.55pt)
  pl(((166, 58), (156, 48)), th: 0.5pt)
  pl(((166, 58), (178, 50)), th: 0.5pt)
  sg(184, 56, 0)
  pl(((176, 68), (190, 70)), th: 0.5pt)

  // ---------------- 右段符号 ----------------
  // 断裂右侧一组
  sg(464, 56, 3)
  sg(482, 60, 0)
  sg(498, 54, 1)
  sg(514, 60, 2)
  // 中部单个符号
  sg(598, 58, 3)
  pl(((588, 70), (606, 74)), th: 0.5pt)
  draw.circle(P(602, 70), radius: 9 * u, fill: white, stroke: (paint: ink, thickness: 0.55pt))
  // 右中一组
  sg(732, 56, 0)
  sg(750, 60, 1)
  sg(768, 54, 3)
  sg(784, 60, 2)
  sg(802, 60, 0)
  draw.circle(P(822, 72), radius: 8 * u, fill: white, stroke: (paint: ink, thickness: 0.55pt))
  // 右端一组
  sg(902, 54, 0)
  sg(920, 60, 2)
  sg(936, 54, 4)
  sg(956, 60, 3)
  sg(980, 54, 1)
  sg(1004, 58, 4)
  draw.circle(P(950, 32), radius: 8 * u, fill: white, stroke: (paint: ink, thickness: 0.55pt))
})