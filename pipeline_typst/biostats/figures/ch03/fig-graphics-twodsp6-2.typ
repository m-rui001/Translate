// 图 3.32 —— 二维六边形分箱计数图（蓝–绿–黄配色，原图 560×560，ggplot 风格）
// 颜色表示 count（约 0–300）；主高计数带位于左下方，向右上方逐渐稀疏。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 8.5 / W

#let cnt(x, y) = {
  let d = (x - 0.75 * y - 1.6) / 1.6
  let ridge = 260 * calc.exp(-0.5 * d * d) * calc.exp(-0.5 * calc.pow((x - 5.5) / 4.0, 4))
  let cloud = 55 * calc.exp(-0.5 * (calc.pow((x - 7.2) / 3.2, 2) + calc.pow((y - 7.4) / 3.0, 2)))
  ridge + cloud
}
#let cmap(v) = {
  let t = calc.max(0.0, calc.min(1.0, v / 320))
  let stops = ((rgb("#081D58"), 0.0), (rgb("#1A3A7A"), 0.25), (rgb("#1F6B9E"), 0.5), (rgb("#2CA58D"), 0.72), (rgb("#B8DE5A"), 0.9), (rgb("#FFF58A"), 1.0))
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
  let x(v) = px0 + (v - 0.5) / 15.0 * (px1 - px0)
  let y(v) = py1 - (v - 0.5) / 15.0 * (py1 - py0)
  gpanel(P, px0 - 20, py0, px1, py1, xg: (x(5), x(10)), yg: (y(5), y(10), y(15)))
  let r = 4.6
  let dx = r * calc.sqrt(3)
  let dy = r * 1.5
  let row = 0
  let cy = py0 + 6
  while cy < py1 - 4 {
    let cx = px0 - 6 + if calc.rem(row, 2) == 0 { 0 } else { dx / 2 }
    while cx < px1 - 4 {
      let xv = 0.5 + (cx - px0) / (px1 - px0) * 15.0
      let yv = 0.5 + (py1 - cy) / (py1 - py0) * 15.0
      // 点云形状：主对角带 + 右上扩展 + 边缘散点
      let in_blob = (
        calc.pow((xv - 3.4) / 2.6, 2) + calc.pow((yv - 3.2) / 2.4, 2) < 1.0
        or (xv > 3.0 and xv < 14.5 and yv > 2.0 and yv < 14.5 and calc.abs(xv - 0.85 * yv - 1.2) < 4.2)
      )
      if in_blob {
        let v = cnt(xv, yv) * (0.55 + 0.9 * calc.abs(calc.sin(xv * 3.1 + yv * 2.7) * calc.cos(xv * 1.9 - yv * 2.3)))
        if v > 12 {
          ln(P, hexpts(cx, cy, r - 0.12), closed: true, fill: cmap(v), paint: none)
        }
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
  let by0 = 145
  let by1 = 390
  t(P, bx + 4, by0 - 22, "计数", size: 9.5pt, anchor: "start")
  let n = 36
  for i in range(n) {
    let t = 1 - i / (n - 1)
    box(P, bx, by0 + i * (by1 - by0) / n, bx + 26, by0 + (i + 1) * (by1 - by0) / n, fill: cmap(t * 320), paint: none)
  }
  for (lab, tv) in (("0", 0.0), ("100", 100 / 320), ("200", 200 / 320), ("300", 300 / 320)) {
    let yy = by0 + (1 - tv) * (by1 - by0) - 4
    seg(P, bx + 26, yy, bx + 32, yy, paint: black, sw: 0.8pt)
    t(P, bx + 36, yy, lab, size: 8.4pt, anchor: "start")
  }
}, size: 8pt)
