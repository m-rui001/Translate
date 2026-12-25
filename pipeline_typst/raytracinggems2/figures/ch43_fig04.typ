// ============================================================
// 图 43-4：全局/粗/细局部上界与实际介质对比（849×267 像素）
// 三个子图：绿色为 Real Medium（实际密度），灰色为 Fictitious
// Medium（阶梯状上界）；下方为图例与绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 267pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gfill = rgb(190, 215, 120)
#let gline = rgb(110, 150, 40)
#let grayf = rgb(225, 225, 225)

// 密度曲线（归一化 t∈[0,1] → 像素）
#let dens(t) = {
  // 由原图量取的分段形状（t 在 0..1，返回高度比例 0..1）
  if t < 0.10 { 0.92 - 0.10 * (t / 0.10) }
  else if t < 0.30 { 0.82 - 0.75 * ((t - 0.10) / 0.20) }
  else if t < 0.42 { 0.07 + 0.10 * ((t - 0.30) / 0.12) }
  else if t < 0.58 { 0.17 + 0.42 * ((t - 0.42) / 0.16) }
  else if t < 0.78 { 0.59 - 0.50 * ((t - 0.58) / 0.20) }
  else if t < 0.90 { 0.09 + 0.18 * ((t - 0.78) / 0.12) }
  else { 0.27 - 0.20 * ((t - 0.90) / 0.10) }
}

#let subplot(x0, base, wid, hei, steps, title) = {
  // 上界阶梯（灰色填充）与曲线下方（绿色填充）
  let n = 80
  // 灰色：每个 x 处取阶梯上界高度
  let step-top(x) = {
    let t = (x - x0) / wid
    let h = 1.0
    for (t0, t1, hh) in steps {
      if t >= t0 and t < t1 { h = hh }
    }
    h
  }
  let gr = ()
  gr.push(P(x0, base))
  for i in range(n + 1) {
    let t = i / n
    gr.push(P(x0 + t * wid, base - step-top(x0 + t * wid) * hei))
  }
  gr.push(P(x0 + wid, base))
  draw.line(..gr, close: true, fill: grayf, stroke: none)
  // 绿色曲线下面积
  let gg = ()
  gg.push(P(x0, base))
  for i in range(n + 1) {
    let t = i / n
    gg.push(P(x0 + t * wid, base - dens(t) * hei))
  }
  gg.push(P(x0 + wid, base))
  draw.line(..gg, close: true, fill: gfill, stroke: none)
  // 绿色曲线描边
  let gc = ()
  for i in range(n + 1) {
    let t = i / n
    gc.push(P(x0 + t * wid, base - dens(t) * hei))
  }
  draw.line(..gc, stroke: 1.4pt + gline)
  // 坐标轴箭头
  draw.line(P(x0 - 4, base), P(x0 - 4, base - hei - 14), stroke: 2pt + black, mark: (end: "triangle", scale: 0.7, fill: black))
  draw.line(P(x0 - 4, base), P(x0 + wid + 14, base), stroke: 2pt + black, mark: (end: "triangle", scale: 0.7, fill: black))
  // 标题
  draw.content(P(x0 + wid * 0.55, 24), anchor: "center", text(size: 13.5pt)[#title])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 267), fill: white, stroke: none)
  subplot(22, 160, 245, 85, ((0.0, 0.75, 1.0), (0.75, 1.3, 0.28)), [全局上界函数])
  subplot(308, 160, 238, 85, ((0.0, 0.16, 1.0), (0.16, 0.44, 0.47), (0.44, 0.78, 0.38)), [粗局部上界函数])
  subplot(590, 160, 235, 85, ((0.0, 0.12, 1.0), (0.12, 0.28, 0.68), (0.28, 0.46, 0.24), (0.46, 0.66, 0.32), (0.66, 0.86, 0.40), (0.86, 1.0, 0.18)), [细局部上界函数])
  // 图例
  draw.rect(P(282, 197), P(307, 209), fill: gfill, stroke: none)
  draw.content(P(314, 203), anchor: "west", text(size: 13pt)[真实介质])
  draw.rect(P(420, 197), P(445, 209), fill: grayf, stroke: none)
  draw.content(P(452, 203), anchor: "west", text(size: 13pt)[虚拟介质])
  // 底部绿色分隔线
  draw.line(P(16, 248), P(832, 248), stroke: 5pt + rgb(0, 71, 49))
})
