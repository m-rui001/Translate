// 图 2.22 声学信号链：声压 p(t) → 麦克风与灵敏度 s → 电压 V1(t) → 放大器增益 g → V2(t) → 数字化系数 c → 数据 d(t)
#set page(width: 13.5cm, height: 4.17cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 784
#let H = 242
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let red = rgb("#d02020")
#let blue = rgb("#2a6fb0")

// 连线+实心箭头
#let harrow(x0, y0, x1, y1, thick: 1.6pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: thick + ink)
  draw.line(..(P(x1, y1), P(x1 - 13, y1 - 8), P(x1 - 13, y1 + 8)), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部数学标注
  draw.content(P(38, 30), anchor: "center", text(size: 13pt, style: "italic", fill: ink)[p(t)])
  draw.content(P(128, 26), anchor: "center", text(size: 13pt, fill: ink)[x #text(fill: red, style: "italic")[s]])
  draw.content(P(415, 26), anchor: "center", text(size: 13pt, fill: ink)[x #text(fill: red, style: "italic")[g]])
  draw.content(P(640, 26), anchor: "center", text(size: 13pt, fill: ink)[x #text(fill: red, style: "italic")[c] = d(t)])

  // 左侧：正弦输入波形框
  draw.rect(P(6, 78), P(96, 138), fill: white, stroke: 0.5pt + luma(150))
  let pts = ()
  for i in range(121) {
    let t = i / 120
    pts.push(P(6 + t * 90, 108 - 17 * calc.sin(t * 4 * 360deg)))
  }
  draw.line(..pts, stroke: 0.8pt + blue)

  // 麦克风图标（黑色）
  // 话筒头（胶囊形）
  let capsule(cx, cy, rx, ry) = {
    let ps = range(32).map(i => {
      let a = i * 11.25deg
      P(cx + calc.cos(a) * rx, cy + calc.sin(a) * ry)
    })
    draw.line(..ps, close: true, fill: ink, stroke: ink)
  }
  capsule(160, 92, 17, 30)
  draw.rect(P(143, 108), P(177, 148), fill: ink, stroke: ink)
  // 网格横条
  for i in range(5) {
    draw.line(P(151, 118 + i * 8), P(169, 118 + i * 8), stroke: 1.2pt + white)
  }
  // 支架
  draw.line(P(160, 148), P(160, 180), stroke: 3pt + ink)
  draw.line(P(132, 182), P(188, 182), stroke: 3pt + ink)

  // V1(t) 与箭头
  draw.content(P(275, 92), anchor: "center", text(size: 13pt, style: "italic", fill: ink)[V₁(t)])
  harrow(210, 108, 315, 108)

  // 放大器三角形
  draw.line(..(P(360, 62), P(360, 158), P(462, 110)), close: true, fill: ink, stroke: ink)

  // V2(t) 与箭头
  draw.content(P(535, 88), anchor: "center", text(size: 13pt, style: "italic", fill: ink)[V₂(t)])
  harrow(470, 108, 560, 108)

  // 笔记本电脑图标
  draw.rect(P(590, 84), P(700, 146), fill: white, stroke: 4pt + ink)
  draw.rect(P(602, 96), P(688, 134), fill: white, stroke: 1.5pt + ink)
  draw.line(P(585, 152), P(705, 152), stroke: 4pt + ink)
  draw.line(P(585, 152), P(705, 152), stroke: 1.5pt + white)
  draw.line(P(585, 146), P(705, 146), stroke: 3pt + ink)
  draw.line(P(585, 146), P(705, 146), stroke: 1pt + white)

  // 底部标注
  draw.content(P(126, 216), anchor: "center", text(size: 14pt, style: "italic", fill: ink)[RL])
  draw.content(P(160, 222), anchor: "center", text(size: 13pt, fill: ink)[+ #text(fill: red, style: "italic")[S]])
  draw.content(P(415, 216), anchor: "center", text(size: 13pt, fill: ink)[+ #text(fill: red, style: "italic")[G]])
  draw.content(P(650, 216), anchor: "center", text(size: 13pt, fill: ink)[+ #text(fill: red, style: "italic")[C] = D])
})
