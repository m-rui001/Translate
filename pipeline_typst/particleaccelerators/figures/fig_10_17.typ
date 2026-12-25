// 图 10.18  RACCAM FFAG 环（10 单元螺旋扇形偶极子）模拟轨道（FFAG-SPI）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 12.97cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.7pt)
#let W = 886
#let H = 884
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#d43c2a")
// 单条闭合轨道：10 个扇区的圆弧/折线连接
#let orbit(R, asym, phase, th: 1.4pt) = {
  let pts = ()
  for k in range(0, 10) {
    let a0 = k * 36deg + phase
    let a1 = a0 + 30deg
    // 每单元内：电场间隙段 + 偶极弯转段（以折线近似）
    for j in range(0, 9) {
      let t = j / 8
      let a = a0 + t * 36deg
      let rr = R * (1 + asym * calc.sin(5 * a + phase * 2) * 0.06 + 0.018 * calc.cos(2 * a))
      pts.push(P(rr * calc.cos(a), rr * calc.sin(a)))
    }
  }
  draw.line(..pts.map(p => (p.at(0) * 1.0, p.at(1) * 1.0)).map(p => {
    // 转为像素坐标
    let xv = 445 + p.at(0) / 4.0 * 413
    let yv = 444 - p.at(1) / 4.0 * 425
    P(xv, yv)
  }), close: true, stroke: (paint: red, thickness: th))
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 40
  let x1 = 848
  let y0 = 18
  let y1 = 834
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 1pt), fill: none)
  let X(v) = x0 + (v + 4) / 8 * (x1 - x0)
  let Y(v) = y1 - (v + 4) / 8 * (y1 - y0)
  for k in range(-4, 5) {
    draw.line(P(X(k), y1), P(X(k), y1 + 12), stroke: 1pt)
    draw.content(P(X(k), y1 + 28), anchor: "center", text(8.5pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })])
    draw.line(P(x0 - 12, Y(k)), P(x0, Y(k)), stroke: 1pt)
    draw.content(P(x0 - 20, Y(k)), anchor: "east", text(8.5pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })])
  }
  // 多条闭合轨道（半径 2.9..3.35，略带 10 次形变，越过扇区间隙的直线段）
  for (R, asym, ph) in ((2.92, 0.10, 0.00rad), (3.03, 0.12, 0.02rad), (3.14, 0.11, -0.02rad), (3.26, 0.13, 0.015rad), (3.36, 0.12, 0.0rad)) {
    let pts = ()
    for k in range(0, 40) {
      let a = k * 9deg
      // 10 重对称，带"扇区间隙直弦 + 扇区内弧"的折线特征
      let seg = calc.rem(k * 9.0, 36.0) / 36.0
      let rr = R * (1 + 0.045 * calc.cos(10 * a + ph * 10) + 0.02 * asym * 10 * calc.sin(10 * a))
      pts.push(P(X(rr / 4.0 * 4.0 * calc.cos(a) / 4.0 * 4.0 * 1.0) , Y(rr * calc.sin(a))))
      // 修正：X(v) 按数据单位（±4 m）直接映射
    }
    // 重新用正确坐标生成（半径数据单位 m）
    pts = ()
    for k in range(0, 40) {
      let a = k * 9deg
      let rr = R * (1 + 0.035 * calc.cos(10 * a + 0.6rad) + 0.012 * calc.cos(20 * a))
      pts.push(P(X(rr * calc.cos(a)), Y(rr * calc.sin(a))))
    }
    draw.line(..pts, close: true, stroke: (paint: red, thickness: 1.4pt))
  }
  // 图例
  draw.content(P(700, 40), anchor: "east", text(10pt)[RACCAM])
  draw.line(P(712, 42), P(820, 42), stroke: (paint: red, thickness: 1.6pt))
})
