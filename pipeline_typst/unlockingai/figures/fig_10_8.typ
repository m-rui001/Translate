// =====================================================================
// 图 10.8  六边形分箱（hexbin）的不确定度地图
// 原图：fig_10_8.png（932×616 px）。左半（x<27.2 m）不确定度低（深紫，
// 0.22–0.28），分界线 x≈27.2 附近最高（红/橙，0.38–0.45），右半浅桃色
// （≈0.49）；白斑为无数据单元。右侧为 magma 风格色条。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 932
#let H = 616
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

// magma 风格色带（0..1 插值）
#let stops = (
  (0.00, rgb("#130a26")), (0.25, rgb("#3b0f5c")), (0.42, rgb("#7a1a6e")),
  (0.58, rgb("#b52f6a")), (0.72, rgb("#e05a4a")), (0.84, rgb("#f39a5e")),
  (1.00, rgb("#fbe7d8")),
)
#let cmap(v) = {
  let vv = calc.min(1.0, calc.max(0.0, v))
  for i in range(stops.len() - 1) {
    let a = stops.at(i); let b = stops.at(i + 1)
    if vv <= b.at(0) {
      let t = (vv - a.at(0)) / (b.at(0) - a.at(0))
      let ca = a.at(1).components(); let cb = b.at(1).components()
      return rgb(
        (ca.at(0) * (1 - t) + cb.at(0) * t) * 100%,
        (ca.at(1) * (1 - t) + cb.at(1) * t) * 100%,
        (ca.at(2) * (1 - t) + cb.at(2) * t) * 100%,
      )
    }
  }
  stops.at(stops.len() - 1).at(1)
}

#canvas({
  draw.rect(P(0, 0), P(932, 616), fill: white, stroke: none)
  // 绘图区：x 10..40 m → px 145..685；y 5..25 m → py 495..48（y 向上）
  let X(x) = 145 + (x - 10) / 30 * 540
  let Y(y) = 495 - (y - 5) / 20 * 447
  // 六边形网格：水平步长 1.0 m，垂直步长 0.866 m，半径约 0.62 m（像素尺度）
  let hex(cx, cy, fill) = {
    let pts = ()
    for k in range(6) {
      let a = calc.pi / 6 + k * calc.pi / 3
      pts.push(P(cx + 19 * calc.cos(a), cy + 19 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: none)
  }
  // 构造略不规则的区域遮罩（左区 + 右区轮廓）
  let rnd(i, j) = calc.rem(calc.abs(i * 37 + j * 91 + i * j * 13), 17) / 17.0
  for j in range(0, 21) {
    for i in range(0, 28) {
      let xm = 0.0
      let wx = i * 1.0 - (if calc.rem(j, 2) == 1 { 0.0 } else { 0.0 })
      // 六边形中心（米）：行交错
      let cx-m = 11.0 + i * 0.95 + (if calc.rem(j, 2) == 1 { 0.475 } else { 0.0 })
      let cy-m = 7.0 + j * 0.82
      // 区域轮廓判断
      let inside = if cx-m < 16 { cy-m > 6.2 and cy-m < 24.0 } else if cx-m < 27.2 { cy-m > 6.8 + 1.0 * calc.sin(cx-m * 0.8) and cy-m < 23.8 } else { cy-m > 6.6 and cy-m < 23.6 and cx-m < 36.0 - 0.25 * (cy-m - 15) * (cy-m - 15) * 0.15 }
      if not inside { continue }
      // 噪声空洞（原图白色斑块）
      let r = rnd(i, j)
      if r > 0.93 and (cx-m < 25 or cx-m > 28.5) { continue }
      if cx-m > 17.0 and cx-m < 23.5 and cy-m > 10.0 and cy-m < 21.0 and r > 0.86 { continue }
      if cx-m > 26.5 and cx-m < 29.0 and cy-m > 8.5 and cy-m < 10.8 and r > 0.5 { continue }
      // 不确定度值
      let v = if cx-m < 26.3 {
        0.235 + 0.02 * calc.sin(cx-m * 1.7 + cy-m) + 0.015 * r
      } else if cx-m < 27.6 {
        0.36 + 0.09 * calc.exp(-((cx-m - 27.3) / 0.16) * ((cx-m - 27.3) / 0.16)) + 0.03 * r
      } else {
        0.485 + 0.01 * r
      }
      hex(X(cx-m), Y(cy-m), cmap((v - 0.22) / 0.28))
    }
  }
  // 坐标轴
  draw.rect(P(X(10), Y(25)), P(X(40), Y(5)), fill: none, stroke: 0.8pt + luma(120))
  for x in (15, 20, 25, 30, 35) {
    draw.content(P(X(x), 512), text(size: 11pt)[#x], anchor: "center")
  }
  for y in (10, 15, 20) {
    draw.content(P(130, Y(y)), text(size: 11pt)[#y], anchor: "east")
  }
  draw.content(P(X(25), 568), text(size: 12pt)[x [m]], anchor: "center")
  draw.content(P(68, Y(15)), text(size: 12pt, rotate(-90deg)[y [m]]), anchor: "center")
  // 垂直虚线（分界）
  draw.line(P(X(27.2), 40), P(X(27.2), 500), stroke: (paint: black, thickness: 4pt, dash: "dashed"))
  // 色条
  let bx = 760; let by0 = 48; let bh = 447; let bw = 34
  let n = 60
  for k in range(n) {
    let y1 = by0 + bh * k / n
    let y2 = by0 + bh * (k + 1) / n
    draw.rect(P(bx, y1), P(bx + bw, y2), fill: cmap(1 - k / (n - 1)), stroke: none)
  }
  draw.rect(P(bx, by0), P(bx + bw, by0 + bh), fill: none, stroke: 0.8pt + luma(80))
  for k in range(6) {
    let val = 0.25 + k * 0.05
    let yy = by0 + bh * (1 - (val - 0.22) / 0.28)
    draw.line(P(bx + bw, yy), P(bx + bw + 8, yy), stroke: 0.8pt + black)
    draw.content(P(bx + bw + 14, yy), text(size: 11pt)[#if k == 0 { "0.25" } else { str(val) }], anchor: "west")
  }
  draw.content(P(880, 270), text(size: 13pt, rotate(-90deg)[不确定性]), anchor: "center")
})
