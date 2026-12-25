// fig1.2：气管黏膜组织学切片（CeTZ 示意重绘）
// 原图 1500×797 px。图示：纤毛柱状上皮（假复层）、杯状细胞、气管腔、纤毛与黏膜下层，
// 右侧大括号标注两层结构。显微照片以粉色组织色带 + 深紫细胞核 + 白色管道示意近似。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 7.4387cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 1500
#let H = 797
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 控制点曲线：分段余弦平滑插值
#let ctrl = ((0, 228), (180, 292), (380, 378), (540, 422), (700, 420), (880, 382), (1080, 362), (1300, 352), (1380, 350))
#let curve-y(x) = {
  let n = ctrl.len()
  let res = ctrl.at(n - 1).at(1)
  for i in range(n - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    if x >= x0 and x <= x1 {
      let t = (x - x0) / (x1 - x0)
      let s = (1 - calc.cos(t * 3.14159265)) / 2
      res = y0 + (y1 - y0) * s
    }
  }
  res
}
// 上皮带厚度（左厚右略薄）
#let thick(x) = 132 - 26 * (x / 1380) + 12 * calc.sin(x / 130)

// 组织区域边界（x 从 10 到 1380，y 从 166 到 797）
#let X0 = 10
#let X1 = 1130
#let Y0 = 166
#let Y1 = 797

#context canvas({
  // 白色底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ── 显微照片区域：黏膜下层底色（浅粉）──
  draw.rect(P(X0, Y0), P(X1, Y1), fill: rgb(232, 190, 192), stroke: none)

  // ── 管腔（上方白色）──
  let top-pts = ()
  let bot-pts = ()
  let xs = range(0, 70)
  for i in xs {
    let x = X0 + (X1 - X0) * i / 69
    top-pts.push(P(x, curve-y(x)))
    bot-pts.push(P(x, curve-y(x) + thick(x)))
  }
  // 管腔白底（上皮上缘以上）
  let lum = (P(X0, Y0),)
  for q in top-pts { lum.push(q) }
  lum.push(P(X1, Y0))
  draw.line(..lum, fill: rgb(250, 246, 244), stroke: none, close: true)
  // 管腔内的粉红黏液丝（顶部偏右）
  for i in range(26) {
    let x = 430 + i * 25
    let y = 176 + calc.rem(i * 7, 36)
    draw.bezier(P(x, y), P(x + 30, y + 10), P(x + 60, y - 4), P(x + 96, y + 12), stroke: 2pt + rgb(232, 168, 164).transparentize(30%))
  }
  for i in range(14) {
    let x = 560 + i * 40
    let y = 200 + calc.rem(i * 11, 40)
    draw.bezier(P(x, y), P(x + 34, y + 18), P(x + 70, y + 4), P(x + 110, y + 22), stroke: 1.4pt + rgb(224, 152, 150).transparentize(45%))
  }

  // 黏膜下层：多层水平组织带
  let sub = ()
  for q in bot-pts { sub.push(q) }
  sub.push(P(X1, Y1))
  sub.push(P(X0, Y1))
  draw.line(..sub, fill: rgb(228, 176, 180), stroke: none, close: true)
  // 不同深浅的结缔组织条带
  for i in range(9) {
    let y = 470 + i * 38
    let pts = ()
    for j in range(0, 31) {
      let x = X0 + (X1 - X0) * j / 30
      pts.push(P(x, y + 14 * calc.sin(x / 170 + i * 0.8) + 8 * calc.sin(x / 61 + i)))
    }
    for j in range(0, 31) {
      let x = X1 - (X1 - X0) * j / 30
      pts.push(P(x, y + 26 + 14 * calc.sin(x / 170 + i * 0.8)))
    }
    draw.line(..pts, fill: if calc.rem(i, 2) == 0 { rgb(216, 150, 152) } else { rgb(238, 198, 200) }, stroke: none, close: true)
  }
  // 黏膜下层散在深紫细胞核
  for i in range(150) {
    let x = X0 + 8 + calc.rem(i * 97.3, 1100)
    let y = 492 + calc.rem(i * 43.7, 292)
    let rx = 3.5 + calc.rem(i * 5, 4)
    let ry = 3 + calc.rem(i * 3, 3)
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: rgb(96, 54, 86).transparentize(15%), stroke: none)
  }
  // 血管（白色管腔 + 粉色管壁）
  for (cx, cy, rx, ry) in ((690, 626, 42, 26), (990, 706, 40, 30), (860, 748, 54, 30), (360, 730, 66, 30), (145, 712, 58, 28), (1180, 640, 28, 18), (520, 690, 34, 20)) {
    draw.circle(P(cx, cy), radius: ((rx + 9) * u, (ry + 8) * u), fill: rgb(206, 138, 142), stroke: none)
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: rgb(252, 248, 246), stroke: 1pt + rgb(190, 128, 132))
  }

  // ── 上皮带（假复层柱状上皮：深粉红底 + 密集深紫核）──
  let band = ()
  for q in top-pts { band.push(q) }
  let rev = ()
  for k in range(70) {
    let i = 69 - k
    let x = X0 + (X1 - X0) * i / 69
    rev.push(P(x, curve-y(x) + thick(x)))
  }
  for q in rev { band.push(q) }
  draw.line(..band, fill: rgb(214, 148, 152), stroke: none, close: true)
  // 上皮游离面（顶端亮粉纤毛层）
  let apex = ()
  for q in top-pts { apex.push(q) }
  for k in range(70) {
    let i = 69 - k
    let x = X0 + (X1 - X0) * i / 69
    apex.push(P(x, curve-y(x) + 16))
  }
  draw.line(..apex, fill: rgb(238, 186, 184), stroke: none, close: true)
  // 纤毛（顶端密集短竖线）
  for i in range(180) {
    let x = X0 + 4 + i * 6.15
    let y = curve-y(x)
    draw.line(P(x, y - 10), P(x + 2, y), stroke: 1.1pt + rgb(214, 128, 132))
  }
  // 杯状细胞（浅色空泡状，位于上 1/3）
  for i in range(14) {
    let x = 60 + i * 76 + calc.rem(i * 17, 24)
    let y = curve-y(x) + 34
    draw.circle(P(x, y), radius: (12 * u, 17 * u), fill: rgb(246, 222, 214), stroke: 0.8pt + rgb(206, 160, 156))
  }
  // 细胞核：假复层排列，沿深度分布 3~4 列椭圆形深紫核
  for i in range(150) {
    let x = X0 + 6 + i * 7.45
    let yt = curve-y(x)
    let th = thick(x)
    for k in range(4) {
      if calc.rem(i * 7 + k * 13, 5) != 0 {
        let yy = yt + 26 + k * (th - 34) / 3.4 + 6 * calc.sin(i * 1.7 + k)
        let rx = 6.5 + calc.rem(i + k, 3)
        let ry = 11 + calc.rem(i * 2 + k, 5)
        draw.circle(P(x + calc.rem(i * 3 + k * 5, 7) - 3, yy), radius: (rx * 0.75 * u, ry * 0.8 * u), fill: rgb(84, 42, 76), stroke: none)
      }
    }
  }
  // 基底膜暗线
  let base = ()
  for i in range(70) {
    let x = X0 + (X1 - X0) * i / 69
    base.push(P(x, curve-y(x) + thick(x)))
  }
  draw.line(..base, stroke: 1.6pt + rgb(150, 82, 96))

  // ── 标注文字与引线 ──
  // 顶部标签（逐行居中排布）
  draw.content(P(230, 34), anchor: "north", text(size: 7.4pt, fill: ink, "杯状"))
  draw.content(P(230, 58), anchor: "north", text(size: 7.4pt, fill: ink, "细胞"))
  draw.line(P(239, 124), P(239, 306), stroke: 1.1pt + ink)
  draw.content(P(387, 8), anchor: "north", text(size: 7.4pt, fill: ink, "管腔"))
  draw.content(P(387, 32), anchor: "north", text(size: 7.4pt, fill: ink, "的"))
  draw.content(P(387, 56), anchor: "north", text(size: 7.4pt, fill: ink, "气管"))
  draw.line(P(398, 100), P(398, 282), stroke: 1.1pt + ink)
  draw.content(P(573, 76), anchor: "north", text(size: 7.4pt, fill: ink, "纤毛"))
  draw.line(P(573, 138), P(573, 432), stroke: 1.1pt + ink)

  // 右侧大括号：上皮层
  let bx = 1152
  draw.line(P(bx, 380), P(bx + 16, 380), P(bx + 16, 500), P(bx, 500), stroke: 2.2pt + ink)
  draw.line(P(bx + 8, 440), P(bx + 22, 440), stroke: 2.2pt + ink)
  draw.content(P(1198, 428), anchor: "west", text(size: 8.4pt, fill: ink, "假复层"))
  draw.content(P(1198, 452), anchor: "west", text(size: 8.4pt, fill: ink, "柱状上皮"))
  // 右侧大括号：黏膜下层
  draw.line(P(bx, 520), P(bx + 16, 520), P(bx + 16, 786), P(bx, 786), stroke: 2.2pt + ink)
  draw.line(P(bx + 8, 652), P(bx + 22, 652), stroke: 2.2pt + ink)
  draw.content(P(1198, 652), anchor: "west", text(size: 8.4pt, fill: ink, "黏膜下层"))
})
