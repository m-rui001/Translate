// 图 18.35：不同分子取向下的二维动量/角分布（a–d 四面板）
// 原图 1074×1031 px；每幅图含左上角双球分子取向示意（带 ε 箭头）与四象限对称的数据点/拟合曲线。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1074
#let H = 1031
#let w-cm = 13
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

// 画分子取向示意：两个球 + 连接 + ε 箭头
#let mol(cx, cy, ang, sep: 34, r: 13) = {
  let dx = sep / 2 * calc.cos(ang)
  let dy = sep / 2 * calc.sin(ang)
  let p1 = P(cx - dx, cy - dy)
  let p2 = P(cx + dx, cy + dy)
  draw.line(p1, p2, stroke: 4pt + black)
  draw.circle(p1, radius: r * u, fill: rgb("#1e1e1e"), stroke: none)
  draw.circle(p2, radius: r * u, fill: rgb("#6a6a6a"), stroke: none)
}

// 画一个面板：坐标轴、刻度、对称分布曲线与数据点
#let panel(box, lim, tag, ang, curve, label_v: ("500", "250")) = {
  let (x0, y0, x1, y1) = box
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  let X(v) = cx + v / lim * (x1 - x0) / 2 * 0.92
  let Y(v) = cy - v / lim * (y1 - y0) / 2 * 0.92
  // 面板边框
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt + black)
  // 坐标轴（穿过中心的十字）
  draw.line(P(x0, cy), P(x1, cy), stroke: 1.2pt + black)
  draw.line(P(cx, y0), P(cx, y1), stroke: 1.2pt + black)
  // 刻度
  let step = lim / 4
  for k in range(-4, 5) {
    let v = k * step
    let xx = X(v)
    let yy = Y(v)
    if xx > x0 + 6 and xx < x1 - 6 {
      draw.line(P(xx, cy - 8), P(xx, cy + 8), stroke: 1.0pt + black)
    }
    if yy > y0 + 6 and yy < y1 - 6 {
      draw.line(P(cx - 8, yy), P(cx + 8, yy), stroke: 1.0pt + black)
    }
  }
  // 中心 0 与端部数值
  draw.content(P(cx - 4, cy + 14), text(size: 9pt)[0])
  draw.content(P(x0 + 28, cy + 12), text(size: 10pt)[#label_v.at(1)])
  draw.content(P(x1 - 24, cy + 12), text(size: 10pt)[#label_v.at(0)])
  draw.content(P(cx + 4, Y(lim) + 26), text(size: 10pt)[+#label_v.at(0)])
  draw.content(P(cx + 4, Y(-lim) - 24), text(size: 10pt)[-#label_v.at(0)])
  // 分子示意
  mol(x0 + 108, y0 + 62, ang)
  // ε 箭头（水平向左）
  draw.line(P(x0 + 22, y0 + 62), P(x0 + 74, y0 + 62), stroke: 1.4pt + black)
  draw.line(P(x0 + 34, y0 + 54), P(x0 + 22, y0 + 62), stroke: 1.4pt + black)
  draw.line(P(x0 + 34, y0 + 70), P(x0 + 22, y0 + 62), stroke: 1.4pt + black)
  draw.content(P(x0 + 82, y0 + 78), text(size: 11pt, style: "italic")[ε])
  // 拟合曲线：由函数给出双纽线/瓣状曲线
  let pts = ()
  for k in range(0, 201) {
    let th = k / 200 * 360deg
    let r = curve(th)
    pts.push(P(cx + r * lim * calc.cos(th) / lim * (x1 - x0) / 2 * 0.92 / 1, cy - r * lim * calc.sin(th) / lim * (y1 - y0) / 2 * 0.92))
  }
  draw.line(..pts, close: true, stroke: 1.5pt + black)
  // 数据点（带小箭头的散点，近似为实心点加短线）
  for k in range(0, 74) {
    let th = (k / 74 * 360 + 18 * rv(k + 33)) * 1deg
    let r = curve(th) * (0.93 + 0.14 * rv(k * 3 + 91))
    let px = cx + r * (x1 - x0) / 2 * 0.92 * calc.cos(th)
    let py = cy - r * (y1 - y0) / 2 * 0.92 * calc.sin(th)
    draw.circle(P(px, py), radius: 6 * u, fill: black, stroke: none)
    // 短矢量箭头（径向向外）
    draw.line(P(px, py), P(px + 10 * calc.cos(th), py - 10 * calc.sin(th)), stroke: 1.2pt + black)
  }
  // 面板标签
  draw.content(P(x0 + 18, y1 - 66), text(size: 11pt)[#tag])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四个面板
  // (a) 左上：以 x 轴方向为主的瓣（cos²θ 型，略带倾斜）
  panel((8, 8, 530, 514), 500, "(a)", 0deg, th => {
    let a = calc.cos(th - 12deg)
    (0.35 * calc.pow(calc.abs(a), 1.3) + 0.14)
  }, label_v: ("500", "500"))
  // (b) 右上：倾斜椭圆岛 + 中心瓣
  panel((544, 8, 1066, 514), 250, "(b)", 30deg, th => {
    let a = calc.cos(th - 20deg)
    0.72 * calc.pow(calc.abs(a), 1.1) * (0.25 + 0.75 * calc.pow(calc.abs(calc.sin(th * 2 + 40deg)), 0.7)) + 0.12
  }, label_v: ("250", "250"))
  // (c) 左下：斜向长椭圆
  panel((8, 514, 530, 1022), 200, "(c)", 55deg, th => {
    let a = calc.cos(th - 35deg)
    0.86 * calc.pow(calc.abs(a), 1.5) + 0.12
  }, label_v: ("200", "200"))
  // (d) 右下：蝴蝶结/四瓣
  panel((544, 514, 1066, 1022), 100, "(d)", 95deg, th => {
    let a = calc.cos(th - 90deg)
    let b = calc.sin(th - 90deg)
    0.78 * calc.abs(calc.sin(2 * th)) + 0.12
  }, label_v: ("100", "100"))
})
