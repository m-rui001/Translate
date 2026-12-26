// ============================================================
//  Batch 2 shared editorial cover kit (Typography + CeTZ art)
//  Usage:  #import "../_b2coverkit.typ": b2cover
//          #let b2cover-page() = b2cover(( ... ))
// ============================================================
#import "@preview/cetz:0.5.3": canvas

#let _serif = ("Noto Serif SC", "Times New Roman")
#let _sans = ("Noto Sans SC", "Times New Roman")
#let _latin = ("Palatino Linotype", "Georgia", "Noto Serif SC", "Times New Roman")

#let _lines(arr) = arr.map(l => [#l]).join(linebreak())

#let _fit-title(lines, max-w, base, min-size) = {
  if lines.len() == 0 { return base }
  let mc = calc.max(..lines.map(l => l.clusters().len()))
  let lim = (max-w / calc.max(mc, 1)) * 0.96
  calc.max(min-size, calc.min(base, lim))
}

#let _art(name, w, c1, c2, c3) = {
  let unit = w / 12.0
  canvas(length: unit, {
    import "@preview/cetz:0.5.3": draw
    let ln = draw.line
    let ci = draw.circle
    let rc = draw.rect
    let bz = draw.bezier
    let ar(pos, start: 0deg, stop: 0deg, radius: 1, stroke: none) = draw.arc(pos, start: start, stop: stop, radius: radius, stroke: stroke, anchor: "origin")

    if name == "network" {
      let pts = (
        (0.6, 2.6), (1.5, 1.1), (2.2, 3.6), (3.0, 2.0), (3.5, 0.7), (4.2, 3.1),
        (5.0, 1.6), (5.7, 4.0), (6.3, 2.6), (7.1, 1.0), (7.7, 3.4), (8.4, 1.9),
        (9.1, 3.7), (9.8, 2.5), (10.5, 1.1), (11.1, 3.2), (11.7, 2.0),
        (1.0, 4.4), (2.6, 4.7), (4.5, 4.5), (6.7, 4.7), (9.0, 4.8), (10.9, 4.4),
        (3.2, 5.3), (6.1, 5.4), (9.5, 5.4),
      )
      let n = pts.len()
      for i in range(n) {
        for j in range(i + 1, n) {
          let (ax, ay) = pts.at(i)
          let (bx, by) = pts.at(j)
          let d = calc.sqrt(calc.pow(ax - bx, 2) + calc.pow(ay - by, 2))
          if d < 2.15 {
            ln((ax, ay), (bx, by), stroke: (paint: c1, thickness: if d < 1.2 { 0.9pt } else { 0.5pt }))
          }
        }
      }
      for (k, p) in pts.enumerate() {
        let r = if calc.rem(k, 4) == 0 { 0.15 } else { 0.09 }
        let col = if calc.rem(k, 4) == 0 { c3 } else if calc.rem(k, 3) == 0 { c2 } else { c1 }
        ci(p, radius: r, fill: col, stroke: none)
      }
    } else if name == "circuit" {
      for row in range(5) {
        let y = 0.65 + row * 1.05
        let xa = 2.0 + row * 1.15
        let xb = 9.4 - row * 0.9
        let yb = y + 0.42
        ln((0.35, y), (xa, y), (xa, yb), (xb, yb), (xb, y), (11.65, y),
           stroke: (paint: if calc.rem(row, 2) == 0 { c1 } else { c2 }, thickness: 0.85pt))
        ci((0.35, y), radius: 0.09, fill: c3, stroke: none)
        ci((11.65, y), radius: 0.09, fill: c3, stroke: none)
        ci((xa, y), radius: 0.055, fill: c2, stroke: none)
      }
      ln((6.0, 0.25), (6.0, 5.42), stroke: (paint: c1, thickness: 0.45pt))
      for k in range(3) {
        rc((4.7 + k * 1.1, 0.18), (5.35 + k * 1.1, 0.42), fill: c3, stroke: none)
      }
    } else if name == "waves" {
      let n = 16
      for i in range(n) {
        let y0 = 0.35 + i * 0.35
        let amp = 0.10 + i * 0.033
        let pts = range(0, 241).map(k => {
          let x = k * 12.0 / 240
          (x, y0 + calc.sin(x * 1.32 + i * 0.48) * amp + calc.sin(x * 3.64 + i) * amp * 0.25)
        })
        let col = if i < 5 { c1 } else if i < 11 { c2 } else { c3 }
        ln(..pts, stroke: (paint: col, thickness: if i == 5 or i == 12 { 1.1pt } else { 0.55pt }))
      }
    } else if name == "molecule" {
      let r = 0.86
      let vs = range(6).map(k => {
        let a = k * 60 * calc.pi / 180
        (r * calc.cos(a), r * calc.sin(a))
      })
      let centers = (
        (1.2, 1.45), (2.55, 1.45), (3.9, 1.45), (5.25, 1.45), (6.6, 1.45), (7.95, 1.45), (9.3, 1.45), (10.65, 1.45),
        (1.88, 2.94), (3.23, 2.94), (4.58, 2.94), (5.93, 2.94), (7.28, 2.94), (8.63, 2.94), (9.98, 2.94),
        (1.2, 4.43), (2.55, 4.43), (3.9, 4.43), (5.25, 4.43), (6.6, 4.43), (7.95, 4.43), (9.3, 4.43), (10.65, 4.43),
      )
      for (idx, c) in centers.enumerate() {
        let pts = vs.map(v => (c.at(0) + v.at(0), c.at(1) + v.at(1)))
        let col = if calc.rem(idx, 5) == 2 { c2 } else { c1 }
        ln(..pts, close: true, stroke: (paint: col, thickness: 0.75pt))
        for (k, pt) in pts.enumerate() {
          if calc.rem(k + idx, 3) == 0 {
            ci(pt, radius: 0.085, fill: c3, stroke: none)
          } else {
            ci(pt, radius: 0.045, fill: c2, stroke: none)
          }
        }
      }
    } else if name == "dna" {
      // 完整 3 个周期，确保左右两端双螺旋汇合，不被截成不对称断口
      let N = 360
      let periods = 3.0
      let phase = periods * 2 * calc.pi
      let up = range(N + 1).map(k => {
        let x = k * 12.0 / N
        let a = k / N * phase
        (x, 2.75 + calc.sin(a) * 1.3)
      })
      let dn = range(N + 1).map(k => {
        let x = k * 12.0 / N
        let a = k / N * phase
        (x, 2.75 - calc.sin(a) * 1.3)
      })
      ln(..up, stroke: (paint: c1, thickness: 1.4pt))
      ln(..dn, stroke: (paint: c2, thickness: 1.4pt))
      for j in range(1, 36) {
        let x = j * 12.0 / 36
        let a = j / 36 * phase
        let y = calc.sin(a) * 1.3
        let col = if calc.rem(j, 2) == 0 { c3 } else { c1.transparentize(35%) }
        ln((x, 2.75 - y), (x, 2.75 + y), stroke: (paint: col, thickness: if calc.rem(j, 2) == 0 { 0.95pt } else { 0.55pt }))
      }
    } else if name == "curve" {
      for i in range(1, 11) {
        ln((0.6 + i * 1.05, 0.35), (0.6 + i * 1.05, 5.2), stroke: (paint: c1.transparentize(72%), thickness: 0.4pt))
      }
      for j in range(1, 5) {
        ln((0.5, 0.35 + j * 0.97), (11.45, 0.35 + j * 0.97), stroke: (paint: c1.transparentize(72%), thickness: 0.4pt))
      }
      ln((0.5, 0.35), (11.45, 0.35), stroke: (paint: c1.transparentize(20%), thickness: 0.7pt))
      ln((0.6, 0.25), (0.6, 5.3), stroke: (paint: c1.transparentize(20%), thickness: 0.7pt))
      let f1(s) = {
        let x = s * 1.06
        (0.6 + x, 0.7 + 0.042 * x * x + 0.42 * calc.sin(x * 0.62))
      }
      let f2(s) = {
        let x = s * 1.06
        (0.6 + x, 4.45 - 0.29 * s + 0.42 * calc.sin(s * 0.8))
      }
      let n = 160
      let p1 = range(0, n + 1).map(k => f1(k * 10.0 / n))
      ln((0.6, 0.35), ..p1, (11.2, 0.35), close: true, fill: c1.transparentize(84%), stroke: none)
      ln(..p1, stroke: (paint: c1, thickness: 1.5pt))
      let p2 = range(0, n + 1).map(k => f2(k * 10.0 / n))
      ln(..p2, stroke: (paint: c2, thickness: 1.2pt))
      for s in (2, 5, 8) {
        let pt = f1(s)
        ci(pt, radius: 0.1, fill: c3, stroke: none)
      }
      ln(f1(5), f2(5), stroke: (paint: c3.transparentize(40%), thickness: 0.6pt))
    } else if name == "bars" {
      let hs = (1.6, 2.2, 1.9, 2.8, 2.4, 3.4, 3.0, 3.9, 3.5, 4.3, 3.8, 4.6, 4.1, 4.8, 4.4, 5.0)
      let bw = 0.56
      let gap = 0.12
      ln((0.6, 0.45), (11.5, 0.45), stroke: (paint: c1.transparentize(20%), thickness: 0.75pt))
      ln((0.7, 0.45), (0.7, 5.55), stroke: (paint: c1.transparentize(20%), thickness: 0.75pt))
      for (k, h) in hs.enumerate() {
        let x = 0.85 + k * (bw + gap)
        let col = if calc.rem(k, 4) == 3 { c3 } else if calc.rem(k, 2) == 0 { c1 } else { c2 }
        rc((x, 0.45), (x + bw, 0.45 + h), fill: col.transparentize(if calc.rem(k, 4) == 3 { 0% } else { 30% }), stroke: none)
      }
      let trendpt(k) = (0.85 + k * (bw + gap) + bw / 2, 1.0 + k * 0.27 + 0.22 * calc.sin(k * 0.9))
      let trend = range(0, 161).map(i => trendpt(i * 15.0 / 160))
      ln(..trend, stroke: (paint: c3, thickness: 1.5pt))
      for k in (0, 3, 6, 9, 12, 15) {
        ci(trendpt(k), radius: 0.085, fill: c3, stroke: none)
      }
    } else if name == "tree" {
      let xs = (0.35, 1.95, 3.7, 5.45, 7.2, 11.3)
      let n-leaf = 16
      let ymin = 0.4
      let ymax = 5.4
      let branch(i, y, y1, y2) = {
        let x = xs.at(i)
        let xn = xs.at(i + 1)
        if i == 4 {
          ln((x, y), (xn, y), stroke: (paint: c2, thickness: 0.7pt))
          ci((xn, y), radius: 0.075, fill: c3, stroke: none)
        } else {
          let ym = (y1 + y2) / 2
          let ytop = (y1 + ym) / 2
          let ybot = (ym + y2) / 2
          ln((x, y), (xn, y), stroke: (paint: if i < 2 { c1 } else { c2 }, thickness: if i == 0 { 1.2pt } else { 0.75pt }))
          ln((xn, ytop), (xn, ybot), stroke: (paint: if i < 2 { c1 } else { c2 }, thickness: if i == 0 { 1.0pt } else { 0.65pt }))
          branch(i + 1, ytop, y1, ym)
          branch(i + 1, ybot, ym, y2)
        }
      }
      branch(0, (ymin + ymax) / 2, ymin, ymax)
    } else if name == "rings" {
      let c = (6.0, 2.75)
      for (k, r) in (0.5, 0.95, 1.4, 1.85, 2.3, 2.75, 3.2).enumerate() {
        ci(c, radius: r, stroke: (paint: if calc.rem(k, 3) == 1 { c2 } else { c1 }, thickness: if calc.rem(k, 3) == 1 { 1.0pt } else { 0.55pt }))
      }
      for ai in range(0, 24) {
        let a = ai * 15
        let rad = a * calc.pi / 180
        let r1 = 2.75
        let r2 = if calc.rem(a, 45) == 0 { 3.2 } else { 2.98 }
        ln((c.at(0) + r1 * calc.cos(rad), c.at(1) + r1 * calc.sin(rad)), (c.at(0) + r2 * calc.cos(rad), c.at(1) + r2 * calc.sin(rad)), stroke: (paint: c1, thickness: 0.5pt))
      }
      ar(c, start: -60deg, stop: 40deg, radius: 2.3, stroke: (paint: c3, thickness: 1.7pt))
      ar(c, start: 60deg, stop: 130deg, radius: 1.85, stroke: (paint: c2, thickness: 1.4pt))
      ci(c, radius: 0.22, fill: c3, stroke: none)
      ar((1.7, 2.75), start: 120deg, stop: 240deg, radius: 1.0, stroke: (paint: c2, thickness: 0.85pt))
      ar((1.7, 2.75), start: 120deg, stop: 240deg, radius: 1.45, stroke: (paint: c1, thickness: 0.7pt))
      ar((10.3, 2.75), start: -60deg, stop: 60deg, radius: 1.0, stroke: (paint: c2, thickness: 0.85pt))
      ar((10.3, 2.75), start: -60deg, stop: 60deg, radius: 1.45, stroke: (paint: c1, thickness: 0.7pt))
    } else if name == "orbit" {
      let c = (6.0, 2.75)
      for k in range(14) {
        let x = 0.5 + calc.rem(k * 53 + 7, 108) * 0.1
        let y = 0.4 + calc.rem(k * 31 + 13, 47) * 0.1
        ci((x, y), radius: 0.035, fill: c1.transparentize(10%), stroke: none)
      }
      ci(c, radius: 0.32, fill: c3, stroke: none)
      for (k, rx) in (1.2, 2.1, 3.0, 4.0, 5.0, 5.6).enumerate() {
        let ry = 0.32 + k * 0.28
        ci(c, radius: (rx, ry), stroke: (paint: if calc.rem(k, 2) == 0 { c1 } else { c2 }, thickness: 0.6pt))
        let ang = k * 1.05 + 0.4
        let px = c.at(0) + rx * calc.cos(ang)
        let py = c.at(1) + ry * calc.sin(ang)
        ci((px, py), radius: 0.11 + calc.rem(k, 3) * 0.04, fill: if calc.rem(k, 2) == 0 { c3 } else { c2 }, stroke: none)
      }
      ar(c, start: 200deg, stop: 340deg, radius: 3.6, stroke: (paint: c3, thickness: 1.2pt))
    } else if name == "brain" {
      let out = (paint: c1, thickness: 1.4pt)
      bz((6.0, 0.8), (5.6, 0.3), (4.2, 0.4), (3.25, 0.95), stroke: out)
      bz((3.25, 0.95), (2.25, 1.2), (1.4, 1.95), (1.35, 2.85), stroke: out)
      bz((1.35, 2.85), (1.3, 3.8), (1.95, 4.7), (3.0, 5.1), stroke: out)
      bz((3.0, 5.1), (3.9, 5.45), (5.2, 5.4), (5.85, 4.7), stroke: out)
      bz((5.85, 4.7), (6.0, 4.5), (6.0, 4.35), (6.0, 4.15), stroke: out)
      bz((6.0, 0.8), (6.4, 0.3), (7.8, 0.4), (8.75, 0.95), stroke: out)
      bz((8.75, 0.95), (9.75, 1.2), (10.6, 1.95), (10.65, 2.85), stroke: out)
      bz((10.65, 2.85), (10.7, 3.8), (10.05, 4.7), (9.0, 5.1), stroke: out)
      bz((9.0, 5.1), (8.1, 5.45), (6.8, 5.4), (6.15, 4.7), stroke: out)
      bz((6.15, 4.7), (6.0, 4.5), (6.0, 4.35), (6.0, 4.15), stroke: out)
      ln((6.0, 4.15), (6.0, 1.15), stroke: (paint: c1, thickness: 0.85pt))
      let sq = (paint: c2, thickness: 0.8pt)
      bz((2.45, 2.35), (2.9, 1.95), (3.55, 2.55), (4.15, 2.05), stroke: sq)
      bz((2.0, 3.25), (2.55, 3.65), (2.95, 2.95), (3.45, 3.35), stroke: sq)
      bz((3.7, 1.55), (4.1, 1.35), (4.45, 1.75), (4.8, 1.45), stroke: sq)
      bz((3.4, 4.15), (3.95, 4.45), (4.5, 3.9), (5.1, 4.2), stroke: sq)
      bz((9.55, 2.35), (9.1, 1.95), (8.45, 2.55), (7.85, 2.05), stroke: sq)
      bz((10.0, 3.25), (9.45, 3.65), (9.05, 2.95), (8.55, 3.35), stroke: sq)
      bz((8.3, 1.55), (7.9, 1.35), (7.55, 1.75), (7.2, 1.45), stroke: sq)
      bz((8.6, 4.15), (8.05, 4.45), (7.5, 3.9), (6.9, 4.2), stroke: sq)
      let nodes = (
        (2.9, 2.5), (3.7, 1.9), (4.4, 3.0), (3.3, 3.9), (4.9, 2.4), (5.2, 3.7),
        (7.1, 2.5), (7.9, 1.9), (8.6, 3.0), (9.1, 3.8), (8.2, 2.4), (7.5, 3.7),
      )
      for i in range(nodes.len()) {
        for j in range(i + 1, nodes.len()) {
          let (ax, ay) = nodes.at(i)
          let (bx, by) = nodes.at(j)
          let d = calc.sqrt(calc.pow(ax - bx, 2) + calc.pow(ay - by, 2))
          if d < 1.45 and ((ax < 6) == (bx < 6)) {
            ln((ax, ay), (bx, by), stroke: (paint: c2.transparentize(15%), thickness: 0.45pt))
          }
        }
      }
      for (k, p) in nodes.enumerate() {
        ci(p, radius: if calc.rem(k, 3) == 0 { 0.12 } else { 0.075 }, fill: if calc.rem(k, 3) == 0 { c3 } else { c2 }, stroke: none)
      }
    } else if name == "globe" {
      let c = (6.0, 2.85)
      let R = 2.45
      ci(c, radius: R, stroke: (paint: c1, thickness: 1.4pt))
      for ry in (0.65, 1.3, 1.9) {
        ci(c, radius: (R, ry), stroke: (paint: c1.transparentize(35%), thickness: 0.5pt))
      }
      for rx in (0.75, 1.5, 2.1) {
        ci(c, radius: (rx, R), stroke: (paint: c1.transparentize(35%), thickness: 0.5pt))
      }
      ln((c.at(0) - R, c.at(1)), (c.at(0) + R, c.at(1)), stroke: (paint: c1.transparentize(35%), thickness: 0.5pt))
      ln((c.at(0), c.at(1) - R), (c.at(0), c.at(1) + R), stroke: (paint: c1.transparentize(35%), thickness: 0.5pt))
      let nodes = ((4.35, 1.85), (5.8, 1.35), (7.45, 1.65), (8.15, 2.75), (7.0, 3.65), (5.2, 3.45), (3.9, 2.85), (6.0, 2.55))
      for (a, b) in ((0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 0), (0, 7), (2, 7), (4, 7), (6, 7)) {
        ln(nodes.at(a), nodes.at(b), stroke: (paint: c2, thickness: 0.8pt))
      }
      for p in nodes { ci(p, radius: 0.1, fill: c3, stroke: none) }
      ar(c, start: -40deg, stop: 40deg, radius: 3.35, stroke: (paint: c2, thickness: 1.0pt))
      ar(c, start: 140deg, stop: 220deg, radius: 3.35, stroke: (paint: c2, thickness: 1.0pt))
    } else if name == "soil" {
      ci((10.85, 4.72), radius: 0.5, fill: c3.transparentize(18%), stroke: none)
      let surf = range(0, 121).map(k => {
        let x = k * 12.0 / 120
        (x, 2.78 + 0.16 * calc.sin(x * 0.9))
      })
      let deep = range(0, 121).map(k => {
        let x = k * 12.0 / 120
        (x, 1.5 + 0.13 * calc.sin(x * 0.8 + 1))
      })
      ln((0, 0), ..surf, (12, 0), close: true, fill: c1.transparentize(10%), stroke: none)
      ln((0, 0), ..deep, (12, 0), close: true, fill: c1.darken(22%).transparentize(8%), stroke: none)
      ln(..surf, stroke: (paint: c1.lighten(30%), thickness: 1.2pt))
      for k in (1.6, 3.7, 5.8, 7.7, 9.6) {
        ln((k, 2.72), (k + 0.28, 2.0), (k - 0.12, 1.42), stroke: (paint: c2, thickness: 0.75pt))
      }
      let tr(x, base, h, w) = {
        ln((x, base), (x, base + h * 0.3), stroke: (paint: c1, thickness: 1.5pt))
        for lvl in range(3) {
          let yy = base + h * 0.22 + lvl * h * 0.21
          let ww = w * (1 - lvl * 0.22)
          ln((x - ww, yy), (x + ww, yy), (x, yy + h * 0.38), close: true, fill: c2.transparentize(5% + lvl * 8%), stroke: none)
        }
      }
      tr(2.1, 2.82, 2.5, 0.72)
      tr(4.4, 2.88, 2.95, 0.85)
      tr(6.7, 2.82, 2.35, 0.66)
      tr(8.8, 2.85, 2.8, 0.8)
    } else if name == "marine" {
      for (k, yb) in (3.95, 4.55, 5.15).enumerate() {
        let pts = range(0, 121).map(kk => {
          let x = kk * 12.0 / 120
          (x, yb + 0.2 * calc.sin(x * 0.85 + k * 1.4))
        })
        let col = if k == 0 { c1 } else if k == 1 { c2 } else { c3 }
        ln((0, 5.75), ..pts, (12, 5.75), close: true, fill: col.transparentize(38% + k * 8%), stroke: none)
      }
      let wx = 5.0
      let wy = 2.3
      ci((wx, wy), radius: (2.0, 0.6), fill: c1.transparentize(5%), stroke: none)
      ln((wx + 1.75, wy - 0.05), (wx + 2.62, wy + 0.62), (wx + 2.38, wy + 0.02), (wx + 2.62, wy - 0.58), close: true, fill: c1, stroke: none)
      ln((wx + 0.05, wy + 0.48), (wx + 0.38, wy + 0.98), (wx + 0.72, wy + 0.44), close: true, fill: c1, stroke: none)
      ci((wx - 1.42, wy + 0.1), radius: 0.075, fill: c3, stroke: none)
      bz((wx - 1.7, wy - 0.2), (wx - 0.7, wy - 0.52), (wx + 0.5, wy - 0.52), (wx + 1.5, wy - 0.25), stroke: (paint: c2, thickness: 0.75pt))
      bz((wx - 1.4, wy - 0.04), (wx - 0.6, wy - 0.34), (wx + 0.4, wy - 0.34), (wx + 1.3, wy - 0.1), stroke: (paint: c2.transparentize(30%), thickness: 0.55pt))
      ln((wx - 1.15, wy + 0.55), (wx - 1.35, wy + 1.15), stroke: (paint: c3, thickness: 1.0pt))
      ln((wx - 1.35, wy + 1.15), (wx - 1.62, wy + 1.32), stroke: (paint: c3, thickness: 0.9pt))
      ln((wx - 1.35, wy + 1.15), (wx - 1.08, wy + 1.36), stroke: (paint: c3, thickness: 0.9pt))
      bz((wx - 1.05, wy + 0.55), (wx - 0.85, wy + 1.0), (wx - 0.55, wy + 1.2), (wx - 0.45, wy + 1.28), stroke: (paint: c3.transparentize(20%), thickness: 0.75pt))
      for r in (0.95, 1.45, 1.95) {
        ar((wx - 2.05, wy), start: 130deg, stop: 230deg, radius: r, stroke: (paint: c3, thickness: 0.9pt))
      }
      for (k, (x, y)) in ((1.2, 2.2), (2.0, 1.3), (3.0, 2.9), (9.8, 1.6), (10.6, 2.6), (9.2, 0.9)).enumerate() {
        ci((x, y), radius: 0.1 + calc.rem(k, 3) * 0.06, stroke: (paint: c2, thickness: 0.7pt))
      }
    } else if name == "gears" {
      let gear(cx, cy, r, teeth, col, rot: 0) = {
        ci((cx, cy), radius: r, stroke: (paint: col, thickness: 1.4pt))
        ci((cx, cy), radius: r * 0.52, stroke: (paint: col, thickness: 0.8pt))
        for k in range(teeth) {
          let a = rot + k * 360 / teeth
          let rad = a * calc.pi / 180
          ln((cx + r * calc.cos(rad), cy + r * calc.sin(rad)), (cx + (r + 0.18) * calc.cos(rad), cy + (r + 0.18) * calc.sin(rad)), stroke: (paint: col, thickness: 1.7pt))
        }
        ci((cx, cy), radius: r * 0.13, fill: col, stroke: none)
      }
      ln((2.3, 2.3), (4.9, 3.45), (7.4, 1.8), stroke: (paint: c2.transparentize(45%), thickness: 0.9pt))
      gear(2.3, 2.3, 1.25, 12, c1)
      gear(4.9, 3.45, 0.92, 10, c2, rot: 12)
      gear(7.4, 1.8, 0.8, 8, c3, rot: 18)
      ci((10.1, 3.25), radius: 0.42, stroke: (paint: c2, thickness: 1.1pt))
      ci((10.1, 3.25), radius: 0.12, fill: c3, stroke: none)
      ln((7.4, 1.8), (10.1, 3.25), stroke: (paint: c3.transparentize(35%), thickness: 0.8pt))
    } else if name == "pillars" {
      ln((1.5, 4.9), (10.5, 4.9), (6.0, 5.62), close: true, fill: c1.transparentize(8%), stroke: none)
      ci((6.0, 5.12), radius: 0.17, fill: c3, stroke: none)
      rc((1.5, 4.35), (10.5, 4.9), fill: c1, stroke: none)
      rc((1.05, 0.42), (10.95, 0.72), fill: c2, stroke: none)
      rc((1.45, 0.72), (10.55, 0.98), fill: c1, stroke: none)
      for x in (3.0, 5.0, 7.0, 9.0) {
        rc((x - 0.52, 1.55), (x + 0.52, 4.35), fill: c2.transparentize(15%), stroke: none)
        rc((x - 0.7, 4.12), (x + 0.7, 4.38), fill: c1, stroke: none)
        rc((x - 0.7, 1.52), (x + 0.7, 1.8), fill: c1, stroke: none)
        for k in (-0.25, 0, 0.25) {
          ln((x + k, 1.85), (x + k, 4.08), stroke: (paint: c1.transparentize(55%), thickness: 0.45pt))
        }
      }
    } else if name == "scale" {
      for k in range(1, 8) {
        ln((0.8 + k * 1.3, 0.4), (0.8 + k * 1.3, 5.4), stroke: (paint: c1.transparentize(82%), thickness: 0.4pt))
      }
      ln((6.0, 0.85), (6.0, 5.05), stroke: (paint: c1, thickness: 2.0pt))
      ci((6.0, 5.2), radius: 0.16, fill: c3, stroke: none)
      ln((2.4, 4.55), (9.6, 4.15), stroke: (paint: c1, thickness: 1.6pt))
      let pan(sx, sy) = {
        ln((sx, sy), (sx - 0.85, sy - 1.45), stroke: (paint: c1, thickness: 0.7pt))
        ln((sx, sy), (sx + 0.85, sy - 1.45), stroke: (paint: c1, thickness: 0.7pt))
        ar((sx, sy - 1.45), start: 180deg, stop: 360deg, radius: 0.85, stroke: (paint: c2, thickness: 1.5pt))
        ln((sx - 0.85, sy - 1.45), (sx + 0.85, sy - 1.45), stroke: (paint: c2, thickness: 1.0pt))
      }
      pan(2.4, 4.55)
      pan(9.6, 4.15)
      ln((4.55, 0.45), (7.45, 0.45), (7.0, 0.85), (5.0, 0.85), close: true, fill: c1, stroke: none)
    } else if name == "matrix" {
      let cols = 7
      let rows = 5
      let cw = 1.02
      let ch = 0.85
      let gap = 0.22
      let x0 = 1.85
      let y0 = 0.7
      for ry in range(rows) {
        for cx in range(cols) {
          let x = x0 + cx * (cw + gap)
          let y = y0 + ry * (ch + gap)
          let v = calc.rem(cx * 7 + ry * 11 + 3, 13)
          if v < 4 {
            rc((x, y), (x + cw, y + ch), fill: c1, stroke: none)
          } else if v < 6 {
            rc((x, y), (x + cw, y + ch), fill: c2.transparentize(15%), stroke: none)
          } else {
            rc((x, y), (x + cw, y + ch), stroke: (paint: c1.transparentize(35%), thickness: 0.65pt))
          }
          if v == 0 { ci((x + cw / 2, y + ch / 2), radius: 0.12, fill: c3, stroke: none) }
        }
      }
      let top = y0 + rows * (ch + gap) - gap
      ln((1.05, 0.7), (1.05, top), (0.78, top), (0.78, top - 0.28), stroke: (paint: c2, thickness: 1.0pt))
      ln((1.05, 0.7), (0.78, 0.7), (0.78, 0.98), stroke: (paint: c2, thickness: 1.0pt))
      ln((11.05, 0.7), (11.05, top), (11.32, top), (11.32, top - 0.28), stroke: (paint: c2, thickness: 1.0pt))
      ln((11.05, 0.7), (11.32, 0.7), (11.32, 0.98), stroke: (paint: c2, thickness: 1.0pt))
    } else if name == "pulse" {
      for i in range(1, 11) {
        ln((0.5 + i * 1.0, 0.3), (0.5 + i * 1.0, 5.2), stroke: (paint: c1.transparentize(80%), thickness: 0.4pt))
      }
      for j in range(1, 6) {
        ln((0.5, 0.3 + j * 0.82), (11.5, 0.3 + j * 0.82), stroke: (paint: c1.transparentize(80%), thickness: 0.4pt))
      }
      let ecg = (
        (0.3, 2.6), (2.0, 2.6), (2.35, 2.85), (2.7, 2.2), (3.0, 2.6), (3.5, 2.6),
        (3.75, 3.15), (4.05, 1.35), (4.4, 3.5), (4.7, 2.1), (5.0, 2.6), (6.2, 2.6),
        (6.6, 2.95), (6.95, 2.25), (7.3, 2.6), (7.9, 2.6), (8.15, 3.05), (8.45, 1.5),
        (8.8, 3.35), (9.1, 2.15), (9.4, 2.6), (11.5, 2.6),
      )
      ln(..ecg, stroke: (paint: c3, thickness: 1.8pt))
      ci((4.05, 1.35), radius: 0.11, fill: c3, stroke: none)
      ci((8.45, 1.5), radius: 0.11, fill: c3, stroke: none)
    } else if name == "beams" {
      rc((0.45, 2.25), (1.15, 3.25), fill: c1, stroke: none)
      rc((0.75, 2.5), (0.95, 3.0), fill: c3, stroke: none)
      for k in range(9) {
        let a = -0.23 + k * 0.0575
        let x2 = 11.65
        let y2 = 2.75 + calc.tan(a) * (x2 - 1.15)
        ln((1.15, 2.75), (x2, y2), stroke: (paint: if calc.rem(k, 3) == 1 { c2 } else { c1.transparentize(35%) }, thickness: if calc.rem(k, 3) == 1 { 1.0pt } else { 0.5pt }))
        if calc.rem(k, 2) == 0 {
          let t = 0.32 + calc.rem(k * 37, 60) / 100.0
          let px = 1.15 + t * (x2 - 1.15)
          let py = 2.75 + t * (y2 - 2.75)
          ci((px, py), radius: 0.09 + calc.rem(k, 3) * 0.04, fill: if calc.rem(k, 4) == 0 { c3 } else { c2 }, stroke: none)
        }
      }
    } else if name == "soundbars" {
      let hs = (0.6, 1.2, 2.2, 3.4, 2.7, 1.5, 0.9, 1.8, 3.0, 4.1, 3.3, 2.0, 1.1, 0.7, 1.4, 2.6, 3.7, 2.9, 1.7, 1.0, 0.6)
      let bw = 0.42
      let gap = 0.12
      for (k, h) in hs.enumerate() {
        let x = 0.65 + k * (bw + gap)
        let col = if calc.rem(k, 5) == 2 { c3 } else if calc.rem(k, 2) == 0 { c1 } else { c2 }
        rc((x, 2.75 - h / 2), (x + bw, 2.75 + h / 2), fill: col.transparentize(18%), stroke: none)
      }
      let wv = range(0, 121).map(k => (k * 0.1, 2.75 + calc.sin(k * 0.09) * 1.7))
      ln(..wv, stroke: (paint: c3.transparentize(25%), thickness: 1.1pt))
      ln((0.4, 2.75), (11.6, 2.75), stroke: (paint: c1.transparentize(60%), thickness: 0.5pt))
    } else if name == "microbe" {
      ci((4.9, 2.75), radius: 2.3, fill: c1.transparentize(90%), stroke: none)
      ci((4.9, 2.75), radius: 2.3, stroke: (paint: c1, thickness: 1.5pt))
      ci((4.9, 2.75), radius: 1.95, stroke: (paint: c1.transparentize(60%), thickness: 0.5pt))
      let rods = ((3.3, 2.2, 0.5), (4.4, 3.3, -0.4), (5.7, 1.8, 0.9), (6.2, 3.5, 0.2), (3.8, 3.8, -0.8), (5.9, 2.7, 1.2), (4.8, 2.6, -0.2))
      for (k, (x, y, a)) in rods.enumerate() {
        let dx = calc.cos(a) * 0.34
        let dy = calc.sin(a) * 0.34
        let col = if calc.rem(k, 3) == 0 { c3 } else { c2 }
        ln((x - dx, y - dy), (x + dx, y + dy), stroke: (paint: col, thickness: 3.4pt))
        ci((x - dx, y - dy), radius: 0.105, fill: col, stroke: none)
        ci((x + dx, y + dy), radius: 0.105, fill: col, stroke: none)
        ci((x, y), radius: 0.045, fill: c1, stroke: none)
      }
      for (k, (x, y, r)) in ((3.6, 3.0, 0.13), (4.6, 2.0, 0.11), (5.2, 3.8, 0.12), (6.4, 2.2, 0.1), (2.9, 3.7, 0.12), (6.2, 4.4, 0.1), (2.6, 1.9, 0.1)).enumerate() {
        ci((x, y), radius: r, fill: if calc.rem(k, 2) == 0 { c2 } else { c3 }, stroke: none)
      }
      ci((9.95, 2.8), radius: 0.72, fill: c2.transparentize(75%), stroke: (paint: c2, thickness: 1.2pt))
      for k in range(10) {
        let a = k * 36deg
        let rad = a * calc.pi / 180
        ln((9.95 + 0.72 * calc.cos(rad), 2.8 + 0.72 * calc.sin(rad)), (9.95 + 1.02 * calc.cos(rad), 2.8 + 1.02 * calc.sin(rad)), stroke: (paint: c3, thickness: 1.2pt))
      }
      ci((9.95, 2.8), radius: 0.16, fill: c3, stroke: none)
    } else if name == "spiral" {
      let pts = range(0, 160).map(k => {
        let t = k * 0.105
        let r = 0.18 + t * 0.2
        (5.6 + r * calc.cos(t) * 1.55, 2.8 + r * calc.sin(t))
      })
      let pts2 = range(0, 140).map(k => {
        let t = k * 0.105 + 3.14159
        let r = 0.12 + t * 0.135
        (5.6 + r * calc.cos(t) * 1.55, 2.8 + r * calc.sin(t))
      })
      for k in range(1, 8) {
        let x = 0.8 + k * 1.25
        ln((x, 0.4), (x, 5.2), stroke: (paint: c1.transparentize(82%), thickness: 0.4pt))
      }
      for k in range(1, 5) {
        let y = 0.4 + k * 1.0
        ln((0.5, y), (11.5, y), stroke: (paint: c1.transparentize(82%), thickness: 0.4pt))
      }
      ln(..pts2, stroke: (paint: c2.transparentize(25%), thickness: 0.85pt))
      ln(..pts, stroke: (paint: c1, thickness: 1.7pt))
      for j in range(0, 9) {
        let k = 12 + j * 16
        ci(pts.at(k), radius: if calc.rem(j, 2) == 0 { 0.11 } else { 0.065 }, fill: if calc.rem(j, 2) == 0 { c3 } else { c2 }, stroke: none)
      }
      let phi = (1 + calc.sqrt(5)) / 2
      let gx = 7.2
      let gy = 0.6
      let gw = 4.1
      ln((gx, gy), (gx + gw, gy), (gx + gw, gy + gw), stroke: (paint: c2.transparentize(15%), thickness: 1.1pt))
      ln((gx, gy), (gx, gy + gw / phi), (gx + gw / phi, gy + gw / phi), stroke: (paint: c2.transparentize(30%), thickness: 0.8pt))
      ci((gx, gy), radius: 0.11, fill: c3, stroke: none)
    }
  })
}

// -------- tiny UI helpers --------
#let _chip(t, accent, tint) = box(
  fill: tint,
  stroke: (paint: accent.transparentize(45%), thickness: 0.6pt),
  radius: 2pt,
  inset: (x: 6pt, y: 3.4pt),
  text(size: 8.4pt, fill: accent, t),
)

#let _tagrow(tags, accent, inkcol) = {
  let tint = accent.transparentize(88%)
  tags.map(t => _chip(t, accent, tint)).join(h(5pt))
}

// ============================================================
//  "abyss" layout — editorial deep-ocean cover
// ============================================================
#let _abyss_page(cfg) = {
  let accent = cfg.at("accent", default: rgb("#e8b04a"))
  let accent2 = cfg.at("accent2", default: rgb("#8fd6e8"))
  let light = cfg.at("light", default: rgb("#ffffff"))
  let pale = rgb("#eaf6fa")
  let gold = accent
  let aqua = accent2
  let sea = cfg.at("abyss", default: (rgb("#0f425c"), rgb("#0a2f49"), rgb("#071f33"), rgb("#04131f"), rgb("#020b13")))
  let kicker = cfg.at("kicker", default: "")
  let edition = cfg.at("edition", default: "")
  let title = cfg.at("title", default: ())
  let sub = cfg.at("sub", default: ())
  let orig = cfg.at("orig", default: "")
  let author = cfg.at("author", default: ())
  let role = cfg.at("role", default: "")
  let author-en = cfg.at("author-en", default: ())
  let trans = cfg.at("trans", default: "坟头草　译")
  let footer = cfg.at("footer", default: ())
  let tags = cfg.at("tags", default: ())
  let tsize = cfg.at("title-size", default: 44pt)
  let strip-left = cfg.at("strip-left", default: "声谱 · SPECTROGRAM")
  let strip-right = cfg.at("strip-right", default: "频率 0–8 kHz")
  let sans = ("Noto Sans SC", "Arial")

  let art = canvas(length: 1cm, {
    import "@preview/cetz:0.5.3": draw
    let ln = draw.line
    let ci = draw.circle
    let rc = draw.rect
    let cm = draw.catmull
    let ar = draw.arc

    // ---------- background ----------
    rc((0, 0), (21, 29.7), fill: gradient.linear(
      (sea.at(0), 0%), (sea.at(1), 26%), (sea.at(2), 52%), (sea.at(3), 80%), (sea.at(4), 100%),
      angle: 90deg,
    ), stroke: none)
    rc((0, 0), (21, 29.7), fill: gradient.radial(
      (rgb("#5fc3d6").transparentize(72%), 0%), (rgb("#5fc3d6").transparentize(100%), 100%),
      center: (68%, 4%), radius: 72%,
    ), stroke: none)

    // ---------- light shafts ----------
    let shaft(x0, w, dx, ybot, op) = {
      ln((x0, 29.7), (x0 + w, 29.7), (x0 + w + dx * 0.42, 16.0), (x0 + dx, ybot), close: true,
         fill: gradient.linear((rgb("#c8f0f6").transparentize(op), 0%), (rgb("#c8f0f6").transparentize(op + 3%), 45%), (rgb("#c8f0f6").transparentize(100%), 100%), angle: 90deg), stroke: none)
    }
    shaft(9.0, 1.5, 5.2, 11.6, 92%)
    shaft(11.7, 0.8, 4.0, 12.6, 91%)
    shaft(13.6, 2.0, 5.8, 10.8, 93%)
    shaft(16.2, 1.0, 3.4, 12.0, 92%)
    shaft(6.6, 1.1, 4.6, 14.0, 93%)

    // ---------- layered translucent depth contours ----------
    let wave(x, base, amp, ph) = base + amp * (0.62 * calc.sin(x * 0.40 + ph) + 0.26 * calc.sin(x * 0.82 + ph * 1.7) + 0.12 * calc.sin(x * 1.55 + ph * 0.6 + 0.5))
    let band(base, amp, ph, fillcol, fillop, edgecol, edgeop, thick, echoes: ()) = {
      let n = 180
      let pts = range(0, n + 1).map(k => {
        let x = k * 21.0 / n
        (x, wave(x, base, amp, ph))
      })
      ln((0, 0), ..pts, (21, 0), close: true, fill: fillcol.transparentize(fillop), stroke: none)
      ln(..pts, stroke: (paint: edgecol.transparentize(edgeop), thickness: thick))
      for (eo, eop, et) in echoes {
        let ep = pts.map(p => (p.at(0), p.at(1) - eo + 0.045 * calc.sin(p.at(0) * 1.7 + ph + eo * 9)))
        ln(..ep, stroke: (paint: edgecol.transparentize(eop), thickness: et))
      }
    }
    band(20.85, 0.34, 0.4, rgb("#63bcd0"), 93%, rgb("#c4edf4"), 70%, 0.65pt, echoes: ((0.26, 85%, 0.4pt), (0.58, 88%, 0.35pt)))
    band(19.25, 0.44, 2.1, rgb("#3896ad"), 91%, rgb("#9edce9"), 72%, 0.6pt, echoes: ((0.3, 86%, 0.4pt), (0.66, 89%, 0.35pt)))
    band(17.5, 0.40, 4.0, rgb("#22748e"), 90%, rgb("#8ad2e3"), 74%, 0.55pt, echoes: ((0.32, 87%, 0.38pt), (0.7, 90%, 0.32pt)))
    band(15.55, 0.48, 5.5, rgb("#1a5e79"), 89%, rgb("#7cc3d6"), 76%, 0.55pt, echoes: ((0.34, 88%, 0.36pt), (0.74, 91%, 0.3pt)))
    band(13.5, 0.38, 0.9, rgb("#144c65"), 88%, rgb("#6db1c5"), 78%, 0.5pt, echoes: ((0.32, 89%, 0.34pt),))
    for k in range(2) {
      let n = 150
      let pts = range(0, n + 1).map(kk => {
        let x = kk * 21.0 / n
        (x, 22.35 - k * 0.42 + 0.16 * calc.sin(x * 0.7 + k) + 0.07 * calc.sin(x * 1.55 + k * 2.0))
      })
      ln(..pts, stroke: (paint: aqua.transparentize(80% + k * 8%), thickness: 0.55pt))
    }
    // fade to abyss at the bottom for text contrast
    rc((0, 0), (21, 9.6), fill: gradient.linear((rgb("#010810").transparentize(100%), 0%), (rgb("#010810").transparentize(32%), 62%), (rgb("#010810").transparentize(12%), 100%), angle: 90deg), stroke: none)

    // ---------- plankton / suspended particles ----------
    let fr(v) = v - calc.floor(v)
    let rnd(i, salt: 0) = fr(calc.sin(i * 127.1 + salt * 19.37 + 311.7) * 43758.5453)
    for i in range(150) {
      let x = 0.3 + rnd(i) * 20.4
      let y = 8.7 + rnd(i, salt: 1) * 12.9
      let r = 0.012 + rnd(i, salt: 2) * 0.024
      let op = 52 + rnd(i, salt: 3) * 38
      ci((x, y), radius: r, fill: pale.transparentize(op * 1%), stroke: none)
    }
    for i in range(26) {
      let x = 0.4 + rnd(i, salt: 4) * 20.2
      let y = 9.5 + rnd(i, salt: 5) * 11.8
      let r = 0.03 + rnd(i, salt: 6) * 0.035
      ci((x, y), radius: r, fill: aqua.transparentize((55 + rnd(i, salt: 7) * 25) * 1%), stroke: none)
    }

    // ---------- whale geometry helpers ----------
    let cubic(segs, n: 14) = {
      let pts = ()
      for (p0, c1, c2, p3) in segs {
        let st = if pts.len() == 0 { 0 } else { 1 }
        for k in range(st, n + 1) {
          let tt = k / n
          let u = 1 - tt
          let x = u*u*u*p0.at(0) + 3*u*u*tt*c1.at(0) + 3*u*tt*tt*c2.at(0) + tt*tt*tt*p3.at(0)
          let y = u*u*u*p0.at(1) + 3*u*u*tt*c1.at(1) + 3*u*tt*tt*c2.at(1) + tt*tt*tt*p3.at(1)
          pts.push((x, y))
        }
      }
      pts
    }

    // body outline: blunt rorqual head, deep throat, arched back, tapering peduncle
    let body-segs = (
      ((0.0, 0.02), (0.05, 0.24), (0.22, 0.36), (0.55, 0.40)),
      ((0.55, 0.40), (0.90, 0.45), (1.25, 0.50), (1.6, 0.54)),
      ((1.6, 0.54), (2.05, 0.60), (2.75, 0.92), (3.55, 1.02)),
      ((3.55, 1.02), (4.1, 1.10), (4.7, 1.16), (5.2, 1.14)),
      ((5.2, 1.14), (6.0, 1.12), (6.6, 1.04), (7.2, 0.94)),
      ((7.2, 0.94), (7.9, 0.84), (8.6, 0.72), (9.2, 0.62)),
      ((9.2, 0.62), (9.9, 0.52), (10.6, 0.36), (11.15, 0.20)),
      ((11.15, 0.20), (11.36, 0.12), (11.36, -0.06), (11.15, -0.14)),
      ((11.15, -0.14), (10.6, -0.30), (9.9, -0.42), (9.2, -0.56)),
      ((9.2, -0.56), (8.6, -0.68), (7.9, -0.80), (7.2, -0.88)),
      ((7.2, -0.88), (6.4, -0.98), (5.6, -1.16), (4.8, -1.24)),
      ((4.8, -1.24), (4.2, -1.30), (3.6, -1.28), (3.2, -1.24)),
      ((3.2, -1.24), (2.6, -1.16), (2.05, -1.02), (1.7, -0.88)),
      ((1.7, -0.88), (1.3, -0.74), (0.95, -0.56), (0.65, -0.42)),
      ((0.65, -0.42), (0.36, -0.34), (0.08, -0.20), (0.0, 0.02)),
    )
    // broad humpback-like flukes, swept back
    let flukes-segs = (
      ((10.68, 0.18), (10.66, 0.30), (10.66, 0.38), (10.68, 0.44)),
      ((10.68, 0.44), (10.72, 0.58), (10.78, 0.66), (10.85, 0.74)),
      ((10.85, 0.74), (10.94, 0.86), (11.04, 0.94), (11.18, 1.02)),
      ((11.18, 1.02), (11.32, 1.12), (11.44, 1.20), (11.62, 1.28)),
      ((11.62, 1.28), (11.74, 1.36), (11.90, 1.44), (12.08, 1.52)),
      ((12.08, 1.52), (12.28, 1.60), (12.40, 1.66), (12.52, 1.72)),
      ((12.52, 1.72), (12.68, 1.78), (12.80, 1.84), (12.90, 1.86)),
      ((12.90, 1.86), (12.88, 1.80), (12.86, 1.76), (12.82, 1.70)),
      ((12.82, 1.70), (12.76, 1.64), (12.70, 1.60), (12.64, 1.54)),
      ((12.64, 1.54), (12.54, 1.46), (12.46, 1.38), (12.38, 1.30)),
      ((12.38, 1.30), (12.28, 1.20), (12.18, 1.12), (12.10, 1.02)),
      ((12.10, 1.02), (12.00, 0.94), (11.92, 0.84), (11.86, 0.74)),
      ((11.86, 0.74), (11.76, 0.66), (11.70, 0.56), (11.68, 0.44)),
      ((11.68, 0.44), (11.62, 0.34), (11.64, 0.16), (11.68, 0.03)),
      ((11.68, 0.03), (11.70, -0.06), (11.72, -0.12), (11.76, -0.20)),
      ((11.76, -0.20), (11.80, -0.30), (11.84, -0.38), (11.90, -0.46)),
      ((11.90, -0.46), (11.94, -0.56), (12.02, -0.64), (12.08, -0.72)),
      ((12.08, -0.72), (12.18, -0.84), (12.28, -0.94), (12.38, -1.04)),
      ((12.38, -1.04), (12.44, -1.12), (12.52, -1.20), (12.60, -1.30)),
      ((12.60, -1.30), (12.66, -1.38), (12.74, -1.48), (12.82, -1.62)),
      ((12.82, -1.62), (12.74, -1.62), (12.68, -1.62), (12.60, -1.62)),
      ((12.60, -1.62), (12.50, -1.60), (12.44, -1.58), (12.36, -1.54)),
      ((12.36, -1.54), (12.26, -1.50), (12.18, -1.46), (12.08, -1.40)),
      ((12.08, -1.40), (11.94, -1.34), (11.86, -1.28), (11.72, -1.22)),
      ((11.72, -1.22), (11.62, -1.16), (11.52, -1.10), (11.36, -1.02)),
      ((11.36, -1.02), (11.22, -0.94), (11.10, -0.86), (11.0, -0.76)),
      ((11.0, -0.76), (10.92, -0.68), (10.86, -0.62), (10.82, -0.52)),
      ((10.82, -0.52), (10.76, -0.44), (10.72, -0.40), (10.70, -0.34)),
      ((10.70, -0.34), (10.66, -0.26), (10.66, -0.22), (10.68, -0.18)),
      ((10.68, -0.18), (10.68, -0.06), (10.68, 0.06), (10.68, 0.18)),
    )
    let dorsal-segs = (
      ((7.02, 0.965), (7.08, 1.14), (7.16, 1.32), (7.3, 1.46)),
      ((7.3, 1.46), (7.4, 1.56), (7.54, 1.64), (7.72, 1.68)),
      ((7.72, 1.68), (7.66, 1.5), (7.66, 1.32), (7.74, 1.16)),
      ((7.74, 1.16), (7.82, 1.0), (7.98, 0.88), (8.22, 0.79)),
      ((8.22, 0.79), (7.9, 0.80), (7.4, 0.88), (7.02, 0.965)),
    )
    let pect-segs = (
      ((2.38, -1.06), (2.66, -1.34), (2.94, -1.64), (3.22, -1.90)),
      ((3.22, -1.90), (3.56, -2.22), (4.0, -2.50), (4.5, -2.68)),
      ((4.5, -2.68), (4.88, -2.80), (5.28, -2.84), (5.60, -2.72)),
      ((5.60, -2.72), (5.66, -2.64), (5.64, -2.54), (5.56, -2.46)),
      ((5.56, -2.46), (5.28, -2.32), (4.95, -2.16), (4.62, -1.96)),
      ((4.62, -1.96), (4.24, -1.70), (3.88, -1.40), (3.6, -1.12)),
      ((3.6, -1.12), (3.52, -1.02), (3.46, -0.97), (3.45, -0.96)),
      ((3.45, -0.96), (3.1, -0.98), (2.72, -1.02), (2.38, -1.06)),
    )
    let rim-segs = (
      ((0.04, 0.15), (0.12, 0.28), (0.30, 0.37), (0.55, 0.40)),
      ((0.55, 0.40), (0.90, 0.45), (1.25, 0.50), (1.6, 0.54)),
      ((1.6, 0.54), (2.05, 0.60), (2.75, 0.92), (3.55, 1.02)),
      ((3.55, 1.02), (4.1, 1.10), (4.7, 1.16), (5.2, 1.14)),
      ((5.2, 1.14), (6.0, 1.12), (6.6, 1.04), (7.2, 0.94)),
      ((7.2, 0.94), (7.9, 0.84), (8.6, 0.72), (9.2, 0.62)),
      ((9.2, 0.62), (9.8, 0.53), (10.3, 0.42), (10.6, 0.37)),
    )
    let rim-pts = cubic(rim-segs, n: 18)
    let sheen-up = rim-pts
    let sheen-dn = range(0, rim-pts.len()).map(j => {
      let i = rim-pts.len() - 1 - j
      let u = i / (rim-pts.len() - 1)
      let th = 0.06 + 0.42 * calc.pow(calc.sin(calc.pi * u), 0.8)
      let p = rim-pts.at(i)
      (p.at(0), p.at(1) - th)
    })
    let sheen-pts = sheen-up + sheen-dn

    let body-pts = cubic(body-segs, n: 14)
    let belly-raw = cubic(body-segs.slice(7, 15), n: 12)
    let belly = range(0, belly-raw.len()).map(j => belly-raw.at(belly-raw.len() - 1 - j))
    let belly-dn = range(0, belly.len()).map(j => {
      let i = belly.len() - 1 - j
      let u = i / (belly.len() - 1)
      let p = belly.at(i)
      let th = 0.05 + 0.32 * calc.pow(calc.sin(calc.pi * u), 0.8)
      (p.at(0), p.at(1) + th)
    })
    let belly-ribbon = belly + belly-dn
    let flukes-pts = cubic(flukes-segs, n: 12)
    let dorsal-pts = cubic(dorsal-segs, n: 10)
    let pect-pts = cubic(pect-segs, n: 10)

    // ---------- distant whale (depth cue) ----------
    let ang2 = 5.5deg
    let (wx2, wy2) = (13.25, 12.6)
    let t2(lx, ly) = {
      let c = calc.cos(ang2)
      let s = calc.sin(ang2)
      (wx2 + (lx * c - ly * s) * 0.25, wy2 + (lx * s + ly * c) * 0.25)
    }
    let d2(pts, ..style) = ln(..pts.map(p => t2(p.at(0), p.at(1))), close: true, ..style)
    let l2(pts, ..style) = ln(..pts.map(p => t2(p.at(0), p.at(1))), ..style)
    let fill2 = rgb("#134159")
    d2(flukes-pts, fill: fill2, stroke: none)
    d2(dorsal-pts, fill: fill2, stroke: none)
    d2(body-pts, fill: fill2, stroke: none)
    d2(pect-pts, fill: fill2, stroke: none)
    l2(rim-pts, stroke: (paint: rgb("#9fd3e0").transparentize(58%), thickness: 0.45pt))

    // ---------- main whale ----------
    let ang = 7.0deg
    let (wx, wy) = (5.70, 14.95)
    let wt(lx, ly) = {
      let c = calc.cos(ang)
      let s = calc.sin(ang)
      (wx + lx * c - ly * s, wy + lx * s + ly * c)
    }
    let wd(pts, ..style) = ln(..pts.map(p => wt(p.at(0), p.at(1))), close: true, ..style)
    let wl(pts, ..style) = ln(..pts.map(p => wt(p.at(0), p.at(1))), ..style)
    let wc(pts, ..style) = cm(..pts.map(p => wt(p.at(0), p.at(1))), ..style)

    // sonar / song wavefronts from the head
    let hc = wt(0.15, 0.0)
    let sonar(r, span, col, op, thick, dashed: false) = {
      let st = if dashed { (paint: col.transparentize(op), thickness: thick, dash: (2.2pt, 2.6pt)) } else { (paint: col.transparentize(op), thickness: thick) }
      ar(hc, start: 180deg - span, stop: 180deg + span, radius: r, stroke: st, anchor: "origin")
    }
    sonar(0.62, 34deg, gold, 18%, 1.35pt)
    sonar(1.02, 42deg, gold.transparentize(25%), 38%, 0.95pt)
    sonar(1.62, 46deg, aqua, 32%, 0.85pt)
    sonar(2.28, 42deg, aqua, 46%, 1.0pt)
    sonar(2.96, 40deg, aqua, 58%, 0.75pt, dashed: true)
    sonar(3.64, 36deg, aqua, 68%, 0.8pt)

    let body-fill = rgb("#1d566f")
    let fin-fill = rgb("#184a61")
    let rim = rgb("#c8ecf4")
    let rim2 = rgb("#8fd6e8")

    // flukes, body, dorsal, near pectoral fin
    wd(flukes-pts, fill: body-fill, stroke: none)
    wd(body-pts, fill: body-fill, stroke: none)
    wd(belly-ribbon, fill: rgb("#04141f").transparentize(84%), stroke: none)
    wd(sheen-pts, fill: rgb("#9ad6e4").transparentize(85%), stroke: none)
    wd(dorsal-pts, fill: body-fill, stroke: none)
    wd(pect-pts, fill: fin-fill, stroke: none)

    // throat pleats
    let pleat(pts, op) = wc(pts, stroke: (paint: rim2.transparentize(op), thickness: 0.48pt))
    pleat(((0.55, -0.30), (0.95, -0.46), (1.45, -0.66), (2.0, -0.84), (2.7, -1.00), (3.4, -1.10), (4.0, -1.14)), 56%)
    pleat(((0.78, -0.38), (1.18, -0.54), (1.65, -0.73), (2.2, -0.91), (2.9, -1.07), (3.6, -1.17), (4.2, -1.20)), 59%)
    pleat(((1.02, -0.46), (1.42, -0.62), (1.88, -0.80), (2.4, -0.97), (3.1, -1.12), (3.75, -1.21), (4.3, -1.23)), 62%)
    pleat(((1.3, -0.56), (1.7, -0.72), (2.12, -0.89), (2.6, -1.05), (3.25, -1.19), (3.85, -1.26), (4.3, -1.26)), 66%)
    pleat(((1.6, -0.68), (1.98, -0.83), (2.38, -0.99), (2.82, -1.13), (3.35, -1.25), (3.82, -1.28), (4.12, -1.27)), 70%)

    // mouth line + eye
    wc(((0.02, -0.04), (0.4, -0.2), (0.95, -0.36), (1.5, -0.44), (1.95, -0.38), (2.2, -0.24)),
       stroke: (paint: rgb("#04141f").transparentize(8%), thickness: 0.8pt))
    ci(wt(1.98, -0.16), radius: 0.058, fill: rgb("#04141f"), stroke: none)
    ci(wt(2.0, -0.14), radius: 0.02, fill: gold.lighten(45%), stroke: none)

    // rim highlights
    wl(rim-pts, stroke: (paint: rim2.transparentize(88%), thickness: 3.4pt))
    wl(rim-pts, stroke: (paint: rim.transparentize(14%), thickness: 0.95pt))
    wc(((10.62, 0.37), (10.68, 0.44), (10.85, 0.74), (11.18, 1.02), (11.62, 1.28), (12.08, 1.52), (12.52, 1.72), (12.88, 1.85)), stroke: (paint: rim.transparentize(24%), thickness: 0.85pt))
    wc(((10.70, -0.24), (10.70, -0.34), (10.82, -0.52), (11.0, -0.76), (11.36, -1.02), (11.72, -1.22), (12.08, -1.40), (12.36, -1.54), (12.68, -1.62)), stroke: (paint: rim.transparentize(36%), thickness: 0.75pt))
    wl(cubic(dorsal-segs.slice(0, 3), n: 10), stroke: (paint: rim.transparentize(26%), thickness: 0.75pt))
    wl(cubic(dorsal-segs.slice(2, 5), n: 10), stroke: (paint: rim.transparentize(52%), thickness: 0.5pt))
    wl(cubic(pect-segs.slice(0, 3), n: 10), stroke: (paint: rim.transparentize(30%), thickness: 0.8pt))
    let g1 = cubic((((2.8, -1.32), (3.2, -1.78), (3.8, -2.26), (4.6, -2.54)), ((4.6, -2.54), (4.85, -2.64), (5.1, -2.68), (5.3, -2.66))), n: 8)
    let g2 = cubic((((3.05, -1.38), (3.45, -1.8), (4.0, -2.2), (4.65, -2.44)), ((4.65, -2.44), (4.85, -2.5), (5.05, -2.52), (5.2, -2.52))), n: 8)
    wl(g1, stroke: (paint: rim2.transparentize(66%), thickness: 0.42pt))
    wl(g2, stroke: (paint: rim2.transparentize(72%), thickness: 0.38pt))

    // ---------- bubbles ----------
    let bh = wt(1.72, 0.62)
    for k in range(13) {
      let t = k / 12
      let bx = bh.at(0) + 0.05 + 0.9 * t + 0.16 * calc.sin(k * 1.7)
      let by = bh.at(1) + 0.25 + 4.4 * t + 0.08 * calc.sin(k * 2.3)
      let r = 0.045 + 0.085 * t + 0.015 * calc.sin(k * 2.1)
      ci((bx, by), radius: r, fill: aqua.transparentize((88 + 8 * t) * 1%), stroke: (paint: aqua.transparentize((42 + 38 * t) * 1%), thickness: 0.45pt))
    }
    for (k, (bx, by, r)) in ((2.7, 13.4, 0.15), (3.3, 12.7, 0.09), (9.0, 18.3, 0.12), (9.7, 19.2, 0.07), (15.9, 18.9, 0.11), (16.7, 19.8, 0.06), (7.9, 11.9, 0.08), (13.2, 18.4, 0.1)).enumerate() {
      ci((bx, by), radius: r, fill: aqua.transparentize(90%), stroke: (paint: aqua.transparentize(55%), thickness: 0.5pt))
    }

    // ---------- spectrogram strip ----------
    let sx0 = 2.15
    let sx1 = 18.85
    let sy0 = 9.55
    let sy1 = 11.3
    rc((sx0, sy0), (sx1, sy1), fill: rgb("#03111c").transparentize(22%), stroke: none)
    for k in range(1, 8) {
      let gx = sx0 + (sx1 - sx0) * k / 8
      ln((gx, sy0), (gx, sy1), stroke: (paint: aqua.transparentize(90%), thickness: 0.35pt))
    }
    for (k, gy) in (sy0 + 0.55, sy0 + 1.1).enumerate() {
      ln((sx0, gy), (sx1, gy), stroke: (paint: aqua.transparentize(91%), thickness: 0.3pt))
    }
    let nb = 96
    for k in range(nb) {
      let u = k / (nb - 1)
      let x = sx0 + 0.06 + u * (sx1 - sx0 - 0.12)
      let e = (0.16
        + 0.62 * calc.exp(-calc.pow((u - 0.20) / 0.085, 2))
        + 0.88 * calc.exp(-calc.pow((u - 0.43) / 0.13, 2))
        + 0.48 * calc.exp(-calc.pow((u - 0.62) / 0.07, 2))
        + 0.70 * calc.exp(-calc.pow((u - 0.80) / 0.10, 2))
        + 0.045 * calc.sin(u * 55) + 0.03 * calc.sin(u * 101 + 1))
      e = calc.max(0.06, calc.min(1, e))
      let h = 0.14 + (sy1 - sy0 - 0.22) * e
      let mixv = calc.min(1, calc.max(0, (e - 0.45) / 0.5))
      let col = rgb(
        int(calc.round(58 + 174 * mixv)),
        int(calc.round(133 + 43 * mixv)),
        int(calc.round(158 - 84 * mixv)),
      )
      rc((x, sy0 + 0.06), (x + 0.118, sy0 + 0.06 + h), fill: col.transparentize((58 - 26 * mixv) * 1%), stroke: none)
    }
    let n = 120
    let c1 = range(0, n + 1).map(k => {
      let u = k / n
      let x = sx0 + 0.35 + u * (sx1 - sx0 - 0.7)
      let v = 0.10 + 0.66 * calc.pow(u, 1.5) + 0.055 * calc.sin(u * 16 + 0.6) - 0.06 * calc.exp(-calc.pow((u - 0.45) / 0.1, 2))
      (x, sy0 + 0.2 + v * (sy1 - sy0 - 0.4))
    })
    ln(..c1, stroke: (paint: pale.transparentize(25%), thickness: 0.85pt))
    let c2pts = range(0, n + 1).map(k => {
      let u = k / n
      let x = sx0 + 0.35 + u * (sx1 - sx0 - 0.7)
      let v = 0.34 + 0.58 * calc.pow(u, 1.35) + 0.05 * calc.sin(u * 20 + 1.4) - 0.05 * calc.exp(-calc.pow((u - 0.45) / 0.12, 2))
      (x, sy0 + 0.2 + v * (sy1 - sy0 - 0.4))
    })
    ln(..c2pts, stroke: (paint: aqua.transparentize(38%), thickness: 0.7pt))
    ln((sx0, sy0), (sx1, sy0), stroke: (paint: aqua.transparentize(55%), thickness: 0.55pt))
    ln((sx0, sy1), (sx1, sy1), stroke: (paint: aqua.transparentize(72%), thickness: 0.45pt))

    // ---------- frame bars ----------
    rc((0, 29.49), (21, 29.7), fill: gold, stroke: none)
    rc((0, 0), (21, 0.13), fill: gold, stroke: none)
  })

  [
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em, spacing: 0.4em)
    #place(top + left, art)

    // kicker row
    #if kicker != "" or edition != "" [
      #place(top + left, dx: 2.15cm, dy: 1.32cm, box(width: 16.7cm)[
        #grid(columns: (1fr, auto), column-gutter: 10pt,
          text(font: sans, size: 8.1pt, fill: pale.transparentize(30%), tracking: 0.14em, kicker),
          if edition != "" { text(font: sans, size: 8.1pt, fill: aqua.transparentize(18%), tracking: 0.16em, edition) } else [],
        )
      ])
    ]

    // title block
    #place(top + left, dx: 2.15cm, dy: 2.5cm, box(width: 16.7cm)[
      #set par(leading: 0.52em, spacing: 0.4em)
      #if title.len() >= 2 [
        #text(font: _serif, size: 23pt, weight: 600, fill: rgb("#c3e6ef"), tracking: 0.16em)[#title.at(0)]
        #v(0.36cm)
        #text(font: _serif, size: tsize, weight: 800, fill: light, tracking: 0.03em)[#title.slice(1).map(l => [#l]).join(linebreak())]
      ] else if title.len() == 1 [
        #text(font: _serif, size: tsize, weight: 800, fill: light, tracking: 0.03em)[#title.at(0)]
      ]
      #if sub.len() > 0 [
        #v(0.28cm)
        #text(font: _serif, size: 16.5pt, weight: 600, fill: aqua.lighten(22%), tracking: 0.06em)[#sub.map(l => [#l]).join(linebreak())]
      ]
      #if orig != "" [
        #v(0.34cm)
        #text(font: _latin, style: "italic", size: 13.5pt, fill: aqua.transparentize(18%), tracking: 0.015em, orig)
      ]
      #v(0.5cm)
      #line(length: 2.9cm, stroke: 1.5pt + gold)
    ])

    // spectrogram captions
    #place(top + left, dx: 2.15cm, dy: 18.02cm, box(width: 8cm)[
      #text(font: sans, size: 6.5pt, fill: aqua.transparentize(35%), tracking: 0.16em)[#strip-left]
    ])
    #place(top + left, dx: 12.85cm, dy: 18.02cm, box(width: 6cm)[
      #align(right)[#text(font: _latin, size: 6.6pt, fill: pale.transparentize(45%), tracking: 0.05em)[#strip-right]]
    ])

    // author block
    #if author.len() > 0 [
      #place(top + left, dx: 2.15cm, dy: 22.25cm, box(width: 10.6cm)[
        #line(length: 2.3cm, stroke: 1.4pt + gold)
        #v(0.52cm)
        #set par(leading: 0.42em, spacing: 0.34em)
        #for (i, l) in author.enumerate() [
          #text(size: 13.4pt, weight: 700, fill: rgb("#f3fafc"))[#l]#if i == author.len() - 1 and role != "" [#h(0.7em)#text(size: 10.4pt, weight: 500, fill: aqua.transparentize(15%))[#role]]#if i < author.len() - 1 [#linebreak()]
        ]
        #if author-en.len() > 0 [
          #v(0.26cm)
          #text(font: _latin, size: 9.4pt, fill: pale.transparentize(42%), tracking: 0.01em, author-en.map(l => [#l]).join(linebreak()))
        ]
        #v(0.32cm)
        #text(size: 11.2pt, weight: 700, fill: gold, tracking: 0.10em, trans)
      ])
    ]

    // tags column
    #if tags.len() > 0 [
      #place(top + left, dx: 13.15cm, dy: 22.25cm, rect(width: 0.45pt, height: 3.55cm, fill: aqua.transparentize(72%)))
      #place(top + left, dx: 13.65cm, dy: 22.3cm, box(width: 5.2cm)[
        #text(font: sans, size: 7.4pt, weight: 700, fill: gold.transparentize(8%), tracking: 0.2em)[关 键 主 题]
        #v(0.5cm)
        #set par(leading: 0.62em, spacing: 0.42em)
        #for t in tags [
          #grid(columns: (0.42cm, 1fr), align: (left + horizon, left + horizon),
            box(width: 0.2cm, height: 1.1pt, fill: aqua.transparentize(25%)),
            text(size: 9.3pt, fill: pale.transparentize(14%), tracking: 0.04em)[#t],
          )
        ]
      ])
    ]

    // footer
    #if footer.len() > 0 [
      #place(top + left, dx: 2.15cm, dy: 27.02cm, box(width: 16.7cm)[
        #line(length: 100%, stroke: 0.5pt + pale.transparentize(80%))
        #v(0.34cm)
        #set par(leading: 0.55em)
        #text(font: _latin, size: 8.0pt, fill: pale.transparentize(36%), footer.map(l => [#l]).join(linebreak()))
      ])
    ]
  ]
}

// ============================================================
//  Main cover constructor
// ============================================================
#let b2cover(cfg) = {
  let layout = cfg.at("layout", default: "dark")
  let motif = cfg.at("motif", default: "network")
  let panel = cfg.at("panel", default: rgb("#14213d"))
  let panel2 = cfg.at("panel2", default: panel.lighten(9%))
  let accent = cfg.at("accent", default: rgb("#e0a458"))
  let accent2 = cfg.at("accent2", default: rgb("#7fb7be"))
  let bg = cfg.at("bg", default: rgb("#f3efe6"))
  let ink = cfg.at("ink", default: rgb("#18202c"))
  let light = cfg.at("light", default: rgb("#ffffff"))
  let title-font = if cfg.at("title-font", default: "serif") == "sans" { _sans } else { _serif }
  let title = cfg.at("title", default: ())
  let sub = cfg.at("sub", default: ())
  let orig = cfg.at("orig", default: "")
  let author = cfg.at("author", default: ())
  let author-en = cfg.at("author-en", default: ())
  let trans = cfg.at("trans", default: "坟头草 译")
  let kicker = cfg.at("kicker", default: "")
  let edition = cfg.at("edition", default: "")
  let footer = cfg.at("footer", default: ())
  let tags = cfg.at("tags", default: ())

  let m1 = accent
  let m2 = accent2
  let m3 = light.transparentize(18%)
  let soft-on-dark = light.transparentize(28%)
  let faint-on-dark = light.transparentize(45%)

  let inner = if layout == "dark" {
    let tw = 17.0cm
    let tsize = cfg.at("title-size", default: _fit-title(title, 16.6cm, 43pt, 29pt))
    let motif-y = cfg.at("motif-y", default: 11.0cm)
    let motif-h = cfg.at("motif-h", default: 9.7cm)
    let motif-w = cfg.at("motif-w", default: 19.4cm)
    [
      #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
      #set align(left)
      #place(top + left, rect(width: 100%, height: 100%, fill: gradient.linear(panel, panel2, angle: 155deg)))
      #place(top + left, rect(width: 100%, height: 0.42cm, fill: accent))
      #place(top + left, dx: 1.9cm, dy: 1.82cm, box(width: 17.2cm)[
        #set par(leading: 0.4em)
        #grid(columns: (1fr, auto), column-gutter: 8pt,
          text(size: 8.5pt, fill: soft-on-dark, tracking: 0.05em, kicker),
          if edition != "" { text(size: 8.5pt, fill: accent2, tracking: 0.04em, edition) } else [],
        )
      ])
      #place(top + left, dx: 1.9cm, dy: 3.05cm, box(width: tw)[
        #set par(leading: 0.6em, spacing: 0.45em)
        #set text(font: title-font, weight: "bold", fill: light, size: tsize)
        #title.map(l => [#l]).join(linebreak())
        #if sub.len() > 0 [
          #v(0.55em)
          #text(font: _serif, weight: "medium", size: 16pt, fill: accent2.lighten(28%))[#sub.map(l => [#l]).join(linebreak())]
        ]
        #if orig != "" [
          #v(0.85em)
          #text(font: "Times New Roman", size: 10.4pt, fill: faint-on-dark)[#orig]
        ]
        #v(0.9em)
        #line(length: 3.0cm, stroke: 1.7pt + accent)
      ])
      #place(top + left, dx: 0.8cm, dy: motif-y, box(width: 19.4cm, height: motif-h, align(center + horizon, _art(motif, motif-w, m1, m2, m3))))
      #place(top + left, dx: 1.9cm, dy: 22.35cm, box(width: 17.2cm)[
        #line(length: 2.3cm, stroke: 1.5pt + accent)
        #v(0.65em)
        #set par(leading: 0.64em, spacing: 0.4em)
        #text(size: 14pt, weight: "bold", fill: light)[#author.map(l => [#l]).join(linebreak())]
        #if author-en.len() > 0 [
          #v(0.35em)
          #text(font: "Times New Roman", size: 9.6pt, fill: soft-on-dark)[#author-en.map(l => [#l]).join(linebreak())]
        ]
        #v(0.85em)
        #text(size: 12pt, weight: "bold", fill: accent2)[#trans]
      ])
      #place(bottom + left, dx: 1.9cm, dy: -1.85cm, box(width: 17.2cm)[
        #set par(leading: 0.64em)
        #text(size: 8.2pt, fill: faint-on-dark)[#footer.map(l => [#l]).join(linebreak())]
      ])
    ]
  } else if layout == "band" {
    let tw = 17.0cm
    let tsize = cfg.at("title-size", default: _fit-title(title, 16.6cm, 40pt, 28pt))
    let band-h = cfg.at("band-h", default: 17.1cm)
    let mw = cfg.at("motif-w", default: 15.2cm)
    let mh = cfg.at("motif-h", default: 6.9cm)
    let bar-h = 3.25cm
    [
      #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
      #set align(left)
      #place(top + left, rect(width: 100%, height: 100%, fill: bg))
      #place(top + left, rect(width: 100%, height: band-h, fill: gradient.linear(panel, panel2, angle: 155deg)))
      #place(top + left, rect(width: 100%, height: 0.42cm, fill: accent))
      #place(top + left, dx: 0cm, dy: band-h - 0.16cm, rect(width: 100%, height: 0.16cm, fill: accent2))
      #place(top + left, dx: 1.9cm, dy: 1.82cm, box(width: 17.2cm)[
        #set par(leading: 0.4em)
        #grid(columns: (1fr, auto), column-gutter: 8pt,
          text(size: 8.5pt, fill: soft-on-dark, tracking: 0.05em, kicker),
          if edition != "" { text(size: 8.5pt, fill: accent2, tracking: 0.04em, edition) } else [],
        )
      ])
      #place(top + left, dx: 1.9cm, dy: 2.95cm, box(width: tw)[
        #set par(leading: 0.58em, spacing: 0.42em)
        #set text(font: title-font, weight: "bold", fill: light, size: tsize)
        #title.map(l => [#l]).join(linebreak())
        #if sub.len() > 0 [
          #v(0.5em)
          #text(font: _serif, weight: "medium", size: 15.5pt, fill: accent2.lighten(28%))[#sub.map(l => [#l]).join(linebreak())]
        ]
        #if orig != "" [
          #v(0.7em)
          #text(font: "Times New Roman", size: 10.2pt, fill: faint-on-dark)[#orig]
        ]
        #v(0.75em)
        #line(length: 2.8cm, stroke: 1.6pt + accent)
      ])
      #place(top + left, dx: 1.65cm, dy: band-h - mh - 0.48cm, box(width: 17.7cm, height: mh, align(center + horizon, _art(motif, mw, m1, m2, m3))))
      // authors on light area
      #place(top + left, dx: 1.9cm, dy: band-h + 2.0cm, box(width: 10.9cm)[
        #line(length: 2.3cm, stroke: 1.5pt + accent)
        #v(0.65em)
        #set par(leading: 0.64em, spacing: 0.4em)
        #text(size: 14pt, weight: "bold", fill: panel)[#author.map(l => [#l]).join(linebreak())]
        #if author-en.len() > 0 [
          #v(0.35em)
          #text(font: "Times New Roman", size: 9.6pt, fill: ink.transparentize(35%))[#author-en.map(l => [#l]).join(linebreak())]
        ]
        #v(0.8em)
        #text(size: 12pt, weight: "bold", fill: accent.darken(30%))[#trans]
      ])
      // sidebar card
      #place(top + left, dx: 13.35cm, dy: band-h + 1.95cm, rect(width: 2.4pt, height: 3.65cm, fill: accent))
      #place(top + left, dx: 13.35cm, dy: band-h + 1.95cm, block(width: 5.75cm, height: 3.65cm, fill: panel.transparentize(93%), stroke: none, inset: (left: 13pt, top: 12pt, right: 9pt))[
        #text(size: 7.8pt, weight: "bold", fill: accent.darken(35%), tracking: 0.12em)[关键主题]
        #v(0.5em)
        #set par(leading: 0.82em, spacing: 0.45em)
        #text(size: 9pt, fill: ink)[#tags.map(t => [#t]).join(linebreak())]
      ])
      // dark bottom bar
      #place(top + left, dx: 0cm, dy: 29.7cm - bar-h, rect(width: 100%, height: bar-h, fill: panel))
      #place(top + left, dx: 0cm, dy: 29.7cm - bar-h, rect(width: 100%, height: 0.12cm, fill: accent2.transparentize(20%)))
      #place(bottom + left, dx: 1.9cm, dy: -1.85cm, box(width: 17.2cm)[
        #set par(leading: 0.64em)
        #text(size: 8.2pt, fill: light.transparentize(30%))[#footer.map(l => [#l]).join(linebreak())]
      ])
    ]
  } else if layout == "abyss" {
    _abyss_page(cfg)
  } else { // paper
    let tw = 17.0cm
    let tsize = cfg.at("title-size", default: _fit-title(title, 16.6cm, 43pt, 29pt))
    let panel-y = cfg.at("panel-y", default: 10.4cm)
    let panel-h = cfg.at("panel-h", default: 10.0cm)
    let mw = cfg.at("motif-w", default: 15.2cm)
    [
      #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
      #set align(left)
      #place(top + left, rect(width: 100%, height: 100%, fill: bg))
      #place(top + left, rect(width: 100%, height: 0.42cm, fill: accent))
      #place(top + left, dx: 1.9cm, dy: 1.82cm, box(width: 17.2cm)[
        #set par(leading: 0.4em)
        #grid(columns: (1fr, auto), column-gutter: 8pt,
          text(size: 8.5pt, fill: ink.transparentize(42%), tracking: 0.05em, kicker),
          if edition != "" { text(size: 8.5pt, fill: accent.darken(30%), tracking: 0.04em, edition) } else [],
        )
      ])
      #place(top + left, dx: 1.9cm, dy: 3.0cm, box(width: tw)[
        #set par(leading: 0.58em, spacing: 0.42em)
        #set text(font: title-font, weight: "bold", fill: panel, size: tsize)
        #title.map(l => [#l]).join(linebreak())
        #if sub.len() > 0 [
          #v(0.5em)
          #text(font: _serif, weight: "medium", size: 16pt, fill: ink.transparentize(22%))[#sub.map(l => [#l]).join(linebreak())]
        ]
        #if orig != "" [
          #v(0.62em)
          #text(font: "Times New Roman", size: 10.4pt, fill: ink.transparentize(45%))[#orig]
        ]
        #v(0.7em)
        #line(length: 2.8cm, stroke: 1.7pt + accent)
      ])
      // colour visual panel
      #place(top + left, dx: 1.9cm, dy: panel-y, rect(width: 17.2cm, height: panel-h, fill: gradient.linear(panel, panel2, angle: 150deg)))
      #place(top + left, dx: 1.9cm, dy: panel-y + panel-h - 0.2cm, rect(width: 17.2cm, height: 0.2cm, fill: accent))
      #place(top + left, dx: 2.5cm, dy: panel-y + 0.5cm, box(width: 16.0cm, height: panel-h - 1.1cm, align(center + horizon, _art(motif, mw, m1, m2, m3))))
      // authors
      #place(top + left, dx: 1.9cm, dy: panel-y + panel-h + 1.35cm, box(width: 17.2cm)[
        #grid(columns: (auto, 10pt, 1fr), align: top,
          rect(width: 2.4pt, height: 2.3cm, fill: accent, stroke: none),
          [],
          [
            #set par(leading: 0.64em, spacing: 0.4em)
            #text(size: 14pt, weight: "bold", fill: panel)[#author.map(l => [#l]).join(linebreak())]
            #if author-en.len() > 0 [
              #v(0.35em)
              #text(font: "Times New Roman", size: 9.6pt, fill: ink.transparentize(38%))[#author-en.map(l => [#l]).join(linebreak())]
            ]
            #v(0.75em)
            #text(size: 12pt, weight: "bold", fill: accent.darken(30%))[#trans]
          ]
        )
      ])
      #if tags.len() > 0 [
        #place(top + left, dx: 1.9cm, dy: 25.55cm, box(width: 17.2cm)[
          #_tagrow(tags, accent.darken(30%), ink)
        ])
      ]
      #place(bottom + left, dx: 1.9cm, dy: -0.55cm, box(width: 17.2cm)[
        #line(length: 100%, stroke: 0.5pt + ink.transparentize(70%))
      ])
      #place(bottom + left, dx: 1.9cm, dy: -1.85cm, box(width: 17.2cm)[
        #set par(leading: 0.64em)
        #text(size: 8.2pt, fill: ink.transparentize(45%))[#footer.map(l => [#l]).join(linebreak())]
      ])
    ]
  }
  if cfg.at("w", default: none) == none {
    page(paper: "a4", margin: 0cm, numbering: none, header: none, footer: none)[
      #inner
    ]
  } else {
    let w = cfg.at("w")
    let h = cfg.at("h")
    let sr = calc.min(w / 21cm, h / 29.7cm) * 100%
    page(width: w, height: h, margin: 0cm, numbering: none, header: none, footer: none)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
      #set align(left)
      #place(top + left, dx: (w - 21cm * sr) / 2, dy: (h - 29.7cm * sr) / 2, scale(x: sr, y: sr, origin: top + left, reflow: false, block(width: 21cm, height: 29.7cm)[
        #inner
      ]))
    ]
  }
}
