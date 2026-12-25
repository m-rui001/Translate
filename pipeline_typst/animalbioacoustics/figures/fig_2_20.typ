// 图 2.20 深海声学记录仪锚系系泊结构示意图（不按比例）
#set page(width: 10.5cm, height: 11.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 550
#let H = 583
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let line-grey = luma(120)

// 左侧文字+水平引线
#let lbl(x, y, lines, tx0: 120) = {
  draw.line(P(x, y), P(tx0, y), stroke: 0.7pt + line-grey)
  for (i, ln) in lines.enumerate() {
    draw.content(P(x - 6, y + (i - (lines.len() - 1) / 2) * 14), anchor: "east", text(size: 7.2pt, fill: ink)[#ln])
  }
}

// 双向尺寸箭头（竖直）
#let dimy(x, y0, y1, label) = {
  draw.line(P(x, y0), P(x, y1), stroke: 0.6pt + ink)
  draw.line(..(P(x, y0), P(x - 4, y0 + 8), P(x + 4, y0 + 8)), close: true, fill: ink, stroke: none)
  draw.line(..(P(x, y1), P(x - 4, y1 - 8), P(x + 4, y1 - 8)), close: true, fill: ink, stroke: none)
  draw.content(P(x + 12, (y0 + y1) / 2), anchor: "west", text(size: 7.2pt, fill: ink)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 右侧主体：从上到下 =====
  // 顶部水听器（细长圆柱）
  draw.rect(P(430, 22), P(456, 82), fill: luma(240), stroke: 1.0pt + ink)
  draw.line(P(430, 30), P(456, 30), stroke: 0.7pt + ink)

  // 玻璃球（八边形轮廓）
  draw.line(..(P(390, 76), P(494, 76), P(505, 104), P(505, 144), P(478, 178), P(408, 178), P(380, 144), P(380, 104)), close: true, fill: white, stroke: 1.2pt + ink)
  // 赤道线
  draw.line(P(362, 111), P(522, 111), stroke: 1.0pt + ink)
  // 球内电子舱斜线
  draw.line(P(408, 178), P(430, 168), stroke: 0.7pt + ink)
  draw.line(P(478, 178), P(456, 168), stroke: 0.7pt + ink)

  // 吊索（下部汇聚到配重）
  draw.line(P(410, 180), P(443, 205), stroke: 0.8pt + ink)
  draw.line(P(478, 180), P(443, 205), stroke: 0.8pt + ink)
  // 配重块
  draw.rect(P(429, 204), P(457, 228), fill: luma(180), stroke: 1.0pt + ink)

  // 系泊缆（虚线）
  draw.line(P(443, 228), P(443, 300), stroke: (paint: ink, thickness: 1.0pt, dash: (5pt, 3pt)))
  // 浮球（椭圆）
  let ell(cx, cy, rx, ry, fill: white, stroke: 1.0pt + ink) = {
    let pts = range(36).map(i => {
      let a = i * 10deg
      P(cx + calc.cos(a) * rx, cy + calc.sin(a) * ry)
    })
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  ell(443, 300, 15, 30)
  // 系泊缆下段
  draw.line(P(443, 330), P(443, 378), stroke: (paint: ink, thickness: 1.0pt, dash: (5pt, 3pt)))
  // 释放器（小圆柱）
  draw.rect(P(434, 378), P(452, 428), fill: luma(230), stroke: 1.0pt + ink)
  // 锚缆
  draw.line(P(443, 428), P(443, 504), stroke: (paint: ink, thickness: 1.0pt, dash: (5pt, 3pt)))
  // 锚（水平长方体）
  draw.rect(P(392, 500), P(494, 522), fill: luma(240), stroke: 1.2pt + ink)

  // ===== 左侧标注 =====
  lbl(350, 46, ([HTI-92-WB 水听器],), tx0: 345)
  lbl(340, 105, ([17 英寸 Vitrovex 玻璃球], [内装 Rockhopper 电子设备], [5580 Wh 一次锂电池组], [约 7.0 kg 浮力]), tx0: 345)
  lbl(340, 207, ([吊索，9.5 mm 聚丙烯], [2.5 kg 铅配重]), tx0: 345)
  lbl(340, 262, ([系泊缆，7.0 mm Spectra],), tx0: 345)
  lbl(340, 300, ([DeepWater 浮力浮体], [3.6 kg 浮力]), tx0: 345)
  lbl(340, 355, ([系泊缆，9.5 mm Spectra],), tx0: 345)
  lbl(340, 402, ([Edgetech PORT MFE 释放器], [约 2.7 kg 浮力]), tx0: 345)
  lbl(340, 466, ([锚缆，316 不锈钢],), tx0: 345)
  lbl(340, 511, ([60 kg anchor, cast iron],), tx0: 345)

  // ===== 右侧尺寸 =====
  dimy(523, 230, 330, [5 m])
  dimy(523, 332, 378, [1 m])
  dimy(523, 430, 500, [4 m])

  // 底部说明
  draw.content(P(28, 558), anchor: "west", text(size: 7.0pt, style: "italic", fill: ink)[注：未按比例；所有部件额定深度 3500 m])
})
