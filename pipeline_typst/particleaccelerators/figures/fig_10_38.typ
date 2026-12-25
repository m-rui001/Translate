// 图 10.39  纵向相空间：左 T [rad] 对 Y [m]；右 P [rad] 对 Z [m]（15 MeV 与 180 MeV，密集粒子云）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt)
#let W = 1358
#let H = 464
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 非线性哈希伪随机（避免线性同余在顺序种子下产生条纹）
#let rnd(seed) = {
  let x = calc.sin(seed * 12.9898 + 78.233) * 43758.5453
  x - calc.floor(x)
}
#let gauss(seed) = rnd(seed * 2 + 11) + rnd(seed * 2 + 12) - 1
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：T vs Y =================
  let lx0 = 66
  let lx1 = 596
  let ly0 = 30
  let ly1 = 420
  let LX(v) = lx0 + (v - 2.83) / 0.58 * (lx1 - lx0)
  let LY(v) = ly1 - v / 0.33 * (ly1 - ly0)
  draw.content(P((lx0 + lx1) / 2, 6), anchor: "north", text(10pt)[T  (rad) 随 Y  (m) 变化])
  draw.rect(P(lx0, ly0), P(lx1, ly1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  for k in range(0, 6) {
    let v = 2.9 + k * 0.1
    draw.line(P(LX(v), ly1), P(LX(v), ly1 - 7), stroke: 0.6pt)
    draw.line(P(LX(v), ly0), P(LX(v), ly0 + 7), stroke: 0.6pt)
    draw.content(P(LX(v), ly1 + 14), anchor: "north", text(9pt)[#(if k == 0 { "2.9" } else if k == 5 { "3.4" } else { str(calc.round(v, digits: 1)) })])
  }
  for k in range(1, 7) {
    let v = k * 0.05
    draw.line(P(lx0, LY(v)), P(lx0 + 7, LY(v)), stroke: 0.6pt)
    draw.line(P(lx1, LY(v)), P(lx1 - 7, LY(v)), stroke: 0.6pt)
    draw.content(P(lx0 - 8, LY(v)), anchor: "east", text(9pt)[#(if k == 1 { "0.05" } else { str(calc.round(v, digits: 1)) })])
  }
  draw.content(P(lx0 - 8, LY(0)), anchor: "east", text(9pt)[0.0])
  // 密集体：沿斜线 T(Y) ≈ 0.302 - 0.55*(Y-2.85) 的带状点云
  for i in range(22000) {
    let yv = 2.855 + rnd(300 + i * 3) * 0.53
    let tc = 0.302 - 0.55 * (yv - 2.855)
    let width = 0.006 + 0.011 * calc.exp(-calc.pow((yv - 3.07) / 0.24, 2))
    let tv = tc + width * (rnd(400 + i * 5) * 2 - 1)
    if tv > 0.002 and tv < 0.325 { draw.circle(P(LX(yv), LY(tv)), radius: 0.7 * u, fill: black, stroke: none) }
  }

  // ================= 右：P vs Z =================
  let rx0 = 758
  let rx1 = 1340
  let rX(v) = rx0 + (v + 4.6e-5) / 9.2e-5 * (rx1 - rx0)
  let rY(v) = ly1 - (v + 1.6e-5) / 3.8e-5 * (ly1 - ly0)
  draw.content(P((rx0 + rx1) / 2, 6), anchor: "north", text(10pt)[P  (rad) 随 Z  (m) 变化])
  draw.rect(P(rx0, ly0), P(rx1, ly1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  draw.line(P(rx0, rY(0)), P(rx1, rY(0)), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(rX(0), ly0), P(rX(0), ly1), stroke: (paint: black, thickness: 0.6pt))
  for (v, lab) in ((-4e-5, [−0.4]), (-2e-5, [−0.2]), (0.0, [0.0]), (2e-5, [0.2]), (4e-5, [0.4])) {
    draw.line(P(rX(v), ly1), P(rX(v), ly1 - 7), stroke: 0.6pt)
    draw.line(P(rX(v), ly0), P(rX(v), ly0 + 7), stroke: 0.6pt)
    draw.content(P(rX(v), ly1 + 11), anchor: "north", text(8pt)[#lab])
    draw.content(P(rX(v), ly1 + 22), anchor: "north", text(8pt)[E−4])
  }
  for (v, lab) in ((-1.5e-5, [−0.15]), (-1.0e-5, [−0.1]), (-0.5e-5, [−0.05]), (0.0, [0.0]), (0.5e-5, [0.05]), (1.0e-5, [0.1]), (1.5e-5, [0.15]), (2.0e-5, [0.2])) {
    draw.line(P(rx0, rY(v)), P(rx0 + 7, rY(v)), stroke: 0.6pt)
    draw.line(P(rx1, rY(v)), P(rx1 - 7, rY(v)), stroke: 0.6pt)
    draw.content(P(rx0 - 6, rY(v)), anchor: "east", text(7.5pt)[#lab E−4])
  }
  // 15 MeV：弥散的对角椭圆云（沿长轴约 34°）
  let th = 22deg
  for i in range(7000) {
    let u1 = gauss(500 + i * 3)
    let u2 = gauss(600 + i * 5)
    let a = 3.2e-5
    let b = 1.15e-5
    let q = 0.80 + 0.4 * rnd(700 + i * 7)
    let ex = a * q * u1
    let ey = b * q * u2
    let zv = ex * calc.cos(th) - ey * calc.sin(th)
    let pv = ex * calc.sin(th) + ey * calc.cos(th)
    if calc.abs(zv) < 4.5e-5 and calc.abs(pv) < 1.9e-5 {
      draw.circle(P(rX(zv), rY(pv)), radius: 0.42 * u, fill: black, stroke: none)
    }
  }
  // 180 MeV：粗黑椭圆环（中空，确定性参数采样）
  for i in range(5200) {
    let t = i / 5200 * 2 * calc.pi
    let q = 1 + 0.06 * (rnd(900 + i * 3) * 2 - 1)
    let ex = 1.85e-5 * q * calc.cos(t)
    let ey = 3.7e-6 * q * calc.sin(t)
    let zv = -1.8e-6 + ex * calc.cos(th) - ey * calc.sin(th)
    let pv = ex * calc.sin(th) + ey * calc.cos(th)
    draw.circle(P(rX(zv), rY(pv)), radius: 0.65 * u, fill: black, stroke: none)
  }
  // 标签
  draw.content(P(rX(-2.3e-5), rY(0.60e-5)), anchor: "center", text(11pt)[15 MeV])
  draw.content(P(rX(0.1e-5), rY(-0.35e-5)), anchor: "center", text(12pt)[180 MeV])
})
