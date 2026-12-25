// 图 19.2：牙齿健康与心脏病风险的因果图（含口腔卫生→牙龈疾病的路径，标签按原图保留字面 \n）
#set page(width: 11cm, height: (11 * 706 / 792) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 792
#let H = 706
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let boxl(x, y, w, h, body, size: 8.5pt) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: size, fill: ink, body), anchor: "center")
}
#let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.42, fill: ink))
#let curve(x1, y1, x2, y2, bend: 0.25) = {
  let mx = (x1 + x2) / 2
  let my = (y1 + y2) / 2
  let dx = x2 - x1
  let dy = y2 - y1
  let cx = mx - dy * bend
  let cy = my + dx * bend
  let pts2 = ()
  for i in range(0, 31) {
    let t = i / 30
    let a = (1 - t) * (1 - t)
    let b = 2 * (1 - t) * t
    let c = t * t
    pts2.push(P(a * x1 + b * cx + c * x2, a * y1 + b * cy + c * y2))
  }
  draw.line(..pts2, stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.42, fill: ink))
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  boxl(442, 38, 260, 46, [健康意识], size: 9pt)
  boxl(135, 205, 255, 36, [刷牙频率])
  boxl(115, 363, 130, 32, [牙龈疾病])
  boxl(400, 363, 212, 32, [运动频率])
  boxl(168, 522, 318, 36, [炎症免疫反应])
  boxl(608, 522, 355, 36, [饮食中脂肪和红肉量])
  boxl(417, 684, 136, 32, [心脏病])
  // 路径
  arr(380, 58, 190, 183)          // Health → toothbrushing
  arr(135, 224, 118, 344)         // toothbrushing → Gum disease
  arr(352, 58, 386, 344)          // Health → exercise
  curve(545, 58, 700, 500, bend: -0.28)  // Health → diet（右侧弧线）
  arr(122, 382, 158, 500)         // Gum → Inflammatory
  arr(400, 382, 390, 500)         // exercise → Inflammatory
  arr(183, 542, 380, 665)         // Inflammatory → Heart
  arr(590, 542, 460, 665)         // diet → Heart
})
