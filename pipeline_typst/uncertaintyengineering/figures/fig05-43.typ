// =====================================================================
// 图 5.43 —— 主轴转速 ω_shaft 对轴承刚度 c_cb 的影响：(a)(b) 两种工况
// 原图：figures/fig05-43.png（997×469）
// 说明：四条曲线对应 20/10 kN 与 1/10 bar 组合；灰阶带为波动范围；
//       水平点划线为 2c_rb 参考值。曲线与带宽按原图量取近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 997
#let H = 469
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let interp(x, table) = {
  if x <= table.at(0).at(0) { return table.at(0).at(1) }
  for i in range(table.len() - 1) {
    let a = table.at(i)
    let b = table.at(i + 1)
    if x <= b.at(0) {
      let k = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + k * (b.at(1) - a.at(1))
    }
  }
  return table.at(table.len() - 1).at(1)
}

// 面板绘制：左下角 (ox, oy) 为坐标原点，宽 pw、高 ph
#let panel(ox, oy, pw, ph, uid) = {
  // 坐标换算：ω 0~400 rpm；c 0~15 kN/μm
  let X(o) = ox + o / 400 * pw
  let Y(c) = oy - c / 15 * ph
  // 坐标轴
  draw.line(P(ox, oy), P(ox + pw, oy), stroke: st(1pt, black))
  draw.line(P(ox, oy), P(ox, oy - ph), stroke: st(1pt, black))
  for o in (0, 100, 200, 300, 400) {
    draw.line(P(X(o), oy), P(X(o), oy + 8), stroke: st(0.8pt, black))
    txt(X(o), oy + 30, str(o), size: 10.5pt)
  }
  for c in (0, 5, 10, 15) {
    draw.line(P(ox, Y(c)), P(ox - 8, Y(c)), stroke: st(0.8pt, black))
    txt(ox - 30, Y(c) - 8, str(c), size: 10.5pt)
  }
  // 轴标题
  txt(ox + pw / 2, oy + 62, [$omega_"shaft"$（rpm）], size: 11.5pt, style: "italic")
  txt(ox - 58, oy - ph / 2, [刚度 $c_"cb"$（kN/μm）], size: 11.5pt, rot: 270deg, style: "italic")

  // 参考线 2c_rb
  draw.line(P(ox, Y(1.15)), P(ox + pw, Y(1.15)), stroke: (paint: black, thickness: 0.6pt, dash: (5pt, 3pt, 1pt, 3pt)))
  txt(ox + pw * 0.57, Y(1.15) - 14, [$2c_"rb"$], size: 11pt)

  // 色带（多边形，按工况不同）
  let band-poly(tab-low, tab-high, col) = {
    let pts = ()
    for (o, c) in tab-high { pts.push(P(X(o), Y(c))) }
    for i in range(tab-low.len() - 1, -1, step: -1) {
      let (o, c) = tab-low.at(i)
      pts.push(P(X(o), Y(c)))
    }
    draw.line(..pts, close: true, fill: col, stroke: none)
  }
  let draw-curve(tab, dotted: false, col: rgb("#222222"), t: 1pt) = {
    let pts = ()
    for o in range(20, 401, step: 4) {
      pts.push(P(X(o), Y(interp(o, tab))))
    }
    draw.line(..pts, stroke: (paint: col, thickness: t, dash: if dotted { (1.2pt, 2pt) } else { none }))
  }
  if uid == "a" {
    // 外侧浅灰带宽
    band-poly(((20, 0.85), (100, 1.35), (200, 1.85), (300, 2.15), (350, 2.4), (400, 2.3)),
      ((20, 1.1), (100, 1.75), (200, 2.6), (300, 4.3), (350, 6.9), (400, 8.8)), rgb("#d8d8d8"))
    band-poly(((20, 0.9), (100, 1.4), (200, 1.95), (300, 2.4), (350, 2.7), (400, 2.9)),
      ((20, 1.05), (100, 1.65), (200, 2.35), (300, 3.4), (350, 4.7), (400, 6.2)), rgb("#bcbcbc"))
    band-poly(((20, 0.92), (100, 1.42), (200, 1.95), (300, 2.55), (400, 3.1)),
      ((20, 1.0), (100, 1.6), (200, 2.2), (300, 3.0), (400, 4.4)), rgb("#9a9a9a"))
    // 四条曲线
    draw-curve(((20, 0.94), (100, 1.52), (200, 2.10), (300, 2.85), (400, 4.05)), col: rgb("#222222"), t: 1.1pt)
    draw-curve(((20, 0.97), (100, 1.55), (200, 2.22), (300, 3.10), (400, 4.55)), col: rgb("#8a8a8a"), t: 1.1pt)
    draw-curve(((20, 0.9), (100, 1.45), (200, 2.0), (300, 2.55), (400, 3.35)), dotted: true, col: rgb("#222222"), t: 1.1pt)
    draw-curve(((20, 0.9), (100, 1.45), (200, 2.02), (300, 2.62), (400, 3.45)), dotted: true, col: rgb("#9a9a9a"), t: 1.1pt)
    // 图例
    draw.line(P(X(160), 34), P(X(230), 34), stroke: st(1.2pt, rgb("#222222")))
    txt(X(245), 34, [20 kN, 1 bar], size: 11pt, anchor: "west")
    draw.line(P(X(160), 58), P(X(230), 58), stroke: st(1.2pt, rgb("#9a9a9a")))
    txt(X(245), 58, [10 kN, 1 bar], size: 11pt, anchor: "west")
    draw.line(P(X(160), 82), P(X(230), 82), stroke: (paint: rgb("#222222"), thickness: 1.2pt, dash: (1.5pt, 2pt)))
    txt(X(245), 82, [20 kN, 10 bar], size: 11pt, anchor: "west")
    draw.line(P(X(160), 106), P(X(230), 106), stroke: (paint: rgb("#9a9a9a"), thickness: 1.2pt, dash: (1.5pt, 2pt)))
    txt(X(245), 106, [10 kN, 10 bar], size: 11pt, anchor: "west")
    txt(ox + 24, 56, [(a)], size: 11pt)
  } else {
    band-poly(((20, 1.5), (100, 2.8), (200, 4.4), (300, 5.8), (350, 6.2), (400, 5.0)),
      ((20, 1.8), (100, 3.4), (200, 5.8), (300, 9.5), (350, 12.5), (400, 15.0)), rgb("#d8d8d8"))
    band-poly(((20, 1.45), (100, 2.65), (200, 4.2), (300, 5.5), (350, 5.8), (400, 4.2)),
      ((20, 1.75), (100, 3.3), (200, 5.5), (300, 7.6), (350, 9.0), (400, 10.6)), rgb("#b8b8b8"))
    band-poly(((20, 1.45), (100, 2.7), (200, 4.25), (300, 5.4), (400, 6.2)),
      ((20, 1.7), (100, 3.15), (200, 5.0), (300, 6.7), (400, 8.0)), rgb("#989898"))
    // 带噪声的实测曲线
    let noisy(tab, col, dotted: false, t: 1pt, amp: 0.0) = {
      let pts = ()
      for i in range(0, 380) {
        let o = 20 + i * 1.0
        let c = interp(o, tab)
        if o > 260 and amp > 0 {
          c += amp * calc.sin(o * 0.9) * ((o - 260) / 120)
        }
        pts.push(P(X(o), Y(c)))
      }
      draw.line(..pts, stroke: (paint: col, thickness: t, dash: if dotted { (1.2pt, 2pt) } else { none }))
    }
    noisy(((20, 1.55), (100, 2.95), (200, 4.75), (300, 6.5), (360, 7.8), (400, 8.5)), rgb("#222222"), amp: 0.15)
    noisy(((20, 1.6), (100, 3.05), (200, 5.0), (300, 7.2), (360, 8.9), (400, 9.7)), rgb("#8a8a8a"), amp: 0.12)
    noisy(((20, 1.5), (100, 2.8), (200, 4.5), (300, 6.9), (360, 9.2), (400, 10.4)), rgb("#222222"), dotted: true, amp: 0.35)
    noisy(((20, 1.52), (100, 2.85), (200, 4.6), (300, 6.4), (360, 8.0), (400, 9.0)), rgb("#9a9a9a"), dotted: true, amp: 0.3)
    txt(ox + 24, 56, [(b)], size: 11pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(78, 398, 424, 360, "a")
  panel(588, 398, 386, 360, "b")
})
