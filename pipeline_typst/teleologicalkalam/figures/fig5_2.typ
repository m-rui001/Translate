#import "@preview/cetz:0.5.3": canvas
#let accent = rgb("#16283f")
#let fig52 = {
  canvas({
    import "@preview/cetz:0.5.3": draw
    import draw: *
    let c = accent
    let g = luma(115)
    // 时间行
    content((-5.15, 1.0), text(size: 8.8pt, fill: c)[时间], stroke: none)
    line((-4.2, 0.78), (4.9, 0.78), stroke: g + 0.7pt, dash: "dotted")
    let ts = (($t_n$, -3.7), ($t_o$, -2.35), ($t_p$, -1.0), ($t_q$, 0.35), ($t_r$, 1.7), ($t_s$, 3.05))
    for (lab, x) in ts {
      content((x, 1.0), text(size: 8.4pt, fill: c, lab), stroke: none)
    }
    // 事件行
    content((-5.15, 0.0), text(size: 8.8pt, fill: c)[事件], stroke: none)
    let es = (("N", -3.7), ("O", -2.35), ("P", -1.0), ("Q", 0.35), ("R", 1.7), ("S", 3.05))
    for (i, (lab, x)) in es.enumerate() {
      content((x, 0.0), text(size: 9pt, fill: c)[#lab], stroke: none)
      if i > 0 {
        let prev = es.at(i - 1).at(1)
        line((prev + 0.22, 0.0), (x - 0.22, 0.0), stroke: c + 0.8pt, mark: (end: ">", fill: c, scale: 0.55))
      }
      // 时间—事件对应虚线
      line((x, 0.78), (x, 0.18), stroke: g + 0.35pt, dash: "dashed")
    }
    line((3.35, 0.0), (4.15, 0.0), stroke: c + 0.8pt, mark: (end: ">", fill: c, scale: 0.55))
    content((4.45, 0.0), text(size: 9pt, fill: c)[…], stroke: none)
    content((0, -0.95), text(size: 7.6pt, fill: g)[逐个加入的每一项都是有限量：有限 + 有限 = 有限], stroke: none)
  })
}
