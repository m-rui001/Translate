// ch14 过程图（图 6 / 图 7）单幅过程图绘制助手：节点、边与边标签一次绘制，标签贴边并加白底。
#import "@preview/cetz:0.5.3": canvas, draw

#let node-color(v, vmax) = {
  let t = calc.clamp(v / vmax, 0, 1)
  let light = (236, 231, 242)
  let dark = (15, 107, 147)
  let c = range(3).map(i => int(light.at(i) + (dark.at(i) - light.at(i)) * t))
  let fill = rgb(c.at(0), c.at(1), c.at(2))
  let txt = if t > 0.52 { white } else { rgb("#1c1c1c") }
  (fill, txt)
}

#let draw-pmap(vals, edges, loops, vmax) = {
  let u = 14.0cm / 920
  let Y(y) = -y * u
  let pos = (
    start: (60, 205), assignment: (185, 200), course: (340, 285),
    practicals: (505, 262), group: (735, 185), instructions: (600, 395),
    end: (860, 300),
  )
  let halfw = (
    start: 17, end: 17, assignment: 46, course: 50,
    practicals: 46, group: 50, instructions: 56,
  )
  let lab = (
    assignment: "Assignment", course: "Course_view", practicals: "Practicals",
    group: "Group_work", instructions: "Instructions",
  )
  // 先画边，再画节点与自环，最后画边标签
  let label-pos = ()
  let idx = 0
  for (a, b, bend, l) in edges {
    let (x1, y1) = pos.at(a)
    let (x2, y2) = pos.at(b)
    let dx = x2 - x1
    let dy = y2 - y1
    let len = calc.sqrt(dx * dx + dy * dy)
    if len == 0 { len = 1 }
    let nx = -dy / len
    let ny = dx / len
    let mx = (x1 + x2) / 2 + nx * bend
    let my = (y1 + y2) / 2 + ny * bend
    let trim1 = halfw.at(a) + 4
    let trim2 = halfw.at(b) + 4
    let d1x = mx - x1
    let d1y = my - y1
    let l1 = calc.sqrt(d1x * d1x + d1y * d1y)
    let d2x = mx - x2
    let d2y = my - y2
    let l2 = calc.sqrt(d2x * d2x + d2y * d2y)
    let sx = x1 + d1x / l1 * trim1
    let sy = y1 + d1y / l1 * trim1
    let ex = x2 + d2x / l2 * trim2
    let ey = y2 + d2y / l2 * trim2
    draw.bezier(
      (sx * u, Y(sy)), (ex * u, Y(ey)), (mx * u, Y(my)),
      stroke: (paint: rgb("#1f6fa0"), thickness: 0.9pt),
      mark: (end: "stealth", fill: rgb("#1f6fa0"), scale: 0.6),
    )
    // 沿曲线错开标签位置，避免平行边标签叠在一起
    let t = 0.5 + (calc.rem(idx, 3) - 1) * 0.17
    let lx = (1 - t) * (1 - t) * sx + 2 * (1 - t) * t * mx + t * t * ex
    let ly = (1 - t) * (1 - t) * sy + 2 * (1 - t) * t * my + t * t * ey
    // 简单避让：若与已放置的边标签过近，则沿垂直方向小幅错开
    for step in range(8) {
      let hit = false
      for (px, py, _) in label-pos {
        if calc.abs(lx - px) < 30 and calc.abs(ly - py) < 13 { hit = true }
      }
      if hit { ly += if calc.rem(step, 2) == 0 { 15 } else { -30 } } else { break }
    }
    label-pos.push((lx, ly, l))
    idx += 1
  }
  for (name, val) in vals {
    if name == "start" or name == "end" {
      let (x, y) = pos.at(name)
      let col = if name == "start" { rgb("#6aa84f") } else { rgb("#a94442") }
      draw.circle((x * u, Y(y)), radius: 15 * u, fill: white, stroke: 1.1pt + col)
      draw.content((x * u, Y(y)), anchor: "center",
        text(size: 6.2pt, weight: "bold", fill: col, if name == "start" { "Start" } else { "End" }))
    } else {
      let (x, y) = pos.at(name)
      let w = halfw.at(name) * 2
      let (fill, txt) = node-color(val, vmax)
      draw.rect(
        ((x - w / 2) * u, Y(y - 15)), ((x + w / 2) * u, Y(y + 15)),
        radius: 2.4pt, fill: fill, stroke: none,
      )
      draw.content((x * u, Y(y - 5)), anchor: "center",
        text(size: 6.2pt, weight: "bold", fill: txt, lab.at(name)))
      draw.content((x * u, Y(y + 8)), anchor: "center",
        text(size: 6.0pt, weight: "bold", fill: txt, str(val)))
    }
  }
  for (name, l) in loops {
    let (x, y) = pos.at(name)
    let hw = halfw.at(name)
    let top = y - 15
    draw.bezier(
      ((x - hw * 0.28) * u, Y(top)),
      ((x + hw * 0.28) * u, Y(top)),
      ((x - hw * 0.45) * u, Y(top - 20)),
      ((x + hw * 0.45) * u, Y(top - 20)),
      stroke: (paint: rgb("#1b6c9c"), thickness: 0.85pt),
      mark: (end: "stealth", fill: rgb("#1b6c9c"), scale: 0.5),
    )
    draw.content((x * u, Y(top - 27)), anchor: "center",
      box(fill: white, inset: 0.5pt, radius: 1pt,
        text(size: 5.4pt, weight: "bold", fill: rgb("#1b6c9c"), l)))
  }
  for (lx, ly, l) in label-pos {
    draw.content((lx * u, Y(ly)), anchor: "center",
      box(fill: white, inset: 0.5pt, radius: 1pt,
        text(size: 5.2pt, fill: rgb("#1f6fa0"), l)))
  }
}
