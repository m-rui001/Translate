// 图 4.x —— 伽马–泊松关系的检验曲线（原图 960×640，ggplot 风格）
// 7 条彩色曲线对应 α = 0, 0.05, 0.1, 0.2, 0.4, 0.8, 1.6；x 0–25，y 0–5。
#import "/figures/_vec_common.typ": *
#let W = 960
#let H = 640
#let u = 10 / W
#let alphas = (("0", 5.0, rgb("#E06060")), ("0.05", 4.55, rgb("#E8A020")), ("0.1", 3.9, rgb("#7FB030")), ("0.2", 3.55, rgb("#2EB88A")), ("0.4", 2.95, rgb("#3FB8D8")), ("0.8", 2.52, rgb("#9A8CE0")), ("1.6", 2.0, rgb("#E06CD0")))

#fig(W, H, u, P => {
  let px0 = 85
  let px1 = 740
  let py0 = 25
  let py1 = 540
  let x(v) = px0 + v / 25.5 * (px1 - px0)
  let y(v) = py1 - v / 5.2 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(5), x(10), x(15), x(20), x(25)), yg: (y(0), y(1), y(2), y(3), y(4), y(5)))
  for (name, m, col) in alphas {
    let pts = ()
    for k in range(0, 101) {
      let v = k * 24.0 / 100
      pts.push((x(v), y(m * calc.pow(v / 24.0, 0.68))))
    }
    ln(P, pts, paint: col, sw: 1.6pt)
  }
  for v in (0, 5, 10, 15, 20, 25) { t(P, x(v), py1 + 16, str(v), size: 10pt, anchor: "center") }
  for v in (0, 1, 2, 3, 4, 5) { t(P, px0 - 10, y(v), str(v), size: 10pt, anchor: "end") }
  t(P, 410, 615, "x", size: 12pt, anchor: "center")
  t(P, 22, 280, "y", size: 12pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 790
  let ly = 170
  t(P, lx, ly - 24, "α", size: 12pt, anchor: "start")
  for (i, (name, m, col)) in alphas.enumerate() {
    let yy = ly + i * 38
    box(P, lx, yy, lx + 46, yy + 24, fill: rgb("#F2F2F2"), paint: none)
    seg(P, lx + 2, yy + 12, lx + 44, yy + 12, paint: col, sw: 1.6pt)
    t(P, lx + 56, yy + 18, name, size: 9pt, anchor: "start")
  }
}, size: 8pt)
