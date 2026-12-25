// 图 7.21 三个站点（Site 1/2/3）的声谱图与宽带声压级日变化（a-f）
#set page(width: 14cm, height: 7.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1136
#let H = 578
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let bg = rgb("#2a3a9a")
#let greyfill = luma(190)
#let gl = luma(215)

#let spec(x0, y0, x1, y1, label, seed) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: bg, stroke: 0.8pt + ink)
  // 底部低频暗带
  draw.rect(P(x0 + 1, y1 - 26), P(x1 - 1, y1 - 1), fill: rgb("#3a2a8a"), stroke: none)
  // 浅蓝云状噪声
  for i in range(0, 300) {
    let x = x0 + 6 + calc.rem(calc.abs(calc.sin(i * 12.9898 + seed) * 431), x1 - x0 - 12)
    let y = y0 + 8 + calc.rem(calc.abs(calc.sin(i * 78.233 + seed)) * 431, (y1 - y0 - 28))
    draw.line(P(x, y), P(x + 10, y + 2), stroke: 1.4pt + rgb("#4a9ac9").transparentize(55%))
  }
  // 垂直亮条纹
  for i in range(0, 55) {
    let x = x0 + 8 + calc.rem(calc.abs(calc.sin(i * 12.9898 + seed * 2) * 431), x1 - x0 - 16)
    let yb = y1 - 20
    let len = 20 + calc.rem(calc.abs(calc.sin(i * 3.1 + seed)) * 100, 60)
    draw.line(P(x, yb), P(x, yb - len), stroke: 1.1pt + rgb("#5ac9d8"))
  }
  // 水平带
  for (yy, col) in ((y1 - 78, rgb("#4a9ac9")), (y1 - 122, rgb("#5ac9d8"))) {
    for i in range(0, 55) {
      let x = x0 + 8 + i * (x1 - x0 - 16) / 55
      draw.line(P(x, yy + 2 * calc.sin(i * 0.4 + seed)), P(x + 8, yy + 2 * calc.sin(i * 0.4 + seed + 0.5)), stroke: 2.4pt + col)
    }
  }
  draw.content(P(x0 + x1 - 14, y0 + 16), anchor: "east", text(size: 11pt, weight: "bold", fill: white)[#label])
}

#let spl(x0, y0, x1, y1, label, seed) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  // 灰色阴影时段（约 x 45%-80% 深灰，另两侧浅灰）
  draw.rect(P(x0 + (x1 - x0) * 0.42, y0 + 1), P(x0 + (x1 - x0) * 0.76, y1 - 1), fill: greyfill, stroke: none)
  draw.rect(P(x0 + (x1 - x0) * 0.80, y0 + 1), P(x0 + (x1 - x0) * 0.86, y1 - 1), fill: luma(215), stroke: none)
  draw.rect(P(x0 + (x1 - x0) * 0.34, y0 + 1), P(x0 + (x1 - x0) * 0.40, y1 - 1), fill: luma(230), stroke: none)
  // 网格
  for i in range(0, 6) {
    draw.line(P(x0, y0 + i / 5 * (y1 - y0)), P(x1, y0 + i / 5 * (y1 - y0)), stroke: 0.3pt + gl)
  }
  // 曲线：12-16 点低，16 点后升到平台，06 点后下降
  let pts = ()
  for i in range(0, 401) {
    let t = i / 400
    let v = 0.30
    if t > 0.12 and t < 0.26 { v = 0.28 + 0.12 * calc.sin((t - 0.12) / 0.14 * calc.pi) }
    else if t >= 0.26 and t < 0.82 { v = 0.50 + 0.05 * calc.sin(t * 30 + seed) + 0.04 * calc.sin(t * 77 + seed * 2) }
    else if t >= 0.82 { v = 0.38 - 0.10 * (t - 0.82) / 0.18 }
    v += 0.06 * calc.sin(i * 1.9 + seed) + 0.04 * calc.sin(i * 4.3 + seed * 3)
    // 偶发尖峰
    if calc.rem(i + calc.floor(seed * 10), 47) == 0 { v += 0.16 }
    pts.push(P(x0 + t * (x1 - x0), y1 - calc.max(0.02, calc.min(0.98, v)) * (y1 - y0)))
  }
  draw.line(..pts, stroke: 1.0pt + ink)
  draw.content(P(x0 + x1 - 14, y0 + 16), anchor: "east", text(size: 11pt, weight: "bold", fill: ink)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 站点标题
  for (i, s) in ("站点 1", "站点 2", "站点 3").enumerate() {
    draw.content(P(134 + i * 358, 20), anchor: "center", text(size: 13pt, weight: "bold", fill: ink)[#s])
  }
  // 顶行三幅声谱
  for i in range(3) {
    spec(26 + i * 358, 42, 252 + i * 358, 272, ("a", "b", "c").at(i), 1.0 + i * 2.3)
  }
  // 底行三幅 SPL
  for i in range(3) {
    spl(26 + i * 358, 330, 252 + i * 358, 548, ("d", "e", "f").at(i), 1.4 + i * 2.1)
  }
  // 轴标签
  draw.content(P(12, 157), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[频率（kHz）]))
  for (v, y) in ((0, 272), (5, 215), (10, 157), (15, 100), (20, 42)) {
    draw.content(P(22, y), anchor: "east", text(size: 8.4pt, fill: ink)[#v])
  }
  draw.content(P(12, 439), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[声压级（宽带，dB re 1 µPa）]))
  for (i, s) in ((0, "120"), (1, "125"), (2, "130"), (3, "135"), (4, "140"), (5, "145")).enumerate() {
    draw.content(P(22, 548 - i / 5 * 218), anchor: "east", text(size: 8pt, fill: ink)[#s])
  }
  // 底部时间刻度（两行）
  for row in (0, 1) {
    for i in range(3) {
      let base = 26 + i * 358
      for (j, s) in ((0, "12"), (1, "16"), (2, "20"), (3, "00"), (4, "04"), (5, "08")).enumerate() {
        draw.content(P(base + 22 + j / 5 * 204, (if row == 0 { 290 } else { 566 })), anchor: "center", text(size: 8pt, fill: ink)[#s])
      }
      draw.content(P(base + 113, (if row == 0 { 312 } else { 586 })), anchor: "center", text(size: 9pt, fill: ink)[时间（h）])
    }
  }
})
