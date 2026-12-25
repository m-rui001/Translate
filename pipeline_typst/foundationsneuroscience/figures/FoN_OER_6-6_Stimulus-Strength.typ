// ============================================================
//  图：刺激强度与动作电位频率（FoN_OER_6-6_Stimulus-Strength，1281x~500）
//  A：短时强刺激诱发 2 个动作电位；B：长时刺激诱发一串动作电位；
//  动作电位幅度不变，刺激越强/越久则频率越高。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 刺激条：x0,y0 左上，w 宽
#let stimbar(x0, y0, w) = {
  T(P(x0 + 20, y0), [刺激], size: 13pt, anchor: "end")
  T(P(x0 + 20, y0 + 28), [开], size: 13pt, anchor: "end")
  T(P(x0 + 210, y0), [刺激], size: 13pt, anchor: "start")
  T(P(x0 + 210, y0 + 28), [关], size: 13pt, anchor: "start")
  draw.line(P(x0, y0 + 80), P(x0 + 180, y0 + 80), stroke: 1.8pt + black)
  draw.rect(P(x0 + 20, y0 + 55), P(x0 + 20 + w, y0 + 80), fill: rgb("#222222"), stroke: 1.8pt + black)
  T(P(x0 + 90, y0 + 110), [时间], size: 13pt)
}
// 膜电位曲线：x0,y0 左上，w,h；spikes 个数
#let vgraph(x0, y0, w, h, spikes) = {
  draw.line(P(x0, y0), P(x0, y0 + h), P(x0 + w, y0 + h), stroke: 2pt + black)
  // 0 mV 刻度
  draw.line(P(x0 - 6, y0 + 30), P(x0 + 8, y0 + 30), stroke: 1.8pt + black)
  T(P(x0 - 12, y0 + 30), [0], size: 13pt, anchor: "end")
  draw.content(P(x0 - 30, y0 + h / 2), stack(dir: ttb, .."Membrane Potential (mV)".clusters().map(c => text(size: 11pt, c))))
  // 静息虚线
  for i in range(12) {
    draw.line(P(x0 + 130 + i * 18, y0 + h - 40), P(x0 + 140 + i * 18, y0 + h - 40), stroke: 1.4pt + rgb("#666666"))
  }
  T(P(x0 + w + 10, y0 + h - 35), [静息膜], size: 11pt, anchor: "start")
  T(P(x0 + w + 10, y0 + h - 12), [电位], size: 11pt, anchor: "start")
  // 曲线
  let oc = 2.2pt + black
  draw.line(P(x0 + 5, y0 + h - 40), P(x0 + 30, y0 + h - 40), stroke: oc)
  let sx = x0 + 30
  let step = (w - 40) / spikes
  for k in range(spikes) {
    let bx = sx + k * step
    // 渐升的小去极化
    draw.bezier(P(bx, y0 + h - 40), P(bx + step * 0.5, y0 + h - 55), P(bx + step * 0.15, y0 + h - 45), P(bx + step * 0.3, y0 + h - 50), stroke: 1.6pt + black)
    // 尖峰
    draw.bezier(P(bx + step * 0.5, y0 + h - 55), P(bx + step * 0.62, y0 + 15), P(bx + step * 0.5, y0 + h - 100), P(bx + step * 0.56, y0 + 50), stroke: oc)
    draw.bezier(P(bx + step * 0.62, y0 + 15), P(bx + step * 0.75, y0 + h - 25), P(bx + step * 0.68, y0 + 60), P(bx + step * 0.72, y0 + h - 80), stroke: oc)
    draw.bezier(P(bx + step * 0.75, y0 + h - 25), P(bx + step * 0.85, y0 + h - 40), P(bx + step * 0.78, y0 + h - 20), P(bx + step * 0.82, y0 + h - 30), stroke: oc)
  }
  draw.line(P(x0 + w - 15, y0 + h - 40), P(x0 + w, y0 + h - 40), stroke: oc)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  // A
  T(P(30, 50), [A], size: 18pt)
  T(P(60, 50), [刺激强度], size: 14pt)
  stimbar(90, 100, 45)
  vgraph(480, 60, 330, 170, 2)
  // B
  T(P(30, 310), [B], size: 18pt)
  T(P(60, 310), [刺激强度], size: 14pt)
  stimbar(90, 360, 160)
  vgraph(480, 320, 330, 170, 6)
})
