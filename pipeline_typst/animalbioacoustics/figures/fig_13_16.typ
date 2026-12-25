// 图 13.16 海洋哺乳动物功能听觉组的听觉加权函数：低频鲸类 LF、高频鲸类 HF、甚高频鲸类 VHF；海豹科 PCW/OCW； PCA/OCA
#set page(width: 14cm, height: 4.42cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1121
#let H = 354
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 一个加权函数子图
#let panel(x0, title, curves) = {
  let y0 = 34
  let y1 = 300
  let x1 = x0 + 320
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.9pt + ink)
  // 频率 0.01..100 kHz 对数
  let fx(f) = x0 + (calc.log(f, base: 10) + 2) / 4 * (x1 - x0)
  let fy(db) = y1 - (db + 60) / 60 * (y1 - y0)
  for f in (0.01, 0.1, 1, 10, 100) {
    draw.line(P(fx(f), y0), P(fx(f), y1), stroke: 0.25pt + luma(220))
    draw.content(P(fx(f), y1 + 12), anchor: "center", text(size: 5.8pt, fill: ink)[#f])
  }
  for db in (0, -20, -40, -60) {
    draw.line(P(x0, fy(db)), P(x1, fy(db)), stroke: 0.25pt + luma(220))
    draw.content(P(x0 - 3, fy(db)), anchor: "east", text(size: 5.8pt, fill: ink)[#db])
  }
  draw.content(P((x0 + x1) / 2, y1 + 24), anchor: "center", text(size: 6.4pt, fill: ink)[频率（kHz）])
  draw.content(P(x0 - 28, (y0 + y1) / 2), anchor: "center", text(size: 6.4pt, fill: ink, rotate(-90deg, reflow: true)[幅值（dB）]))
  draw.content(P(x0 + 6, y0 - 10), anchor: "west", text(size: 6.4pt, fill: ink)[#title])
  for (lab, pts, col) in curves {
    let pp = pts.map(((f, db)) => P(fx(f), fy(db)))
    draw.line(..pp, stroke: 1.2pt + col)
    let mid = pts.at(calc.floor(pts.len() / 2))
    draw.content(P(fx(mid.at(0)), fy(mid.at(1)) - 6), anchor: "center", text(size: 6.4pt, fill: col)[#lab])
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 面板 1：LF/HF/VHF
  panel(40, "a", (
    ("LF", ((0.01, -12), (0.05, -8), (0.5, -8), (2, -12), (10, -24), (50, -40)), rgb("#2a5aa8")),
    ("HF", ((0.03, -42), (0.1, -24), (0.5, -12), (2, -8), (10, -8), (50, -16), (100, -26)), rgb("#3a8a3a")),
    ("VHF", ((0.1, -52), (0.5, -40), (1, -24), (5, -14), (20, -8), (60, -8), (100, -10)), rgb("#c03020")),
  ))
  // 面板 2：PCW/OCW
  panel(420, "b", (
    ("PCW", ((0.01, -30), (0.1, -16), (0.5, -8), (2, -10), (10, -30), (50, -52)), rgb("#2a5aa8")),
    ("OCW", ((0.03, -42), (0.1, -34), (0.5, -24), (2, -16), (10, -12), (50, -24), (100, -36)), rgb("#c03020")),
  ))
  // 面板 3：PCA/OCA
  panel(790, "c", (
    ("PCA", ((0.01, -34), (0.1, -18), (0.5, -10), (2, -8), (10, -12), (50, -30), (100, -44)), rgb("#2a5aa8")),
    ("OCA", ((0.05, -44), (0.2, -28), (0.5, -16), (2, -8), (10, -8), (40, -14), (100, -26)), rgb("#3a8a3a")),
  ))
})
