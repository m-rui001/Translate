// =====================================================================
// 图 5.3 —— 阻碍安全文化的七种态度（愤怒的双眼与清单）
// 原图：fig5.3.png（483×625 px）
// 上方为一双怒目（粗黑眉弓 + 红色内弧 + 红色眼白 + 黑色瞳孔）；
// 下方七个黑色箭头项目符号列出：ARROGANCE、DENIAL、BLAME、
// MESSENGER SHOOTING、AVERTING GAZE、HIERARCHIES、PASSIVE LEARNING。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9
#let PW = 483
#let PH = 625
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 11pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 三次 Bezier 采样
#let bez-pts(p0, p1, p2, p3, n: 24) = {
  let out = ()
  for i in range(0, n + 1) {
    let t = i / n; let mt = 1 - t
    let x = mt*mt*mt*p0.at(0) + 3*mt*mt*t*p1.at(0) + 3*mt*t*t*p2.at(0) + t*t*t*p3.at(0)
    let y = mt*mt*mt*p0.at(1) + 3*mt*mt*t*p1.at(1) + 3*mt*t*t*p2.at(1) + t*t*t*p3.at(1)
    out.push(P(x, y))
  }
  out
}

// 一只眼睛（含眉毛），side=0 左眼，side=1 右眼（镜像）
#let eye(mx, my, side) = {
  let s = if side == 0 { 1 } else { -1 }
  let X(x) = mx + s * x
  // 灰色投影
  draw.line(..bez-pts((X(-85), my - 45), (X(-30), my - 85), (X(45), my - 95), (X(85), my - 55)),
    stroke: (paint: rgb("#cfcfcf"), thickness: 7pt))
  // 黑色眉弓
  draw.line(..bez-pts((X(-82), my - 40), (X(-25), my - 80), (X(48), my - 90), (X(88), my - 50)),
    stroke: (paint: black, thickness: 5.5pt))
  // 红色内弧
  draw.line(..bez-pts((X(-62), my - 28), (X(-30), my - 58), (X(15), my - 68), (X(50), my - 55)),
    stroke: (paint: rgb("#d81e1e"), thickness: 4.5pt))
  // 上眼睑黑色粗线
  draw.line(..bez-pts((X(-82), my - 4), (X(-35), my - 20), (X(30), my - 22), (X(86), my - 6)),
    stroke: (paint: black, thickness: 4.5pt))
  // 下眼睑
  draw.line(..bez-pts((X(-80), my + 2), (X(-35), my + 12), (X(30), my + 12), (X(84), my - 2)),
    stroke: (paint: black, thickness: 2.2pt))
  // 红色眼白（椭圆）
  let ex = X(2)
  draw.circle(P(ex, my + 8), radius: (58 * u, 27 * u), fill: rgb("#e21b1b"), stroke: none)
  // 黑色瞳孔
  draw.circle(P(X(-12), my + 8), radius: 17 * u, fill: black, stroke: none)
  draw.circle(P(X(-19), my + 2), radius: 4 * u, fill: white, stroke: none)
}

// 列表项箭头（黑色三角箭头 + 白色内线）
#let bullet(y) = {
  draw.line(P(12, y - 10), P(38, y), P(12, y + 10), P(20, y), close: true, fill: black, stroke: none)
  draw.line(P(22, y), P(34, y), stroke: (paint: white, thickness: 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 怒目 ----------
  eye(150, 165, 0)
  eye(340, 165, 1)

  // ---------- 七项清单 ----------
  let items = ("ARROGANCE", "DENIAL", "BLAME", "MESSENGER SHOOTING", "AVERTING GAZE", "HIERARCHIES", "PASSIVE LEARNING")
  let ys = (286, 326, 369, 410, 458, 507, 566)
  for (i, nm) in items.enumerate() {
    bullet(ys.at(i))
    draw.content(P(58, ys.at(i)), text(size: 11.6pt)[#nm], anchor: "west")
  }
})
