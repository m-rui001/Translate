// 树与交换图常用绘图组件（CeTZ 0.5.3）
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1e1e1e")
#let acc = rgb("#2f6690")
#let acc2 = rgb("#8a4b2a")

// 自动布局的有根树。spec = (顶点标签或 none, ((边标签或 none, 子节点), ...))
#let tdraw(spec, level: 0.62, step: 0.75, length: 0.58cm, vlabels: true, vpos: "right") = canvas({
  import draw: *
  let rec(node, depth, next) = {
    let vl = node.at(0)
    let ch = node.at(1)
    let y = -depth * level
    let children = ()
    let x = 0
    let n = next
    if ch.len() == 0 {
      x = next * step
      n = next + 1
    } else {
      for e in ch {
        let r = rec(e.at(1), depth + 1, n)
        children.push((e.at(0), r.at(0), r.at(1), e.at(1).at(1).len() == 0))
        n = r.at(2)
      }
      let sx = 0
      for i in range(children.len()) { sx += children.at(i).at(1) }
      x = sx / children.len()
    }
    let pt = (x, y)
    for c in children {
      let el = c.at(0)
      let cp = (c.at(1), c.at(2))
      let isleaf = c.at(3)
      let _ = draw.line(pt, cp, stroke: (paint: ink, thickness: 0.9pt))
      if el != none {
        if isleaf {
          let _ = draw.content((cp.at(0), cp.at(1) + 0.2), text(size: 8pt, el))
        } else {
          let mx = (x + cp.at(0)) / 2
          let my = (y + cp.at(1)) / 2
          let side = if cp.at(0) >= x { 1 } else { -1 }
          let _ = draw.content((mx + side * 0.17, my), text(size: 8pt, el))
        }
      }
    }
    if vl != none and vlabels {
      let _ = draw.circle(pt, radius: 0.03, fill: ink)
      let off = if vpos == "right" { (0.16, 0.02) } else if vpos == "left" { (-0.16, 0.02) } else if vpos == "below" { (0, -0.18) } else { (0, 0.2) }
      let _ = draw.content((x + off.at(0), y + off.at(1)), text(size: 8.5pt, vl))
    }
    let out = (x, y, n)
    out
  }
  let res = rec(spec, 0, 0)
  ()
}, length: length)
