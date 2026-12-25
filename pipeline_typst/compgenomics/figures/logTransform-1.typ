// 计数/FPKM 数据的对数变换示意：左为原始表达量直方图，右为对数尺度直方图。原图 1536×960。
#set page(width: 14cm, height: 8.75cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1536
#let P(x, y) = (x * u, (960 - y) * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  let cblue = rgb("#4a78c8")

  // ===== 左面板：原始基因表达量 =====
  let x0 = 150
  let x1 = 720
  let ya = 150
  let yb = 720
  let px(v) = x0 + v / 3.5e5 * (x1 - x0)
  let py(v) = yb - v / 21000 * (yb - ya)
  draw.line(P(x0, ya), P(x0, yb), P(x1, yb), stroke: 1.4pt + black)
  // 直方图：绝大多数计数集中在最低区间
  let bars = ((0, 0.30e5, 20000), (0.30e5, 0.55e5, 120), (0.55e5, 0.80e5, 35), (0.80e5, 1.05e5, 12), (1.05e5, 1.4e5, 6))
  for (a, b, h) in bars {
    draw.rect(P(px(a), py(h)), P(px(b), yb), fill: cblue, stroke: 0.7pt + black)
  }
  for v in (0, 1e5, 2e5, 3e5) {
    let x = px(v)
    draw.line(P(x, yb), P(x, yb + 12), stroke: 1.2pt + black)
    let lab = if v == 0 { "0e+00" } else if v == 1e5 { "1e+05" } else if v == 2e5 { "2e+05" } else { "3e+05" }
    draw.content(P(x, yb + 42), text(size: 7pt)[#lab], anchor: "center")
  }
  for v in (0, 5000, 10000, 15000, 20000) {
    let y = py(v)
    draw.line(P(x0, y), P(x0 - 12, y), stroke: 1.2pt + black)
    draw.content(P(x0 - 20, y), text(size: 7pt)[#v], anchor: "east")
  }
  draw.content(P((x0 + x1) / 2, 900), text(size: 9pt)[基因表达量], anchor: "center")
  draw.content(P(48, (ya + yb) / 2), text(size: 9pt, rot(-90deg, reflow: true)[频数]), anchor: "center")

  // ===== 右面板：对数尺度 =====
  let rx0 = 880
  let rx1 = 1430
  let rpx(v) = rx0 + v / 6 * (rx1 - rx0)
  let rpy(v) = yb - v / 4700 * (yb - ya)
  draw.line(P(rx0, ya), P(rx0, yb), P(rx1, yb), stroke: 1.4pt + black)
  let rh = (4100, 1250, 1200, 1650, 3100, 4500, 3250, 1000, 250, 50, 12)
  for (i, h) in rh.enumerate() {
    let a = i * 0.55
    draw.rect(P(rpx(a), rpy(h)), P(rpx(a + 0.55), yb), fill: cblue, stroke: 0.7pt + black)
  }
  for v in range(7) {
    let x = rpx(v)
    draw.line(P(x, yb), P(x, yb + 12), stroke: 1.2pt + black)
    draw.content(P(x, yb + 42), text(size: 7pt)[#v], anchor: "center")
  }
  for v in (0, 1000, 2000, 3000, 4000) {
    let y = rpy(v)
    draw.line(P(rx0, y), P(rx0 - 12, y), stroke: 1.2pt + black)
    draw.content(P(rx0 - 20, y), text(size: 7pt)[#v], anchor: "east")
  }
  draw.content(P((rx0 + rx1) / 2, 900), text(size: 9pt)[基因表达量（对数尺度）], anchor: "center")
  draw.content(P(790, (ya + yb) / 2), text(size: 9pt, rot(-90deg, reflow: true)[频数]), anchor: "center")
})
