// 图 10.6 A、B、C 计权曲线（频率计权因子 vs 频率）
#set page(width: 12.8cm, height: 10.71cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 600
#let u = 12.8 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 频率→像素（10 Hz 对应 x=116，每十倍频程 172 px）
#let fx(f) = 116 + 172 * calc.log(f / 10, base: 10)
// dB→像素（0 dB 对应 y=86，每 dB 约 6.74 px）
#let gy(db) = 86 - 6.74 * db

// A 计权（dB）
#let aw(f) = {
  let f2 = f * f
  let ra = (12194 * 12194 * f2 * f2) / ((f2 + 20.6 * 20.6) * calc.sqrt((f2 + 107.7 * 107.7) * (f2 + 737.9 * 737.9)) * (f2 + 12194 * 12194))
  20 * calc.log(ra, base: 10) + 2.00
}
// B 计权（dB）
#let bw(f) = {
  let f2 = f * f
  let rb = (12194 * 12194 * f2) / ((f2 + 20.6 * 20.6) * calc.sqrt(f2 + 158.5 * 158.5) * (f2 + 12194 * 12194))
  20 * calc.log(rb, base: 10) + 0.17
}
// C 计权（dB）
#let cw(f) = {
  let f2 = f * f
  let rc = (12194 * 12194 * f2) / ((f2 + 20.6 * 20.6) * (f2 + 12194 * 12194))
  20 * calc.log(rc, base: 10) + 0.06
}
// 对数频率采样
#let curve(fn) = range(260).map(i => {
  let f = 10 * calc.pow(10, 3.3 * i / 259)
  P(fx(f), gy(fn(f)))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴（y 轴与 y=0 横轴、x 轴底边）
  draw.line(P(116, 15), P(116, 570), stroke: 1.2pt + ink)
  draw.line(P(116, 86), P(684, 86), stroke: 1.1pt + ink)
  draw.line(P(116, 570), P(684, 570), stroke: 1.2pt + ink)
  // y 刻度与标签
  for (v, lab) in ((10, "10"), (0, "0"), (-10, "−10"), (-20, "−20"), (-30, "−30"), (-40, "−40"), (-50, "−50"), (-60, "−60"), (-70, "−70")) {
    let y = gy(v)
    draw.line(P(108, y), P(116, y), stroke: 1.1pt + ink)
    draw.content(P(100, y), anchor: "east", text(size: 9.5pt)[#lab])
  }
  // x 刻度与标签
  for (f, lab) in ((10, "10"), (100, "100"), (1000, "1,000"), (10000, "10,000")) {
    let x = fx(f)
    draw.line(P(x, 86), P(x, 79), stroke: 1.1pt + ink)
    draw.line(P(x, 86), P(x, 93), stroke: 1.1pt + ink)
    draw.content(P(x, 62), anchor: "center", text(size: 9.5pt)[#lab])
  }
  // 轴标题
  draw.content(P(400, 22), anchor: "center", text(size: 11pt)[Frequency [Hz]])
  draw.content(P(28, 290), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[Frequency Weighting Factor [dB]]))
  // 三条计权曲线
  draw.line(..curve(aw), stroke: 1.6pt + ink)
  draw.line(..curve(bw), stroke: 1.4pt + ink, dash: "dashed")
  draw.line(..curve(cw), stroke: 1.4pt + ink, dash: "dotted")
  // 图例
  draw.line(P(370, 300), P(440, 300), stroke: 1.6pt + ink)
  draw.content(P(450, 300), anchor: "west", text(size: 11pt)[A-weight [dB]])
  draw.line(P(370, 395), P(440, 395), stroke: 1.4pt + ink, dash: "dashed")
  draw.content(P(450, 395), anchor: "west", text(size: 11pt)[B-weight [dB]])
  draw.line(P(370, 490), P(440, 490), stroke: 1.4pt + ink, dash: "loosely-dotted")
  draw.content(P(450, 490), anchor: "west", text(size: 11pt)[C-weight [dB]])
})
