// 图 4.x —— ChIP-seq 读段计数的对数纵轴直方图（原图 640×640，ggplot 风格）
// 绿色柱；x=tagCount（0–60），y=count（对数刻度 1e+01..1e+05）；从 0 附近的 1e5 指数衰减到 50 附近的 1e1。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 8.5 / W
#let log10_time(h) = calc.log(h) / calc.ln(10)
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 82
  let px1 = 620
  let py0 = 25
  let py1 = 545
  let x(v) = px0 + v / 62 * (px1 - px0)
  let y(v) = py1 - v / 5.4 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(20), x(40), x(60)), yg: (y(1), y(2), y(3), y(4), y(5)))
  for k in range(140) {
    let v = k * 0.42
    let lh = 5.02 - 0.115 * v - 0.0016 * v * v
    let h = calc.pow(10, calc.max(0.8, lh) + (rnd(k) - 0.5) * 0.5)
    if h > 10 {
      box(P, x(v), y(log10_time(h)), x(v + 0.42) - 0.4, y(1), fill: rgb("#2FA82F"), paint: none)
    }
  }
  for v in (0, 20, 40, 60) { t(P, x(v), py1 + 18, str(v), size: 10pt, anchor: "center") }
  for v in (1, 3, 5) {
    t(P, px0 - 10, y(v), if v == 1 { "1e+01" } else if v == 3 { "1e+03" } else { "1e+05" }, size: 9pt, anchor: "end")
  }
  t(P, 350, 625, "tagCount", size: 12pt, anchor: "center")
  t(P, 20, 285, "计数", size: 12pt, anchor: "center", rot: 90deg)
}, size: 8pt)
