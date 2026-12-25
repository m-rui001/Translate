// 图 3.31 —— 二维六边形分箱计数图（深色背景，原图 560×560，ggplot 风格）
// 用六边形色块表示每个 bin 内的点数 count；沿对角线有一条较亮的蓝色高计数带。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 8.5 / W

// 计数场：沿对角线的高斯脊 + 均匀背景
#let cnt(x, y) = {
  let d = (x - 0.78 * y - 1.1) / 2.2
  let ridge = 1050 * calc.exp(-0.5 * d * d) * calc.exp(-0.5 * calc.pow((x - 6.5) / 4.5, 4))
  let bg = 140
  ridge + bg
}
#let cmap(v) = {
  let t = calc.max(0.0, calc.min(1.0, v / 1100))
  let stops = ((rgb("#0B2C4A"), 0.0), (rgb("#123E63"), 0.35), (rgb("#1E5C86"), 0.65), (rgb("#3E96B8"), 0.85), (rgb("#7FD0E8"), 1.0))
  let c = stops.at(0).at(0)
  for i in range(stops.len() - 1) {
    let (c0, t0) = stops.at(i)
    let (c1, t1) = stops.at(i + 1)
    if t >= t0 and t <= t1 {
      let f = (t - t0) / (t1 - t0)
      c = color.mix((c0, (1 - f) * 100%), (c1, f * 100%))
    }
  }
  c
}
// 六边形顶点（尖顶朝上）
#let hexpts(cx, cy, r) = {
  let pts = ()
  for k in range(6) {
    let a = (60 * k - 30) * calc.pi / 180
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  pts
}

#fig(W, H, u, P => {
  let px0 = 65
  let px1 = 468
  let py0 = 18
  let py1 = 490
  let x(v) = px0 + (v - 1.0) / 14.0 * (px1 - px0)
  let y(v) = py1 - (v - 1.0) / 14.0 * (py1 - py0)
  gpanel(P, px0 - 20, py0, px1, py1, xg: (x(5), x(10)), yg: (y(5), y(10), y(15)), bg: rgb("#EBEBEB"))
  // 六边形网格，间距 0.55
  let r = 5.2
  let dx = r * calc.sqrt(3)
  let dy = r * 1.5
  let row = 0
  let cy = py0 + 6
  while cy < py1 - 4 {
    let cx = px0 - 6 + if calc.rem(row, 2) == 0 { 0 } else { dx / 2 }
    while cx < px1 - 4 {
      // 反算数据坐标
      let xv = 1.0 + (cx - px0) / (px1 - px0) * 14.0
      let yv = 1.0 + (py1 - cy) / (py1 - py0) * 14.0
      // 中点落在样本点云范围内才绘制
      let inside = calc.pow((xv - 7.8) / 6.3, 2) + calc.pow((yv - 8.2) / 6.2, 2) < 1.0 or (calc.abs(xv - 12.6) < 1.2 and calc.abs(yv - 12.0) < 1.6)
      if inside and xv > 1.2 and xv < 14.5 and yv > 1.3 and yv < 14.4 {
        ln(P, hexpts(cx, cy, r - 0.15), closed: true, fill: cmap(cnt(xv, yv)), paint: none)
      }
      cx += dx
    }
    cy += dy
    row += 1
  }
  for v in (5, 10) { t(P, x(v), py1 + 16, str(v), size: 10pt, anchor: "center") }
  for v in (5, 10, 15) { t(P, px0 - 26, y(v), str(v), size: 10pt, anchor: "end") }
  t(P, 255, 520, "59 E4.5 (PE)", size: 11.5pt, anchor: "center")
  t(P, 20, 250, "92 E4.5 (FGF4-KO)", size: 11.5pt, anchor: "center", rot: 90deg)
  // 色条
  let bx = 495
  let by0 = 120
  let by1 = 390
  t(P, bx + 4, by0 - 22, "计数", size: 9.5pt, anchor: "start")
  let n = 36
  for i in range(n) {
    let t = 1 - i / (n - 1)
    box(P, bx, by0 + i * (by1 - by0) / n, bx + 26, by0 + (i + 1) * (by1 - by0) / n, fill: cmap(t * 1100), paint: none)
  }
  for (lab, tv) in (("250", 250 / 1100), ("500", 500 / 1100), ("750", 750 / 1100), ("1000", 1000 / 1100)) {
    let yy = by0 + (1 - tv) * (by1 - by0)
    seg(P, bx + 26, yy, bx + 32, yy, paint: black, sw: 0.8pt)
    t(P, bx + 36, yy, lab, size: 8.4pt, anchor: "start")
  }
}, size: 8pt)
