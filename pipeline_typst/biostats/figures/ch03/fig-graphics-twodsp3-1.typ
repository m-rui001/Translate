// 图 3.28 —— 两个样本探针表达量的二维密度等高线（原图 600×600，ggplot 风格）
// 蓝色等高线呈斜向同心椭圆，中心约 (3.5, 4.1)，主轴沿左下–右上方向。
#import "/figures/_vec_common.typ": *
#let W = 600
#let H = 600
#let u = 8.5 / W

#fig(W, H, u, P => {
  let px0 = 60
  let px1 = 540
  let py0 = 25
  let py1 = 520
  let x(v) = px0 + (v - 1.2) / 5.1 * (px1 - px0)
  let y(v) = py1 - (v - 1.4) / 5.9 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(2), x(3), x(4), x(5), x(6)), yg: (y(2), y(3), y(4), y(5), y(6), y(7)))
  // 7 层同心椭圆（数据空间），长轴沿 y = x 方向
  let cx = 3.55
  let cy = 4.05
  let ang = 42 * calc.pi / 180
  for lvl in (1.0, 0.82, 0.66, 0.51, 0.37, 0.24, 0.12) {
    let a = 2.15 * lvl
    let b = 0.82 * lvl
    let pts = ()
    for k in range(0, 73) {
      let t = k * 2 * calc.pi / 72
      let dx = a * calc.cos(t)
      let dy = b * calc.sin(t)
      // 数据坐标旋转：x 沿右下为正、y 沿右上为正 -> 屏幕映射前处理
      let rx = cx + dx * calc.cos(ang) - dy * calc.sin(ang)
      let ry = cy + dx * calc.sin(ang) + dy * calc.cos(ang)
      pts.push((x(rx), y(ry)))
    }
    ln(P, pts, paint: rgb("#3F6FE0"), sw: 1.9pt)
  }
  for v in (2, 3, 4, 5, 6) { t(P, x(v), py1 + 16, str(v), size: 10pt, anchor: "center") }
  for v in (2, 3, 4, 5, 6, 7) { t(P, px0 - 8, y(v), str(v), size: 10pt, anchor: "end") }
  t(P, 295, 560, "59 E4.5 (PE)", size: 12pt, anchor: "center")
  t(P, 20, 280, "92 E4.5 (FGF4-KO)", size: 12pt, anchor: "center", rot: 90deg)
}, size: 8pt)
