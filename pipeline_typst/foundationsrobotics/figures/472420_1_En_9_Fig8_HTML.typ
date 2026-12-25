// 图 9.8  未知状态在贝叶斯框架内利用传感器信息递推估计
// 原图 1359×975（三维地形上机器人多次观测示意）
#import "_kit.typ": *
#fig(1359, 975, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr, curve, lines) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr, h.curve, h.lines)
  let TL = (655, 195)
  let TR = (1355, 500)
  let BR = (595, 900)
  let BL = (12, 448)
  let G(u, v) = (
    (1 - u) * (1 - v) * TL.at(0) + u * (1 - v) * TR.at(0) + u * v * BR.at(0) + (1 - u) * v * BL.at(0),
    (1 - u) * (1 - v) * TL.at(1) + u * (1 - v) * TR.at(1) + u * v * BR.at(1) + (1 - u) * v * BL.at(1),
  )
  // 外围立方体边框（浅灰）
  let back(u, v, dz) = {
    let q = G(u, v)
    (q.at(0), q.at(1) - dz)
  }
  // 网格
  let N = 18
  let M = 14
  for i in range(0, N + 1) {
    let u = i / N
    let pts = ()
    for j in range(0, 25) {
      let v = j / 24
      let q = G(u, v)
      pts.push((q.at(0), q.at(1) - 26 * calc.sin(v * 6.2) * calc.sin(u * 5.0)))
    }
    curve(pts, stroke: st(rgb("#333333"), 1.1pt))
  }
  for j in range(0, M + 1) {
    let v = j / M
    let pts = ()
    for i in range(0, 31) {
      let u = i / 30
      let q = G(u, v)
      pts.push((q.at(0), q.at(1) - 26 * calc.sin(v * 6.2) * calc.sin(u * 5.0)))
    }
    curve(pts, stroke: st(rgb("#333333"), 1.1pt))
  }
  // 外围浅灰边框（立方体侧面）
  let b = rgb("#d5d5d5")
  for k in (0, 1) {
    pl((G(0, 0), G(1, 0), G(1, 1), G(0, 1)), stroke: st(b, 1.4pt), close: true)
  }
  // 顶点竖直棱
  for (u, v) in ((0, 0), (1, 0), (1, 1), (0, 1)) {
    let q = G(u, v)
    ln((q.at(0), q.at(1)), (q.at(0), q.at(1) - 200), stroke: st(b, 1.4pt))
  }
  pl(((G(0, 0).at(0), G(0, 0).at(1) - 200), (G(1, 0).at(0), G(1, 0).at(1) - 200),
      (G(1, 1).at(0), G(1, 1).at(1) - 200), (G(0, 1).at(0), G(0, 1).at(1) - 200)),
    stroke: st(b, 1.4pt), close: true)

  // 机器人三角形（蓝色）+ 红色三轴
  let robot(x, y, s: 1.0) = {
    pl(((x - 26 * s, y + 12 * s), (x + 40 * s, y - 32 * s), (x + 40 * s, y - 2 * s), (x + 24 * s, y + 10 * s)),
      fill: rgb("#4a6fb5"), stroke: st(rgb("#2b4c9b"), 1pt), close: true)
    let ax = x + 10 * s
    let ay = y - 16 * s
    arr((ax, ay), (ax, ay - 56 * s), col: rgb("#e02020"), t: 1.8pt, scale: 0.42)
    arr((ax, ay), (ax - 46 * s, ay + 16 * s), col: rgb("#e02020"), t: 1.8pt, scale: 0.42)
    arr((ax, ay), (ax + 44 * s, ay - 20 * s), col: rgb("#e02020"), t: 1.8pt, scale: 0.42)
  }
  // 三个时刻的机器人位置
  let r0 = (330, 656)
  let r1 = (676, 552)
  let r2 = (778, 336)
  robot(r0.at(0), r0.at(1), s: 1.0)
  robot(r1.at(0), r1.at(1), s: 1.0)
  robot(r2.at(0), r2.at(1), s: 0.9)
  // 蓝色点线路径（经 r0 -> r1 -> r2）
  let path = ((360, 650), (400, 640), (450, 652), (500, 668), (548, 654), (584, 626), (600, 588), (612, 568), (640, 560), (676, 556), (650, 520), (652, 480), (660, 440), (680, 400), (712, 368), (752, 350), (778, 340))
  for i in range(0, path.len() - 1) {
    if calc.rem(i, 2) == 0 {
      ln(path.at(i), path.at(i + 1), stroke: st(rgb("#4a7fd0"), 2.4pt))
    }
  }
  // 运动输入标签 u(k-1), u(k)
  let rot-text(x, y, body) = {
    draw.content(P(x, y), rotate(-82deg, reflow: true, text(size: 13pt, fill: rgb("#2b4c9b"), body)))
  }
  rot-text(588, 496, [$u(k-1)$])
  rot-text(806, 420, [$u(k)$])
  // 地标树（灰）
  let tree(x, y, s) = {
    ln((x, y), (x, y - 46 * s), stroke: st(rgb("#666666"), 10 * s * 1pt))
    pl(((x - 18 * s, y - 36 * s), (x, y - 86 * s), (x + 18 * s, y - 36 * s)), fill: rgb("#6f6f6f"), stroke: none, close: true)
    pl(((x - 13 * s, y - 60 * s), (x, y - 102 * s), (x + 13 * s, y - 60 * s)), fill: rgb("#6f6f6f"), stroke: none, close: true)
  }
  let l1 = (548, 312)
  let l2 = (846, 370)
  let l3 = (1152, 408)
  tree(l1.at(0), l1.at(1), 1.0)
  tree(l2.at(0), l2.at(1), 1.15)
  tree(l3.at(0), l3.at(1), 0.9)
  // 红色观测线 z1、z2
  ln((664, 540), (540, 366), stroke: st(rgb("#e02020"), 2pt))
  ln((700, 540), (826, 404), stroke: st(rgb("#e02020"), 2pt))
  txt(608, 458, [$z_1$], size: 13pt, weight: "bold")
  txt(780, 468, [$z_2$], size: 13pt, weight: "bold")
  // 地标编号 f1、f2
  txt(536, 364, [$f_1$], size: 13pt)
  txt(870, 462, [$f_2$], size: 13pt)
  // 右下圆形说明气泡
  circle(920, 642, 128, fill: white, stroke: st(rgb("#d0d0d0"), 1pt))
  lines(920, 552, ("机器人于时刻", [ $t=k$ ], "进行测量", [$z_1(k), z_2(k), dots$], "具有控制输入", [$u(k)$]), size: 11pt, anchor: "center", weight: "bold")
})
