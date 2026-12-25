// 图 5.18 三类鸣声的声谱图对比（三行：不同频段/时长）
#set page(width: 10.5cm, height: 11.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 563
#let H = 642
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(200)

// 一行声谱：框 + 刻度 + 深色鸣声轨迹
// contour 为 (t0..1, f0..1 归一化) 序列；type: "curve"/"trill"/"harmonic"
#let row(y0, y1, x0, x1, freqs, label, traces) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(248), stroke: 1.0pt + ink)
  // 频率刻度
  for f in freqs {
    let y = y1 - f.at(0) * (y1 - y0)
    draw.line(P(x0 - 5, y), P(x0, y), stroke: 0.6pt + ink)
    draw.content(P(x0 - 9, y), anchor: "east", text(size: 9.4pt, fill: ink)[#f.at(1)])
  }
  draw.content(P(x0 - 42, (y0 + y1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[kHz]))
  draw.content(P(x0 + 12, y0 - 12), anchor: "west", text(size: 11pt, fill: ink)[#label])
  // 灰色噪声底
  for i in range(120) {
    let x = x0 + 4 + calc.rem(calc.abs(calc.sin(i * 12.9898) * 431), x1 - x0 - 8)
    let y = y0 + 4 + calc.rem(calc.abs(calc.sin(i * 78.233) * 431), y1 - y0 - 8)
    draw.line(P(x, y), P(x + 2, y), stroke: 0.5pt + luma(205))
  }
  // 深色鸣声轨迹
  for tr in traces {
    let pts = ()
    for (t, f) in tr {
      pts.push(P(x0 + t * (x1 - x0), y1 - f * (y1 - y0)))
    }
    draw.line(..pts, stroke: 3.2pt + luma(45))
    draw.line(..pts, stroke: 1.2pt + luma(110))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 78
  let x1 = 548
  // 三行
  // 行1：单个下扫音节
  row(48, 196, x0, x1, ((0, "0"), (0.5, "2"), (1.0, "4")), "a)", (
    ((0.10, 0.68), (0.14, 0.62), (0.18, 0.48), (0.22, 0.34), (0.27, 0.26)),
    ((0.36, 0.72), (0.40, 0.66), (0.45, 0.52), (0.50, 0.40), (0.55, 0.32)),
    ((0.64, 0.74), (0.68, 0.68), (0.73, 0.54), (0.78, 0.42), (0.83, 0.34)),
    ((0.90, 0.70), (0.93, 0.64), (0.96, 0.52), (0.99, 0.42)),
  ))
  // 行2：颤音/快速重复
  row(248, 396, x0, x1, ((0, "0"), (0.33, "2"), (0.66, "4"), (1.0, "6")), "b)", (
    ((0.08, 0.42), (0.11, 0.56), (0.14, 0.44), (0.17, 0.58), (0.20, 0.46), (0.23, 0.60), (0.26, 0.48), (0.29, 0.54)),
    ((0.36, 0.46), (0.39, 0.62), (0.42, 0.48), (0.45, 0.64), (0.48, 0.50), (0.51, 0.60)),
    ((0.58, 0.38), (0.61, 0.50), (0.64, 0.40), (0.67, 0.52), (0.70, 0.42), (0.73, 0.50)),
    ((0.80, 0.34), (0.83, 0.46), (0.86, 0.36), (0.89, 0.48), (0.92, 0.38)),
  ))
  // 行3：多谐波持续音
  row(448, 596, x0, x1, ((0, "0"), (0.25, "1"), (0.5, "2"), (0.75, "3"), (1.0, "4")), "c)", (
    ((0.08, 0.30), (0.30, 0.34), (0.55, 0.36), (0.80, 0.34), (0.94, 0.30)),
    ((0.08, 0.56), (0.30, 0.62), (0.55, 0.64), (0.80, 0.61), (0.94, 0.55)),
    ((0.08, 0.80), (0.30, 0.86), (0.55, 0.88), (0.80, 0.85), (0.94, 0.78)),
  ))
  // 底部时间轴
  for (t, s) in ((0, "0"), (2, "1"), (4, "2"), (6, "3"), (8, "4")) {
    draw.content(P(x0 + t / 8 * (x1 - x0), 618), anchor: "center", text(size: 9.4pt, fill: ink)[#s])
  }
  draw.content(P((x0 + x1) / 2, 636), anchor: "center", text(size: 11pt, fill: ink)[Time [s]])
})
