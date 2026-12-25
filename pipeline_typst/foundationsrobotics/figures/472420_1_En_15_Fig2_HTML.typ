// 图 15.2  梯度下降：损失曲面上的迭代降温轨迹
// 原图 885×805
#import "_kit.typ": *
#fig(885, 805, wcm: 12, h => {
  let (P, rect, circle, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let g = rgb("#b9b9b9")
  // 平面投影映射：u∈[0,1], v∈[0,1] -> 屏幕
  let O = (95, 740)
  let U = (600, -330)
  let V = (245, 250)
  let proj(u, v, z) = {
    let x = O.at(0) + u * U.at(0) + v * V.at(0)
    let y = O.at(1) + u * U.at(1) + v * V.at(1) - z
    (x, y)
  }
  // 损失曲面高度函数（多个高斯峰/谷叠加）
  let bumps(u, v) = {
    let z = 0
    z += 130 * calc.exp(-(((u - 0.28) * (u - 0.28)) / 0.05 + ((v - 0.25) * (v - 0.25)) / 0.06))
    z += 155 * calc.exp(-(((u - 0.62) * (u - 0.62)) / 0.06 + ((v - 0.42) * (v - 0.42)) / 0.05))
    z += 120 * calc.exp(-(((u - 0.80) * (u - 0.80)) / 0.04 + ((v - 0.75) * (v - 0.75)) / 0.07))
    z += 105 * calc.exp(-(((u - 0.42) * (u - 0.42)) / 0.07 + ((v - 0.78) * (v - 0.78)) / 0.05))
    z -= 70 * calc.exp(-(((u - 0.52) * (u - 0.52)) / 0.06 + ((v - 0.32) * (v - 0.32)) / 0.07))
    z
  }
  let surf(u, v) = {
    let p = proj(u, v, bumps(u, v))
    p
  }
  // 立方体边框（浅灰）
  let box-line(a, b) = ln(a, b, stroke: st(g, 3pt))
  // 底面四角
  let c000 = proj(0, 0, 0)
  let c100 = proj(1, 0, 0)
  let c110 = proj(1, 1, 0)
  let c010 = proj(0, 1, 0)
  box-line(c000, c100)
  box-line(c100, c110)
  box-line(c110, c010)
  box-line(c010, c000)
  // 竖直棱与顶面
  let H = 360
  let c001 = proj(0, 0, H)
  let c101 = proj(1, 0, H)
  let c111 = proj(1, 1, H)
  let c011 = proj(0, 1, H)
  box-line(c000, c001)
  box-line(c100, c101)
  box-line(c110, c111)
  box-line(c010, c011)
  box-line(c001, c101)
  box-line(c101, c111)
  box-line(c111, c011)
  box-line(c011, c001)
  // 侧面网格线
  for t in (0.33, 0.66) {
    box-line(proj(t, 0, 0), proj(t, 0, H))
    box-line(proj(t, 1, 0), proj(t, 1, H))
    box-line(proj(0, t, 0), proj(0, t, H))
    box-line(proj(1, t, 0), proj(1, t, H))
  }
  // 曲面网格
  let N = 18
  for i in range(0, N + 1) {
    let u = i / N
    let pts = ()
    for j in range(0, 25) {
      let v = j / 24
      pts.push(surf(u, v))
    }
    pl(pts, stroke: st(rgb("#444444"), 1.1pt))
  }
  for j in range(0, 18) {
    let v = j / 17
    let pts = ()
    for i in range(0, 31) {
      let u = i / 30
      pts.push(surf(u, v))
    }
    pl(pts, stroke: st(rgb("#444444"), 1.1pt))
  }
  // 梯度下降路径点（在曲面上）
  let path = (proj(0.20, 0.36, bumps(0.20, 0.36) + 14), proj(0.30, 0.30, bumps(0.30, 0.30) + 12),
    proj(0.38, 0.44, bumps(0.38, 0.44) + 12), proj(0.44, 0.55, bumps(0.44, 0.55) + 12),
    proj(0.52, 0.68, bumps(0.52, 0.68) + 12))
  // 点线连接
  for i in range(0, path.len() - 1) {
    ln(path.at(i), path.at(i + 1), stroke: st(blk, 3pt, dash: "dotted"))
  }
  // 实心黑点
  for p in path {
    circle(p.at(0), p.at(1), 5, fill: blk, stroke: none)
  }
  // 局部下降方向箭头
  let arrows = (
    (path.at(0), (path.at(0).at(0) + 28, path.at(0).at(1) + 30)),
    (path.at(2), (path.at(2).at(0) + 26, path.at(2).at(1) - 4)),
    (path.at(3), (path.at(3).at(0) + 30, path.at(3).at(1) - 14)),
    (path.at(4), (path.at(4).at(0) + 26, path.at(4).at(1) - 10)),
  )
  for (a, b) in arrows {
    arr(a, b, col: blk, t: 3pt, scale: 0.55)
  }
  // 损失值标签
  txt(320, 250, [$L(theta_0)$], size: 27pt, style: "italic")
  txt(482, 391, [$L(theta_1)$], size: 27pt, style: "italic")
  txt(290, 424, [$L(theta_2)$], size: 27pt, style: "italic")
  txt(486, 556, [$L(theta_3)$], size: 27pt, style: "italic")
  txt(280, 592, [$L(theta_4)$], size: 27pt, style: "italic")
})
