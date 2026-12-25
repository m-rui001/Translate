// 图 9.5：不同弦耦合 g_s 下超弦网络的随机引力波背景（w=1/0.1，B=0/1）
#set page(width: 11cm, height: (11 * 1530 / 805) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 805
#let H = 1530
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let panels = (([$g_s = 0.04$], -7, -11, 0.0), ([$g_s = 0.3$], -8, -12, 0.0), ([$g_s = 0.9$], -8, -14, 0.0))
  for (pi, e) in panels.enumerate() {
    let (tit, ytop, ybot, _) = e
    let ox = 100
    let oy = 40 + pi * 520
    let w = 620
    let h = 400
    let Xp = (v) => ox + (v + 10) / 10 * w
    let Yp = (v) => oy + (ytop - v) / (ytop - ybot) * h
    let yt = range(0, ytop - ybot + 1).map(i => ybot + i)
    axis-box(P, ox, oy, ox + w, oy + h, (-10, -8, -6, -4, -2, 0), yt, xfmt: v => $10^(#v)$, yfmt: v => $10^(#v)$, fs: 6.5pt)
    draw.content(P(ox + w / 2, oy - 18), text(size: 11pt, tit))
    draw.content(P(ox - 62, oy + h / 2), text(size: 9pt, rotate(-90deg, reflow: true)[$Omega_"GW" h^2$]))
    draw.content(P(ox + w / 2, oy + h + 26), text(size: 9pt)[$f ("Hz")$])
    // 红色实线/虚线（w=1）与绿色实线/虚线（w=0.1）
    let red-base = if pi == 0 { ((-10, -10.1), (-9.6, -8.2), (-9.2, -8.3), (-8.2, -9.1), (-7.4, -9.4), (-7.3, -8.25), (-6.5, -7.65), (-5.5, -7.75), (-4, -8.2), (-2.5, -8.75), (0, -8.78)) } else if pi == 1 { ((-9.3, -11.8), (-9.0, -10.6), (-8.5, -9.6), (-8.0, -8.7), (-7.5, -8.75), (-7.2, -8.55), (-6.6, -8.35), (-5.5, -8.6), (-4, -9.2), (-2, -9.75), (0, -9.85)) } else { ((-9.4, -13.1), (-9.0, -11.8), (-8.5, -10.9), (-8.0, -10.3), (-7.5, -10.2), (-7.2, -9.9), (-6.8, -8.75), (-6, -8.7), (-4.5, -9.3), (-2, -10.2), (0, -10.4)) }
    let green-base = if pi == 0 { ((-10, -10.1), (-9.6, -8.2), (-9.2, -8.3), (-8.2, -9.2), (-7.7, -9.6), (-7.6, -7.1), (-6.8, -7.02), (-5.5, -7.3), (-4, -7.9), (-2, -8.45), (0, -8.48)) } else if pi == 1 { ((-9.3, -12.0), (-9.0, -10.6), (-8.5, -9.5), (-8.0, -8.7), (-7.8, -8.8), (-7.7, -7.9), (-7.2, -7.8), (-6.2, -8.2), (-5, -8.7), (-3, -9.3), (0, -9.35)) } else { ((-9.4, -13.1), (-9.0, -11.7), (-8.5, -10.7), (-8.3, -10.3), (-8.2, -11.0), (-7.9, -10.9), (-7.8, -8.6), (-7.2, -8.35), (-6.2, -8.55), (-4.5, -9.3), (-2, -9.95), (0, -10.15)) }
    plot-line(Xp, Yp, P, red-base, rgb("#c0392b"), smooth: true, w: 1.8pt)
    plot-line(Xp, Yp, P, green-base, rgb("#3a9a3a"), smooth: true, w: 1.8pt)
    // 虚线版本（整体下移）
    let shift-pts = (pts, dy) => pts.map(p => (p.at(0), p.at(1) + dy))
    plot-line(Xp, Yp, P, shift-pts(red-base, -0.25), rgb("#c0392b"), smooth: true, w: 1.4pt, dash: "dashed")
    plot-line(Xp, Yp, P, shift-pts(green-base, -0.28), rgb("#3a9a3a"), smooth: true, w: 1.4pt, dash: "dashed")
    if pi == 0 {
      let lx = ox + 360
      let ly = oy + 270
      draw.line(P(lx, ly), P(lx + 35, ly), stroke: 1.8pt + rgb("#c0392b"))
      draw.content(P(lx + 42, ly), anchor: "west", text(size: 9pt)[$w = 1, B = 0$])
      draw.line(P(lx, ly + 22), P(lx + 35, ly + 22), stroke: (paint: rgb("#c0392b"), thickness: 1.4pt, dash: "dashed"))
      draw.content(P(lx + 42, ly + 22), anchor: "west", text(size: 9pt)[$w = 1, B = 1$])
      draw.line(P(lx, ly + 44), P(lx + 35, ly + 44), stroke: 1.8pt + rgb("#3a9a3a"))
      draw.content(P(lx + 42, ly + 44), anchor: "west", text(size: 9pt)[$w = 0.1, B = 0$])
      draw.line(P(lx, ly + 66), P(lx + 35, ly + 66), stroke: (paint: rgb("#3a9a3a"), thickness: 1.4pt, dash: "dashed"))
      draw.content(P(lx + 42, ly + 66), anchor: "west", text(size: 9pt)[$w = 0.1, B = 1$])
    }
  }
})
