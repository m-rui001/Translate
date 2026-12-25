// 图 8.4 四段鸣声的灰度声谱图（a-d），示基频谐波结构
#set page(width: 10.5cm, height: 12.73cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1129
#let H = 1369
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

// 灰噪声背景
#let noisebg(x0, y0, x1, y1, seed) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(232), stroke: none)
  for i in range(900) {
    let x = x0 + calc.rem(calc.abs(calc.sin(i * 12.9898 + seed) * 437) * 1.0, x1 - x0 - 4)
    let y = y0 + calc.rem(calc.abs(calc.sin(i * 78.233 + seed) * 437) * 1.0, y1 - y0 - 4)
    let g = calc.floor(190 + calc.abs(calc.sin(i * 3.7)) * 55)
    draw.line(P(x, y), P(x + 5, y + calc.sin(i) * 1.5), stroke: 1.6pt + luma(g))
  }
}

// 面板
#let panel(x0, y0, x1, y1, label, seed, harmonics, sweep) = {
  noisebg(x0, y0, x1, y1, seed)
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.4pt + luma(160))
  // 谐波带（沿时间变化的横向条带）
  for k in range(0, harmonics) {
    let base-y = y1 - 30 - k * (14 + 6 * seed)
    let pts = ()
    for i in range(0, 41) {
      let t = i / 40
      let x = x0 + 6 + t * (x1 - x0 - 12)
      let yy = base-y - (if sweep { 14 * calc.sin(t * 3 + k) } else { 6 * calc.sin(t * 5 + k * 0.6) }) - 4 * t
      pts.push(P(x, yy))
    }
    draw.line(..pts, stroke: 2.2pt + luma(60 + k * 8))
  }
  // 高频稀疏斜线
  for i in range(0, 30) {
    let x = x0 + 10 + calc.rem(i * 47 + seed * 13, x1 - x0 - 30)
    draw.line(P(x, y0 + 16), P(x + 18, y0 + 8), stroke: 1.4pt + luma(120))
  }
  // 标签
  draw.content(P(x0 + 18, y0 + 22), anchor: "west", text(size: 12pt, fill: ink)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let labels = ("a", "b", "c", "d")
  let sides = ("CBV", "CV", "CCH", "IV")
  let hs = (4, 5, 3, 4)
  for k in range(4) {
    let y0 = 20 + k * 337
    let y1 = y0 + 292
    panel(70, y0, 800, y1, labels.at(k), 1.2 + k * 1.9, hs.at(k), k == 2)
    // 右侧标注
    draw.content(P(830, (y0 + y1) / 2), anchor: "west", text(size: 13pt, fill: ink)[#sides.at(k)])
  }
  // 频率轴刻度（每图 0..2500）
  for k in range(4) {
    let y0 = 20 + k * 337
    let y1 = y0 + 292
    for (v, frac) in ((2500, 0.0), (2000, 0.2), (1500, 0.4), (1000, 0.6), (500, 0.8), (0, 1.0)) {
      draw.content(P(58, y0 + frac * 292), anchor: "east", text(size: 8pt, fill: ink)[#v])
    }
  }
  draw.content(P(26, 700), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[频率（Hz）]))
})
