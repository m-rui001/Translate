// ============================================================
// 图 23-9：像素与所选单元对应关系（849×385 像素）
// 淡绿网格上叠加风景画（山丘、植物、太阳），某单元高亮为黄绿
// 并标出红色像素；左下角图例 Pixel / Selected cell。
// ============================================================
#set page(width: 849pt, height: 385pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let paleg = rgb(214, 230, 202)
#let selc = rgb(190, 212, 70)
#let red = rgb(220, 40, 40)
#let dark = rgb(65, 82, 40)
#let sunc = rgb(60, 74, 38)

#let sun(cx, cy, r, filled: false) = {
  if filled { draw.circle(P(cx, cy), radius: r, fill: sunc, stroke: none) }
  else { draw.circle(P(cx, cy), radius: r, fill: none, stroke: 1.8pt + sunc) }
  for k in range(8) {
    let a = k * 45deg
    let dx = calc.cos(a); let dy = calc.sin(a)
    draw.line(P(cx + dx * (r + 4), cy + dy * (r + 4)), P(cx + dx * (r + 9), cy + dy * (r + 9)), stroke: 1.8pt + sunc)
  }
}
#let plant(cx, base, s) = {
  draw.line(P(cx, base), P(cx, base - 36 * s), stroke: 2.2pt + dark)
  draw.line(..(P(cx, base - 22 * s), P(cx - 15 * s, base - 42 * s), P(cx - 4 * s, base - 27 * s)), close: true, fill: dark, stroke: none)
  draw.line(..(P(cx, base - 24 * s), P(cx + 15 * s, base - 44 * s), P(cx + 4 * s, base - 29 * s)), close: true, fill: dark, stroke: none)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 385), fill: white, stroke: none)

  // ---------- 网格与风景 ----------
  let gx = 330; let gy = 60; let gw = 310; let gh = 278
  draw.rect(P(gx, gy), P(gx + gw, gy + gh), fill: paleg, stroke: none)
  // 画面中的山丘（覆盖下部）
  draw.line(..(P(gx + 8, gy + gh - 8), P(gx + 8, gy + 140), P(gx + 90, gy + 150), P(gx + 170, gy + 185), P(gx + 225, gy + 240), P(gx + 225, gy + gh - 8)), close: true, fill: dark, stroke: none)
  draw.line(..(P(gx + 150, gy + gh - 8), P(gx + 170, gy + 232), P(gx + 250, gy + 218), P(gx + 302, gy + 238), P(gx + 302, gy + gh - 8)), close: true, fill: rgb(78, 96, 46), stroke: none)
  // 浅色田垄
  for (a, b, c, d) in (
    ((gx + 30, gy + 176), (gx + 185, gy + 150), (gx + 190, gy + 160), (gx + 30, gy + 190)),
    ((gx + 35, gy + 214), (gx + 290, gy + 250), (gx + 288, gy + 260), (gx + 35, gy + 224)),
    ((gx + 60, gy + 248), (gx + 295, gy + 280), (gx + 293, gy + 290), (gx + 60, gy + 258)),
  ) {
    draw.line(..(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), P(d.at(0), d.at(1))), close: true, fill: rgb(205, 220, 160), stroke: none)
  }
  // 太阳
  sun(346, 100, 8, filled: false)
  sun(478, 96, 18, filled: true)
  sun(618, 108, 9, filled: false)
  sun(524, 190, 8, filled: false)
  // 植物
  plant(398, 168, 0.95)
  plant(580, 200, 0.9)

  // 所选单元（第 3 列、第 3 行附近）与红色像素
  let cw = gw / 9; let ch = gh / 8
  let scx = gx + 2 * cw; let scy = gy + 2 * ch
  draw.rect(P(scx, scy), P(scx + cw, scy + ch), fill: selc, stroke: 1pt + white)
  draw.rect(P(scx + 20, scy + 16), P(scx + 32, scy + 28), fill: red, stroke: none)

  // 白色网格线（9 列 × 8 行）
  for k in range(1, 9) {
    draw.line(P(gx + k * cw, gy), P(gx + k * cw, gy + gh), stroke: 1pt + white)
  }
  for k in range(1, 8) {
    draw.line(P(gx, gy + k * ch), P(gx + gw, gy + k * ch), stroke: 1pt + white)
  }
  draw.rect(P(gx, gy), P(gx + gw, gy + gh), stroke: 1.6pt + white, fill: none)

  // ---------- 图例 ----------
  draw.rect(P(204, 285), P(220, 301), fill: red, stroke: none)
  draw.content(P(228, 293), anchor: "west", text(font: "Times New Roman", size: 15pt)[像素])
  draw.rect(P(204, 312), P(220, 328), fill: selc, stroke: none)
  draw.content(P(228, 320), anchor: "west", text(font: "Times New Roman", size: 15pt)[选中的单元格])

  draw.line(P(14, 368), P(836, 368), stroke: 4pt + rgb(0, 71, 49))
})
