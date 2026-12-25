// 图 4.2：团簇大小分布 n(s,p)——左为线性坐标，右为双对数坐标（线性分箱 vs 对数分箱）
// 原图 1393×461 px；左图展示 s 的线性坐标，右图展示双对数幂律尾。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1393
#let H = 461
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let red = rgb("#d62728")

// 左图：s 线性轴（0…1537），n 线性轴（0…1e-4）
#let lx0 = 141
#let lx1 = 699
#let ly0 = 22
#let ly1 = 386
#let Xl(s) = 146 + s * 0.36
#let Yl(n) = ly1 - n * ((ly1 - ly0) / 1.0e-4)

// 右图：双对数轴；s 10^-0.3…10^5，n 10^-10…10^-0.2
#let rx0 = 813
#let rx1 = 1379
#let ry0 = 22
#let ry1 = 386
#let Xr(s) = 844 + 106.5 * calc.log(s, base: 10)
#let Yr(n) = ry0 + (-1 - calc.log(n, base: 10)) / 8 * (ry1 - ry0)

// 稳定伪随机数（确定性哈希），用于模拟分箱噪声
#let hash(i) = {
  let x = calc.rem(i * 123457 + 7919, 2147483648)
  for r in range(0, 2) {
    x = calc.rem(x * x + 12345, 2147483648)
    x = calc.rem(x * 1103515245 + 12345, 2147483648)
  }
  x / 2147483648
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左图 ----------
  draw.rect(P(lx0, ly0), P(lx1, ly1), stroke: 1.0pt + black)
  for k in range(0, 8) {
    let s = k * 200
    let xx = Xl(s)
    draw.line(P(xx, ly1), P(xx, ly1 - 8), stroke: 0.8pt + black)
    draw.line(P(xx, ly0), P(xx, ly0 + 8), stroke: 0.8pt + black)
    if k >= 1 {
      draw.content(P(xx, ly1 + 26), text(size: 7pt)[#s])
    }
  }
  for k in range(0, 6) {
    let n = k * 2.0e-5
    let yy = Yl(n)
    draw.line(P(lx0, yy), P(lx0 + 8, yy), stroke: 0.8pt + black)
    draw.line(P(lx1, yy), P(lx1 - 8, yy), stroke: 0.8pt + black)
    let lab = if k == 0 [0.00000] else if k == 5 [0.00010] else { "0.0000" + str(k * 2) }
    draw.content(P(lx0 - 10, yy - 8), anchor: "north-east", text(size: 6.6pt)[#lab])
  }
  draw.content(P(430, ly1 + 52), text(size: 8pt, style: "italic")[s])
  draw.content(P(20, 200), text(size: 8pt, rotate(-90deg, reflow: true)[n(s, p)]))

  // 左图散点：n(s) ≈ 0.013 s^-1.65 + 1.1e-6（高值区加密、尾部均匀铺开）
  for k in range(0, 42) {
    let s = 21 + k * 0.7
    let n = 0.013 * calc.pow(s, -1.65) + 1.1e-6
    if n < 1.0e-4 { draw.circle(P(Xl(s), Yl(n)), radius: 4.4 * u, fill: blue, stroke: none) }
  }
  for k in range(0, 75) {
    let s = 51 + k * 19.3
    let n = 0.013 * calc.pow(s, -1.65) + 1.1e-6
    if n < 1.0e-4 and s < 1500 { draw.circle(P(Xl(s), Yl(n)), radius: 4.4 * u, fill: blue, stroke: none) }
  }

  // ---------- 右图 ----------
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: 1.0pt + black)
  // x 对数刻度
  for e in range(0, 5) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let s = m * calc.pow(10, e)
      let xx = Xr(s)
      let len = if m == 1 { 8 } else { 4 }
      draw.line(P(xx, ry1), P(xx, ry1 - len), stroke: 0.8pt + black)
      draw.line(P(xx, ry0), P(xx, ry0 + len), stroke: 0.8pt + black)
      if m == 1 {
        draw.content(P(xx, ry1 + 26), text(size: 7.5pt)[#if e == 0 [10#super[0]] else [10#super[#e]]])
      }
    }
  }
  // y 对数刻度
  for e in range(-9, 0, step: 2) {
    let n = calc.pow(10, e)
    let yy = Yr(n)
    draw.line(P(rx0, yy), P(rx0 + 8, yy), stroke: 0.8pt + black)
    draw.line(P(rx1, yy), P(rx1 - 8, yy), stroke: 0.8pt + black)
    draw.content(P(rx0 - 10, yy - 8), anchor: "north-east", text(size: 7.5pt)[10#super[#e]])
  }
  draw.content(P(1095, ry1 + 52), text(size: 8pt, style: "italic")[s])
  draw.content(P(700, 200), text(size: 8pt, rotate(-90deg, reflow: true)[n(s, p)]))

  // 线性分箱（蓝色）：幂律 + 大 s 处噪声平台（含一个 s<1 的离群点）
  draw.circle(P(Xr(0.55), Yr(2.0e-5)), radius: 4.6 * u, fill: blue, stroke: none)
  for k in range(0, 110) {
    let s = 1.25 * calc.pow(1.087, k)
    if s < 1.35e4 {
      let base = 0.08 * calc.pow(s, -2.2)
      let floor = 2.5e-8 * (1 + 0.4 * (hash(k + 7) - 0.5))
      let n = calc.max(base, floor) * (1 + 0.30 * (hash(k + 3) - 0.5))
      draw.circle(P(Xr(s), Yr(n)), radius: 4.6 * u, fill: blue, stroke: none)
    }
  }
  // 对数分箱（红色）：贯穿幂律尾至 10^-10
  for k in range(0, 60) {
    let s = 1.25 * calc.pow(1.22, k)
    if s < 1.55e4 {
      let n = 0.08 * calc.pow(s, -2.2) * (1 + 0.12 * (hash(k + 11) - 0.5))
      draw.circle(P(Xr(s), Yr(n)), radius: 4.4 * u, fill: red, stroke: none)
    }
  }
  // 图例（右上角）
  draw.rect(P(1118, 34), P(1368, 114), fill: white, stroke: rgb("#cccccc") + 0.8pt, radius: 4pt)
  draw.circle(P(1142, 55), radius: 5 * u, fill: blue, stroke: none)
  draw.content(P(1160, 47), anchor: "north-west", text(size: 7.2pt)[线性分箱])
  draw.circle(P(1142, 91), radius: 5 * u, fill: red, stroke: none)
  draw.content(P(1160, 83), anchor: "north-west", text(size: 7.2pt)[对数分箱])
})
