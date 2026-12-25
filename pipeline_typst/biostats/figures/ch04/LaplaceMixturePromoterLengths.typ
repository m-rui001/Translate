// 图 4.x —— 启动子长度的混合分布直方图（原图 1028×864，R base 风格）
// 灰色柱 + 白底；x 为长度（0–2000），y=频数；峰值约在 350–450，长尾延伸至 2000；标注 median=455。
#import "/figures/_vec_common.typ": *
#let W = 1028
#let H = 864
#let u = 9 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 118
  let px1 = 990
  let py0 = 45
  let py1 = 760
  let x(v) = px0 + v / 2050 * (px1 - px0)
  let y(v) = py1 - v / 700 * (py1 - py0)
  // 柱（分箱宽约 22）
  for k in range(150) {
    let v = k * 14
    // 对数正态样混合：主峰 350，次峰 650，长尾
    let h = 600 * calc.exp(-0.5 * calc.pow((calc.ln(v + 60) - calc.ln(360)) / 0.42, 2)) + 80 * calc.exp(-0.5 * calc.pow((calc.ln(v + 60) - calc.ln(780)) / 0.7, 2))
    h *= 0.85 + 0.3 * rnd(k)
    if h > 3 {
      let st = if calc.rem(k, 2) == 0 { rgb("#888888") } else { rgb("#777777") }
      box(P, x(v), y(h), x(v + 14) - 1.2, y(0), fill: st, paint: rgb("#555555"), sw: 0.4pt)
    }
  }
  // 坐标轴
  seg(P, px0, py1, px1, py1, paint: black, sw: 1.2pt)
  seg(P, px0, py1, px0, py0, paint: black, sw: 1.2pt)
  for v in (0, 500, 1000, 1500, 2000) {
    seg(P, x(v), py1, x(v), py1 + 9, paint: black, sw: 1pt)
    t(P, x(v), py1 + 28, str(v), size: 15pt, anchor: "center")
  }
  for v in (0, 200, 400, 600) {
    seg(P, px0, y(v), px0 - 9, y(v), paint: black, sw: 1pt)
    t(P, px0 - 14, y(v), str(v), size: 15pt, anchor: "end")
  }
  t(P, 552, 820, "promoter lengths", size: 17pt, anchor: "center")
  t(P, 42, 400, "频数", size: 17pt, anchor: "center", rot: 90deg)
  // 中位数标注
  t(P, 660, 560, "median=455", size: 16pt, anchor: "start")
}, size: 8pt, font: ("Times New Roman", "Noto Serif SC"))
