// Batch-1 editorial cover kit. Native Typst shapes only (no CeTZ dependency).
// All coordinates in a 0..100 abstract square, scaled by s.

#let b1-motif(kind, c, a, s: 1.0) = {
  let U = 1mm * s
  let seg(x1, y1, x2, y2, col, th: 1.1pt) = place(
    top + left,
    dx: x1 * U,
    dy: y1 * U,
    line(start: (0mm, 0mm), end: ((x2 - x1) * U, (y2 - y1) * U), stroke: th + col),
  )
  let dot(x, y, r, col) = place(
    top + left,
    dx: (x - r) * U,
    dy: (y - r) * U,
    circle(radius: r * U, fill: col, stroke: none),
  )
  let ring(x, y, r, col, th: 1.0pt) = place(
    top + left,
    dx: (x - r) * U,
    dy: (y - r) * U,
    circle(radius: r * U, fill: none, stroke: th + col),
  )
  let ell(x, y, w, h, col, th: 1.0pt) = place(
    top + left,
    dx: (x - w / 2) * U,
    dy: (y - h / 2) * U,
    ellipse(width: w * U, height: h * U, fill: none, stroke: th + col),
  )
  let rbox(x, y, w, h, col, fill-col: none, th: 1.1pt, rad: 1.6) = place(
    top + left,
    dx: x * U,
    dy: y * U,
    rect(width: w * U, height: h * U, radius: rad * U, fill: fill-col, stroke: if col == none { none } else { th + col }),
  )

  if kind == "network" {
    let nodes = (
      (12, 50), (24, 26), (24, 74), (38, 14), (38, 50), (38, 86),
      (54, 28), (54, 72), (72, 16), (72, 50), (72, 84), (88, 34), (88, 66),
    )
    let edges = (
      (0, 1), (0, 2), (1, 3), (1, 4), (2, 4), (2, 5), (3, 6), (4, 6), (4, 7),
      (5, 7), (6, 8), (6, 9), (7, 9), (7, 10), (8, 11), (9, 11), (9, 12), (10, 12),
    )
    for (i, j) in edges {
      seg(nodes.at(i).at(0), nodes.at(i).at(1), nodes.at(j).at(0), nodes.at(j).at(1), c, th: 1.0pt)
    }
    for (k, nd) in nodes.enumerate() {
      if k == 0 or k == 5 or k == 8 or k == 12 {
        dot(nd.at(0), nd.at(1), 3.0, a)
      } else {
        dot(nd.at(0), nd.at(1), 2.1, c)
      }
    }
  } else if kind == "dag" {
    let nodes = (
      (10, 28), (10, 62), (32, 18), (32, 50), (32, 82),
      (56, 28), (56, 62), (58, 0), (80, 40), (80, 72), (92, 20),
    )
    let edges = (
      (0, 2), (0, 3), (1, 3), (1, 4), (2, 5), (3, 5), (3, 6), (4, 6),
      (5, 8), (6, 8), (6, 9), (7, 10), (8, 10), (9, 5),
    )
    for (i, j) in edges {
      seg(nodes.at(i).at(0), nodes.at(i).at(1), nodes.at(j).at(0), nodes.at(j).at(1), c, th: 1.0pt)
    }
    // highlighted causal path
    let hi = ((0, 3), (3, 6), (6, 9))
    for (i, j) in hi {
      seg(nodes.at(i).at(0), nodes.at(i).at(1), nodes.at(j).at(0), nodes.at(j).at(1), a, th: 2.2pt)
    }
    for (k, nd) in nodes.enumerate() {
      dot(nd.at(0), nd.at(1), if k == 0 or k == 9 { 3.1 } else { 2.2 }, if k == 0 or k == 3 or k == 6 or k == 9 { a } else { c })
    }
  } else if kind == "helix" {
    for i in range(44) {
      let t = i * 8.2deg
      let y1 = 12 + i * 1.8
      let x1 = 50 + 19 * calc.sin(t)
      let x2 = 50 - 19 * calc.sin(t)
      let sv = calc.sin(t)
      let av = if sv < 0 { -sv } else { sv }
      seg(x1, y1, x2, y1, if av > 0.75 { a } else { c }, th: if av > 0.75 { 1.6pt } else { 0.8pt })
    }
    for i in range(40) {
      let t = i * 9deg
      let y = 12 + i * 1.98
      let x1 = 50 + 19 * calc.sin(t)
      let x2 = 50 - 19 * calc.sin(t)
      if calc.sin(t) > 0 {
        dot(x1, y, 1.5, a)
      } else {
        dot(x2, y, 1.5, a)
      }
    }
  } else if kind == "curve" {
    seg(8, 88, 94, 88, c, th: 0.9pt)
    seg(8, 88, 8, 8, c, th: 0.9pt)
    for k in range(4) {
      let n = 240
      let pts = range(n + 1).map(i => {
        let x = 10 + i * 82.0 / n
        let y = 56 + 17 * calc.sin((x + k * 9) * 1deg * 4.2) - 11 * calc.cos((x + k * 5) * 1deg * 2.6) + k * 5
        let yc = calc.max(10, calc.min(84, y))
        (x, yc)
      })
      for i in range(n) {
        seg(pts.at(i).at(0), pts.at(i).at(1), pts.at(i + 1).at(0), pts.at(i + 1).at(1), if k == 1 { a } else { c }, th: if k == 1 { 2.0pt } else { 1.0pt })
      }
    }
    dot(66, 38, 2.6, a)
  } else if kind == "pulse" {
    let pts = ((6, 52), (22, 52), (28, 45), (33, 58), (38, 52), (46, 52), (50, 32), (55, 76), (60, 44), (64, 52), (76, 52), (80, 46), (84, 52), (94, 52))
    for i in range(pts.len() - 1) {
      seg(pts.at(i).at(0), pts.at(i).at(1), pts.at(i + 1).at(0), pts.at(i + 1).at(1), a, th: 2.2pt)
    }
    for i in range(9) {
      seg(6, 20 + i * 8, 94, 20 + i * 8, c, th: 0.5pt)
    }
    for i in range(12) {
      seg(10 + i * 7, 12, 10 + i * 7, 86, c, th: 0.4pt)
    }
    dot(55, 76, 2.4, a)
  } else if kind == "waves" {
    for k in range(6) {
      let amp = 9 - k * 0.8
      let y0 = 22 + k * 11
      let n = 240
      let pts = range(n + 1).map(i => {
        let x = 6 + i * 86.95 / n
        let y = y0 + amp * calc.sin((x + k * 12) * 1deg * 6.4) * (0.4 + 0.6 * (k + 1) / 6)
        (x, y)
      })
      for i in range(n) {
        seg(pts.at(i).at(0), pts.at(i).at(1), pts.at(i + 1).at(0), pts.at(i + 1).at(1), if k == 2 { a } else { c }, th: if k == 2 { 2.0pt } else { 0.9pt })
      }
    }
  } else if kind == "bars" {
    let hs = (24, 34, 30, 46, 54, 68, 82)
    seg(8, 90, 94, 90, c, th: 1.0pt)
    for (i, h) in hs.enumerate() {
      let x = 12 + i * 11.5
      rbox(x, 90 - h, 7.6, h, none, fill-col: if i == 6 { a } else { c.transparentize(40%) }, rad: 0.8)
      dot(x + 3.8, 90 - h - 4, 1.6, if i == 6 { a } else { c })
    }
    for i in range(6) {
      let x1 = 12 + i * 11.5 + 3.8
      let y1 = 90 - hs.at(i) - 4
      let x2 = 12 + (i + 1) * 11.5 + 3.8
      let y2 = 90 - hs.at(i + 1) - 4
      seg(x1, y1, x2, y2, a, th: 1.6pt)
    }
  } else if kind == "dots" {
    for row in range(5) {
      for col in range(6) {
        let x = 14 + col * 14
        let y = 20 + row * 15
        let r = 1.0 + calc.rem(row * 3 + col * 2, 4) * 0.6
        dot(x, y, r, if (row == 2 and col == 4) or (row == 3 and col == 1) { a } else { c })
      }
    }
    // density curve over the grid
    let pts = range(30).map(i => {
      let x = 10 + i * 2.7
      let y = 78 - 42 * calc.exp(-calc.pow((x - 58) / 20, 2))
      (x, y)
    })
    for i in range(29) {
      seg(pts.at(i).at(0), pts.at(i).at(1), pts.at(i + 1).at(0), pts.at(i + 1).at(1), a, th: 2.0pt)
    }
  } else if kind == "blocks" {
    let xs = (4, 23, 42, 61, 80)
    for i in range(5) {
      let x = xs.at(i)
      if i == 2 or i == 4 {
        rbox(x, 41, 15, 15, none, fill-col: a, rad: 2.2)
      } else {
        rbox(x, 41, 15, 15, c, fill-col: none, rad: 2.2)
      }
      if i > 0 {
        seg(xs.at(i - 1) + 15, 48.5, x, 48.5, c, th: 1.2pt)
      }
      dot(x + 7.5, 48.5, 1.8, if i == 2 or i == 4 { c } else { a })
    }
    rbox(12, 68, 34, 14, c, fill-col: none, rad: 1.4)
    rbox(54, 68, 34, 14, c, fill-col: none, rad: 1.4)
    seg(46, 75, 54, 75, a, th: 2.0pt)
    for i in range(3) {
      seg(16 + i * 5, 75, 20 + i * 5, 75, c, th: 1.2pt)
      seg(58 + i * 5, 75, 62 + i * 5, 75, a, th: 1.2pt)
    }
  } else if kind == "layers" {
    for i in range(9) {
      let w = 56 - (if i >= 4 { i - 4 } else { 4 - i }) * 5
      let x = 50 - w / 2 + 6
      let y = 72 - i * 7
      rbox(x, y, w, 4.6, none, fill-col: if i == 4 { a } else { c.transparentize(35%) }, rad: 2.0)
    }
    rbox(12, 82, 76, 5, c, fill-col: none, rad: 1.2)
    // nozzle / tool head
    rbox(66, 10, 14, 10, a, fill-col: a, rad: 1.2)
    seg(73, 20, 73, 34, a, th: 2.0pt)
    dot(73, 36, 2.0, a)
  } else if kind == "circuit" {
    rbox(36, 36, 28, 28, a, fill-col: none, th: 1.8pt, rad: 3.0)
    rbox(44, 44, 12, 12, a, fill-col: a.transparentize(65%), th: 1.0pt, rad: 1.0)
    for i in range(5) {
      let p = 41 + i * 4.5
      seg(p, 36, p, 26, c, th: 1.2pt)
      seg(p, 64, p, 74, c, th: 1.2pt)
      seg(36, p, 26, p, c, th: 1.2pt)
      seg(64, p, 74, p, c, th: 1.2pt)
    }
    seg(26, 45.5, 14, 45.5, c, th: 1.2pt)
    seg(14, 45.5, 14, 20, c, th: 1.2pt)
    seg(14, 20, 40, 20, c, th: 1.2pt)
    seg(74, 59, 86, 59, c, th: 1.2pt)
    seg(86, 59, 86, 84, c, th: 1.2pt)
    seg(86, 84, 58, 84, c, th: 1.2pt)
    seg(74, 41, 88, 41, c, th: 1.2pt)
    seg(88, 41, 88, 14, c, th: 1.2pt)
    dot(40, 20, 2.0, a)
    dot(58, 84, 2.0, a)
    dot(88, 14, 2.0, a)
  } else if kind == "tree" {
    seg(50, 90, 50, 66, c, th: 2.0pt)
    seg(50, 66, 28, 46, c, th: 1.6pt)
    seg(50, 66, 72, 46, c, th: 1.6pt)
    let nodes = ((28, 46), (72, 46))
    for (i, nd) in nodes.enumerate() {
      let (x, y) = nd
      seg(x, y, x - 11, y - 19, c, th: 1.3pt)
      seg(x, y, x + 11, y - 19, c, th: 1.3pt)
      dot(x - 11, y - 19, 2.0, a)
      dot(x + 11, y - 19, 2.0, a)
    }
    dot(50, 66, 2.4, a)
    dot(50, 90, 2.4, c)
    ring(62, 68, 22, c.transparentize(30%), th: 0.8pt)
    seg(62, 82, 78, 74, a, th: 1.8pt)
  } else if kind == "cells" {
    let cs = ((28, 40, 15), (55, 27, 11), (64, 55, 14), (33, 69, 10), (77, 76, 8), (50, 45, 7))
    for (i, cc) in cs.enumerate() {
      let (x, y, r) = cc
      place(top + left, dx: (x - r) * U, dy: (y - r) * U, circle(radius: r * U, fill: if i == 2 { a.transparentize(70%) } else { none }, stroke: 1.2pt + c))
      dot(x + r * 0.15, y - r * 0.1, r * 0.28, if i == 2 { a } else { a.transparentize(30%) })
    }
    ring(52, 50, 42, c.transparentize(35%), th: 0.8pt)
  } else if kind == "orbit" {
    ring(50, 50, 43, c, th: 1.0pt)
    ring(50, 50, 30, c, th: 0.9pt)
    ring(50, 50, 17, c, th: 0.9pt)
    ell(50, 50, 86, 30, c, th: 0.8pt)
    dot(50, 50, 5.0, a)
    for ang in (20deg, 95deg, 160deg, 235deg, 310deg) {
      dot(50 + 30 * calc.cos(ang), 50 + 30 * calc.sin(ang), 2.4, a)
    }
    dot(50 + 43 * calc.cos(140deg), 50 + 43 * calc.sin(140deg), 2.0, c)
    dot(50 + 17 * calc.cos(300deg), 50 + 17 * calc.sin(300deg), 1.8, a)
  } else if kind == "particles" {
    let vx = 50
    let vy = 86
    for i in range(13) {
      let ang = (200 + i * 12) * 1deg
      let len = 52 + calc.rem(i, 3) * 8
      let x2 = vx + len * calc.cos(ang)
      let y2 = vy + len * calc.sin(ang) * 0.9
      seg(vx, vy, x2, y2, if i == 5 or i == 8 { a } else { c }, th: if i == 5 or i == 8 { 1.8pt } else { 0.9pt })
      dot(x2, y2, 1.5, if i == 5 or i == 8 { a } else { c })
    }
    ring(50, 86, 18, c.transparentize(30%), th: 0.8pt)
    ring(50, 86, 34, c.transparentize(55%), th: 0.7pt)
    dot(vx, vy, 3.2, a)
  } else if kind == "arch" {
    seg(10, 88, 90, 88, c, th: 1.4pt)
    seg(18, 88, 18, 26, c, th: 1.2pt)
    seg(82, 88, 82, 26, c, th: 1.2pt)
    for rr in (14, 23, 32, 41) {
      let prev = (50 + rr, 88)
      for i in range(1, 121) {
        let ang = (180 + i * 1.5) * 1deg
        let nx = 50 + rr * calc.cos(ang)
        let ny = 88 + rr * calc.sin(ang)
        seg(prev.at(0), prev.at(1), nx, ny, if rr == 32 { a } else { c }, th: if rr == 32 { 2.0pt } else { 1.0pt })
        prev = (nx, ny)
      }
    }
    dot(50, 88, 3.2, a)
    seg(50, 88, 50, 62, a, th: 1.6pt)
  } else if kind == "globe" {
    ring(50, 50, 42, c, th: 1.3pt)
    for w in (18, 34, 66) {
      ell(50, 50, w, 84, c, th: 0.8pt)
    }
    for h in (18, 38, 62) {
      ell(50, 50, 84, h, c, th: 0.7pt)
    }
    seg(50, 8, 50, 92, c, th: 0.7pt)
    seg(8, 50, 92, 50, c, th: 0.7pt)
    // stylised land masses
    for (x, y, r) in ((36, 34, 6), (44, 40, 4), (62, 60, 7), (68, 54, 4), (32, 62, 3)) {
      dot(x, y, r, a.transparentize(25%))
    }
    seg(22, 24, 55, 70, a, th: 1.4pt)
    dot(22, 24, 2.2, a)
    dot(55, 70, 2.2, a)
  } else if kind == "molecule" {
    let pts = ()
    for row in range(4) {
      for col in range(5) {
        let x = 14 + col * 17 + (calc.rem(row, 2) * 8.5)
        let y = 18 + row * 15
        if x < 94 {
          dot(x, y, 2.2, if row == 1 and col == 2 { a } else { c })
          if row > 0 and col + 1 < 5 {
            seg(x, y, x - 8.5 + (calc.rem(row, 2) * 8.5), y - 15, c, th: 0.9pt)
          }
          if col > 0 {
            seg(x, y, x - 17, y, c, th: 0.9pt)
          }
          if row > 0 {
            let px = 14 + col * 17 + (calc.rem(row - 1, 2) * 8.5)
            seg(x, y, px, y - 15, c, th: 0.9pt)
          }
        }
      }
    }
    dot(48.5, 33, 4.0, a.transparentize(55%))
  } else if kind == "lattice" {
    for row in range(5) {
      for col in range(6) {
        let x = 16 + col * 13 + (calc.rem(row, 2) * 6.5)
        let y = 16 + row * 14
        dot(x, y, 1.9, if row == 2 and col == 3 { a } else { c })
        if col > 0 {
          seg(x, y, x - 13, y, c.transparentize(40%), th: 0.7pt)
        }
        if row > 0 {
          let px = 16 + col * 13 + (calc.rem(row - 1, 2) * 6.5)
          seg(x, y, px, y - 14, c.transparentize(40%), th: 0.7pt)
        }
      }
    }
    // creep-like curve rising through lattice
    let n = 160
    let pts = range(n + 1).map(i => {
      let s = i * 25.0 / n
      let x = 10 + s * 3.2
      let y = 82 - 24 * calc.pow(s / 25, 0.55) - 8 * calc.sin(s * 0.55)
      (x, y)
    })
    for i in range(n) {
      seg(pts.at(i).at(0), pts.at(i).at(1), pts.at(i + 1).at(0), pts.at(i + 1).at(1), a, th: 1.8pt)
    }
  } else if kind == "database" {
    for i in range(3) {
      let y = 24 + i * 20
      seg(28, y, 28, y + 14, c, th: 1.2pt)
      seg(74, y, 74, y + 14, c, th: 1.2pt)
      ell(51, y, 46, 13, c, th: 1.2pt)
      // front arc approximation
      let prev = (28, y + 1)
      for j in range(1, 17) {
        let ang = (90 + j * 11.25) * 1deg
        let nx = 51 + 23 * calc.cos(ang)
        let ny = y + 6.5 * calc.sin(ang)
        seg(prev.at(0), prev.at(1), nx, ny, if i == 1 { a } else { c }, th: if i == 1 { 1.6pt } else { 1.0pt })
        prev = (nx, ny)
      }
      if i == 1 {
        dot(38, y + 8, 1.8, a)
        dot(46, y + 8, 1.8, a)
        dot(54, y + 8, 1.8, a)
      }
    }
    rbox(2, 30, 16, 20, c, fill-col: none, rad: 1.4)
    seg(6, 36, 14, 36, c, th: 1.0pt)
    seg(6, 40, 12, 40, c, th: 1.0pt)
    seg(6, 44, 14, 44, c, th: 1.0pt)
    seg(18, 40, 28, 40, a, th: 2.0pt)
  } else if kind == "bubbles" {
    rbox(10, 20, 44, 26, c, fill-col: none, rad: 6.0)
    polygon(fill: c, (18 * U, 46 * U), (18 * U, 56 * U), (28 * U, 46 * U))
    rbox(44, 44, 46, 28, a, fill-col: a.transparentize(80%), th: 1.6pt, rad: 6.0)
    polygon(fill: a, (76 * U, 72 * U), (78 * U, 82 * U), (86 * U, 72 * U))
    for i in range(3) {
      dot(20 + i * 9, 33, 2.0, a)
      dot(54 + i * 10, 58, 2.0, a)
    }
    rbox(26, 62, 34, 18, c, fill-col: none, rad: 5.0)
    for i in range(4) {
      seg(32 + i * 5.5, 71, 36 + i * 5.5, 71, c, th: 1.4pt)
    }
  } else if kind == "flow" {
    let nodes = ((14, 24), (14, 58), (42, 40), (42, 74), (70, 26), (70, 56), (88, 42))
    let edges = ((0, 2), (1, 2), (1, 3), (2, 4), (2, 5), (3, 5), (4, 6), (5, 6))
    for (i, j) in edges {
      seg(nodes.at(i).at(0), nodes.at(i).at(1), nodes.at(j).at(0), nodes.at(j).at(1), if i == 2 { a } else { c }, th: if i == 2 { 2.0pt } else { 1.0pt })
    }
    for (k, nd) in nodes.enumerate() {
      dot(nd.at(0), nd.at(1), 4.2, if k == 2 or k == 6 { a } else { c })
      dot(nd.at(0), nd.at(1), 1.6, c)
    }
  } else if kind == "gears" {
    ring(46, 48, 22, c, th: 1.4pt)
    ring(46, 48, 9, c, th: 1.2pt)
    for ang in range(0, 360, 30) {
      let a1 = ang * 1deg
      seg(46 + 22 * calc.cos(a1), 48 + 22 * calc.sin(a1), 46 + 28 * calc.cos(a1), 48 + 28 * calc.sin(a1), c, th: 1.8pt)
    }
    ring(80, 76, 12, a, th: 1.6pt)
    ring(80, 76, 4.5, a, th: 1.2pt)
    for ang in range(0, 360, 45) {
      let a1 = ang * 1deg
      seg(80 + 12 * calc.cos(a1), 76 + 12 * calc.sin(a1), 80 + 16 * calc.cos(a1), 76 + 16 * calc.sin(a1), a, th: 1.6pt)
    }
    dot(46, 48, 3.0, a)
  } else if kind == "sde" {
    seg(8, 88, 94, 88, c, th: 0.9pt)
    seg(8, 88, 8, 8, c, th: 0.9pt)
    for k in range(5) {
      let n = 160
      let pts = range(n + 1).map(i => {
        let s = i * 32.0 / n
        let x = 10 + s * 2.6
        let y = 80 - k * 3 + 9 * calc.sin(s * 0.7 + k * 1.7) + 5 * calc.cos(s * 1.9 + k * 2.3) - s * 0.8
        (x, calc.max(8, calc.min(86, y)))
      })
      for i in range(n) {
        seg(pts.at(i).at(0), pts.at(i).at(1), pts.at(i + 1).at(0), pts.at(i + 1).at(1), if k == 2 { a } else { c }, th: if k == 2 { 2.0pt } else { 0.95pt })
      }
    }
    dot(10, 80, 2.4, a)
  } else if kind == "mosaic" {
    for row in range(6) {
      for col in range(6) {
        let x = 8 + col * 14
        let y = 8 + row * 14
        let kind2 = calc.rem(row * 3 + col * 5, 7)
        if kind2 == 0 or kind2 == 3 {
          rbox(x, y, 11, 11, none, fill-col: a.transparentize(20%), rad: 0.6)
        } else if kind2 == 1 {
          rbox(x, y, 11, 11, c, fill-col: none, rad: 0.6)
        } else if kind2 == 2 {
          place(top + left, dx: (x + 5.5 - 4.5) * U, dy: (y + 5.5 - 4.5) * U, circle(radius: 4.5 * U, fill: c.transparentize(45%), stroke: none))
        }
      }
    }
    seg(6, 90, 92, 12, a, th: 1.4pt)
  }
}

// Main cover entry.
#let b1-cover(
  layout: "dark",
  motif: "network",
  bg: rgb("#12294a"),
  bg2: rgb("#1d3d6b"),
  accent: rgb("#e3a857"),
  paper: rgb("#f4f0e7"),
  ink: rgb("#16202e"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "",
  title: "",
  subtitle: "",
  orig: "",
  edition-label: "",
  authors: "",
  authors-en: "",
  translator: "坟头草　译",
  source: "",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 38pt,
  sub-size: 19pt,
  auth-size: 12pt,
  en-size: 9pt,
  motif-x: 110mm,
  motif-y: 140mm,
  motif-scale: 0.94,
  page-width: 210mm,
  page-height: 297mm,
  scale-x: 100%,
  scale-y: 100%,
) = {
  let f-main = if serif { ("Noto Serif SC", "Times New Roman") } else { ("Noto Sans SC", "Times New Roman") }
  let f-en = ("Times New Roman", "Noto Serif SC")
  let is-light = layout == "light"
  let is-dark = layout == "dark"
  let title-col = if is-light { bg } else { rgb("#ffffff") }
  let sub-col = if is-light { bg2 } else { accent }
  let orig-col = if is-light { ink.transparentize(30%) } else { light-ink }
  let tag-col = if is-light { bg2 } else { accent }
  let trans-col = if is-dark { accent } else { bg2 }
  let body-col = if is-dark { rgb("#ffffff") } else { ink }
  let muted-col = if is-dark { light-ink } else { ink.transparentize(45%) }
  let foot-fg = if is-light { rgb("#ffffff") } else { muted-col }
  let rule-col = if is-light { accent.darken(22%) } else { accent }
  let m-line = if is-dark { rgb("#ffffff").transparentize(82%) } else if layout == "split" { bg2.transparentize(42%) } else { bg2.transparentize(38%) }
  let m-accent = if is-dark { accent } else { accent.darken(25%) }
  let tb(x, y, w, body) = place(top + left, dx: x * 1mm, dy: y * 1mm, block(width: w * 1mm, body))

  page(width: page-width, height: page-height, margin: 0pt, numbering: none, header: none, footer: none)[
    #set text(font: f-main, lang: "zh", region: "cn", hyphenate: false)
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.55em)

    #place(top + left, scale(x: scale-x, y: scale-y, reflow: true, origin: top + left, block(width: 210mm, height: 297mm, fill: if is-dark { bg } else { paper }, {
      // ---------- background structure ----------
      if layout == "split" {
        place(top + left, rect(width: 210mm, height: 184mm, fill: bg, stroke: none))
        place(top + left, rect(width: 210mm, height: 4.2mm, fill: accent, stroke: none))
        place(top + left, dx: 20mm, dy: 184mm, rect(width: 170mm, height: 0.4mm, fill: accent.darken(10%), stroke: none))
        // subtle arc decor top right
        place(top + left, dx: 128mm, dy: 34mm, circle(radius: 46mm, fill: none, stroke: 1.0pt + rgb("#ffffff").transparentize(86%)))
        place(top + left, dx: 145mm, dy: 51mm, circle(radius: 29mm, fill: none, stroke: 0.8pt + accent.transparentize(65%)))
      } else if layout == "light" {
        place(top + left, rect(width: 11mm, height: 297mm, fill: bg, stroke: none))
        place(top + left, rect(width: 2.2mm, height: 297mm, fill: accent.darken(12%), stroke: none))
        place(top + left, dx: 0mm, dy: 0mm, rect(width: 210mm, height: 3.2mm, fill: accent.darken(5%), stroke: none))
        // bottom band
        place(top + left, dy: 273mm, rect(width: 210mm, height: 24mm, fill: bg, stroke: none))
        place(top + left, dy: 273mm, rect(width: 210mm, height: 1.4mm, fill: accent.darken(10%), stroke: none))
        // subtle corner ring
        place(top + left, dx: 150mm, dy: 16mm, circle(radius: 34mm, fill: none, stroke: 0.9pt + bg2.transparentize(78%)))
      } else {
        // dark
        place(top + left, rect(width: 6mm, height: 86mm, fill: accent, stroke: none))
        place(top + left, dx: 6mm, dy: 0mm, rect(width: 1.2mm, height: 86mm, fill: accent.darken(25%), stroke: none))
        place(top + left, dx: 128mm, dy: 20mm, circle(radius: 44mm, fill: none, stroke: 0.9pt + rgb("#ffffff").transparentize(88%)))
        place(top + left, dx: 150mm, dy: 42mm, circle(radius: 24mm, fill: none, stroke: 0.8pt + accent.transparentize(70%)))
      }

      // ---------- motif ----------
      place(
        top + left,
        dx: motif-x,
        dy: motif-y,
        block(width: motif-scale * 100mm, height: motif-scale * 100mm, b1-motif(motif, m-line, m-accent, s: motif-scale)),
      )

      // ---------- top tag ----------
      let tx = if is-light { 26 } else { 20 }
      let ty = if layout == "split" { 21 } else if layout == "light" { 20 } else { 19 }
      place(top + left, dx: tx * 1mm, dy: (ty + 0.2) * 1mm, rect(width: 3.4mm, height: 3.4mm, fill: if is-light { accent.darken(10%) } else { accent }, stroke: none))
      place(top + left, dx: (tx + 6) * 1mm, dy: ty * 1mm, block(width: 160mm)[
        #text(size: 8.4pt, fill: tag-col, tracking: 0.13em, weight: "bold")[#tag]
      ])

      // ---------- title block ----------
      place(top + left, dx: tx * 1mm, dy: (if layout == "split" { 54 } else { 48 }) * 1mm, block(width: (if is-light { 165 } else { 171 }) * 1mm)[
        #set par(leading: 0.42em, spacing: 0.62em)
        #text(size: title-size, weight: "bold", fill: title-col, tracking: 0.01em)[#title]
        #if subtitle != "" [
          #v(0.42em)
          #text(size: sub-size, weight: "bold", fill: sub-col)[#subtitle]
        ]
        #if edition-label != "" [
          #v(0.55em)
          #text(size: 11pt, weight: "bold", fill: sub-col, tracking: 0.05em)[#edition-label]
        ]
        #v(0.85em)
        #line(length: 32mm, stroke: 1.8pt + rule-col)
        #v(0.85em)
        #text(size: 12.2pt, fill: orig-col, font: f-en)[#orig]
      ])

      // ---------- authors / translator ----------
      place(top + left, dx: tx * 1mm, dy: (if layout == "split" { 198 } else if is-light { 200 } else { 216 }) * 1mm, block(width: (if is-light { 80 } else if layout == "split" { 94 } else { 140 }) * 1mm)[
        #set par(leading: 0.5em, spacing: 0.55em)
        #text(size: auth-size, weight: "bold", fill: body-col)[#authors]
        #if authors-en != "" [
          #v(0.35em)
          #text(size: en-size, fill: muted-col, font: f-en)[#authors-en]
        ]
        #v(0.9em)
        #text(size: 12.5pt, weight: "bold", fill: trans-col)[#translator]
      ])

      // ---------- footer ----------
      if is-light {
        place(top + left, dx: 26mm, dy: 280mm, block(width: 104mm)[
          #set par(leading: 0.45em)
          #text(size: 7.7pt, fill: foot-fg)[#source]
        ])
        place(top + left, dx: 130mm, dy: 280mm, block(width: 60mm)[
          #align(right, text(size: 7.7pt, fill: foot-fg, weight: "bold")[#foot-right])
        ])
      } else {
        place(top + left, dx: 20mm, dy: 272mm, line(length: 170mm, stroke: 0.6pt + (if is-dark { rgb("#ffffff").transparentize(78%) } else { ink.transparentize(78%) })))
        place(top + left, dx: 20mm, dy: 277.5mm, block(width: 112mm)[
          #set par(leading: 0.45em)
          #text(size: 7.7pt, fill: foot-fg)[#source]
        ])
        place(top + left, dx: 136mm, dy: 277.5mm, block(width: 54mm)[
          #align(right, text(size: 7.7pt, fill: foot-fg, weight: "bold")[#foot-right])
        ])
      }
    })))
  ]
}
