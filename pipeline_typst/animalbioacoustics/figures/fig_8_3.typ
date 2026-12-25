// 图 8.3 三段声谱图 (a)(b)(c)：不同频率范围与时间尺度的鸣声结构
#set page(width: 13.5cm, height: 6.14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 968
#let H = 440
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#6a9ad0")

// 蓝色底声谱面板：白/浅蓝模式
#let sp(x0, y0, x1, y1, label, fmax, tmax, traces) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#3a5aa8"), stroke: 0.8pt + ink)
  // 中等亮度噪声横带
  for i in range(0, 170) {
    let x = x0 + 4 + calc.rem(calc.abs(calc.sin(i * 12.9898) * 437) * 1.0, x1 - x0 - 8)
    let y = y0 + 4 + calc.rem(calc.abs(calc.sin(i * 78.233)) * 437 * 1.0, y1 - y0 - 8)
    draw.line(P(x, y), P(x + 8, y + 1), stroke: 1.6pt + rgb("#9ab8e0").transparentize(55%))
  }
  let fx(t) = x0 + t / tmax * (x1 - x0)
  let fy(f) = y1 - f / fmax * (y1 - y0)
  for tr in traces {
    draw.line(..tr.map(((t, f)) => P(fx(t), fy(f))), stroke: 3.4pt + rgb("#e8f0ff"))
    draw.line(..tr.map(((t, f)) => P(fx(t), fy(f))), stroke: 1.4pt + white)
  }
  draw.content(P(x0 + x1 - 10, y0 + 18), anchor: "east", text(size: 13pt, weight: "bold", fill: white)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== a) =====
  let x0 = 66
  let x1 = 300
  let y0 = 26
  let y1 = 290
  sp(x0, y0, x1, y1, "a", 3500, 3.0, (
    ((0.40, 600), (0.55, 850), (0.70, 1250), (0.85, 1650), (1.00, 1950), (1.10, 1700)),
    ((1.30, 800), (1.45, 1050), (1.60, 1500), (1.75, 1900), (1.90, 2200), (2.00, 2000)),
    ((2.30, 700), (2.45, 950), (2.60, 1400), (2.75, 1800), (2.90, 2050), (2.98, 1900)),
  ))
  // 轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.9pt + ink)
  for f in (0, 1000, 2000, 3000) {
    let y = y1 - f / 3500 * (y1 - y0)
    draw.line(P(x0 - 5, y), P(x0, y), stroke: 0.7pt + ink)
    draw.content(P(x0 - 9, y), anchor: "east", text(size: 9pt, fill: ink)[#f])
  }
  for t in (0, 1, 2, 3) {
    let x = x0 + t / 3 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(x, y1 + 16), anchor: "center", text(size: 9pt, fill: ink)[#t])
  }
  draw.content(P(x0 - 40, (y0 + y1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[频率（Hz）]))
  draw.content(P((x0 + x1) / 2, y1 + 36), anchor: "center", text(size: 10pt, fill: ink)[时间（s）])

  // ===== b) =====
  let bx0 = 372
  let bx1 = 606
  sp(bx0, y0, bx1, y1, "b", 700, 30, (
    ((2, 220), (5, 230), (8, 260), (12, 250), (16, 230), (22, 240), (28, 235)),
    ((4, 330), (8, 350), (12, 340), (18, 355), (24, 340), (29, 350)),
    ((10, 480), (15, 500), (20, 520), (24, 500), (28, 510)),
  ))
  draw.line(P(bx0, y0), P(bx0, y1), stroke: 0.9pt + ink)
  draw.line(P(bx0, y1), P(bx1, y1), stroke: 0.9pt + ink)
  for f in (0, 200, 400, 600) {
    let y = y1 - f / 700 * (y1 - y0)
    draw.line(P(bx0 - 5, y), P(bx0, y), stroke: 0.7pt + ink)
    draw.content(P(bx0 - 9, y), anchor: "east", text(size: 9pt, fill: ink)[#f])
  }
  for t in (0, 10, 20, 30) {
    let x = bx0 + t / 30 * (bx1 - bx0)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(x, y1 + 16), anchor: "center", text(size: 9pt, fill: ink)[#t])
  }
  draw.content(P(bx0 - 40, (y0 + y1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[频率（Hz）]))
  draw.content(P((bx0 + bx1) / 2, y1 + 36), anchor: "center", text(size: 10pt, fill: ink)[时间（s）])

  // ===== c) =====
  let cx0 = 678
  let cx1 = 912
  sp(cx0, y0, cx1, y1, "c", 3500, 3.0, (
    ((0.30, 550), (0.55, 900), (0.80, 1500), (1.05, 2300), (1.25, 2900), (1.35, 2500)),
    ((1.45, 600), (1.65, 1000), (1.85, 1700), (2.05, 2500), (2.20, 3000), (2.30, 2600)),
    ((2.40, 550), (2.60, 950), (2.75, 1600), (2.90, 2400), (2.98, 2800)),
  ))
  draw.line(P(cx0, y0), P(cx0, y1), stroke: 0.9pt + ink)
  draw.line(P(cx0, y1), P(cx1, y1), stroke: 0.9pt + ink)
  for f in (0, 1000, 2000, 3000) {
    let y = y1 - f / 3500 * (y1 - y0)
    draw.line(P(cx0 - 5, y), P(cx0, y), stroke: 0.7pt + ink)
    draw.content(P(cx0 - 9, y), anchor: "east", text(size: 9pt, fill: ink)[#f])
  }
  for t in (0, 1, 2, 3) {
    let x = cx0 + t / 3 * (cx1 - cx0)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(x, y1 + 16), anchor: "center", text(size: 9pt, fill: ink)[#t])
  }
  draw.content(P(cx0 - 40, (y0 + y1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[频率（Hz）]))
  draw.content(P((cx0 + cx1) / 2, y1 + 36), anchor: "center", text(size: 10pt, fill: ink)[时间（s）])
})
