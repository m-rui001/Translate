// 图 12.4 蝙蝠回声定位序列：顶为搜索/接近/终末蜂鸣阶段语谱图，中为 8 个代表性脉冲波形，底为脉冲时长与重复率变化
#set page(width: 13.2cm, height: 11.0cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 890
#let H = 742
#let u = 13.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let orange = rgb("#d08020")
#let blue = rgb("#2a4f9a")
#let grey = luma(160)

// 语谱图背景（简化为浅灰网格 + 少量噪点纹理）
#let specbg(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(35), stroke: 1.0pt + ink)
  for k in range(0, 8) {
    draw.line(P(x0, y0 + (y1 - y0) * k / 7), P(x1, y0 + (y1 - y0) * k / 7), stroke: 0.25pt + luma(60))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 顶：完整序列语谱图 =====
  let sx0 = 70
  let sx1 = 860
  let sy0 = 34
  let sy1 = 250
  specbg(sx0, sy0, sx1, sy1)
  // 时间轴 0..2.5 s；频率 20..80 kHz
  let ft(t) = sx0 + t / 2.5 * (sx1 - sx0)
  let ff(f) = sy1 - (f - 20) / 60 * (sy1 - sy0)
  // 发出的一串 FM 脉冲（搜索阶段稀疏：0.1..0.9；接近阶段加密：0.95..1.6；buzz：1.62..1.9）
  let calls = ()
  for i in range(0, 11) { calls.push((0.04 + i * 0.085, 0.010, 42)) }
  for i in range(0, 11) { calls.push((0.98 + i * 0.058, 0.008, 38)) }
  for i in range(0, 13) { calls.push((1.62 + i * 0.024, 0.006, 34)) }
  for (t0, dur, bw) in calls {
    let pts1 = ()
    let pts2 = ()
    for i in range(0, 15) {
      let s = i / 14
      let t = t0 + s * dur
      let f1 = 78 - s * bw
      pts1.push(P(ft(t), ff(f1)))
      pts2.push(P(ft(t), ff(f1 - 5)))
    }
    draw.line(..pts1, stroke: 4.2pt + orange)
    draw.line(..pts2, stroke: 3.0pt + rgb("#f0c060"))
  }
  // 顶部分区标注
  let phase(xa, xb, lab) = {
    draw.line(P(ft(xa), sy0 - 6), P(ft(xb), sy0 - 6), stroke: 1.4pt + ink)
    draw.line(P(ft(xa), sy0 - 10), P(ft(xa), sy0 - 2), stroke: 1.0pt + ink)
    draw.line(P(ft(xb), sy0 - 10), P(ft(xb), sy0 - 2), stroke: 1.0pt + ink)
    draw.content(P((ft(xa) + ft(xb)) / 2, sy0 - 18), anchor: "center", text(size: 8.4pt, fill: ink)[#lab])
  }
  phase(0.0, 0.92, "搜索阶段")
  phase(0.96, 1.58, "接近阶段")
  phase(1.60, 1.95, "蜂鸣")
  // 顶部时间刻度
  for t in (0, 0.5, 1.0, 1.5, 2.0, 2.5) {
    draw.line(P(ft(t), sy1), P(ft(t), sy1 + 5), stroke: 0.7pt + ink)
    draw.content(P(ft(t), sy1 + 16), anchor: "center", text(size: 7.2pt, fill: ink)[#t])
  }
  // 频率刻度
  for f in (20, 40, 60, 80) {
    draw.line(P(sx0 - 5, ff(f)), P(sx0, ff(f)), stroke: 0.7pt + ink)
    draw.content(P(sx0 - 9, ff(f)), anchor: "east", text(size: 7.2pt, fill: ink)[#f])
  }
  draw.content(P(34, (sy0 + sy1) / 2), anchor: "center", text(size: 8.4pt, fill: ink, rotate(-90deg, reflow: true)[频率（kHz）]))
  draw.content(P((sx0 + sx1) / 2, sy1 + 32), anchor: "center", text(size: 8.4pt, fill: ink)[时间（s）])

  // ===== 中：8 个代表性脉冲波形 =====
  for i in range(0, 8) {
    let x = 70 + i * 99
    let y = 300
    let w = 76
    let h = 96
    specbg(x, y, x + w, y + h)
    // 一个 FM 下扫（搜索→接近→蜂鸣，带宽逐渐变窄、时长变短）
    let bw = 46 - i * 4.2
    let pts = ()
    let pts2 = ()
    for k in range(0, 13) {
      let s = k / 12
      let f = 78 - s * bw
      let yy = y + h - (f - 20) / 60 * h
      pts.push(P(x + 8 + s * (w - 16), yy))
      pts2.push(P(x + 8 + s * (w - 16), yy + 10))
    }
    draw.line(..pts, stroke: 3.2pt + orange)
    draw.line(..pts2, stroke: 2.2pt + rgb("#f0c060"))
    draw.content(P(x + w / 2, y + h + 14), anchor: "center", text(size: 7.2pt, fill: ink)[#(i + 1)])
  }
  draw.content(P(70, 282), anchor: "west", text(size: 8.4pt, fill: ink)[1–8：序列中代表性脉冲波形])

  // ===== 底：脉冲时长 & 重复率 =====
  // 左下：Duration vs time
  let dx0 = 70
  let dx1 = 430
  let dy0 = 480
  let dy1 = 660
  draw.line(P(dx0, dy0), P(dx0, dy1), stroke: 0.9pt + ink)
  draw.line(P(dx0, dy1), P(dx1, dy1), stroke: 0.9pt + ink)
  for v in (0, 2, 4, 6, 8, 10) {
    let y = dy1 - v / 10 * (dy1 - dy0)
    draw.line(P(dx0, y), P(dx1, y), stroke: 0.25pt + luma(210))
    draw.content(P(dx0 - 4, y), anchor: "east", text(size: 7.2pt, fill: ink)[#v])
  }
  for t in (0, 0.5, 1.0, 1.5, 2.0) {
    let x = dx0 + t / 2.0 * (dx1 - dx0)
    draw.line(P(x, dy1), P(x, dy1 + 4), stroke: 0.6pt + ink)
    draw.content(P(x, dy1 + 14), anchor: "center", text(size: 7.2pt, fill: ink)[#t])
  }
  draw.content(P((dx0 + dx1) / 2, dy1 + 30), anchor: "center", text(size: 8.4pt, fill: ink)[时间（s）])
  draw.content(P(dx0 - 34, (dy0 + dy1) / 2), anchor: "center", text(size: 8.4pt, fill: ink, rotate(-90deg, reflow: true)[时长（ms）]))
  let dur_pts = ((0.05, 7.5), (0.4, 6.8), (0.9, 6.2), (1.1, 5.2), (1.3, 4.0), (1.5, 2.6), (1.65, 1.4), (1.85, 0.7))
  draw.line(..dur_pts.map(((t, v)) => P(dx0 + t / 2.0 * (dx1 - dx0), dy1 - v / 10 * (dy1 - dy0))), stroke: 1.6pt + blue)
  for (t, v) in dur_pts { draw.circle(P(dx0 + t / 2.0 * (dx1 - dx0), dy1 - v / 10 * (dy1 - dy0)), radius: 2.4 * u, fill: blue, stroke: none) }

  // 右下：Repetition rate vs time
  let rx0 = 530
  let rx1 = 860
  draw.line(P(rx0, dy0), P(rx0, dy1), stroke: 0.9pt + ink)
  draw.line(P(rx0, dy1), P(rx1, dy1), stroke: 0.9pt + ink)
  for v in (0, 20, 40, 60, 80, 100) {
    let y = dy1 - v / 100 * (dy1 - dy0)
    draw.line(P(rx0, y), P(rx1, y), stroke: 0.25pt + luma(210))
    draw.content(P(rx0 - 4, y), anchor: "east", text(size: 7.2pt, fill: ink)[#v])
  }
  for t in (0, 0.5, 1.0, 1.5, 2.0) {
    let x = rx0 + t / 2.0 * (rx1 - rx0)
    draw.line(P(x, dy1), P(x, dy1 + 4), stroke: 0.6pt + ink)
    draw.content(P(x, dy1 + 14), anchor: "center", text(size: 7.2pt, fill: ink)[#t])
  }
  draw.content(P((rx0 + rx1) / 2, dy1 + 30), anchor: "center", text(size: 8.4pt, fill: ink)[时间（s）])
  draw.content(P(rx0 - 38, (dy0 + dy1) / 2), anchor: "center", text(size: 8.4pt, fill: ink, rotate(-90deg, reflow: true)[重复率（Hz）]))
  let rr_pts = ((0.05, 12), (0.5, 13), (0.9, 15), (1.1, 22), (1.3, 34), (1.5, 55), (1.65, 85), (1.85, 96))
  draw.line(..rr_pts.map(((t, v)) => P(rx0 + t / 2.0 * (rx1 - rx0), dy1 - v / 100 * (dy1 - dy0))), stroke: 1.6pt + blue)
  for (t, v) in rr_pts { draw.circle(P(rx0 + t / 2.0 * (rx1 - rx0), dy1 - v / 100 * (dy1 - dy0)), radius: 2.4 * u, fill: blue, stroke: none) }
  draw.content(P(70, 712), anchor: "west", text(size: 7.6pt, fill: luma(100))[鸣叫时长缩短、重复率增加，直至终末蜂鸣。])
})
