// 图 8.25 两段回波定位脉冲的波形（左）、频谱（中）与入射角度关系（右）；(a)(b) 两组
#set page(width: 9cm, height: 14.26cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 982
#let H = 1556
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let gl = luma(215)
#let blue = rgb("#3a5fa8")

// 单组面板：左波形、中频谱、右蝙蝠头+角度
#let group(oy, h, label, seed, fmax) = {
  // 外框范围：x 40..940
  let y0 = oy + 24
  let y1 = oy + h - 30
  // ---- 左：波形 ----
  let wx0 = 60
  let wx1 = 300
  draw.rect(P(wx0, y0), P(wx1, y1), fill: white, stroke: 0.8pt + ink)
  let ym = (y0 + y1) / 2
  let p1 = ()
  for i in range(0, 260) {
    let t = i / 259
    let env = calc.exp(-calc.pow((t - 0.35) / 0.10, 2)) * 0.9 + 0.18 * calc.exp(-calc.pow((t - 0.62) / 0.12, 2))
    let v = env * calc.sin(t * 70 + seed) * (0.6 + 0.4 * calc.sin(t * 13 + seed))
    p1.push(P(wx0 + 6 + t * (wx1 - wx0 - 12), ym - v * (y1 - y0) * 0.40))
  }
  draw.line(..p1, stroke: 0.8pt + ink)
  // ---- 中：频谱 ----
  let sx0 = 390
  let sx1 = 650
  draw.rect(P(sx0, y0), P(sx1, y1), fill: white, stroke: 0.8pt + ink)
  // 灰色阴影带（频率范围）
  draw.rect(P(sx0 + 2, y0 + (y1 - y0) * 0.34), P(sx0 + (sx1 - sx0) * 0.42, y0 + (y1 - y0) * 0.62), fill: luma(215), stroke: none)
  // 锯齿状谱线
  let sp = ()
  for i in range(0, 180) {
    let t = i / 179
    let f = t * 1.0
    let v = calc.exp(-calc.pow((f - 0.36) / 0.11, 2)) * 0.80 + 0.35 * calc.exp(-calc.pow((f - 0.72) / 0.14, 2)) + 0.12 * calc.sin(i * 2.3 + seed)
    v += 0.06 * calc.abs(calc.sin(i * 1.1 + seed))
    sp.push(P(sx0 + 6 + t * (sx1 - sx0 - 12), y1 - 8 - calc.max(0, v) * (y1 - y0 - 18)))
  }
  draw.line(..sp, stroke: 0.9pt + ink)
  // ---- 右：蝙蝠头部与角度示意 ----
  let bx = 790
  let by = oy + h * 0.46
  // 头部圆
  draw.circle(P(bx, by), radius: 46 * u, fill: luma(225), stroke: 1.2pt + ink)
  // 两耳（尖三角形）
  draw.line(..(P(bx - 44, by - 20), P(bx - 58, by - 82), P(bx - 14, by - 40)), close: true, fill: luma(200), stroke: 1.2pt + ink)
  draw.line(..(P(bx + 44, by - 20), P(bx + 58, by - 82), P(bx + 14, by - 40)), close: true, fill: luma(200), stroke: 1.2pt + ink)
  // 口/鼻
  draw.line(P(bx, by - 6), P(bx, by + 14), stroke: 1.4pt + ink)
  // 声波弧线（左下方）
  for r in (44, 62, 80) {
    let pts = ()
    for k in range(0, 21) {
      let a = (-150 + k * 3) * 1deg
      pts.push(P(bx + calc.cos(a) * r, by + calc.sin(a) * r))
    }
    draw.line(..pts, stroke: 1.6pt + blue)
  }
  // 入射角标注
  draw.line(P(bx - 40, by + 40), P(bx - 112, by + 96), stroke: 0.8pt + ink)
  draw.content(P(bx - 120, by + 108), anchor: "east", text(size: 11pt, fill: ink)[θ])
  // 标签
  draw.content(P(56, oy + 24), anchor: "west", text(size: 13pt, fill: ink)[#label])
  // 坐标标签
  draw.content(P(180, y1 + 26), anchor: "center", text(size: 10pt, fill: ink)[时间（ms）])
  draw.content(P(520, y1 + 26), anchor: "center", text(size: 10pt, fill: ink)[频率（kHz）])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  group(0, 770, "a)", 1.0, 1.0)
  group(780, 770, "b)", 2.6, 1.0)
  // 共同的 y 轴标注
  draw.content(P(20, 400), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[相对振幅]))
  draw.content(P(20, 1180), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[相对振幅]))
})
