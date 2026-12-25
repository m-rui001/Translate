// 图 9.26  第 3 整数（左：Y',Y）与第 4 整数（右：X',X）共振相空间肖像（约 10^4 圈，zpop）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt)
#let W = 1358
#let H = 462
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 用折线画闭合轨道族
#let loop(cx, cy, rx, ry, rot: 0deg, n: 64, dash: "solid", th: 0.55pt) = {
  let pts = ()
  for k in range(0, n + 1) {
    let t = k / n * 2 * calc.pi
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    let xr = x * calc.cos(rot) - y * calc.sin(rot)
    let yr = x * calc.sin(rot) + y * calc.cos(rot)
    pts.push(P(cx + xr, cy + yr))
  }
  draw.line(..pts, stroke: (paint: black, thickness: th, dash: dash))
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================== 左：第 3 整数共振 ==================
  // 标题
  draw.content(P(8, 8), anchor: "north-west", text(8pt)[Zgoubi | Zpop])
  draw.content(P(8, 22), anchor: "north-west", text(7pt)[28-08-2023])
  draw.content(P(320, 10), anchor: "north", text(8pt)[Y'  (mrad) 随 Y  (cm) 变化])
  // 绘图框 Y∈[-14,10], Y'∈[-6.5,6.5]
  let lx0 = 48
  let lx1 = 632
  let ly0 = 12
  let ly1 = 448
  let LX(v) = lx0 + (v + 14) / 24 * (lx1 - lx0)
  let LY(v) = (ly0 + ly1) / 2 - v / 6.5 * ((ly1 - ly0) / 2)
  draw.rect(P(lx0, ly0), P(lx1, ly1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  draw.line(P(lx0, LY(0)), P(lx1, LY(0)), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(LX(0), ly0), P(LX(0), ly1), stroke: (paint: black, thickness: 0.7pt))
  for v in (-12, -8, -4, 0, 4, 8) {
    draw.line(P(LX(v), ly1), P(LX(v), ly1 - 7), stroke: 0.5pt)
    draw.line(P(LX(v), ly0), P(LX(v), ly0 + 7), stroke: 0.5pt)
    draw.content(P(LX(v), ly1 + 13), anchor: "center", text(7pt)[#v])
  }
  for v in (-6, -4, -2, 0, 2, 4, 6) {
    draw.line(P(lx0, LY(v)), P(lx0 + 7, LY(v)), stroke: 0.5pt)
    draw.line(P(lx1, LY(v)), P(lx1 - 7, LY(v)), stroke: 0.5pt)
    draw.content(P(lx0 - 5, LY(v)), anchor: "east", text(7pt)[#v])
  }
  // 左侧大眼形闭合曲线（中心约 Y=-9）
  loop(LX(-9), LY(0), (LX(-4.2) - LX(-9)), (LY(1.35) - LY(0)), dash: "solid")
  loop(LX(-9), LY(0), (LX(-3.2) - LX(-9)), (LY(1.65) - LY(0)), dash: "dashed")
  // 中央小椭圆与尖点分支
  loop(LX(0.1), LY(0), 16, 14, dash: "solid")
  for sgn in (1, -1) {
    draw.line(..(((-2.4, 0.0), (-2.0, 0.55 * sgn), (-1.4, 0.85 * sgn), (-0.8, 1.05 * sgn), (-0.3, 1.9 * sgn),
      (0.0, 0.85 * sgn), (0.2, 0.25 * sgn), (0.45, 0.1 * sgn), (0.6, 0.0)).map(p => P(LX(p.at(0)), LY(p.at(1))))),
      stroke: (paint: black, thickness: 0.55pt))
    // 竖向外弯曲线
    draw.line(..((0.0, 0.9 * sgn), (-0.15, 1.8 * sgn), (-0.35, 3.0 * sgn), (-0.55, 4.4 * sgn), (-0.85, 5.7 * sgn))
      .map(p => P(LX(p.at(0)), LY(p.at(1)))), stroke: (paint: black, thickness: 0.5pt))
    draw.line(..((0.1, 1.0 * sgn), (-0.35, 2.0 * sgn), (-0.75, 3.2 * sgn), (-1.05, 4.5 * sgn), (-1.25, 5.8 * sgn))
      .map(p => P(LX(p.at(0)), LY(p.at(1)))), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
    // 右侧大叶形闭合轨道（上、下）
    loop(LX(3.4), LY(3.0 * sgn), (LX(6.8) - LX(3.4)), (LY(5.5 * sgn) - LY(3.0 * sgn)), rot: 42deg * sgn, dash: "solid")
    loop(LX(3.4), LY(2.9 * sgn), (LX(7.2) - LX(3.4)), (LY(5.8 * sgn) - LY(2.9 * sgn)), rot: 42deg * sgn, dash: "dashed")
    draw.line(..((0.6, 0.0), (1.0, 0.85 * sgn), (1.6, 1.35 * sgn), (2.6, 1.75 * sgn), (4.2, 3.1 * sgn),
      (5.4, 4.4 * sgn), (6.2, 5.5 * sgn)).map(p => P(LX(p.at(0)), LY(p.at(1)))), stroke: (paint: black, thickness: 0.55pt))
  }

  // ================== 右：第 4 整数共振 ==================
  draw.content(P(748, 8), anchor: "north-west", text(8pt)[Zgoubi | Zpop])
  draw.content(P(748, 22), anchor: "north-west", text(7pt)[28-08-2023])
  draw.content(P(1040, 10), anchor: "north", text(8pt)[X'  (mrad) 随 X  (cm) 变化])
  let rx0 = 754
  let rx1 = 1330
  let ry0 = 12
  let ry1 = 448
  let RX(v) = rx0 + (v + 2.5) / 4.7 * (rx1 - rx0)
  let RY(v) = (ry0 + ry1) / 2 - v / 1.5 * ((ry1 - ry0) / 2)
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  draw.line(P(rx0, RY(0)), P(rx1, RY(0)), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(RX(0), ry0), P(RX(0), ry1), stroke: (paint: black, thickness: 0.7pt))
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(RX(v), ry1), P(RX(v), ry1 - 7), stroke: 0.5pt)
    draw.line(P(RX(v), ry0), P(RX(v), ry0 + 7), stroke: 0.5pt)
    draw.content(P(RX(v), ry1 + 13), anchor: "center", text(7pt)[#v])
  }
  for v in (-1.5, -1, -0.5, 0, 0.5, 1, 1.5) {
    draw.line(P(rx0, RY(v)), P(rx0 + 7, RY(v)), stroke: 0.5pt)
    draw.line(P(rx1, RY(v)), P(rx1 - 7, RY(v)), stroke: 0.5pt)
    draw.content(P(rx0 - 5, RY(v)), anchor: "east", text(7pt)[#v])
  }
  // 嵌套的圆角方形/星形不变量曲线：r(θ) 用超椭圆 + 4 次谐波调制
  let star(a, b, dent: 0.12, dash: "solid", th: 0.55pt) = {
    let pts = ()
    for k in range(0, 121) {
      let t = k / 120 * 2 * calc.pi
      let xx = a * (calc.cos(t) + dent * calc.cos(3 * t))
      let yy = b * (calc.sin(t) - dent * calc.sin(3 * t))
      pts.push(P(RX(xx), RY(yy)))
    }
    draw.line(..pts, stroke: (paint: black, thickness: th, dash: dash))
  }
  star(2.05, 1.16, dent: 0.10, dash: "dashed")
  star(1.62, 0.92, dent: 0.10, dash: "solid")
  star(1.36, 0.78, dent: 0.14, dash: "dashed")
  star(0.92, 0.50, dent: 0.24, dash: "solid")
  star(0.62, 0.36, dent: 0.30, dash: "dashed")
  // 中心圆与四个小椭圆（稳定岛）
  loop(RX(0), RY(0), RX(0.26) - RX(0), RY(0) - RY(0.26), dash: "solid")
  loop(RX(0), RY(0), RX(0.085) - RX(0), RY(0) - RY(0.085), dash: "solid")
  for sx in (-1, 1) {
    for sy in (-1, 1) {
      loop(RX(0.82 * sx), RY(0.5 * sy), RX(0.14) - RX(0), RY(0) - RY(0.15), dash: "solid")
    }
  }
})
