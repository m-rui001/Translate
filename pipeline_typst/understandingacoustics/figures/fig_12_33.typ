// 图 12.33 无限障板圆形活塞的六种 ka 指向性极坐标图（a–f）及指向性指数 DI
#set page(width: 14cm, height: 14.12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1074
#let H = 1083
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grid = luma(190)

// 一阶贝塞尔函数 J1(x)（幂级数，x ≤ 12 收敛良好）
#let j1(x) = {
  let sum = 0
  let term = x / 2
  let n = 0
  while n < 28 and calc.abs(term) > 1e-9 {
    sum += term
    n += 1
    term = -term * (x / 2) * (x / 2) / (n * (n + 1))
  }
  sum
}
// 活塞指向性（线性）：2 J1(v)/v
#let piston(v) = if calc.abs(v) < 1e-6 { 1 } else { 2 * j1(v) / v }

// 六个面板参数：ka 与 DI
#let cases = ((1, "3.8"), (2, "5.9"), (3, "9.3"), (4, "12.3"), (5, "14.1"), (10, "20.0"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for idx in range(6) {
    let col = calc.rem(idx, 3)
    let row = calc.floor(idx / 3)
    let cx = 175 + col * 360
    let cy = 250 + row * 520
    let R = 148
    let (ka, di) = cases.at(idx)
    // 极坐标网格：-30..0 dB（4 个同心圆）
    for k in range(1, 5) {
      draw.circle(P(cx, cy), radius: R * k / 4 * u, fill: none, stroke: 0.5pt + grid)
    }
    // 辐射线（0°上、±30、±60、±90）
    for a in (0, 30, 60, 90, 120, 150, 180) {
      let aa = a * 1deg
      draw.line(P(cx, cy), P(cx + R * calc.sin(aa), cy - R * calc.cos(aa)), stroke: 0.5pt + grid)
    }
    // 指向性曲线：r = (30 + 20log10|H|)/30
    let pts = ()
    for i in range(181) {
      let a = (-90 + i) * 1deg
      let v = ka * calc.sin(a)
      let h = calc.abs(piston(v))
      let db = if h < 1e-4 { -35 } else { 20 * calc.log(h, base: 10) }
      let r = calc.min(1, calc.max(0, (30 + db) / 30)) * R
      pts.push(P(cx + r * calc.sin(a), cy - r * calc.cos(a)))
    }
    draw.line(..pts, stroke: 1.2pt + ink)
    // 角度标注
    draw.content(P(cx, cy - R - 16), anchor: "center", text(size: 8.5pt)[0°])
    draw.content(P(cx - R - 14, cy), anchor: "east", text(size: 8.5pt)[90°])
    draw.content(P(cx + R + 14, cy), anchor: "west", text(size: 8.5pt)[90°])
    // DI 方框
    draw.rect(P(cx + 38, cy + R - 6), P(cx + 122, cy + R + 26), fill: white, stroke: 1pt + ink)
    draw.content(P(cx + 80, cy + R + 10), anchor: "center", text(size: 8.5pt)[$"DI" = #di " dB"$])
    // 子图编号
    draw.content(P(cx - R + 12, cy + R + 28), anchor: "center", text(size: 10pt)[(#("abcdef".at(idx)))])
  }
})
