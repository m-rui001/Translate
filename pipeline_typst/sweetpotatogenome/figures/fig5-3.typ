// 图 5.3：完全信息标记与双等位标记的分离模式（二倍体与六倍体）
// 原图：figures/fig5-3.png（1442×1265 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15
#let PW = 1442
#let PH = 1265
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let ink = rgb(35, 35, 35)
#let cols = (rgb(90, 150, 200), rgb(120, 190, 120), rgb(245, 200, 90), rgb(235, 130, 80), rgb(225, 90, 80), rgb(170, 120, 195), rgb(130, 130, 130))
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // ================= 面板 a：二倍体 =================
  draw.content(P(38, 50), text(size: 16pt, weight: "bold")[a], anchor: "west")
  draw.content(P(120, 55), text(size: 10pt)[二倍体杂交——4 种可能类别（双等位标记）], anchor: "west")
  // 2×2 完全信息类别网格
  let cell = 110
  for r in range(0, 2) {
    for c in range(0, 2) {
      let x = 150 + c * cell
      let y = 110 + r * cell
      draw.rect(P(x, y), P(x + cell, y + cell), fill: cols.at(r * 2 + c), stroke: 1pt + ink)
      let lab = ("AA", "Aa", "aA", "aa").at(r * 2 + c)
      draw.content(P(x + cell / 2, y + cell / 2), text(size: 15pt, weight: "bold")[#lab], anchor: "center")
    }
  }
  // 箭头 → 合并为 1:2:1 三类
  draw.line(P(400, 220), P(500, 220), stroke: 2pt + ink)
  draw.line(P(500, 220), P(488, 213), stroke: 2pt + ink)
  draw.line(P(500, 220), P(488, 227), stroke: 2pt + ink)
  let merged = ((0, "1/4"), (1, "1/2"), (2, "1/4"))
  for (k, (ci, lab)) in merged.enumerate() {
    let x = 560 + k * 110
    draw.rect(P(x, 150), P(x + 110, 290), fill: cols.at(ci), stroke: 1pt + ink)
    draw.content(P(x + 55, 220), text(size: 13pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(740, 350), text(size: 10pt)[合并类别：1 : 2 : 1], anchor: "center")

  // ================= 面板 b：六倍体 =================
  draw.content(P(38, 470), text(size: 16pt, weight: "bold")[b], anchor: "west")
  draw.content(P(120, 475), text(size: 10pt)[六倍体甘薯杂交——400 个基因型合并为 7 个剂量类别], anchor: "west")
  // 20×20 小方格按剂量 0..6 着色（模拟 simplex 分离）
  let gx = 90
  let gy = 540
  let gs = 22
  for r in range(0, 20) {
    for c in range(0, 20) {
      let d = calc.floor((r + c) / 6) + (if r * 7 + c * 3 < 8 { 1 } else { 0 })
      let d2 = calc.min(6, calc.max(0, d))
      draw.rect(P(gx + c * gs, gy + r * gs), P(gx + (c + 1) * gs, gy + (r + 1) * gs), fill: cols.at(d2), stroke: 0.3pt + white)
    }
  }
  // 7 类分离比条带
  let ratios = ((0, "1/400", 0.0025), (1, "18/400", 0.045), (2, "99/400", 0.2475), (3, "164/400", 0.41), (4, "99/400", 0.2475), (5, "18/400", 0.045), (6, "1/400", 0.0025))
  let bx = 90
  let bw = 1100
  let by = 1060
  for (d, lab, frac) in ratios {
    let w = calc.max(18, bw * frac)
    draw.rect(P(bx, by), P(bx + w, by + 110), fill: cols.at(d), stroke: 1pt + ink)
    if w > 55 { draw.content(P(bx + w / 2, by + 40), text(size: 9pt, weight: "bold")[#d], anchor: "center") }
    draw.content(P(bx + w / 2, by + 78), text(size: 8pt)[#lab], anchor: "center")
    bx = bx + w
  }
  draw.content(P(640, 1210), text(size: 10pt)[期望分离比：1 : 18 : 99 : 164 : 99 : 18 : 1], anchor: "center")
})
