// ============================================================
// 图 14.2 随机效应荟萃分析的功效曲线（每项研究 n=50）
// 原图：ch14_ch14-0075_0_power-1.png（960×768）
// 绿/红/蓝三组曲线分别对应 θ = 0.3 / 0.2 / 0.1（组内颜色深浅表示异质性）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 960
#let H = 768
#let k = kit(W, H, wcm: 10.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 10.5cm, height: 10.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let px(n) = 115 + (n - 1) / 49 * 815
#let py(v) = 660 - v * 565

#let curves = (
  (rgb("#20e060"), 0.20, 0.0), (rgb("#20b050"), 0.12, 0.0), (rgb("#108040"), 0.075, 0.0),
  (rgb("#f04040"), 0.08, 0.0), (rgb("#c02020"), 0.05, 0.0), (rgb("#801010"), 0.035, 0.0),
)
#let blues = ((rgb("#4080f0"), 0.46), (rgb("#3060c0"), 0.39), (rgb("#20408f"), 0.32))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 0.80 点线 ----
  draw.line(P(116, py(0.80)), P(930, py(0.80)), stroke: st(ink, 1.0pt), dash: (1.2pt, 4pt))

  // ---- gaussian 形状曲线 ----
  for (col, a, _) in curves {
    let pts = range(0, 160).map(i => {
      let n = 1 + i * 49 / 159
      let v = 1 - calc.exp(-a * (n - 1))
      (px(n), py(v))
    })
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(col, 2.2pt))
  }
  // ---- θ = 0.1 三条较平缓曲线 ----
  for (col, amp) in blues {
    let pts = range(0, 160).map(i => {
      let n = 1 + i * 49 / 159
      let t = (n - 1) / 49
      let v = 0.05 + amp * calc.pow(t, 0.85)
      (px(n), py(v))
    })
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(col, 2.2pt))
  }

  // ---- 坐标轴 ----
  ln((115, 20), (115, 662), stroke: st(ink, 1.4pt))
  ln((115, 660), (932, 660), stroke: st(ink, 1.4pt))
  for (n, lab) in ((1, "1"), (10, "10"), (20, "20"), (30, "30"), (40, "40"), (50, "50")) {
    ln((px(n), 660), (px(n), 668), stroke: st(ink, 1.1pt))
    txt(px(n), 690, lab, size: 15pt)
  }
  for (v, lab) in ((0.25, "25%"), (0.50, "50%"), (0.75, "75%"), (1.00, "100%")) {
    ln((105, py(v)), (115, py(v)), stroke: st(ink, 1.1pt))
    txt(92, py(v), lab, size: 14pt, anchor: "east")
  }
  txt(30, 340, [Power], size: 17pt, angle: -90deg)
  txt(520, 742, [Number of Studies], size: 17pt)

  // ---- θ 数值标签 ----
  txt(150, 120, [$theta = 0.3$], size: 18pt, anchor: "west")
  txt(470, 300, [$theta = 0.2$], size: 18pt, anchor: "west")
  txt(380, 595, [$theta = 0.1$], size: 18pt, anchor: "west")
})
