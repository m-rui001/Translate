// ============================================================
//  图：行走周期中的肌肉激活（FoN_OER_34-12_Walking-Cycle-Muscle-Activation，1281x~650）
//  上：髋角与膝角随步态相位变化；下：四组下肢肌肉（胫骨前肌、
//  腓肠肌、腘绳肌、股四头肌）在步态周期内的激活条形。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // ---------- 左上：简笔人（腿与肌肉标记） ----------
  draw.circle(P(120, 70), radius: (26 * u, 40 * u), fill: white, stroke: 2.4pt + black)
  draw.line(P(120, 110), P(120, 240), stroke: 2.4pt + black)
  draw.line(P(120, 150), P(60, 200), stroke: 2.4pt + black)
  draw.line(P(120, 150), P(190, 190), stroke: 2.4pt + black)
  draw.line(P(120, 240), P(80, 350), P(70, 470), stroke: 2.4pt + black)
  draw.line(P(120, 240), P(180, 340), P(200, 450), stroke: 2.4pt + black)
  draw.circle(P(70, 480), radius: (18 * u, 8 * u), fill: rgb("#888888"), stroke: 2.4pt + black)
  draw.circle(P(200, 460), radius: (18 * u, 8 * u), fill: rgb("#888888"), stroke: 2.4pt + black)
  // 肌肉（棕色细线）
  draw.line(P(100, 250), P(75, 460), stroke: 3pt + rgb("#a05a3a"))
  draw.line(P(140, 250), P(185, 440), stroke: 3pt + rgb("#a05a3a"))

  // ---------- 右上：髋角与膝角 ----------
  let x0 = 480
  let w = 720
  let h = 110
  // 髋角
  T(P(x0 - 20, 70), [髋角], size: 13pt, anchor: "end")
  T(P(x0 - 20, 98), [(度)], size: 12pt, anchor: "end")
  draw.line(P(x0, 110), P(x0 + w, 110), stroke: 1.8pt + black)
  draw.line(P(x0, 60), P(x0 + w, 60), stroke: 1.2pt + rgb("#aaaaaa"))
  let hip = ((0, 30), (0.15, 40), (0.35, 55), (0.5, 45), (0.65, 35), (0.8, 38), (1, 40))
  draw.line(..hip.map(p => P(x0 + p.at(0) * w, 110 - p.at(1) * 1.2)), stroke: 2.4pt + rgb("#2a5ad0"))
  // 膝角
  T(P(x0 - 20, 190), [膝角], size: 13pt, anchor: "end")
  T(P(x0 - 20, 218), [(度)], size: 12pt, anchor: "end")
  draw.line(P(x0, 230), P(x0 + w, 230), stroke: 1.8pt + black)
  draw.line(P(x0, 180), P(x0 + w, 180), stroke: 1.2pt + rgb("#aaaaaa"))
  let knee = ((0, 40), (0.15, 60), (0.35, 85), (0.5, 70), (0.65, 50), (0.8, 45), (1, 40))
  draw.line(..knee.map(p => P(x0 + p.at(0) * w, 230 - p.at(1) * 1.2)), stroke: 2.4pt + rgb("#c0302a"))

  // ---------- 下：肌肉激活条形 ----------
  let muscles = (
    ([胫骨前肌], ((0.0, 0.12), (0.55, 0.75)), rgb("#2a5ad0")),
    ([腓肠肌], ((0.45, 0.7), (0.85, 0.95)), rgb("#c0302a")),
    ([腘绳肌], ((0.2, 0.6), (0.65, 0.85)), rgb("#e88a3a")),
    ([股四头肌], ((0.0, 0.25), (0.6, 0.85)), rgb("#8a3a9a")),
  )
  let y = 330
  for (name, bars, col) in muscles {
    T(P(x0 - 20, y + 20), name, size: 13pt, anchor: "end")
    draw.line(P(x0, y + 20), P(x0 + w, y + 20), stroke: 1.2pt + rgb("#aaaaaa"))
    for (a, b) in bars {
      draw.rect(P(x0 + a * w, y + 10), P(x0 + b * w, y + 35), fill: col, stroke: 1.4pt + black, radius: 0.1)
    }
    y += 80
  }
  T(P(x0 + w / 2, 620), [步态周期], size: 14pt)
})
