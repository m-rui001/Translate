// 图 4.x —— 三个重叠分量的直方图（原图 640×400，ggplot 风格）
// 仅画一个分量并叠加拟合曲线：淡紫填充柱 + 绿色曲线与黑色竖线标记均值。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 400
#let u = 8.5 / W

#fig(W, H, u, P => {
  let px0 = 75
  let px1 = 615
  let py0 = 22
  let py1 = 340
  let x(v) = px0 + (v - 0.5) / 5.5 * (px1 - px0)
  let y(v) = py1 - v / 900 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(1), x(2), x(3), x(4), x(5)), yg: (y(0), y(200), y(400), y(600), y(800)))
  // 淡紫柱
  for k in range(110) {
    let v = 0.6 + k * 0.045
    let h = 850 * calc.exp(-0.5 * calc.pow((v - 2.9) / 0.55, 2))
    if h > 3 {
      box(P, x(v), y(h), x(v + 0.045) - 0.3, y(0), fill: rgb(225, 180, 245, 75%), paint: none)
    }
  }
  // 绿色拟合曲线
  let pts = ()
  for k in range(0, 111) {
    let v = 0.6 + k * 0.045
    pts.push((x(v), y(840 * calc.exp(-0.5 * calc.pow((v - 2.95) / 0.52, 2)))))
  }
  ln(P, pts, paint: rgb("#4CB84C"), sw: 2pt)
  // 均值竖线与虚线标记
  seg(P, x(2.95), y(0), x(2.95), y(840), paint: black, sw: 1.6pt)
  seg(P, x(3.35), y(0), x(3.35), y(820), paint: rgb("#2E8B2E"), sw: 1.6pt, dash: (3pt, 2pt))
  for v in (1, 2, 3, 4, 5) { t(P, x(v), py1 + 16, str(v), size: 9.5pt, anchor: "center") }
  for v in (0, 200, 400, 600, 800) { t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end") }
  t(P, 345, 380, "数值", size: 11pt, anchor: "center")
  t(P, 18, 180, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
