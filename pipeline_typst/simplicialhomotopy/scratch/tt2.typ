#import "@preview/cetz:0.5.3": canvas, draw
#let tdraw(spec) = canvas({
  import draw: *
  let rec(node, depth, next) = {
    let ch = node.at(1)
    let children = ()
    let x = 0
    let n = next
    if ch.len() == 0 { x = next * 2; n = next + 1 } else {
      for e in ch {
        let r = rec(e.at(1), depth, n)
        children.push((e.at(0), r.at(0), r.at(1), e.at(1).at(1).len() == 0))
        n = r.at(2)
      }
      panic(repr(children))
      x = 1
    }
    (x, depth, n)
  }
  rec(spec, 0, 0)
}, length: 0.5cm)
#tdraw(("r", (("a", (none, ())), ("b", (none, ())))))
