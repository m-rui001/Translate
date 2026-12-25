// =====================================================================
// 图 contact_coordinates_2d —— 2D 接触坐标：间隙函数与法向/切向
// 原图：figures/contact_coordinates_2d.jpg（1651×455）
// 三个子图：(a) 间隙 φ(q)；(b) 法向 n 与切向 t；(c) d1、d2 方向。
// 绿色圆与蓝色曲面的斜线排线、红色箭头按原图手绘草图复现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1600
#let H = 440
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let circle = k.circle
#let ln = k.ln
#let arr = k.arr
#let curve = k.curve
#let txt = k.txt

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")
#let green = rgb("#86b83e")
#let blue = rgb("#2586d4")
#let red = rgb("#c0392b")

// 圆内斜排线（左下→右上，方向与手绘排线一致）
#let hatch-circle(cx, cy, r, col, n: 10) = {
  let ux = 0.669
  let uy = -0.743
  let nx = 0.743
  let ny = 0.669
  for i in range(-n, n + 1) {
    let c = i / (n + 0.6) * r * 0.90
    let s = calc.sqrt(calc.max(r * r - c * c, 0.0)) * (0.84 + 0.07 * calc.sin(i * 1.9))
    if s > 6 {
      let bx = cx + c * nx
      let by = cy + c * ny
      let t0 = s * (0.02 + 0.04 * calc.abs(calc.sin(i * 2.3)))
      ln((bx - (s - t0) * ux, by - (s - t0) * uy), (bx + (s - t0) * ux, by + (s - t0) * uy), stroke: st(col, 1.35pt))
    }
  }
}

// 蓝色穹顶弧线（相对每个子图的局部 x 坐标）
#let dome-pts = (
  (240, 342), (254, 303), (278, 262), (310, 226), (350, 202),
  (395, 187), (440, 185), (482, 197), (518, 220), (548, 248), (570, 280),
)

// 取穹顶在 x 处的弧线 y（分段线性插值，供排线裁剪）
#let dome-y(x, pts) = {
  let y = 342.0
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    if x >= a.at(0) and x <= b.at(0) {
      y = a.at(1) + (b.at(1) - a.at(1)) * (x - a.at(0)) / (b.at(0) - a.at(0))
      break
    }
  }
  y
}

// 穹顶内部斜排线：从底边向右上延伸，止于弧线
#let hatch-dome(dx, pts, col) = {
  let x0 = pts.at(0).at(0)
  let x1 = pts.at(pts.len() - 1).at(0)
  let ux = 0.63
  let uy = -0.777
  let idx = 0
  for xs in range(0, 19) {
    let bx = x0 + 10 + xs * 15.2
    if bx > x1 - 10 { continue }
    let yb = 337 - 4 * calc.sin(xs * 1.7)
    if dome-y(bx, pts) >= yb { continue }
    let tmax = 0.0
    let t = 0.0
    while t < 360 {
      let x = bx + ux * t
      let y = yb + uy * t
      if x >= x1 or y <= dome-y(x, pts) or y <= 150 { break }
      tmax = t
      t += 2.0
    }
    if tmax > 18 {
      let t0 = 3 + 5 * calc.sin(xs * 2.1)
      let t1 = tmax * (0.90 + 0.07 * calc.sin(xs * 1.3))
      ln((dx + bx + ux * t0, yb + uy * t0), (dx + bx + ux * t1, yb + uy * t1), stroke: st(col, 1.35pt))
      idx += 1
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let dxs = (0, 500, 1000)
  let labels = ([$ (a) $], [$ (b) $], [$ (c) $])

  for (pi, dx) in dxs.enumerate() {
    let cx = dx + 110
    let cy = 105
    // 绿色圆：内部斜排线 + 外轮廓
    hatch-circle(cx, cy, 92, green, n: 7)
    circle(cx, cy, 92, stroke: st(green, 2.0pt))

    // 蓝色穹顶：内部斜排线 + 圆弧
    let pts = dome-pts.map(p => (p.at(0) + dx, p.at(1)))
    hatch-dome(dx, dome-pts, blue)
    curve(pts, stroke: st(blue, 2.1pt))

    txt(dx + 292, 400, labels.at(pi), size: 9.5pt)
  }

  // ---------------- (a) 间隙 φ(q) ----------------
  arr((196, 202), (263, 267), t: 1.5pt, scale: 0.42, both: true)
  txt(278, 112, [$phi(q)$], size: 10.5pt, style: "italic")

  // ---------------- (b) 法向 n 与切向 t ----------------
  let ob = (753, 257)
  arr(ob, (693, 176), col: red, t: 1.8pt, scale: 0.45)
  txt(685, 205, [$n$], size: 10pt, fill: red, style: "italic")
  arr(ob, (833, 181), col: red, t: 1.8pt, scale: 0.45)
  txt(824, 158, [$t$], size: 10pt, fill: red, style: "italic")

  // ---------------- (c) n、d1、d2 ----------------
  let oc = (1253, 257)
  arr(oc, (1193, 176), col: red, t: 1.8pt, scale: 0.45)
  txt(1185, 205, [$n$], size: 10pt, fill: red, style: "italic")
  arr(oc, (1338, 180), col: red, t: 1.8pt, scale: 0.45)
  txt(1322, 155, [$d_1$], size: 10pt, fill: red, style: "italic")
  arr(oc, (1222, 332), col: red, t: 1.8pt, scale: 0.45)
  txt(1204, 296, [$d_2$], size: 10pt, fill: red, style: "italic")
})
