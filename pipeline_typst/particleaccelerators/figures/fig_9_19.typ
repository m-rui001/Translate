// 图 9.16  (φ, dp/p) 纵向相空间分界线：SATURNE 2（50 MeV 注入）φs = 0、15°、30°、60° 四幅
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 2.76cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt)
#let W = 1358
#let H = 250
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 单幅面板边框与刻度
#let frame(ox, ow, oy0, oy1, title: none) = {
  draw.rect(P(ox, oy0), P(ox + ow, oy1), stroke: (paint: black, thickness: 0.6pt), fill: none)
  // 横轴刻度 -3..3、纵轴刻度 -5..5
  for v in (-3, -2, -1, 0, 1, 2, 3) {
    let x = ox + ow / 2 + v / 3.2 * (ow / 2)
    draw.line(P(x, (oy0 + oy1) / 2), P(x, (oy0 + oy1) / 2 - 3), stroke: 0.4pt)
  }
  draw.line(P(ox, (oy0 + oy1) / 2), P(ox + ow, (oy0 + oy1) / 2), stroke: (paint: black, thickness: 0.5pt))
}
// 左起第 1 幅（φs = 0，固定桶）：4 条闭合等能线
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let y0 = 8
  let y1 = 226
  let yc = 117
  let sy = 20.5 // 每单位 dp 的像素
  // ---------- 面板 1 ----------
  let ox = 45
  let ow = 290
  frame(ox, ow, y0, y1)
  draw.content(P(ox + 150, 2), anchor: "north", text(5.5pt)[初始能量: 50 MeV. dp/p (x10⁻³) 随 相位 (rad) 变化])
  for v in (-5, -3, -1, 1, 3, 5) {
    draw.content(P(ox - 4, yc - v * sy), anchor: "east", text(5pt)[#v])
    draw.line(P(ox, yc - v * sy), P(ox + 4, yc - v * sy), stroke: 0.35pt)
  }
  for v in (-3, -2, -1, 0, 1, 2, 3) {
    draw.content(P(ox + ow / 2 + v * 45, y1 + 12), anchor: "center", text(5pt)[#v])
  }
  // 分界线（眼形）：y = ±3.8 sin(φ/2)
  let sep = ()
  for k in range(0, 101) {
    let ph = -calc.pi + k / 100 * 2 * calc.pi
    sep.push(P(ox + ow / 2 + ph * 45, yc - 3.8 * calc.sin(ph / 2) * sy))
  }
  draw.line(..sep, stroke: (paint: black, thickness: 0.8pt))
  for k in range(0, 101) {
    let ph = -calc.pi + k / 100 * 2 * calc.pi
    sep.at(k) = P(ox + ow / 2 + ph * 45, yc + 3.8 * calc.sin(ph / 2) * sy)
  }
  draw.line(..sep, stroke: (paint: black, thickness: 0.8pt))
  // 内部闭合等能线（椭圆族，幅度 0.9/1.7/2.5）
  for (a, b) in ((0.85, 0.72), (1.6, 1.35), (2.35, 1.95)) {
    let pts = ()
    for k in range(0, 81) {
      let t = k / 80 * 2 * calc.pi
      pts.push(P(ox + ow / 2 + a * 45 * calc.cos(t), yc - b * sy * calc.sin(t)))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 0.7pt))
  }
  // ---------- 面板 2：φs = 15° ----------
  let ox = 350
  let ow = 290
  frame(ox, ow, y0, y1)
  for v in (-3, -2, -1, 0, 1, 2, 3) { draw.content(P(ox + ow / 2 + v * 45, y1 + 12), anchor: "center", text(5pt)[#v]) }
  for v in (-5, -3, -1, 1, 3, 5) {
    draw.line(P(ox, yc - v * sy), P(ox + 4, yc - v * sy), stroke: 0.35pt)
  }
  // 分界线（右端在 φs 附近收拢）
  let pt2 = ()
  let A2 = ()
  for k in range(0, 101) {
    let t = k / 100 * 2 * calc.pi
    let x = 1.25 * calc.cos(t) * 0.85
    let y = 1.0 * calc.sin(t)
    // 用偏心椭圆近似分界线：右侧尖点位于 (2.9,0)
    let xx = 0.25 + 2.65 * calc.cos(t)
    let yy = 3.15 * calc.sin(t) * (1 + 0.18 * calc.cos(t))
    A2.push(P(ox + ow / 2 + xx * 45, yc - yy * sy))
  }
  draw.line(..A2, stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  // 内部闭合轨道
  for (rx, ry, cx) in ((0.95, 1.25, 0.05), (0.36, 0.52, 0.08)) {
    let pts = ()
    for k in range(0, 61) {
      let t = k / 60 * 2 * calc.pi
      pts.push(P(ox + ow / 2 + (cx + rx * calc.cos(t)) * 45, yc - ry * sy * calc.sin(t)))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 0.7pt))
  }
  // 右下尾线
  draw.line(P(ox + ow / 2 + 2.9 * 45, yc), P(ox + ow / 2 + 2.95 * 45, yc + 0.6 * sy), P(ox + ow / 2 + 2.5 * 45, yc + 1.1 * sy),
    stroke: (paint: black, thickness: 0.7pt))
  // ---------- 面板 3：φs = 30° ----------
  let ox = 658
  let ow = 290
  frame(ox, ow, y0, y1)
  for v in (-3, -2, -1, 0, 1, 2, 3) { draw.content(P(ox + ow / 2 + v * 45, y1 + 12), anchor: "center", text(5pt)[#v]) }
  for v in (-5, -3, -1, 1, 3, 5) { draw.line(P(ox, yc - v * sy), P(ox + 4, yc - v * sy), stroke: 0.35pt) }
  let A3 = ()
  for k in range(0, 101) {
    let t = k / 100 * 2 * calc.pi
    let xx = 0.95 + 1.95 * calc.cos(t)
    let yy = 2.55 * calc.sin(t) * (1 + 0.16 * calc.cos(t))
    A3.push(P(ox + ow / 2 + xx * 45, yc - yy * sy))
  }
  draw.line(..A3, stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  for (rx, ry, cx) in ((0.55, 0.85, 0.25), (0.22, 0.38, 0.26)) {
    let pts = ()
    for k in range(0, 61) {
      let t = k / 60 * 2 * calc.pi
      pts.push(P(ox + ow / 2 + (cx + rx * calc.cos(t)) * 45, yc - ry * sy * calc.sin(t)))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 0.7pt))
  }
  draw.line(P(ox + ow / 2 + 2.9 * 45, yc), P(ox + ow / 2 + 2.95 * 45, yc + 0.65 * sy), P(ox + ow / 2 + 2.55 * 45, yc + 1.1 * sy),
    stroke: (paint: black, thickness: 0.7pt))
  // ---------- 面板 4：φs = 60° ----------
  let ox = 966
  let ow = 290
  frame(ox, ow, y0, y1)
  for v in (-3, -2, -1, 0, 1, 2, 3) { draw.content(P(ox + ow / 2 + v * 45, y1 + 12), anchor: "center", text(5pt)[#v]) }
  for v in (-5, -3, -1, 1, 3, 5) { draw.line(P(ox, yc - v * sy), P(ox + 4, yc - v * sy), stroke: 0.35pt) }
  let A4 = ()
  for k in range(0, 101) {
    let t = k / 100 * 2 * calc.pi
    let xx = 1.35 + 0.85 * calc.cos(t)
    let yy = 0.95 * calc.sin(t) * (1 + 0.22 * calc.cos(t))
    A4.push(P(ox + ow / 2 + xx * 45, yc - yy * sy))
  }
  draw.line(..A4, stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  let pts = ()
  for k in range(0, 61) {
    let t = k / 60 * 2 * calc.pi
    pts.push(P(ox + ow / 2 + (1.3 + 0.28 * calc.cos(t)) * 45, yc - 0.33 * sy * calc.sin(t)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(ox + ow / 2 + 2.2 * 45, yc), P(ox + ow / 2 + 2.95 * 45, yc + 1.4 * sy), stroke: (paint: black, thickness: 0.7pt))
})
