// 图 17.6：双电子复合/辐射跃迁的能谱（b = 830 fm 与 b = 1160 fm 两组碰撞参数）
// 原图 1459×758 px；下横轴为能量 E_x [keV]，上横轴为时间 t = R(t) attosec，左右两面板各含拟合曲线与带误差棒的数据点。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1459
#let H = 758
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

// 两面板的坐标框（像素）
#let pa = (70, 736, 165, 630)   // 左：x0,x1,y0,y1
#let pb = (755, 1420, 165, 630)

// 由拟合曲线解析式（两峰高斯）给出形状
#let fit(x, b) = {
  let s = if b < 1000 { 1.0 } else { 0.86 }
  let p1 = 0.62 * calc.exp(-calc.pow((x - 6.45) / 0.55, 2))
  let p2 = 1.0 * calc.exp(-calc.pow((x - 8.9) / 1.35, 2))
  s * (p1 + p2)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左面板 b = 830 fm ============
  let (x0, x1, y0, y1) = pa
  let Xl(e) = x0 + (e - 4) / 8 * (x1 - x0)
  let Yl(v) = y1 - v * 0.82 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.3pt + black)
  // 下横轴刻度 4…12
  for e in range(4, 13, step: 2) {
    draw.line(P(Xl(e), y1), P(Xl(e), y1 - 12), stroke: 1.3pt + black)
    draw.line(P(Xl(e), y0), P(Xl(e), y0 + 10), stroke: 1.0pt + black)
    draw.content(P(Xl(e), y1 + 36), text(size: 10pt)[#e])
  }
  // 上横轴：t=R(t) attosec 从 1 到 0（左到右）
  for (t, e) in ((1.0, 4.5), (0.5, 8.0), (0.0, 10.5)) {
    draw.line(P(Xl(e), y0), P(Xl(e), y0 + 14), stroke: 1.8pt + black)
    draw.content(P(Xl(e), y0 - 42), text(size: 10pt)[#t])
  }
  // y 轴刻度（无数字）
  for k in range(1, 5) {
    let yy = y1 - k * (y1 - y0) / 5
    draw.line(P(x0, yy), P(x0 + 10, yy), stroke: 1.0pt + black)
    draw.line(P(x1, yy), P(x1 - 8, yy), stroke: 1.0pt + black)
  }
  // 拟合曲线
  let pts = ()
  for k in range(0, 240) {
    let e = 4.8 + k * 0.03
    pts.push(P(Xl(e), Yl(fit(e, 830) * 0.88)))
  }
  draw.line(..pts, stroke: 1.5pt + black)
  // 实验数据点与误差棒
  let dataA = (
    (6.0, 0.63), (6.6, 0.91), (7.4, 0.25), (8.0, 0.30), (8.5, 0.49),
    (8.9, 0.77), (9.0, 1.20), (9.5, 0.56), (9.9, 0.22), (10.9, 0.13),
  )
  for (e, v) in dataA {
    let xx = Xl(e)
    let yy = Yl(v)
    draw.line(P(xx, yy - 26), P(xx, yy + 26), stroke: 1.0pt + black)
    draw.circle(P(xx, yy), radius: 5.2 * u, fill: black, stroke: none)
  }
  draw.content(P(Xl(9.4), Yl(1.02)), text(size: 10pt)[b = 830 fm])
  // 轴标题
  draw.content(P((x0 + x1) / 2 + 60, y1 + 88), text(size: 11pt, style: "italic")[E#sub[x]（keV）])
  draw.line(P(525, y1 + 72), P(600, y1 + 72), stroke: 2.2pt + black)
  draw.line(P(590, y1 + 64), P(600, y1 + 72), stroke: 2.2pt + black)
  draw.line(P(590, y1 + 80), P(600, y1 + 72), stroke: 2.2pt + black)
  draw.content(P(396, 14), text(size: 12pt, style: "italic")[t = R(t) 阿秒])
  draw.line(P(320, 38), P(380, 38), stroke: 2.4pt + black)
  draw.line(P(332, 26), P(320, 38), stroke: 2.4pt + black)
  draw.line(P(332, 50), P(320, 38), stroke: 2.4pt + black)
  // 纵轴标题（旋转）
  draw.content(P(22, 400), text(size: 10pt, rotate(-90deg, reflow: true)[dP/dE#sub[x]（10#super[-5] 光子 / keV 粒子）]))

  // ============ 右面板 b = 1160 fm ============
  let (x0, x1, y0, y1) = pb
  let Xr(e) = x0 + (e - 4) / 8 * (x1 - x0)
  let Yr(v) = y1 - v * 0.82 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.3pt + black)
  for e in range(4, 13, step: 2) {
    draw.line(P(Xr(e), y1), P(Xr(e), y1 - 12), stroke: 1.3pt + black)
    draw.line(P(Xr(e), y0), P(Xr(e), y0 + 10), stroke: 1.0pt + black)
    draw.content(P(Xr(e), y1 + 36), text(size: 10pt)[#e])
  }
  for (t, e) in ((1.0, 4.5), (0.5, 8.0), (0.0, 10.5)) {
    draw.line(P(Xr(e), y0), P(Xr(e), y0 + 14), stroke: 1.8pt + black)
    draw.content(P(Xr(e), y0 - 42), text(size: 10pt)[#t])
  }
  for k in range(1, 5) {
    let yy = y1 - k * (y1 - y0) / 5
    draw.line(P(x0, yy), P(x0 + 10, yy), stroke: 1.0pt + black)
    draw.line(P(x1, yy), P(x1 - 8, yy), stroke: 1.0pt + black)
  }
  let pts2 = ()
  for k in range(0, 240) {
    let e = 5.3 + k * 0.03
    pts2.push(P(Xr(e), Yr(fit(e, 1160) * 0.80)))
  }
  draw.line(..pts2, stroke: 1.5pt + black)
  // 数据点（空心圆，带误差棒）与若干实心点
  let dataB = (
    (4.6, 1.04), (5.4, 0.47), (5.6, 0.56), (5.9, 0.72), (6.2, 0.66),
    (7.4, 0.22), (8.0, 0.34), (8.1, 0.67), (8.5, 0.76), (8.6, 1.01),
    (9.2, 0.62), (9.8, 0.36), (10.4, 0.16), (11.0, 0.10), (11.6, 0.04),
  )
  for (e, v) in dataB {
    let xx = Xr(e)
    let yy = Yr(v)
    draw.line(P(xx, yy - 24), P(xx, yy + 24), stroke: 1.0pt + black)
    draw.circle(P(xx, yy), radius: 5.2 * u, fill: white, stroke: 1.1pt + black)
  }
  for (e, v) in ((4.6, 0.47), (5.2, 0.36), (7.4, 0.15)) {
    draw.circle(P(Xr(e), Yr(v)), radius: 5.2 * u, fill: black, stroke: none)
  }
  draw.content(P(Xr(9.2), Yr(0.92)), text(size: 10pt)[b = 1160 fm])
  draw.content(P((x0 + x1) / 2 + 60, y1 + 88), text(size: 11pt, style: "italic")[E#sub[x]（keV）])
  draw.line(P(1215, y1 + 72), P(1290, y1 + 72), stroke: 2.2pt + black)
  draw.line(P(1280, y1 + 64), P(1290, y1 + 72), stroke: 2.2pt + black)
  draw.line(P(1280, y1 + 80), P(1290, y1 + 72), stroke: 2.2pt + black)
  draw.content(P(1090, 14), text(size: 12pt, style: "italic")[t = R(t) 阿秒])
  draw.line(P(1010, 38), P(1070, 38), stroke: 2.4pt + black)
  draw.line(P(1022, 26), P(1010, 38), stroke: 2.4pt + black)
  draw.line(P(1022, 50), P(1010, 38), stroke: 2.4pt + black)
})
