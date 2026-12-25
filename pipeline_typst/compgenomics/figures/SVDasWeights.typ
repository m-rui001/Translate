// SVD 作为权重：X = W V^T，每行基因在低维空间中表示为权重。原图 1889×1181。
#set page(width: 15cm, height: 9.377cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 15.0 / 1889
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let cr(x) = int(calc.round(x))
#let gcol(v) = {
  let t = calc.max(0.0, calc.min(1.0, v))
  rgb(cr(232 - 200 * t), cr(245 - 110 * t), cr(230 - 190 * t))
}
#let wcol(v) = {
  let t = calc.max(0.0, calc.min(1.0, v))
  // 粉红到品红再到紫
  if t > 0.6 { rgb(cr(150 - 30 * (t - 0.6) / 0.4), cr(20 + 20 * (t - 0.6) / 0.4), cr(130 + 40 * (t - 0.6) / 0.4)) }
  else { rgb(cr(250 - 25 * t), cr(225 - 180 * t), cr(225 - 90 * t)) }
}
#let bcol(v) = {
  let t = calc.max(0.0, calc.min(1.0, v))
  rgb(cr(225 - 190 * t), cr(235 - 160 * t), cr(248 - 90 * t))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1889, 1181), fill: white, stroke: none)
  draw.content(P(944, 42), text(size: 7.7pt)[X=WV#super[T]], anchor: "center")
  draw.content(P(250, 135), text(size: 6.8pt)[X], anchor: "center")
  draw.content(P(690, 135), text(size: 6.8pt)[W], anchor: "center")
  draw.content(P(1150, 135), text(size: 6.8pt)[V#sub[T]], anchor: "center")
  let m = 12
  let n = 5
  let x0 = 62
  let y0 = 250
  let cw = 68
  let ch = 62
  // X 矩阵
  for r in range(m) {
    for c in range(n) {
      let v = 0.25 + 0.15 * rnd(r * 5 + c, 1)
      if c == 3 { v = 0.72 + 0.2 * rnd(r, 2) }
      if r == 5 and c == 1 { v = 0.75 }
      if r == 8 and c == 3 { v = 0.45 }
      if r == 10 and c == 2 { v = 0.8 }
      if r == 11 and c == 3 { v = 0.65 }
      if r in (1, 2, 3) and c <= 2 { v = 0.3 + 0.1 * rnd(r + c, 3) }
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch), fill: gcol(v), stroke: 0.5pt + rgb("#d8d8d8"))
    }
  }
  for k in range(8) {
    draw.rect(P(410, 250 + k * 14), P(420, 264 + k * 14), fill: gcol(1 - k / 7), stroke: none)
  }
  draw.content(P(424, 254), text(size: 1.5pt)[6], anchor: "west")
  draw.content(P(424, 310), text(size: 1.5pt)[2], anchor: "west")
  draw.content(P(424, 365), text(size: 1.5pt)[-2], anchor: "west")
  draw.content(P(250, 220), text(size: 2.9pt)[样本], anchor: "center")
  draw.content(P(410, 205), text(size: 2.9pt)[n], anchor: "center")
  draw.content(P(28, 660), text(size: 2.9pt, rot(-90deg, reflow: true)[基因]), anchor: "center")
  draw.content(P(28, 900), text(size: 2.9pt)[m], anchor: "center")
  draw.content(P(250, 1045), text(size: 3.2pt)[m x n], anchor: "center")
  // 第 7 行（索引 6）粉色框
  draw.rect(P(x0 - 4, y0 + 6 * ch), P(x0 + 5 * cw + 2, y0 + 7 * ch), stroke: 1.8pt + rgb("#e0246a"))
  draw.content(P(478, y0 + 6.5 * ch), text(size: 2.3pt, rot(-90deg, reflow: true)[基因 7]), anchor: "center")
  draw.content(P(450, 560), text(size: 6.3pt)[=], anchor: "center")
  // W 矩阵：12 行 × 3 列 + 1 灰列
  let wx = 530
  for r in range(m) {
    for c in range(3) {
      let v = rnd(r * 7 + c, 4)
      if c == 0 { v = if r < 6 { 0.85 + 0.1 * rnd(r, 5) } else { 0.35 + 0.2 * rnd(r, 6) } }
      if c == 1 { v = if r >= 6 and r <= 8 { 0.9 } else { 0.3 + 0.15 * rnd(r, 7) } }
      if c == 2 { v = 0.35 + 0.2 * rnd(r, 8) }
      draw.rect(P(wx + c * cw, y0 + r * ch), P(wx + (c + 1) * cw, y0 + (r + 1) * ch), fill: wcol(v), stroke: 0.5pt + rgb("#d8d8d8"))
    }
    draw.rect(P(wx + 3 * cw, y0 + r * ch), P(wx + 4 * cw, y0 + (r + 1) * ch), fill: rgb("#9a9aa8"), stroke: 0.5pt + rgb("#d8d8d8"))
  }
  // 灰列粉色框（weights for gene 7）
  draw.rect(P(wx + 3 * cw, y0), P(wx + 4 * cw, y0 + m * ch), stroke: 1.6pt + rgb("#e0246a"))
  draw.rect(P(wx - 4, y0 + 6 * ch), P(wx + 4 * cw + 2, y0 + 7 * ch), stroke: 1.8pt + rgb("#e0246a"))
  draw.content(P(wx + 4 * cw + 14, y0 + 6.5 * ch), text(size: 2.3pt, rot(-90deg, reflow: true)[基因 7 的权重]), anchor: "center")
  for k in range(6) {
    draw.rect(P(wx + 4 * cw + 10, y0 + k * 16), P(wx + 4 * cw + 18, y0 + k * 16 + 12), fill: wcol(1 - k / 5), stroke: none)
  }
  draw.content(P(wx + 4 * cw + 24, y0 + 4), text(size: 1.5pt)[8], anchor: "west")
  draw.content(P(wx + 4 * cw + 24, y0 + 36), text(size: 1.5pt)[4], anchor: "west")
  draw.content(P(wx + 4 * cw + 24, y0 + 62), text(size: 1.5pt)[-2], anchor: "west")
  draw.content(P(wx + 2 * cw, 1045), text(size: 3.2pt)[m x n], anchor: "center")
  // V^T 矩阵 5×5
  let vx = 1020
  let scw = 50
  let sch = 50
  for r in range(5) {
    for c in range(5) {
      let v = rnd(r * 5 + c, 8)
      if r == 1 and c == 1 { v = 0.95 }
      if r == 0 and c == 3 { v = 0.9 }
      if r == 3 and c == 3 { v = 0.95 }
      if r == 2 and c == 0 { v = 0.9 }
      if r == 4 and c == 2 { v = 0.22 }
      draw.rect(P(vx + c * scw, y0 + r * sch), P(vx + (c + 1) * scw, y0 + (r + 1) * sch), fill: bcol(v), stroke: 0.5pt + rgb("#d8d8d8"))
    }
  }
  // 前两行粉色框（Eigenvector 1/2）
  draw.rect(P(vx - 4, y0 - 4), P(vx + 5 * scw + 2, y0 + 2 * sch + 2), stroke: 1.8pt + rgb("#e0246a"))
  draw.line(P(vx, y0 + sch), P(vx + 5 * scw, y0 + sch), stroke: 1.0pt + rgb("#e0246a"))
  draw.content(P(vx + 5 * scw + 30, y0 + 26), text(size: 3.4pt)[特征向量 1], anchor: "west")
  draw.content(P(vx + 5 * scw + 30, y0 + 78), text(size: 3.4pt)[特征向量 2], anchor: "west")
  for k in range(6) {
    draw.rect(P(vx + 5 * scw + 8, y0 + k * 16), P(vx + 5 * scw + 16, y0 + k * 16 + 12), fill: bcol(1 - k / 5), stroke: none)
  }
  draw.content(P(vx + 5 * scw + 20, y0 + 4), text(size: 1.5pt)[0.8], anchor: "west")
  draw.content(P(vx + 5 * scw + 20, y0 + 36), text(size: 1.5pt)[0.2], anchor: "west")
  draw.content(P(vx + 5 * scw + 20, y0 + 62), text(size: 1.5pt)[-0.4], anchor: "west")
  draw.content(P(vx + 2.5 * scw, y0 + 330), text(size: 3.2pt)[n x n], anchor: "center")
  // 右下角插图：W = U S
  draw.rect(P(1080, 610), P(1780, 1110), stroke: 1.2pt + black)
  draw.content(P(1215, 660), text(size: 3.8pt)[W], anchor: "center")
  draw.content(P(1430, 660), text(size: 3.8pt)[U], anchor: "center")
  draw.content(P(1620, 660), text(size: 3.8pt)[S], anchor: "center")
  draw.content(P(1215, 690), text(size: 2.7pt, fill: rgb("#e0246a"))[Weights], anchor: "center")
  draw.content(P(1430, 690), text(size: 2.7pt, fill: rgb("#e0246a"))[Eigenvectors], anchor: "center")
  draw.content(P(1620, 690), text(size: 2.7pt, fill: rgb("#e0246a"))[奇异值], anchor: "center")
  draw.content(P(1330, 840), text(size: 5.4pt)[=], anchor: "center")
  draw.content(P(1560, 840), text(size: 4.1pt)[x], anchor: "center")
  // 插图 W
  for r in range(10) {
    for c in range(3) {
      let v = rnd(r * 3 + c + 50, 9)
      if r >= 8 and c == 0 { v = 0.9 }
      if r in (3, 4, 5) and c == 0 { v = 0.25 }
      draw.rect(P(1150 + c * 26, 720 + r * 26), P(1176 + c * 26, 746 + r * 26), fill: wcol(v), stroke: 0.3pt + rgb("#dddddd"))
    }
  }
  // 插图 U
  for r in range(10) {
    for c in range(3) {
      let v = rnd(r * 3 + c + 80, 10)
      if r == 4 and c == 2 { v = 0.5 }
      draw.rect(P(1380 + c * 26, 720 + r * 26), P(1406 + c * 26, 746 + r * 26), fill: bcol(v), stroke: 0.3pt + rgb("#dddddd"))
      if r >= 4 and r <= 8 and c == 1 { draw.rect(P(1380 + c * 26, 720 + r * 26), P(1406 + c * 26, 746 + r * 26), fill: rgb("#5a3a9a"), stroke: 0.3pt + rgb("#dddddd")) }
    }
  }
  // 插图 S（对角）
  for r in range(4) {
    for c in range(4) {
      let v = if r == c { 1 - r / 5 } else { 0.03 }
      draw.rect(P(1585 + c * 24, 720 + r * 24), P(1609 + c * 24, 744 + r * 24),
        fill: rgb(cr(252 - 20 * v), cr(235 - 210 * v), cr(230 - 210 * v)), stroke: 0.3pt + rgb("#dddddd"))
    }
  }
})
