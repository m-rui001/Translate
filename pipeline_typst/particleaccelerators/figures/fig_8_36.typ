// 图 8.36  不同动量偏移/色散系数 k 下 |Y|max 随 Turn 的演化（紫、绿、蓝三组曲线）
// 原图 1063×751 px，matplotlib 风格曲线 + 顶部图例
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.89cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Noto Sans SC"), size: 9pt)
#let W = 1063
#let H = 751
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let pur = rgb("#9b30d0")
#let grn = rgb("#40a040")
#let blu = rgb("#2050d0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 90
  let x1 = 1020
  let y0 = 40
  let y1 = 650
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(t) = x0 + (t - 100) / 800 * (x1 - x0)
  let ym(v) = y1 - v / 12000 * (y1 - y0)
  for i in range(1, 9) {
    draw.line(P(xm(i * 100), y1), P(xm(i * 100), y1 + 7), stroke: 0.7pt)
    draw.content(P(xm(i * 100), y1 + 22), anchor: "center", text(size: 9pt)[#(i * 100)])
  }
  for i in range(0, 6) {
    draw.line(P(x0, ym(i * 2000)), P(x0 - 7, ym(i * 2000)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(i * 2000)), anchor: "east", text(size: 9pt)[#(i * 2000)])
  }
  // 三条曲线：|Y|max 随圈数下降后趋于平台
  let c1 = range(0, 260).map(i => {
    let t = 100 + i / 259 * 790
    let v = 11500 * (0.35 + 0.65 * calc.exp(-(t - 100) / 280)) + 250 * calc.sin(t * 0.09)
    P(xm(t), ym(v))
  })
  draw.line(..c1, stroke: (paint: pur, thickness: 1.6pt))
  let c2 = range(0, 260).map(i => {
    let t = 100 + i / 259 * 790
    let v = 9000 * (0.28 + 0.72 * calc.exp(-(t - 100) / 220)) + 200 * calc.sin(t * 0.11)
    P(xm(t), ym(v))
  })
  draw.line(..c2, stroke: (paint: grn, thickness: 1.6pt))
  // 蓝色带方块
  let c3 = range(0, 40).map(i => {
    let t = 100 + i / 39 * 790
    let v = 7800 * (0.2 + 0.8 * calc.exp(-(t - 100) / 180))
    P(xm(t), ym(v))
  })
  draw.line(..c3, stroke: (paint: blu, thickness: 1.4pt))
  for i in range(0, 40) {
    let t = 100 + i / 39 * 790
    let v = 7800 * (0.2 + 0.8 * calc.exp(-(t - 100) / 180))
    draw.rect(P(xm(t) - 5, ym(v) - 5), P(xm(t) + 5, ym(v) + 5), fill: blu, stroke: none)
  }
  // 图例
  draw.line(P(x0 + 350, y0 - 20), P(x0 + 400, y0 - 20), stroke: (paint: pur, thickness: 1.5pt))
  draw.content(P(x0 + 410, y0 - 20), anchor: "west", text(size: 9pt)[k = 0.0002])
  draw.line(P(x0 + 530, y0 - 20), P(x0 + 580, y0 - 20), stroke: (paint: grn, thickness: 1.5pt))
  draw.content(P(x0 + 590, y0 - 20), anchor: "west", text(size: 9pt)[k = 0.0003])
  draw.rect(P(x0 + 720, y0 - 28), P(x0 + 730, y0 - 12), fill: blu, stroke: none)
  draw.line(P(x0 + 710, y0 - 20), P(x0 + 740, y0 - 20), stroke: (paint: blu, thickness: 1.4pt))
  draw.content(P(x0 + 750, y0 - 20), anchor: "west", text(size: 9pt)[k = 0.0005])
  draw.content(P(550, 700), anchor: "center", text(size: 11pt)[圈数])
  draw.content(P(30, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[$abs(Y)_("max")$ (mm)]))
})
