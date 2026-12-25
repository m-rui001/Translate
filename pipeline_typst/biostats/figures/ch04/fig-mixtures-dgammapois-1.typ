// 图 4.x —— 伽马–泊松混合模型的三层密度叠加（原图 640×960，ggplot 风格）
// 上：蓝色密度 + 黑线 50 + 蓝虚线 60；中：绿色密度 + 绿虚线 50；下：绿色柱 + 绿虚线 50。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 960
#let u = 9 / W

#fig(W, H, u, P => {
  // ---------- 上方面板 ----------
  let px0 = 70
  let px1 = 610
  let x(v) = px0 + v / 95 * (px1 - px0)
  // panel1 y 30..300
  gpanel(P, px0, 30, px1, 300, xg: (x(0), x(20), x(40), x(60), x(80)), yg: ())
  let y1(v) = 285 - v / 0.055 * 240
  let pts = ()
  for k in range(0, 121) {
    let v = k * 95.0 / 120
    let d = 0.055 * calc.exp(-0.5 * calc.pow((v - 48.0) / 4.3, 2))
    pts.push((x(v), y1(d)))
  }
  ln(P, ((x(0), y1(0)),) + pts + ((x(95), y1(0)),), closed: true, fill: rgb("#8CC5E8"), paint: black, sw: 1.4pt)
  seg(P, x(50), 30, x(50), 300, paint: black, sw: 1.8pt)
  seg(P, x(60), 30, x(60), 300, paint: rgb("#2E7FD0"), sw: 1.8pt, dash: (5pt, 3pt))
  for v in (0, 20, 40, 60, 80) { t(P, x(v), 312, str(v), size: 9pt, anchor: "center") }
  for v in (0.00, 0.02, 0.04) { t(P, px0 - 8, y1(v), str(v), size: 8pt, anchor: "end") }
  // panel2 y 355..625
  gpanel(P, px0, 355, px1, 625, xg: (x(0), x(20), x(40), x(60), x(80)), yg: ())
  let y2(v) = 610 - v / 0.048 * 240
  let pts2 = ()
  for k in range(0, 121) {
    let v = k * 95.0 / 120
    let d = 0.047 * calc.exp(-0.5 * calc.pow((v - 52.0) / 9.0, 2))
    pts2.push((x(v), y2(d)))
  }
  ln(P, ((x(0), y2(0)),) + pts2 + ((x(95), y2(0)),), closed: true, fill: rgb("#9FE0A0"), paint: black, sw: 1.4pt)
  seg(P, x(50), 355, x(50), 625, paint: rgb("#2E9B2E"), sw: 1.8pt, dash: (5pt, 3pt))
  for v in (0, 20, 40, 60, 80) { t(P, x(v), 637, str(v), size: 9pt, anchor: "center") }
  for v in (0.00, 0.02, 0.04) { t(P, px0 - 8, y2(v), str(v), size: 8pt, anchor: "end") }
  // panel3 y 680..925
  gpanel(P, px0, 680, px1, 925, xg: (x(0), x(20), x(40), x(60), x(80)), yg: ())
  let y3(v) = 910 - v / 0.022 * 220
  for k in range(120) {
    let v = k * 95.0 / 120
    let d = 0.021 * calc.exp(-0.5 * calc.pow((v - 50.0) / 9.5, 2))
    if d > 0.0003 {
      box(P, x(v), y3(d), x(v + 0.6) - 0.3, y3(0), fill: rgb("#4CB84C"), paint: none)
    }
  }
  seg(P, x(50), 680, x(50), 925, paint: rgb("#2E9B2E"), sw: 1.8pt, dash: (5pt, 3pt))
  for v in (0, 20, 40, 60, 80) { t(P, x(v), 937, str(v), size: 9pt, anchor: "center") }
  for v in (0.000, 0.005, 0.010, 0.015, 0.020) { t(P, px0 - 8, y3(v), str(v), size: 7.6pt, anchor: "end") }
  t(P, 340, 950, "x", size: 10pt, anchor: "center")
}, size: 8pt)
