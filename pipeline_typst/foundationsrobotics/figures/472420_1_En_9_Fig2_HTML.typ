// 图 9.2  在局部坐标系中运动的机器人（地形网格与机器人位姿示意）
// 原图 1358×974
#import "_kit.typ": *
#fig(1358, 974, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr, curve, lines) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr, h.curve, h.lines)
  // 地形投影：四边形四角 -> (u,v)
  let TL = (650, 48)
  let TR = (1350, 455)
  let BR = (590, 892)
  let BL = (12, 455)
  let bump(u, v) = (
    36 * calc.exp(-((u - 0.32) * (u - 0.32) + (v - 0.26) * (v - 0.26)) / 0.012)
    + 20 * calc.exp(-((u - 0.62) * (u - 0.62) + (v - 0.55) * (v - 0.55)) / 0.02)
    + 14 * calc.exp(-((u - 0.18) * (u - 0.18) + (v - 0.6) * (v - 0.6)) / 0.03)
  )
  let G(u, v) = {
    let x = (1 - u) * (1 - v) * TL.at(0) + u * (1 - v) * TR.at(0) + u * v * BR.at(0) + (1 - u) * v * BL.at(0)
    let y = (1 - u) * (1 - v) * TL.at(1) + u * (1 - v) * TR.at(1) + u * v * BR.at(1) + (1 - u) * v * BL.at(1)
    (x, y - bump(u, v))
  }
  // 外围浅灰色透视方框（模拟原图的地形边界框）
  let outer(u, v) = {
    let x = (1 - u) * (1 - v) * 642 + u * (1 - v) * 1352 + u * v * 595 + (1 - u) * v * -10
    let yy = (1 - u) * (1 - v) * 46 + u * (1 - v) * 430 + u * v * 852 + (1 - u) * v * 400
    (x, yy)
  }
  for k in (0, 0.05) {
    pl((outer(0, 0), outer(1, 0), outer(1, 1), outer(0, 1)), stroke: st(rgb("#c8c8c8"), 1.2pt), close: true)
  }
  // 网格线
  let N = 18
  let M = 16
  for i in range(0, N + 1) {
    let u = i / N
    let pts = ()
    for j in range(0, 31) { pts.push(G(u, j / 30)) }
    curve(pts, stroke: st(rgb("#3a3a3a"), 1.1pt))
  }
  for j in range(0, M + 1) {
    let v = j / M
    let pts = ()
    for i in range(0, 31) { pts.push(G(i / 30, v)) }
    curve(pts, stroke: st(rgb("#3a3a3a"), 1.1pt))
  }
  // 灰色树木（三角形树冠 + 树干）
  let tree(x, y, s) = {
    ln((x, y), (x, y - 52 * s), stroke: st(rgb("#666666"), 5 * s * 2pt))
    pl(((x - 18 * s, y - 44 * s), (x, y - 96 * s), (x + 18 * s, y - 44 * s)), fill: rgb("#6f6f6f"), stroke: none, close: true)
    pl(((x - 14 * s, y - 70 * s), (x, y - 112 * s), (x + 14 * s, y - 70 * s)), fill: rgb("#6f6f6f"), stroke: none, close: true)
    ellipse(x, y + 4 * s, 24 * s, 7 * s, fill: rgb("#cfcfcf"))
  }
  tree(G(0.38, 0.27).at(0), G(0.38, 0.27).at(1) - 20, 1.0)
  tree(G(0.61, 0.40).at(0), G(0.61, 0.40).at(1) - 20, 1.1)
  tree(G(0.84, 0.44).at(0), G(0.84, 0.44).at(1) - 18, 0.8)
  // 机器人（蓝色箭头形状）与红色坐标轴
  let rob = (684, 548)
  pl(((rob.at(0) - 22, rob.at(1) + 10), (rob.at(0) + 34, rob.at(1) - 26), (rob.at(0) + 34, rob.at(1) - 2), (rob.at(0) + 20, rob.at(1) + 8)), fill: rgb("#2b4c9b"), stroke: st(rgb("#1f3f80"), 1pt), close: true)
  let axes3(x, y, s) = {
    arr((x, y), (x, y - 58 * s), col: rgb("#d62728"), t: 2pt, scale: 0.45)
    arr((x, y), (x - 46 * s, y + 14 * s), col: rgb("#d62728"), t: 2pt, scale: 0.45)
    arr((x, y), (x + 44 * s, y - 20 * s), col: rgb("#d62728"), t: 2pt, scale: 0.45)
  }
  axes3(rob.at(0) + 8, rob.at(1) - 12, 0.85)
  // 局部坐标系（左下红色三轴）
  let lf = (330, 646)
  axes3(lf.at(0), lf.at(1), 1.0)
  // 蓝色点线轨迹
  let path = ((360, 646), (392, 634), (430, 640), (476, 656), (520, 660), (552, 646), (570, 630), (598, 586), (620, 566), (654, 556), (682, 552))
  // 用短段近似点线
  for i in range(0, path.len() - 1) {
    if calc.rem(i, 2) == 0 {
      ln(path.at(i), path.at(i + 1), stroke: st(rgb("#3a6fc4"), 2pt))
    }
  }
  // 白色说明气泡
  ellipse(196, 794, 102, 104, fill: white, stroke: st(rgb("#d0d0d0"), 1pt))
  lines(196, 752, ("局部坐标系",), size: 10pt, anchor: "center", weight: "bold")
  ln((298, 758), (330, 660), stroke: st(ink, 1.4pt))
  ellipse(922, 656, 112, 110, fill: white, stroke: st(rgb("#d0d0d0"), 1pt))
  lines(922, 594, ("机器人于时刻 t=k", "及机器人坐标系"), size: 10pt, anchor: "center", weight: "bold")
  ln((812, 660), (690, 560), stroke: st(ink, 1.4pt))
})
