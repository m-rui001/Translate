// 图 13.2 历史剂量-反应曲线：群体产生反应的比例随接收声暴露级（dB re 1 µPa）的变化；虚线为齿鲸/鳍足类，实线为须鲸类
#set page(width: 10cm, height: 7.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 563
#let H = 449
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 78
  let x1 = 540
  let y0 = 34
  let y1 = 380
  // x 130..200 dB；y 0..1
  let fx(v) = x0 + (v - 130) / 70 * (x1 - x0)
  let fy(v) = y1 - v * (y1 - y0)
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.3pt + luma(215))
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 9, fy(v)), anchor: "east", text(size: 7.4pt, fill: ink)[#v])
  }
  for v in (130, 140, 150, 160, 170, 180, 190, 200) {
    draw.line(P(fx(v), y1), P(fx(v), y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(fx(v), y1 + 16), anchor: "center", text(size: 7.4pt, fill: ink)[#v])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.9pt + ink)
  draw.content(P((x0 + x1) / 2, y1 + 44), anchor: "center", text(size: 9pt, fill: ink)[received SPL [dB re 1 µPa]])
  draw.content(P(24, (y0 + y1) / 2), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[种群响应比例（%）]))
  // 曲线：logistic，50% 在 168（虚线）和 172（实线）
  let sig(v, mid, k) = 1 / (1 + calc.exp(-k * (v - mid)))
  let c1 = ()
  let c2 = ()
  for i in range(0, 141) {
    let v = 130 + i / 2
    c1.push(P(fx(v), fy(sig(v, 166, 0.32))))
    c2.push(P(fx(v), fy(sig(v, 169, 0.28))))
  }
  draw.line(..c1, stroke: (paint: ink, thickness: 1.4pt, dash: (5pt, 3pt)))
  draw.line(..c2, stroke: 1.8pt + ink)
  // 图例
  draw.line(P(280, 60), P(334, 60), stroke: (paint: ink, thickness: 1.3pt, dash: (5pt, 3pt)))
  draw.content(P(342, 60), anchor: "west", text(size: 7.4pt, fill: ink)[齿鲸、鳍足类])
  draw.line(P(280, 82), P(334, 82), stroke: 1.6pt + ink)
  draw.content(P(342, 82), anchor: "west", text(size: 7.4pt, fill: ink)[须鲸类])
})
