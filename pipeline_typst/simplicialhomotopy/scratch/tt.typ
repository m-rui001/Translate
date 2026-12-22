#let rec(node, depth, next) = {
  let ch = node.at(1)
  let x = 0
  let n = next
  let children = ()
  if ch.len() == 0 { x = next * 2; n = next + 1 } else {
    for e in ch {
      let r = rec(e.at(1), depth + 1, n)
      children.push((r.at(0), r.at(1)))
      n = r.at(2)
    }
    let accum = 0
    for i in range(children.len()) { accum += children.at(i).at(0) }
    x = accum / children.len()
  }
  (x, depth, n)
}
#let r = rec(("r", (("a", (none, ())), ("b", (none, ())))), 0, 0)
#panic(repr(r))
