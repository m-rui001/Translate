// =====================================================================
// 图 2.7 —— 质子与中子的夸克组成（uud / udd）以及胶子传递相互作用
// 原图：fig_2.7.png（933×356 px）
// 纯 CeTZ：强子大圆、三个夸克圆、三边胶子螺旋线、图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 356
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#7a3d8c")
#let dblue = rgb("#2f4f9e")

// 胶子螺旋（在两点之间画线圈）
#let gluon(p1, p2, loops: 5, amp: 9, color: rgb("#333333")) = {
  let (x1, y1) = p1
  let (x2, y2) = p2
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let nx = -uy
  let ny = ux
  let n = loops * 10
  let prev = P(x1, y1)
  for i in range(1, n + 1) {
    let t = i / n
    let s = t * l
    let off = calc.sin(t * loops * 2 * calc.pi) * amp
    let cur = P(x1 + ux * s + nx * off, y1 + uy * s + ny * off)
    draw.line(prev, cur, stroke: (paint: color, thickness: 1.4pt))
    prev = cur
  }
}
// 强子模型：中心 cx,cy，夸克标签三元组，位置为三角顶点
#let hadron(cx, cy, labels) = {
  // 外圈淡蓝圆
  draw.circle(P(cx, cy), radius: 120 * u, fill: rgb("#e6f5fb"), stroke: (paint: rgb("#bfe6f5"), thickness: 1pt))
  let pts = ((cx, cy - 62), (cx - 62, cy + 42), (cx + 62, cy + 42))
  // 胶子三边
  gluon(pts.at(0), pts.at(1), loops: 4, amp: 8)
  gluon(pts.at(1), pts.at(2), loops: 4, amp: 8)
  gluon(pts.at(2), pts.at(0), loops: 4, amp: 8)
  // 夸克圆
  for (i, (qx, qy)) in pts.enumerate() {
    let lab = labels.at(i)
    let col = if lab == "u" { purple } else { dblue }
    draw.circle(P(qx, qy), radius: 26 * u, fill: col, stroke: none)
    T(qx, qy, lab, size: 14pt, fill: white)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 质子 P+
  T(150, 24, [P⁺], size: 15pt, weight: "bold")
  hadron(160, 210, ("u", "u", "d"))

  // 中子 n
  T(430, 24, [n], size: 15pt, weight: "bold")
  hadron(440, 210, ("d", "u", "d"))

  // 图例框
  draw.rect(P(710, 135), P(925, 270), fill: white, stroke: (paint: rgb("#5aa9d6"), thickness: 1.4pt))
  // 胶子线圈
  gluon((735, 158), (860, 158), loops: 4, amp: 7)
  T(895, 158, [胶子], size: 11pt, anchor: "west")
  T(770, 196, [P⁺], size: 12pt, weight: "bold")
  T(852, 196, [质子], size: 11pt)
  T(770, 236, [n], size: 12pt, weight: "bold")
  T(852, 236, [中子], size: 11pt)
})
