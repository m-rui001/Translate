// =====================================================================
// 图 2.23 —— 四材料复合墙（杉木/混凝土空心砖/建筑砖/黄松）稳态导热
// 原图：figures/fig02-23.png（1360×665 px）
// 尺寸：2.5 cm | 7.5 cm（上下两层） | 5 cm；370°C → 66°C
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 665
#let u = W / 1360
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1360, 665), fill: white, stroke: none)

  let x0 = 80
  let x1 = 240
  let x2 = 660
  let x3 = 980
  let yT = 340
  let yB = 640
  let yM = 490

  // 第 1 层：杉木（交叉网纹）
  for i in range(-6, 12) {
    let xa = x0 + i * 30
    let xc = calc.max(x0, xa)
    let yc = yT + (xc - xa)
    let xd = calc.min(x1, xa + (yB - yT))
    let yd = yT + (xd - xa)
    if xd > xc {
      draw.line(P(xc, yc), P(xd, yd), stroke: 1.0pt)
    }
    let xc2 = calc.max(x0, xa)
    let yc2 = yB - (xc2 - xa)
    let xd2 = calc.min(x1, xa + (yB - yT))
    let yd2 = yB - (xd2 - xa)
    if xd2 > xc2 {
      draw.line(P(xc2, yc2), P(xd2, yd2), stroke: 1.0pt)
    }
  }
  // 第 2 层上半：混凝土空心砖（稀疏点）
  for ix in range(17) {
    for iy in range(6) {
      draw.circle(P(x1 + 14 + ix * 23, yT + 14 + iy * 22), radius: 1.5 * u * 1cm, fill: black, stroke: none)
    }
  }
  // 第 2 层下半：建筑砖（密集点）
  for ix in range(38) {
    for iy in range(10) {
      draw.circle(P(x1 + 6 + ix * 10, yM + 8 + iy * 14), radius: 1.3 * u * 1cm, fill: black, stroke: none)
    }
  }
  // 第 3 层：黄松（单向斜线）
  for i in range(-6, 24) {
    let xa = x2 + i * 38
    let xc = calc.max(x2, xa)
    let yc = yT + (xc - xa)
    let xd = calc.min(x3, xa + (yB - yT))
    let yd = yT + (xd - xa)
    if xd > xc {
      draw.line(P(xc, yc), P(xd, yd), stroke: 1.1pt)
    }
  }

  // 边界线
  draw.line(P(x0, yT), P(x3, yT), stroke: 2.2pt)
  draw.line(P(x0, yB), P(x3, yB), stroke: 2.2pt)
  draw.line(P(x0, yT), P(x0, yB), stroke: 2.2pt)
  draw.line(P(x1, yT), P(x1, yB), stroke: 2.2pt)
  draw.line(P(x2, yT), P(x2, yB), stroke: 2.2pt)
  draw.line(P(x3, yT), P(x3, yB), stroke: 2.2pt)
  draw.line(P(x1, yM), P(x2, yM), stroke: 1.8pt)

  // 层内文字（白底小框）
  let boxed(cx, cy, w, h, content) = {
    draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: white, stroke: none)
    draw.content(P(cx, cy), content, anchor: "center")
  }
  // 第 1 层文字（竖排）
  draw.content(P(105, 410), rotate(-90deg, reflow: true, text(size: fs(22))[冷杉]), anchor: "center")
  draw.content(P(160, 435), rotate(-90deg, reflow: true, text(size: fs(22))[$k = 0.11 thin "W/m" dot K$]), anchor: "center")

  draw.content(P(410, 390), text(size: fs(23))[混凝土空心砌块], anchor: "center")
  draw.content(P(410, 430), text(size: fs(23))[$k = 0.76 thin "W/m" dot K$], anchor: "center")
  draw.content(P(410, 565), text(size: fs(23))[建筑砖], anchor: "center")
  draw.content(P(410, 605), text(size: fs(23))[$k = 0.69 thin "W/m" dot K$], anchor: "center")
  draw.content(P(800, 460), text(size: fs(23))[黄松], anchor: "center")
  draw.content(P(800, 505), text(size: fs(23))[$k = 0.14 thin "W/m" dot K$], anchor: "center")

  // 顶部尺寸标注
  let dim(xa, xb, label-str) = {
    draw.line(P(xa, 280), P(xb, 280), stroke: 1.4pt)
    draw.line(P(xa, 280), P(xa + 18, 272), stroke: 1.4pt)
    draw.line(P(xa, 280), P(xa + 18, 288), stroke: 1.4pt)
    draw.line(P(xb, 280), P(xb - 18, 272), stroke: 1.4pt)
    draw.line(P(xb, 280), P(xb - 18, 288), stroke: 1.4pt)
    draw.line(P(xa, 265), P(xa, 320), stroke: 1.2pt)
    draw.line(P(xb, 265), P(xb, 320), stroke: 1.2pt)
    draw.content(P((xa + xb) / 2, 255), text(size: fs(23))[#label-str], anchor: "center")
  }
  dim(x0, x1, [2.5 cm])
  dim(x1, x2, [7.5 cm])
  dim(x2, x3, [5 cm])

  // 底部温度节点
  draw.content(P(x0, 675), text(size: fs(21))[$370 °"C"$], anchor: "center")
  draw.content(P(x1, 675), text(size: fs(21))[$T_1$], anchor: "center")
  draw.content(P(x2, 675), text(size: fs(21))[$T_2$], anchor: "center")
  draw.content(P(x3, 675), text(size: fs(21))[$66 °"C"$], anchor: "center")
})
