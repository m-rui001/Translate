// 图 14.3：单弛豫过程的衰减（实线，左轴）与声速（虚线，右轴）随归一化频率 ωτ_R 的变化
#set page(width: 14cm, height: 9.88cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 741
#let H = 523
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// x 对数轴：1e-2 @ x=85 → 1e+2 @ x=700（每十倍频程 153.75 px）
#let fx(e) = 85 + (e + 2) * 153.75
// 左轴衰减：0.0 @ y=445 → 0.6 @ y=28
#let fya(v) = 445 - v / 0.6 * 417
// 右轴声速：340 @ y=445 → 380 @ y=28
#let fys(v) = 445 - (v - 340) / 40 * 417

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(85, 445), P(700, 445), stroke: 1.8pt + ink)
  draw.line(P(85, 445), P(85, 28), stroke: 1.8pt + ink)
  draw.line(P(700, 445), P(700, 28), stroke: 1.8pt + ink)
  // 左轴刻度
  for k in range(0, 7) {
    let y = fya(k * 0.1)
    draw.line(P(85, y), P(96, y), stroke: 1.4pt + ink)
    draw.content(P(74, y), anchor: "east", text(size: 12pt, fill: ink)[0.#k])
  }
  // 右轴刻度
  for k in range(0, 5) {
    let y = fys(340 + k * 10)
    draw.line(P(700, y), P(711, y), stroke: 1.4pt + ink)
    draw.content(P(722, y), anchor: "west", text(size: 12pt, fill: ink)[#(340 + k * 10)])
  }
  // 横轴刻度
  let xl = (("1.E-02", -2), ("1.E-01", -1), ("1.E+00", 0), ("1.E+01", 1), ("1.E+02", 2))
  for (s, e) in xl {
    let x = fx(e)
    draw.line(P(x, 445), P(x, 456), stroke: 1.4pt + ink)
    draw.content(P(x, 478), anchor: "center", text(size: 12pt, fill: ink)[#s])
  }
  // 衰减曲线（实线）：0.55 * 2u/(1+u^2)
  let att = range(0, 401).map(i => {
    let e = -2 + i / 100
    let uu = calc.pow(10, e)
    let v = 0.55 * 2 * uu / (1 + uu * uu)
    P(fx(e), fya(v))
  })
  draw.line(..att, stroke: 2.4pt + ink)
  // 声速曲线（虚线）：360 + 17*tanh(1.4*log10 u)
  let spd = range(0, 401).map(i => {
    let e = -2 + i / 100
    let v = 360 + 17 * calc.tanh(1.4 * e)
    P(fx(e), fys(v))
  })
  draw.line(..spd, stroke: (paint: ink, thickness: 2.2pt, dash: (10pt, 6pt)))

  // 图例
  draw.line(P(115, 65), P(205, 65), stroke: 2.4pt + ink)
  draw.content(P(218, 65), anchor: "west", text(size: 13pt, fill: ink)[衰减])
  draw.line(P(115, 95), P(205, 95), stroke: (paint: ink, thickness: 2.2pt, dash: (10pt, 6pt)))
  draw.content(P(218, 95), anchor: "west", text(size: 13pt, fill: ink)[速度])

  // 轴标题
  draw.content(P(28, 235), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[每波长衰减  [$alpha lambda$]]))
  draw.content(P(726, 235), anchor: "center", text(size: 13pt, fill: ink, rotate(90deg, reflow: true)[声速 [m/s]]))
  draw.content(P(395, 512), anchor: "center", text(size: 13pt, fill: ink)[归一化频率  [$omega tau_R$]])
})
