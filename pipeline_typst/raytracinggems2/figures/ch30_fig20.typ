// ============================================================
// 图 30-20：顶点/光子光线与下方焦散图（Caustics Map）网格
//（849×492 像素）。上方绿色点与箭头、黄色光线指向太阳；
// 下方 7×5 网格若干格被黄色高亮。
// ============================================================
#set page(width: 849pt, height: 492pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let yellow = rgb(245, 215, 60)
#let green = rgb(70, 150, 90)
#let lgreen = rgb(180, 220, 190)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 492), fill: white, stroke: none)
  // 太阳
  draw.circle(P(690, 38), radius: 20, fill: yellow, stroke: 1.4pt + rgb(200, 160, 20))
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(690 + calc.cos(a) * 26, 38 + calc.sin(a) * 26), P(690 + calc.cos(a) * 38, 38 + calc.sin(a) * 38), stroke: 2pt + yellow)
  }
  // 绿色点列（锯齿状）
  let pts = ((150, 120), (210, 96), (270, 130), (330, 96), (390, 132), (450, 100), (510, 132))
  // 黄色光线：每点向太阳
  for (x, y) in pts {
    draw.line(P(x, y), P(676, 46), stroke: 1pt + yellow)
  }
  // 绿色点与箭头
  for k in range(pts.len()) {
    let (x, y) = pts.at(k)
    draw.circle(P(x, y), radius: 4, fill: green, stroke: none)
    draw.line(P(x, y), P(x + 26, y - 14), stroke: 1.2pt + green, mark: (end: "stealth", scale: 0.45, fill: green))
  }
  // 蓝色小箭头
  draw.line(P(180, 148), P(300, 148), stroke: 1.4pt + rgb(60, 120, 190), mark: (end: "stealth", scale: 0.5, fill: rgb(60, 120, 190)))
  // 从点列到网格的投影线
  for (x, y) in pts {
    draw.line(P(x, y + 6), P(x - 20, 300), stroke: (paint: rgb(140, 140, 140), thickness: 0.8pt, dash: "dashed"))
  }

  // ---------- 下方 Caustics Map 网格 ----------
  let gx = 190; let gy = 300; let cw = 56; let ch = 34
  let cols = 7; let rows = 5
  for r in range(rows + 1) {
    draw.line(P(gx, gy + r * ch), P(gx + cols * cw, gy + r * ch), stroke: 1.2pt + black)
  }
  for c in range(cols + 1) {
    draw.line(P(gx + c * cw, gy), P(gx + c * cw, gy + rows * ch), stroke: 1.2pt + black)
  }
  // 顶排若干格黄色高亮
  for c in (0, 1, 2, 4) {
    draw.rect(P(gx + c * cw, gy), P(gx + (c + 1) * cw, gy + ch), fill: yellow.transparentize(40%), stroke: none)
  }
  draw.content(P(gx + cols * cw + 12, gy + 2.2 * ch), anchor: "west", text(size: 14pt)[焦散图])

  draw.line(P(14, 472), P(836, 472), stroke: 4pt + rgb(0, 71, 49))
})
