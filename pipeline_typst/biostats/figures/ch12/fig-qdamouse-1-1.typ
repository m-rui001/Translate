#import "../_vec_common.typ": *
// 四基因表达的两两 QDA 分类区域与胚胎天数散点（6 面板）
#fig(1440, 1440, 12 / 1440, P => {
  draw.rect(P(0, 0), P(1440, 1440), fill: white, stroke: none)
  let pink = rgb("#f8b0b0")
  let green = rgb("#8fd8a0")
  let blue = rgb("#a8c8f8")
  let c325 = rgb("#d05a5a")
  let c35 = rgb("#2a8a3a")
  let c45 = rgb("#2a5ad0")
  // 单个面板：xa,ya,xb,yb；边界曲线由参数控制
  let panel(xa, ya, xb, yb, xlab, ylab, mode) = {
    let w = xb - xa
    let h = yb - ya
    // 三块区域（用参数化边界）
    draw.rect(P(xa, ya), P(xb, yb), fill: pink, stroke: none)
    let b1 = ()
    let b2 = ()
    let b3 = ()
    for k in range(21) {
      let q = k / 20
      // 边界 1（粉/绿）：随 x 上升
      let y1 = if mode == 0 { 0.15 + 0.55 * q } else if mode == 1 { 0.45 + 0.35 * q } else if mode == 2 { 0.25 + 0.55 * q } else if mode == 3 { 0.30 - 0.2 * q } else { 0.35 + 0.35 * q }
      b1.push((xa + w * q, ya + h * (1 - y1)))
      // 边界 2（蓝/绿）
      let y2 = if mode == 0 { 0.35 + 0.5 * q } else if mode == 1 { 0.75 - 0.1 * q } else if mode == 2 { 0.62 - 0.3 * q } else if mode == 3 { 0.55 - 0.2 * q } else { 0.55 + 0.2 * q }
      b2.push((xa + w * q, ya + h * (1 - y2)))
    }
    // 绿区在 b1 之上、b2 之下
    let pg = ()
    for (i, (x, y)) in b1.enumerate() { pg.push(P(x, y)) }
    for (i, (x, y)) in b2.rev().enumerate() { pg.push(P(x, y)) }
    draw.line(..pg, closed: true, fill: green, stroke: none)
    // 蓝区在 b2 之上到顶部（左侧部分）
    let pb = ()
    for (i, (x, y)) in b2.enumerate() { pb.push(P(x, y)) }
    pb.push(P(xb, ya + h * (1 - (if mode == 0 { 0.35 + 0.5 } else if mode == 1 { 0.75 - 0.1 } else if mode == 2 { 0.62 - 0.3 } else if mode == 3 { 0.55 - 0.2 } else { 0.55 + 0.2 }))))
    pb.push(P(xa, ya + h * (1 - (if mode == 0 { 0.35 } else if mode == 1 { 0.75 } else if mode == 2 { 0.62 } else if mode == 3 { 0.55 } else { 0.55 }))))
    draw.line(..pb, closed: true, fill: blue, stroke: none)
    // 网格
    for gx in range(1, 5) { draw.line(P(xa + w * gx / 5, ya), P(xa + w * gx / 5, yb), stroke: (paint: white, thickness: 0.8pt)) }
    for gy in range(1, 5) { draw.line(P(xa, ya + h * gy / 5), P(xb, ya + h * gy / 5), stroke: (paint: white, thickness: 0.8pt)) }
    // 散点：三组
    let grp = ((c325, 0.28, 0.22, 55), (c35, 0.62, 0.35, 42), (c45, 0.78, 0.78, 18))
    for (c, cx, cy, n) in grp {
      for k in range(n) {
        let u = cx + 0.27 * calc.sin(k * 0.71) * calc.sin(k * 0.17)
        let v = cy + 0.25 * calc.cos(k * 0.53) * calc.sin(k * 0.13)
        draw.circle(P(xa + w * calc.max(0.03, calc.min(0.97, u)), ya + h * calc.max(0.03, calc.min(0.97, 1 - v))),
          radius: 3.4pt, fill: c, stroke: none)
      }
    }
    draw.rect(P(xa, ya), P(xb, yb), fill: none, stroke: (paint: rgb("#777777"), thickness: 0.8pt))
    t(P, (xa + xb) / 2, yb + 34, xlab, size: 9pt, anchor: "center")
    t(P, xa - 26, (ya + yb) / 2, ylab, size: 9pt, anchor: "center", rot: 90deg)
  }
  // 六个面板
  panel(110, 100, 540, 480, [Fn1], [Tim2], 0)
  panel(700, 100, 1130, 480, [Fn1], [Gata4], 1)
  panel(110, 600, 540, 990, [Fn1], [Sox7], 2)
  panel(700, 600, 1130, 990, [Tim2], [Gata4], 3)
  panel(110, 1110, 540, 1400, [Tim2], [Sox7], 4)
  panel(700, 1110, 900, 1400, [Gata4], [Sox7], 4)
  // 图例
  t(P, 950, 1100, [edhat], size: 10pt)
  for (i, (c, s)) in ((pink, "E3.25"), (green, "E3.5"), (blue, "E4.5")).enumerate() {
    draw.rect(P(950, 1130 + i * 34), P(978, 1158 + i * 34), fill: c, stroke: none)
    t(P, 986, 1152 + i * 34, s, size: 9pt)
  }
  t(P, 950, 1260, [Embryonic.day], size: 10pt)
  for (i, (c, s)) in ((c325, "E3.25"), (c35, "E3.5"), (c45, "E4.5")).enumerate() {
    draw.circle(P(958, 1292 + i * 30), radius: 4pt, fill: c, stroke: none)
    t(P, 972, 1298 + i * 30, s, size: 9pt)
  }
})
