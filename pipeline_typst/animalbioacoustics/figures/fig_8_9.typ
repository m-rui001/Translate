// 图 8.9 多道波形与 TK 能量的高斯/Gabor 拟合（上下两面板）
#set page(width: 10cm, height: 7.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 558
#let H = 395
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let grey = luma(180)
#let gl = luma(210)
#let green = rgb("#2a9a4a")
#let red = rgb("#d03020")

// 高斯/拟合曲线
#let gauss(x, c, w) = calc.exp(-calc.pow((x - c) / w, 2))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 上：Normalized Amplitude ============
  let x0 = 48
  let x1 = 548
  let y0 = 8
  let y1 = 186
  // 映射：样点 -7..7；幅度 -1..1
  let fx(s) = x0 + (s + 7) / 14 * (x1 - x0)
  let fy(v) = (y0 + y1) / 2 - v / 1.1 * (y1 - y0) / 2
  // 网格
  for v in (-1, 0, 1) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.4pt + gl)
    draw.content(P(x0 - 8, fy(v)), anchor: "east", text(size: 10pt, fill: ink)[#v])
  }
  draw.content(P(16, (y0 + y1) / 2), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[Normalized Amplitude]))
  // 灰色多道波形（确定性生成）
  for k in range(0, 26) {
    let pts = ()
    let amp = 0.35 + calc.rem(calc.abs(calc.sin(k * 1.7)) * 0.5, 0.45)
    for i in range(0, 121) {
      let s = -7 + i * 14 / 120
      let main = gauss(s, 0, 1.9)
      let dip = -0.05 - 0.30 * gauss(s, -2.7, 0.9) - 0.30 * gauss(s, 2.7, 0.9)
      let v = amp * main * (1 - 0.15 * gauss(s, 0, 0.7)) + dip * (0.7 + 0.05 * calc.sin(k))
      v += 0.02 * calc.sin(i * 0.5 + k)
      pts.push(P(fx(s), fy(v)))
    }
    draw.line(..pts, stroke: 0.7pt + luma(160).transparentize(45%))
  }
  // 绿色高斯包络
  let pe = ()
  for i in range(0, 121) {
    let s = -7 + i * 14 / 120
    pe.push(P(fx(s), fy(1.02 * gauss(s, 0, 2.55))))
  }
  draw.line(..pe, stroke: 1.8pt + green)
  // 红色 Gabor 拟合
  let pf = ()
  for i in range(0, 121) {
    let s = -7 + i * 14 / 120
    let v = 1.02 * gauss(s, 0, 1.15) - 0.32 * gauss(s, -2.6, 0.55) - 0.32 * gauss(s, 2.6, 0.55)
    pf.push(P(fx(s), fy(v)))
  }
  draw.line(..pf, stroke: 1.8pt + red)
  // 图例
  draw.rect(P(196, 152), P(468, 182), fill: white, stroke: 0.6pt + ink)
  draw.line(P(206, 167), P(236, 167), stroke: 1.0pt + luma(150))
  draw.content(P(242, 167), anchor: "west", text(size: 9pt, fill: ink)[Waveforms])
  draw.line(P(312, 167), P(342, 167), stroke: 1.6pt + green)
  draw.content(P(348, 167), anchor: "west", text(size: 9pt, fill: ink)[Gaussian Envelope])
  draw.line(P(300, 183), P(330, 183), stroke: 1.6pt + red)
  // 图例第二行（放在框外下方）
  draw.content(P(336, 196), anchor: "west", text(size: 9pt, fill: ink)[Gabor Fit])
  // 刻度
  for s in (-6, -4, -2, 0, 2, 4, 6) {
    draw.line(P(fx(s), y1), P(fx(s), y1 + 4), stroke: 0.6pt + ink)
  }

  // ============ 下：TK Energy ============
  let by0 = 214
  let by1 = 386
  let by(v) = by1 - v / 1.15 * (by1 - by0)
  for v in (0, 1) {
    draw.line(P(x0, by(v)), P(x1, by(v)), stroke: 0.5pt + gl)
    draw.line(P(x0, by(v)), P(x0 - 4, by(v)), stroke: 0.6pt + ink)
    draw.content(P(x0 - 8, by(v)), anchor: "east", text(size: 10pt, fill: ink)[#v])
  }
  draw.content(P(16, (by0 + by1) / 2), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[TK Energy]))
  // 灰色 TKEO 输出
  for k in range(0, 22) {
    let pts = ()
    let amp = 0.72 + calc.rem(calc.abs(calc.sin(k * 2.1)) * 0.5, 0.35)
    for i in range(0, 121) {
      let s = -7 + i * 14 / 120
      let v = amp * gauss(s, 0.1, 1.7) + 0.12 * gauss(s, 1.6, 0.7) + 0.015 * calc.sin(i * 0.8 + k)
      pts.push(P(fx(s), by(calc.max(0, v))))
    }
    draw.line(..pts, stroke: 0.7pt + luma(150).transparentize(45%))
  }
  // 红色高斯拟合
  let pk = ()
  for i in range(0, 121) {
    let s = -7 + i * 14 / 120
    let v = 0.80 * gauss(s, 0.15, 1.85) + 0.10 * gauss(s, 1.7, 0.9)
    pk.push(P(fx(s), by(v)))
  }
  draw.line(..pk, stroke: 1.9pt + red)
  // 图例
  draw.rect(P(376, by0 + 8), P(544, by0 + 60), fill: white, stroke: 0.6pt + ink)
  draw.line(P(386, by0 + 24), P(416, by0 + 24), stroke: 1.0pt + luma(150))
  draw.content(P(422, by0 + 24), anchor: "west", text(size: 9pt, fill: ink)[TKEO Outputs])
  draw.line(P(386, by0 + 46), P(416, by0 + 46), stroke: 1.6pt + red)
  draw.content(P(422, by0 + 46), anchor: "west", text(size: 9pt, fill: ink)[Gaussian Fit])
  // x 轴刻度与标签
  for s in (-6, -4, -2, 0, 2, 4, 6) {
    draw.line(P(fx(s), by1), P(fx(s), by1 + 4), stroke: 0.6pt + ink)
    draw.content(P(fx(s), by1 + 16), anchor: "center", text(size: 9.4pt, fill: ink)[#s])
  }
  draw.content(P((x0 + x1) / 2, by1 + 34), anchor: "center", text(size: 11pt, fill: ink)[Sample Index])
})
