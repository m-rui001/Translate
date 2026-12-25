// 图 3.29 —— 二维密度等高线图（线框，原图 560×560，ggplot 风格）
// 蓝色等高线；x=59 E4.5 (PE)，y=92 E4.5 (FGF4-KO)；左下方密集、右上方稀疏。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 8.5 / W

#fig(W, H, u, P => {
  let px0 = 68
  let px1 = 500
  let py0 = 18
  let py1 = 480
  let x(v) = px0 + (v - 1.0) / 11.5 * (px1 - px0)
  let y(v) = py1 - (v - 1.2) / 12.6 * (py1 - py0)
  // 面板背景（淡紫灰，对应原图 theme_bw/grid 的浅底）
  box(P, 0, 0, W, H, fill: rgb("#F2F1F5"), paint: none)
  gpanel(P, px0 - 14, py0, px1, py1, xg: (x(5), x(10)), yg: (y(5), y(10)), bg: rgb("#EBEBEB"))
  let blue = rgb("#3F6FE0")
  // 外层大轮廓
  let outer = ((1.15, 1.9), (2.5, 2.0), (4.2, 2.4), (5.6, 3.3), (7.0, 4.2), (8.6, 5.6), (9.7, 7.3), (10.4, 8.8), (11.0, 10.2), (10.4, 10.8), (9.3, 10.3), (8.8, 9.0), (8.0, 8.2), (7.6, 9.4), (7.9, 10.9), (7.2, 11.3), (6.4, 10.5), (5.8, 9.3), (5.6, 8.0), (4.6, 7.0), (3.3, 6.0), (2.3, 5.4), (1.5, 4.5), (1.0, 3.2), (1.15, 1.9))
  ln(P, outer.map(((a, b)) => (x(a), y(b))), closed: true, paint: blue, sw: 1.7pt)
  // 左下方密集椭圆等高线（沿对角线方向）
  for k in range(1, 12) {
    let f = 0.08 * k
    let cx = 3.15
    let cy = 3.9
    let a = 1.95 * (1.0 - f * 1.6)
    let b = 0.72 * (1.0 - f * 1.6)
    let ang = 40 * calc.pi / 180
    let pts = ()
    for j in range(0, 49) {
      let tt = j * 2 * calc.pi / 48
      let dx = a * calc.cos(tt)
      let dy = b * calc.sin(tt)
      let rx = cx + dx * calc.cos(ang) - dy * calc.sin(ang)
      let ry = cy + dx * calc.sin(ang) + dy * calc.cos(ang)
      pts.push((x(rx), y(ry)))
    }
    ln(P, pts, closed: true, paint: blue, sw: 1.5pt)
  }
  // 右上方稀疏小轮廓
  let midl = ((5.2, 5.2), (6.3, 5.3), (7.2, 6.2), (7.6, 7.4), (7.1, 8.0), (6.2, 7.4), (5.6, 6.4), (5.2, 5.2))
  ln(P, midl.map(((a, b)) => (x(a), y(b))), closed: true, paint: blue, sw: 1.5pt)
  let mid2 = ((8.0, 6.1), (9.0, 6.0), (9.8, 6.9), (9.4, 7.9), (8.6, 7.3), (8.0, 6.1))
  ln(P, mid2.map(((a, b)) => (x(a), y(b))), closed: true, paint: blue, sw: 1.5pt)
  // 右上角独立小环
  let far = ()
  for j in range(0, 17) {
    let tt = j * 2 * calc.pi / 16
    far.push((x(11.4 + 0.35 * calc.cos(tt)), y(13.1 + 0.2 * calc.sin(tt))))
  }
  ln(P, far, closed: true, paint: blue, sw: 1.7pt)
  // 轴刻度与标签
  for v in (5, 10) { t(P, x(v), py1 + 18, str(v), size: 9.5pt, anchor: "center") }
  for v in (5, 10) { t(P, px0 - 22, y(v), str(v), size: 9.5pt, anchor: "end") }
  t(P, 290, 540, "59 E4.5 (PE)", size: 12pt, anchor: "center")
  t(P, 20, 250, "92 E4.5 (FGF4-KO)", size: 12pt, anchor: "center", rot: 90deg)
}, size: 8pt)
