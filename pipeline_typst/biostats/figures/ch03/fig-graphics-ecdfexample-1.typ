// 图 3.23 —— simdata 的排序值与索引关系图（经验累积分布函数，原图 480×480，ggplot 风格）
// 黑色阶梯折线从 (-2, 0) 上升至 (2.2, 70)，中段最陡，两侧平缓。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 480
#let u = 7.5 / W

// 阶梯折线（ECDF 形态）
#let draw-steps(P, pts, x, y) = {
  let out = ()
  for i in range(1, pts.len()) {
    let (x0, y0) = pts.at(i - 1)
    let (x1, y1) = pts.at(i)
    out.push((x(x0), y(y0)))
    out.push((x(x1), y(y0)))
    out.push((x(x1), y(y1)))
  }
  ln(P, out, paint: black, sw: 1.4pt)
}

#fig(W, H, u, P => {
  let px0 = 60
  let px1 = 458
  let py0 = 18
  let py1 = 400
  let x(v) = 76 + (v + 2) * 85.0 // -2..2.5
  let y(v) = 380 - v * 4.9 // 0..72
  gpanel(P, px0, py0, px1, py1, xg: (x(-2), x(-1), x(0), x(1), x(2)), yg: (y(0), y(20), y(40), y(60)))
  // 阶梯数据
  let pts = ((-2.0, 0), (-1.8, 1), (-1.3, 2), (-1.0, 4), (-0.8, 6), (-0.6, 8), (-0.45, 11), (-0.3, 15), (-0.15, 20), (0.0, 28), (0.12, 36), (0.25, 44), (0.38, 52), (0.5, 58), (0.65, 62), (0.8, 65), (1.0, 66), (1.25, 67), (1.6, 68), (1.9, 69), (2.2, 71))
  draw-steps(P, pts, x, y)
  // 轴标签
  for (v, lab) in ((-2, "-2"), (-1, "-1"), (0, "0"), (1, "1"), (2, "2")) {
    t(P, x(v), py1 + 20, lab, size: 9.5pt, anchor: "center")
  }
  for (v, lab) in ((0, "0"), (20, "20"), (40, "40"), (60, "60")) {
    t(P, px0 - 8, y(v), lab, size: 9.5pt, anchor: "end")
  }
  t(P, (px0 + px1) / 2, 452, "sx", size: 11pt, anchor: "center")
  t(P, 24, (py0 + py1) / 2, "index", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
