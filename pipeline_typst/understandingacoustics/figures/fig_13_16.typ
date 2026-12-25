// 图 13.16 三种耦合条件下房间频响曲线：单峰、分裂双峰与弱分裂（含 10 Hz 标尺）
#set page(width: 12.2cm, height: 8.69cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 386
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 三幅叠加曲线（每幅 y 基线不同）
#let panel(base, peaks) = {
  let f(x, arr) = {
    let s = 0
    for (x0, a, w) in arr {
      s += a / (1 + ((x - x0) / w) * ((x - x0) / w))
    }
    s
  }
  let pts = range(300).map(i => {
    let x = 10 + 90 * i / 299
    P(55 + 460 * (x - 10) / 90, base - 105 * f(x, peaks))
  })
  draw.line(..pts, stroke: 1.3pt + ink)
  // 基线
  draw.line(P(55, base), P(515, base), stroke: 0.8pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 10 Hz 标尺
  draw.line(P(300, 26), P(412, 26), stroke: 1.4pt + ink)
  draw.line(P(300, 18), P(300, 34), stroke: 1.2pt + ink)
  draw.line(P(412, 18), P(412, 34), stroke: 1.2pt + ink)
  draw.content(P(356, 12), anchor: "center", text(size: 8pt)[10 Hz])
  // 三条曲线（自下而上：强合并单峰、分裂双峰、弱分裂）
  panel(330, ((50, 0.92, 14), (58, 0.28, 14)))
  panel(215, ((46, 0.9, 7), (61, 0.9, 7)))
  panel(102, ((48, 0.9, 5), (58, 0.55, 5)))
})
