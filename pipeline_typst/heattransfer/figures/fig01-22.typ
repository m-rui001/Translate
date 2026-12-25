// =====================================================================
// 图 1.22 —— 四层复合平壁的稳态导热（各层厚度与热导率）
// 原图：figures/fig01-22.png（1806×748 px）
// 2 cm(k=2) | 6 cm(k=1) | 4 cm(k=5) | 4 cm(k=4)
// 温度节点：100°C, Ti, 25°C, Tj, Tf
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let Hpx = 748
#let u = W / 1806
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1806, 748), fill: white, stroke: none)

  let yt = 300
  let yb = 590
  // 各层 x 范围（按 2:6:4:4 比例）
  let x0 = 120
  let x1 = 290
  let x2 = 790
  let x3 = 1120
  let x4 = 1450
  let xs = (x0, x1, x2, x3, x4)

  // 第 1 层：交叉网纹
  for i in range(-10, 20) {
    let xa = x0 + i * 28
    let xb = xa + (yb - yt)
    let xc = calc.max(x0, xa)
    let yc = yt + (xc - xa)
    let xd = calc.min(x1, xb)
    let yd = yt + (xd - xa)
    if xd > xc {
      draw.line(P(xc, yc), P(xd, yd), stroke: 1.0pt)
    }
    // 反向斜线
    let xa2 = x0 + i * 28
    let xc2 = calc.max(x0, xa2)
    let yc2 = yb - (xc2 - xa2)
    let xd2 = calc.min(x1, xa2 + (yb - yt))
    let yd2 = yb - (xd2 - xa2)
    if xd2 > xc2 {
      draw.line(P(xc2, yc2), P(xd2, yd2), stroke: 1.0pt)
    }
  }
  // 第 2 层：稀疏点阵
  for ix in range(18) {
    for iy in range(10) {
      let x = x1 + 18 + ix * 27
      let y = yt + 16 + iy * 27
      if x < x2 - 5 and y < yb - 5 {
        draw.circle(P(x, y), radius: 1.8 * u * 1cm, fill: black, stroke: none)
      }
    }
  }
  // 第 3 层：单向斜线
  for i in range(-4, 18) {
    let xa = x2 + i * 30
    let xc = calc.max(x2, xa)
    let yc = yt + (xc - xa)
    let xd = calc.min(x3, xa + (yb - yt))
    let yd = yt + (xd - xa)
    if xd > xc {
      draw.line(P(xc, yc), P(xd, yd), stroke: 1.1pt)
    }
  }
  // 第 4 层：密集点
  for ix in range(26) {
    for iy in range(16) {
      let x = x3 + 10 + ix * 13
      let y = yt + 8 + iy * 18
      if x < x4 - 4 and y < yb - 4 {
        draw.circle(P(x, y), radius: 1.5 * u * 1cm, fill: black, stroke: none)
      }
    }
  }

  // 层边界竖线
  for x in xs {
    draw.line(P(x, yt), P(x, yb), stroke: 2pt)
  }
  // 上下边界
  draw.line(P(x0, yt), P(x4, yt), stroke: 1.4pt)
  draw.line(P(x0, yb), P(x4, yb), stroke: 1.4pt)

  // 层内热导率文字（白底遮住花纹）
  let label(cx, text-str) = {
    let w = 210
    draw.rect(P(cx - w / 2, 400), P(cx + w / 2, 470), fill: white, stroke: none)
    draw.content(P(cx, 435), text(size: fs(23))[#text-str], anchor: "center")
  }
  label((x0 + x1) / 2, [$k =$])
  draw.content(P((x0 + x1) / 2, 475), text(size: fs(23))[$2 thin W \\/ m dot K$], anchor: "center")
  label((x1 + x2) / 2, [$k = 1 thin W \\/ m dot K$])
  label((x2 + x3) / 2, [$k = 5 thin W \\/ m dot K$])
  label((x3 + x4) / 2, [$k = 4 thin W \\/ m dot K$])

  // 顶部厚度尺寸标注
  let dim(xa, xb, label-str) = {
    draw.line(P(xa, 160), P(xb, 160), stroke: 1.4pt)
    draw.line(P(xa, 160), P(xa + 18, 152), stroke: 1.4pt)
    draw.line(P(xa, 160), P(xa + 18, 168), stroke: 1.4pt)
    draw.line(P(xb, 160), P(xb - 18, 152), stroke: 1.4pt)
    draw.line(P(xb, 160), P(xb - 18, 168), stroke: 1.4pt)
    draw.line(P(xa, 150), P(xa, 185), stroke: 1.2pt)
    draw.line(P(xb, 150), P(xb, 185), stroke: 1.2pt)
    draw.content(P((xa + xb) / 2, 140), text(size: fs(24))[#label-str], anchor: "center")
  }
  dim(x0, x1, [2 cm])
  dim(x1, x2, [6 cm])
  dim(x2, x3, [4 cm])
  dim(x3, x4, [4 cm])

  // 底部温度节点标注
  draw.content(P(x0, 640), text(size: fs(23))[$100 °"C"$], anchor: "center")
  draw.content(P(x1, 640), text(size: fs(23))[$T_i$], anchor: "center")
  draw.content(P(x2, 640), text(size: fs(23))[$25 °"C"$], anchor: "center")
  draw.content(P(x3, 640), text(size: fs(23))[$T_j$], anchor: "center")
  draw.content(P(x4, 640), text(size: fs(23))[$T_f$], anchor: "center")
})
