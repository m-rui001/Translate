// =====================================================================
// 图 2.12 —— 放射性衰变链 A→B→C→D 与产物活度/数量随时间变化曲线
// 原图：fig_2.12.png（617×1110 px）
// 纯 CeTZ：上方彩色母核/子核、λ 箭头；下方 (a) 累积 (b) 衰变/生长曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 1110
#let wcm = 9
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 11pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

// 箭头
#let arrow(x1, y1, x2, y2, th: 1.6pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: th)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 12 - uy * 6, y2 - uy * 12 + ux * 6), stroke: th)
  draw.line(P(x2, y2), P(x2 - ux * 12 + uy * 6, y2 - uy * 12 - ux * 6), stroke: th)
}
// 曲线
#let curve(pts, th: 1.6pt, dash: none) = {
  for i in range(pts.len() - 1) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: black, thickness: th, dash: dash))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 顶部衰变链 ============
  let cols = (rgb("#d02020"), rgb("#1a8a3a"), rgb("#2b3f9c"), rgb("#111111"))
  let names = ("A", "B", "C", "D")
  let xs = (40, 200, 388, 570)
  for i in range(4) {
    draw.circle(P(xs.at(i), 80), radius: 27 * u, fill: cols.at(i), stroke: none)
    T(xs.at(i), 28, names.at(i), size: 20pt)
  }
  // λ 箭头
  for i in range(3) {
    let a = xs.at(i) + 37
    let b = xs.at(i + 1) - 37
    arrow(a, 80, b, 80, th: 2pt)
    let lam = ("λ_A", "λ_B", "λ_C").at(i)
    T((a + b) / 2, 56, [$#lam$], size: 13pt)
  }

  // ============ 面板 a ============
  T(22, 218, [a], size: 13pt, weight: "bold")
  // 坐标轴
  arrow(90, 570, 90, 215, th: 1.6pt)
  arrow(90, 570, 560, 570, th: 1.6pt)
  T(105, 232, [N], size: 14pt)
  T(553, 598, [t], size: 14pt)
  // 线性渐近线（虚线）
  draw.line(P(92, 568), P(160, 228), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 饱和曲线
  let pts = ()
  for i in range(0, 101) {
    let t = i / 100
    let x = 90 + t * 460
    let y = 570 - 310 * (1 - calc.exp(-4.2 * t))
    pts.push(P(x, y))
  }
  curve(pts, th: 1.8pt)

  // ============ 面板 b ============
  T(22, 655, [b], size: 13pt, weight: "bold")
  arrow(90, 1010, 90, 650, th: 1.6pt)
  arrow(90, 1010, 560, 1010, th: 1.6pt)
  T(105, 668, [N], size: 14pt)
  T(553, 1038, [t], size: 14pt)

  // A 曲线：指数衰变（虚线）
  let pa = ()
  for i in range(0, 101) {
    let t = i / 100
    let x = 90 + t * 460
    let y = 1010 - 330 * calc.exp(-2.0 * t)
    pa.push(P(x, y))
  }
  curve(pa, th: 1.4pt, dash: "dashed")
  T(495, 880, [A], size: 20pt)

  // B 曲线：先升后降（点线）
  let pb = ()
  for i in range(0, 101) {
    let t = i / 100
    let x = 90 + t * 400
    // Bateman 型：t*exp(-k t)
    let y = 1010 - 480 * (t * 5.0) * calc.exp(-2.6 * t) * 2.2
    pb.push(P(x, y))
  }
  curve(pb, th: 1.4pt, dash: "dotted")
  T(350, 938, [B], size: 20pt)

  // C 曲线：累积饱和（实线）
  let pc = ()
  for i in range(0, 101) {
    let t = i / 100
    let x = 90 + t * 430
    let y = 1010 - 280 * (1 - calc.exp(-2.2 * t))
    pc.push(P(x, y))
  }
  curve(pc, th: 1.8pt)
  T(448, 715, [C], size: 20pt)
})
