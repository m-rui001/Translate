// ============================================================
// 图 47-3：子集划分与发射体表示（849×316 像素）
// 三行槽位表，灰色格含黄色光源图标，深色格为空；绿色箭头表示
// 子集/跨步映射，右侧为 Represented Emitters 光源簇。
// ============================================================
#set page(width: 849pt, height: 316pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(190, 190, 190)
#let dgray = rgb(65, 65, 65)
#let yellow = rgb(250, 220, 90)
#let gd = rgb(120, 190, 40)
#let blue = rgb(120, 190, 220)

#let tri(cx, cy, w, h, dir) = {
  let s = if dir > 0 { 1 } else { -1 }
  draw.line(..(P(cx - s * w / 2, cy - h / 2), P(cx + s * w / 2, cy + h / 2), P(cx - s * w / 2, cy + h / 2)), close: true, fill: yellow, stroke: 1.2pt + black)
}
#let slot(x, y, w, h, fill, kind) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: fill, stroke: 1.5pt + black)
  let cx = x + w / 2
  let cy = y + h / 2
  if kind == "tl" { tri(cx, cy, 24, 24, -1) }
  if kind == "tr" { tri(cx, cy, 24, 24, 1) }
  if kind == "dot" { draw.circle(P(cx, cy), radius: 6, fill: yellow, stroke: 1.2pt + black) }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 316), fill: white, stroke: none)
  let x0 = 28
  let w = 45
  // ---------- 第一行 ----------
  let r1 = ("tl", "tr", "dot", "dot", "tl", "tr", "dot", "tl", "tr", "tl", "tr", "", "", "", "", "")
  for j in range(11) {
    slot(x0 + j * w, 28, w, 38, gray, r1.at(j))
  }
  draw.content(P(x0 + 11 * w + 12, 48), anchor: "west", text(size: 18pt, weight: "bold")[...])
  // ---------- 第二行 ----------
  let r2 = ("tl", "", "", "tl", "", "", "", "tr", "", "", "", "", "", "", "", "")
  for j in range(11) {
    let fill = if r2.at(j) != "" { gray } else { dgray }
    slot(x0 + j * w, 118, w, 45, fill, r2.at(j))
  }
  draw.content(P(x0 + 11 * w + 12, 140), anchor: "west", text(size: 18pt, weight: "bold")[...])
  // ---------- 第三行 ----------
  let r3 = ("", "tr", "", "", "tl", "", "", "", "tl", "", "", "", "", "", "", "")
  for j in range(11) {
    let fill = if r3.at(j) != "" { gray } else { dgray }
    slot(x0 + j * w, 208, w, 45, fill, r3.at(j))
  }
  draw.content(P(x0 + 11 * w + 12, 230), anchor: "west", text(size: 18pt, weight: "bold")[...])
  // 第一行下方省略号
  draw.content(P(x0 + 7, 288), anchor: "center", text(size: 18pt, weight: "bold")[...])
  // 绿色竖直箭头（跨行映射）
  for x in (x0 + 1.5 * w, x0 + 3.5 * w, x0 + 5.0 * w, x0 + 6.0 * w, x0 + 8.0 * w, x0 + 9.5 * w, x0 + 12.0 * w, x0 + 13.0 * w) {
    draw.line(P(x, 68), P(x, 290), stroke: 1.2pt + gd, mark: (end: "stealth", scale: 0.5, fill: gd))
  }
  // 短绿色箭头（第一行 → 第二行）
  for x in (x0 + 2.5 * w, x0 + 5.5 * w, x0 + 7.5 * w) {
    draw.line(P(x, 68), P(x, 104), stroke: 1.2pt + gd, mark: (end: "stealth", scale: 0.5, fill: gd))
  }
  // Subsets 框与 Stride 括号
  draw.rect(P(x0, 112), P(x0 + 3 * w, 170), fill: none, stroke: 1.6pt + gd)
  draw.content(P(x0, 104), anchor: "west", text(size: 12.5pt)[Subsets:])
  draw.line(P(x0 + 2, 180), P(x0 + 9 * w, 180), stroke: 1.8pt + gd)
  draw.line(P(x0 + 2, 180), P(x0 + 2, 192), stroke: 1.8pt + gd)
  draw.line(P(x0 + 9 * w, 180), P(x0 + 9 * w, 192), stroke: 1.8pt + gd)
  draw.content(P(x0 + 4.5 * w, 194), anchor: "center", text(size: 13pt)[Stride])
  // ---------- 右侧：Represented Emitters ----------
  draw.content(P(640, 104), anchor: "west", text(size: 13pt, fill: gd)[Represented Emitters])
  for cy in (42, 160, 265) {
    // 蓝色椭圆底座（多边形近似）
    let epts = ()
    for i in range(20) {
      let a = 2 * calc.pi * i / 20
      epts.push(P(805 + 22 * calc.cos(a), cy + 8 * calc.sin(a)))
    }
    draw.line(..epts, close: true, fill: blue, stroke: none)
    // 周围黄色小形状
    draw.circle(P(800, cy - 30), radius: 4, fill: yellow, stroke: 0.8pt + black)
    draw.line(..(P(782, cy - 20), P(800, cy - 12), P(784, cy - 6)), close: true, fill: yellow, stroke: 0.8pt + black)
    draw.line(..(P(822, cy - 18), P(834, cy - 6), P(818, cy - 2)), close: true, fill: yellow, stroke: 0.8pt + black)
    draw.line(..(P(778, cy + 10), P(792, cy + 16), P(780, cy + 26)), close: true, fill: yellow, stroke: 0.8pt + black)
    draw.line(..(P(826, cy + 6), P(840, cy + 18), P(824, cy + 22)), close: true, fill: yellow, stroke: 0.8pt + black)
    draw.line(P(805, cy - 10), P(805, cy + 2), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  }
  // 底部绿色分隔线
  draw.line(P(14, 298), P(836, 298), stroke: 5pt + rgb(0, 71, 49))
})
