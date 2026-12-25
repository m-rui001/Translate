// 图 9.4  基于地图的定位（已知地标与机器人测距/测向）
// 原图 1358×974
#import "_kit.typ": *
#fig(1358, 974, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr, curve, lines) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr, h.curve, h.lines)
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
  let outer(u, v) = {
    let x = (1 - u) * (1 - v) * 642 + u * (1 - v) * 1352 + u * v * 595 + (1 - u) * v * -10
    let yy = (1 - u) * (1 - v) * 46 + u * (1 - v) * 430 + u * v * 852 + (1 - u) * v * 400
    (x, yy)
  }
  pl((outer(0, 0), outer(1, 0), outer(1, 1), outer(0, 1)), stroke: st(rgb("#c8c8c8"), 1.2pt), close: true)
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
  let tree(x, y, s) = {
    ln((x, y), (x, y - 52 * s), stroke: st(rgb("#666666"), 5 * s * 2pt))
    pl(((x - 18 * s, y - 44 * s), (x, y - 96 * s), (x + 18 * s, y - 44 * s)), fill: rgb("#6f6f6f"), stroke: none, close: true)
    pl(((x - 14 * s, y - 70 * s), (x, y - 112 * s), (x + 14 * s, y - 70 * s)), fill: rgb("#6f6f6f"), stroke: none, close: true)
    ellipse(x, y + 4 * s, 24 * s, 7 * s, fill: rgb("#cfcfcf"))
  }
  let l1 = G(0.38, 0.27)
  let l2 = G(0.61, 0.40)
  let l3 = G(0.84, 0.44)
  tree(l1.at(0), l1.at(1) - 20, 1.0)
  tree(l2.at(0), l2.at(1) - 20, 1.1)
  tree(l3.at(0), l3.at(1) - 18, 0.8)
  // 机器人
  let rob = (684, 548)
  pl(((rob.at(0) - 22, rob.at(1) + 10), (rob.at(0) + 34, rob.at(1) - 26), (rob.at(0) + 34, rob.at(1) - 2), (rob.at(0) + 20, rob.at(1) + 8)), fill: rgb("#2b4c9b"), stroke: st(rgb("#1f3f80"), 1pt), close: true)
  let axes3(x, y, s) = {
    arr((x, y), (x, y - 58 * s), col: rgb("#d62728"), t: 2pt, scale: 0.45)
    arr((x, y), (x - 46 * s, y + 14 * s), col: rgb("#d62728"), t: 2pt, scale: 0.45)
    arr((x, y), (x + 44 * s, y - 20 * s), col: rgb("#d62728"), t: 2pt, scale: 0.45)
  }
  axes3(rob.at(0) + 8, rob.at(1) - 12, 0.85)
  let lf = (330, 646)
  axes3(lf.at(0), lf.at(1), 1.0)
  // 蓝色点线轨迹
  let path = ((360, 646), (392, 634), (430, 640), (476, 656), (520, 660), (552, 646), (570, 630), (598, 586), (620, 566), (654, 556), (682, 552))
  for i in range(0, path.len() - 1) {
    if calc.rem(i, 2) == 0 {
      ln(path.at(i), path.at(i + 1), stroke: st(rgb("#3a6fc4"), 2pt))
    }
  }
  // 机器人到两个地标的红色测量线 r1 / r2
  let lm1 = (l1.at(0), l1.at(1) - 105)
  let lm2 = (l2.at(0), l2.at(1) - 125)
  ln((rob.at(0) + 6, rob.at(1) - 20), (lm1.at(0) - 12, lm1.at(1) + 60), stroke: st(rgb("#e02020"), 2.4pt))
  ln((rob.at(0) + 20, rob.at(1) - 10), (lm2.at(0) - 4, lm2.at(1) + 62), stroke: st(rgb("#e02020"), 2.4pt))
  txt(556, 424, [$r_1$], size: 13pt)
  txt(756, 456, [$r_2$], size: 13pt)
  // 局部坐标系到地标的灰色虚线 f1 / f2
  ln(lf, (lm1.at(0) - 20, lm1.at(1) + 56), stroke: st(rgb("#555555"), 1.4pt, dash: "dashed"))
  ln(lf, (lm2.at(0) - 14, lm2.at(1) + 66), stroke: st(rgb("#555555"), 1.4pt, dash: "dashed"))
  txt(458, 512, [$f_1$], size: 13pt)
  txt(594, 594, [$f_2$], size: 13pt)
  // 说明气泡
  ellipse(822, 146, 108, 140, fill: white, stroke: st(rgb("#d0d0d0"), 1pt))
  lines(822, 36, ("已知相对局部坐标系", "坐标的", "地标", [($f_1$ and $f_2$)]), size: 9pt, anchor: "center", weight: "bold")
  ln((822, 282), (lm2.at(0) - 4, lm2.at(1) + 60), stroke: st(ink, 1.2pt))
  ellipse(922, 666, 118, 118, fill: white, stroke: st(rgb("#d0d0d0"), 1pt))
  lines(922, 600, ("机器人测量到地标的", "距离与方位", [($r_1$ and $r_2$)]), size: 9pt, anchor: "center", weight: "bold")
  ln((812, 650), (692, 562), stroke: st(ink, 1.4pt))
})
