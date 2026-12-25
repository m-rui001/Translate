// =====================================================================
// 图 11.8 —— 晶粒内滑移带与 ε-马氏体分布示意
// 原图：figures/fig_11_8.png（1016×290）
// (a) 多系交滑移（虚线）与 ε-马氏体（黄色椭球）；
// (b) 两组主滑移带（蓝色粗带）；(c) 滑移带与 ε-马氏体共存
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1016
#let H = 290
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#let cblue = rgb("#5b9bd5")
#let bandblue = rgb("#4a8ad4")
#let yel = rgb("#f3c13a")

// 直线与凸多边形的交段（返回两端点或 none）
#let clip-line(p, d, poly) = {
  let ts = ()
  let n = poly.len()
  for i in range(0, n) {
    let a = poly.at(i)
    let b = poly.at(calc.rem(i + 1, n))
    let ex = b.at(0) - a.at(0)
    let ey = b.at(1) - a.at(1)
    let den = d.at(0) * ey - d.at(1) * ex
    if calc.abs(den) > 0.001 {
      let t = ((a.at(0) - p.at(0)) * ey - (a.at(1) - p.at(1)) * ex) / den
      let s = ((a.at(0) - p.at(0)) * d.at(1) - (a.at(1) - p.at(1)) * d.at(0)) / den
      if s >= -0.001 and s <= 1.001 {
        ts.push(t)
      }
    }
  }
  if ts.len() >= 2 {
    let sorted = ts.sorted()
    let t0 = sorted.first()
    let t1 = sorted.last()
    return ((p.at(0) + d.at(0) * t0, p.at(1) + d.at(1) * t0), (p.at(0) + d.at(0) * t1, p.at(1) + d.at(1) * t1))
  }
  return none
}

// 旋转椭圆（24 边形近似）
#let ellrot(cx, cy, rx, ry, ang) = {
  let a = ang * calc.pi / 180
  let pts = ()
  for i in range(0, 24) {
    let t = 2 * calc.pi * i / 24
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts.push((cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)))
  }
  ln(pts, fill: yel, stroke: none)
}

// 六边形晶粒 + 顶点外延短线
#let grain(dx) = {
  let v = ((97 + dx, 30), (231 + dx, 30), (288 + dx, 145), (231 + dx, 255), (97 + dx, 255), (41 + dx, 145))
  ln(v, stroke: black + 1.2pt)
  let st = black + 1.0pt
  draw.line(P(97 + dx, 30), P(80 + dx, 5), stroke: st)
  draw.line(P(231 + dx, 30), P(248 + dx, 5), stroke: st)
  draw.line(P(41 + dx, 145), P(12 + dx, 145), stroke: st)
  draw.line(P(288 + dx, 145), P(317 + dx, 145), stroke: st)
  draw.line(P(97 + dx, 255), P(80 + dx, 282), stroke: st)
  draw.line(P(231 + dx, 255), P(248 + dx, 282), stroke: st)
}

#let hexv(dx) = ((97 + dx, 30), (231 + dx, 30), (288 + dx, 145), (231 + dx, 255), (97 + dx, 255), (41 + dx, 145))

// 画一条带（直线裁剪到晶粒内）
#let band(v, p, d, th: 9) = {
  let seg = clip-line(p, d, v)
  if seg != none {
    let a = seg.at(0)
    let b = seg.at(1)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    if len > 14 {
      let ux = dx / len
      let uy = dy / len
      let a2 = (a.at(0) + ux * 6, a.at(1) + uy * 6)
      let b2 = (b.at(0) - ux * 6, b.at(1) - uy * 6)
      draw.line(P(a2.at(0), a2.at(1)), P(b2.at(0), b2.at(1)), stroke: bandblue + th * u * 1cm)
    }
  }
}

// 在晶粒内绘制主滑移带组（dx 为晶粒平移量，坐标为 a 晶粒局部坐标）
#let bands(v, dx) = {
  // 四组向右上（-60°）的滑移带
  for off in (0, 22, 44, 86) {
    band(v, (70 + off + dx, 260), (0.5, -0.866))
  }
  // 两组向右下（+60°）的滑移带（自顶部）
  for off in (0, 32) {
    band(v, (142 + off + dx, 0), (0.55, 0.835))
  }
  // 左下三条水平带
  for y in (172, 196, 220) {
    band(v, (50 + dx, y), (1, 0))
  }
  // 右侧两条水平带
  for y in (130, 154) {
    band(v, (160 + dx, y), (1, 0))
  }
}

// 面板 (a) 中的黄色 ε-马氏体位置
#let epsi-a = (
  (143, 57, 20, 120), (161, 79, 20, 60), (174, 51, 19, 120), (215, 53, 19, 60),
  (108, 85, 19, 120), (236, 104, 19, 60), (217, 140, 19, 60), (77, 150, 19, 120),
  (99, 149, 19, 120), (129, 149, 19, 120), (183, 155, 19, 0), (253, 174, 19, 0),
  (118, 181, 19, 0), (197, 181, 19, 0), (97, 209, 19, 120), (186, 211, 19, 0),
  (223, 237, 19, 60), (177, 233, 19, 0),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  grain(0)
  let va = hexv(0)
  // 三系交滑移（浅蓝虚线）
  let dash = (paint: cblue, thickness: 1.0pt, dash: "dashed")
  // 水平族
  for y in (70, 105, 140, 175, 210, 240) {
    let seg = clip-line((0, y), (1, 0), va)
    if seg != none { draw.line(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), stroke: dash) }
  }
  // +60° 与 -60° 族
  for k in range(0, 9) {
    for dir in ((0.5, 0.866), (0.5, -0.866)) {
      let p = (60 + k * 30, 30)
      let seg = clip-line(p, dir, va)
      if seg != none { draw.line(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), stroke: dash) }
    }
  }
  // 黄色 ε-马氏体
  for (x, y, r, a) in epsi-a {
    ellrot(x, y, r, r * 0.42, a)
  }
  txt(48, 233, [(a)], size: 16pt, weight: "bold")

  // ================= (b) =================
  grain(342)
  let vb = hexv(342)
  bands(vb, 342)
  txt(352, 233, [(b)], size: 16pt, weight: "bold")

  // ================= (c) =================
  grain(684)
  let vc = hexv(684)
  bands(vc, 684)
  for (x, y, r, a) in epsi-a {
    ellrot(x + 685, y, r, r * 0.42, a)
  }
  txt(645, 233, [(c)], size: 16pt, weight: "bold")
})
