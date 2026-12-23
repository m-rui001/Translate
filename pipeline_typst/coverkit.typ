// coverkit.typ — 中文译本统一封面设计系统（batch 3 使用）
// 用法：import "/pipeline_typst/coverkit.typ": cover-page-kit
//       #cover-page-kit((title: (...), ...))
#import "@preview/cetz:0.5.3": canvas, draw

#let sans = ("Noto Sans SC", "Microsoft YaHei")
#let serif-cn = ("Noto Serif SC", "SimSun")
#let latin = ("Times New Roman", "Noto Serif SC", "SimSun")

#let rnd(i, seed) = calc.rem(i * 37 + seed * 53 + 17, 101) / 101

// ------------------------------------------------------------
// 主题图形（全部以 cm 为单位，画布尺寸 w×h）
// ------------------------------------------------------------
#let motif(name, W, H, c1, c2, c3, seed, bgc) = box(width: W, height: H, clip: true)[
  #canvas({
    import draw: *
    let w = W / 1cm
    let h = H / 1cm
    set-style(stroke: (paint: c1, thickness: 1pt), fill: none)
    rect((0, 0), (w, h), fill: bgc, stroke: none)

    if name == "dots" {
      let step = 0.60
      let cols = int(calc.floor((w - 0.8) / step)) + 1
      let rows = int(calc.floor((h - 0.8) / step)) + 1
      for i in range(cols) {
        for j in range(rows) {
          let v = rnd(i * 3 + j * 7, seed)
          let band = 0.5 + 0.5 * calc.sin(i * 0.34 + j * 0.21 + seed * 0.9)
          let band2 = 0.5 + 0.5 * calc.sin(i * 0.13 - j * 0.27 + 1.4)
          let r = 0.03 + 0.105 * calc.pow(band * band2, 1.4)
          let col = if v > 0.9 and band > 0.45 { c2 } else if band > 0.35 { c1 } else { c1.transparentize(75%) }
          circle((0.40 + i * step, 0.40 + j * step), radius: r, fill: col, stroke: none)
        }
      }
    } else if name == "bars" {
      let n = 18
      let bw = w / n
      let base = h * 0.14
      for g in range(1, 5) {
        line((0, base + h * 0.19 * g), (w, base + h * 0.19 * g), stroke: (paint: c1.transparentize(78%), thickness: 0.6pt))
      }
      for i in range(n) {
        let v = 0.16 + 0.60 * rnd(i * 7 + 3, seed) + 0.12 * calc.abs(calc.sin(i * 0.55 + seed))
        let bh = h * 0.76 * calc.min(v, 0.95)
        let hot = rnd(i, seed + 5) > 0.72
        let col = if hot { c2 } else if rnd(i * 2, seed + 9) > 0.5 { c1 } else { c1.transparentize(45%) }
        rect((i * bw + bw * 0.16, base), ((i + 1) * bw - bw * 0.16, base + bh), fill: col, stroke: none)
      }
      line((0, base), (w, base), stroke: (paint: c1, thickness: 1.4pt))
      let pts = ()
      for i in range(n) {
        let v = 0.16 + 0.60 * rnd(i * 7 + 3, seed) + 0.12 * calc.abs(calc.sin(i * 0.55 + seed))
        let bh = h * 0.76 * calc.min(v, 0.95)
        pts.push((i * bw + bw / 2, base + bh + 0.18))
      }
      line(..pts, stroke: (paint: c2.transparentize(25%), thickness: 1.2pt))
    } else if name == "network" {
      let nodes = ((0.07, 0.30), (0.17, 0.68), (0.27, 0.22), (0.38, 0.52), (0.47, 0.84), (0.56, 0.34), (0.66, 0.66), (0.76, 0.24), (0.86, 0.52), (0.93, 0.82), (0.22, 0.90), (0.61, 0.10), (0.82, 0.70), (0.12, 0.48))
      let edges = ((0, 2), (2, 3), (3, 1), (1, 4), (3, 5), (5, 6), (6, 7), (7, 8), (8, 9), (4, 6), (9, 10), (11, 2), (12, 7), (12, 9), (13, 0), (13, 1), (0, 3), (5, 11), (3, 8), (6, 12), (10, 1), (13, 2))
      for (a, b) in edges {
        let p = nodes.at(a)
        let q = nodes.at(b)
        line((p.at(0) * w, p.at(1) * h), (q.at(0) * w, q.at(1) * h), stroke: (paint: c1.transparentize(58%), thickness: 0.7pt))
      }
      for (k, p) in nodes.enumerate() {
        let x = p.at(0) * w
        let y = p.at(1) * h
        let r = 0.11 + 0.10 * rnd(k * 5, seed)
        let hot = k == 3 or k == 7 or k == 10
        let fill = if hot { c2 } else if rnd(k, seed + 4) > 0.5 { c1 } else { c1.transparentize(45%) }
        circle((x, y), radius: r, fill: fill, stroke: none)
        if k == 3 {
          circle((x, y), radius: r + 0.26, stroke: (paint: c2.transparentize(45%), thickness: 1pt), fill: none)
        }
      }
    } else if name == "waves" {
      for k in range(7) {
        let pts = ()
        let amp = 0.22 + 0.09 * calc.rem(k, 4)
        let cy = h * (0.16 + 0.115 * k)
        for i in range(0, 81) {
          let x = w * i / 80
          let y = cy + amp * calc.sin(i / 80 * 6.2832 * (0.9 + 0.12 * calc.rem(k, 3)) + k * 0.85 + seed)
          pts.push((x, y))
        }
        let hot = k == 2 or k == 5
        let col = if hot { c2 } else { c1.transparentize(35% + 12% * calc.rem(k, 3)) }
        let th = if hot { 1.7pt } else { 0.85pt }
        line(..pts, stroke: (paint: col, thickness: th))
      }
    } else if name == "orbits" {
      let cx = w * 0.50
      let cy = h * 0.50
      for k in range(5) {
        let rx = w * (0.10 + 0.08 * k)
        let ry = rx * (0.34 + 0.05 * calc.rem(k, 2))
        let pts = ()
        for i in range(0, 91) {
          let t = i / 90 * 6.2832
          pts.push((cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
        }
        line(..pts, close: true, stroke: (paint: if k == 1 { c2 } else { c1.transparentize(55% - 6% * k) }, thickness: if k == 1 { 1.4pt } else { 0.7pt }))
      }
      circle((cx, cy), radius: 0.34, fill: c2, stroke: none)
      circle((cx, cy), radius: 0.56, stroke: (paint: c2.transparentize(45%), thickness: 0.8pt), fill: none)
      for (k, ang) in ((0, 40deg), (1, 205deg), (2, 300deg), (3, 120deg), (4, 80deg)) {
        let rx = w * (0.10 + 0.08 * k)
        let ry = rx * (0.34 + 0.05 * calc.rem(k, 2))
        circle((cx + rx * calc.cos(ang), cy + ry * calc.sin(ang)), radius: 0.12 + 0.03 * k, fill: c1, stroke: none)
      }
    } else if name == "circuit" {
      let n = 5
      for i in range(n) {
        let y = h * (0.14 + 0.18 * i)
        line((0, y), (w, y), stroke: (paint: c1.transparentize(50%), thickness: 1pt))
      }
      for i in range(n) {
        let y = h * (0.14 + 0.18 * i)
        let x = w * (0.10 + 0.10 * calc.rem(i * 3 + seed, 5))
        rect((x, y - 0.30), (x + 0.80, y + 0.30), fill: c2, stroke: none)
        line((x + 0.16, y), (x + 0.64, y), stroke: (paint: c3, thickness: 1.2pt))
      }
      for (i, j) in ((0, 2), (1, 3), (2, 4), (3, 0), (4, 1)) {
        let y = h * (0.14 + 0.18 * i)
        let y2 = h * (0.14 + 0.18 * j)
        let x = w * (0.60 + 0.065 * i)
        circle((x, y), radius: 0.085, fill: c1, stroke: none)
        line((x, y), (x, y2), stroke: (paint: c1, thickness: 0.9pt))
        circle((x, y2), radius: 0.16, fill: c3, stroke: (paint: c1, thickness: 1pt))
        line((x - 0.16, y2), (x + 0.16, y2), stroke: (paint: c1, thickness: 0.9pt))
        line((x, y2 - 0.16), (x, y2 + 0.16), stroke: (paint: c1, thickness: 0.9pt))
      }
    } else if name == "mesh" {
      let step = 1.10
      let dy = step * 0.866
      let rows = int(calc.floor((h - 0.05) / dy)) + 1
      let cols = int(calc.floor((w - 0.05) / step)) + 1
      let inside(pt) = pt.at(0) >= 0.04 and pt.at(0) <= w - 0.04 and pt.at(1) >= 0.04 and pt.at(1) <= h - 0.04
      for j in range(rows) {
        let off = if calc.rem(j, 2) == 1 { step / 2 } else { 0 }
        let sx = if calc.rem(j, 2) == 1 { -step / 2 } else { step / 2 }
        for i in range(cols) {
          let p0 = (i * step + off, j * dy)
          let p1 = (p0.at(0) + step, p0.at(1))
          let p2 = (p0.at(0) + sx, p0.at(1) + dy)
          if inside(p0) and inside(p1) {
            line(p0, p1, stroke: (paint: c1.transparentize(62%), thickness: 0.6pt))
          }
          if inside(p0) and inside(p2) {
            line(p0, p2, stroke: (paint: c1.transparentize(62%), thickness: 0.6pt))
          }
          if inside(p0) and inside(p1) and inside(p2) {
            let v = rnd(i * 5 + j * 9, seed)
            if v > 0.74 {
              line(p0, p1, p2, close: true, fill: c2.transparentize(35%), stroke: none)
            } else if v < 0.13 {
              line(p0, p1, p2, close: true, fill: c1.transparentize(62%), stroke: none)
            }
          }
          if inside(p0) {
            circle(p0, radius: 0.075, fill: if rnd(i + j * 3, seed + 2) > 0.86 { c2 } else { c1 }, stroke: none)
          }
        }
      }
    } else if name == "crystal" {
      let s0 = 0.58
      let dx = s0 * 1.732
      let dy = s0 * 1.5
      let rows = int(calc.floor((h - 1.0) / dy)) + 1
      let cols = int(calc.floor((w - 1.0) / dx)) + 1
      for j in range(rows) {
        let off = if calc.rem(j, 2) == 1 { dx / 2 } else { 0 }
        for i in range(cols) {
          let cx = 0.75 + i * dx + off
          let cy = 0.75 + j * dy
          if cx + s0 <= w - 0.04 and cy + s0 <= h - 0.04 {
            let pts = ()
            for k in range(6) {
              let a = 30deg + k * 60deg
              pts.push((cx + s0 * calc.cos(a), cy + s0 * calc.sin(a)))
            }
            let v = rnd(i * 3 + j * 7, seed)
            let fill = if v > 0.86 { c2.transparentize(15%) } else if v > 0.68 { c1.transparentize(58%) } else { none }
            line(..pts, close: true, fill: fill, stroke: (paint: c1.transparentize(48%), thickness: 0.7pt))
            if v > 0.93 {
              circle((cx, cy), radius: 0.09, fill: c3, stroke: none)
            }
          }
        }
      }
    } else if name == "spiral" {
      let cx = w * 0.52
      let cy = h * 0.52
      let rmax = calc.min(w, h) * 0.44
      for k in range(1, 4) {
        circle((cx, cy), radius: rmax * (0.25 + 0.25 * k), stroke: (paint: c1.transparentize(80%), thickness: 0.7pt), fill: none)
      }
      line((0, cy), (w, cy), stroke: (paint: c1.transparentize(80%), thickness: 0.6pt))
      line((cx, 0), (cx, h), stroke: (paint: c1.transparentize(80%), thickness: 0.6pt))
      let pts = ()
      let ph = 1.618
      let tmax = 4 * 3.14159
      for i in range(0, 181) {
        let t = tmax * i / 180
        let r = rmax * calc.pow(ph, (t - tmax) / 1.5708)
        pts.push((cx + r * calc.cos(t + 2.4), cy + r * calc.sin(t + 2.4)))
      }
      line(..pts, stroke: (paint: c2, thickness: 1.7pt))
      circle((cx + rmax * 0.05, cy - rmax * 0.08), radius: 0.14, fill: c2, stroke: none)
    } else if name == "helix" {
      let mid = h * 0.50
      let amp = h * 0.30
      let cycles = 2.2
      for strand in (0, 1) {
        let pts = ()
        for i in range(0, 121) {
          let x = w * i / 120
          let y = mid + amp * calc.sin(i / 120 * 6.2832 * cycles + strand * 3.14159)
          pts.push((x, y))
        }
        line(..pts, stroke: (paint: if strand == 0 { c1 } else { c2 }, thickness: 1.6pt))
      }
      for i in range(0, 40) {
        let x = w * (i + 0.5) / 40
        let p = i / 40 * 6.2832 * cycles
        let y1 = mid + amp * calc.sin(p)
        let y2 = mid - amp * calc.sin(p)
        if calc.abs(y1 - y2) > 0.25 {
          line((x, y1), (x, y2), stroke: (paint: c1.transparentize(60%), thickness: 0.8pt))
        } else {
          circle((x, y1), radius: 0.12, fill: c2, stroke: none)
        }
      }
    } else if name == "gears" {
      let R = calc.min(w, h) * 0.34
      let cx = w * 0.36
      let cy = h * 0.52
      circle((cx, cy), radius: R, stroke: (paint: c1, thickness: 1.6pt), fill: c1.transparentize(88%))
      circle((cx, cy), radius: R * 0.72, stroke: (paint: c1.transparentize(42%), thickness: 1pt), fill: none)
      circle((cx, cy), radius: R * 0.22, stroke: (paint: c2, thickness: 1.4pt), fill: c2.transparentize(20%))
      for k in range(24) {
        let a = k * 15deg
        line((cx + R * 0.98 * calc.cos(a), cy + R * 0.98 * calc.sin(a)), (cx + R * 1.13 * calc.cos(a), cy + R * 1.13 * calc.sin(a)), stroke: (paint: c1, thickness: 1.8pt))
      }
      let R2 = calc.min(w, h) * 0.20
      let cx2 = w * 0.71
      let cy2 = h * 0.66
      circle((cx2, cy2), radius: R2, stroke: (paint: c2, thickness: 1.4pt), fill: c2.transparentize(88%))
      circle((cx2, cy2), radius: R2 * 0.34, stroke: (paint: c2, thickness: 1.2pt), fill: none)
      for k in range(16) {
        let a = k * 22.5deg
        line((cx2 + R2 * 0.98 * calc.cos(a), cy2 + R2 * 0.98 * calc.sin(a)), (cx2 + R2 * 1.16 * calc.cos(a), cy2 + R2 * 1.16 * calc.sin(a)), stroke: (paint: c2, thickness: 1.5pt))
      }
    } else if name == "tree" {
      let path = (0, 1, 3, 7, 15)
      for lvl in range(5) {
        let n = calc.pow(2, lvl)
        let y = h - h * (0.10 + 0.195 * lvl)
        for i in range(n) {
          let x = w * (0.5 + (i + 0.5 - n / 2) / n * 0.88)
          if lvl > 0 {
            let pn = calc.pow(2, lvl - 1)
            let pi = int(i / 2)
            let px = w * (0.5 + (pi + 0.5 - pn / 2) / pn * 0.88)
            let py = h - h * (0.10 + 0.195 * (lvl - 1))
            let onpath = path.at(lvl) == i
            line((px, py), (x, y), stroke: (paint: if onpath { c2 } else { c1.transparentize(62%) }, thickness: if onpath { 1.7pt } else { 0.7pt }))
          }
        }
      }
      for lvl in range(5) {
        let n = calc.pow(2, lvl)
        let y = h - h * (0.10 + 0.195 * lvl)
        for i in range(n) {
          let x = w * (0.5 + (i + 0.5 - n / 2) / n * 0.88)
          let onpath = path.at(lvl) == i
          let r = 0.24 - 0.032 * lvl
          circle((x, y), radius: r, fill: if onpath { c2 } else if lvl == 4 { c1 } else { c3 }, stroke: (paint: if onpath { c2 } else { c1 }, thickness: 1pt))
        }
      }
    } else if name == "staff" {
      for k in range(5) {
        let y = h * (0.30 + 0.105 * k)
        line((0, y), (w, y), stroke: (paint: c1.transparentize(45%), thickness: 0.8pt))
      }
      for k in range(3) {
        let pts = ()
        for i in range(0, 61) {
          let x = w * i / 60
          let y = h * (0.18 + 0.12 * k) + 0.18 * calc.sin(i / 60 * 6.2832 * (1.1 + 0.3 * k) + k)
          pts.push((x, y))
        }
        line(..pts, stroke: (paint: c1.transparentize(78%), thickness: 0.7pt))
      }
      let notes = ((0.14, 2), (0.26, 1), (0.36, 3), (0.48, 0), (0.60, 2), (0.72, 4), (0.84, 1))
      for (nx, slot) in notes {
        let x = w * nx
        let y = h * (0.30 + 0.105 * slot)
        line((x + 0.14, y), (x + 0.14, y - 0.95), stroke: (paint: c2, thickness: 1.3pt))
        circle((x, y), radius: 0.18, fill: c2, stroke: none)
        line((x + 0.14, y - 0.95), (x + 0.42, y - 0.72), stroke: (paint: c2, thickness: 1.2pt))
      }
    } else if name == "contours" {
      let cx = w * 0.50
      let cy = h * 0.52
      for lvl in range(6) {
        let rx = w * (0.08 + 0.06 * lvl)
        let ry = h * (0.08 + 0.055 * lvl)
        let pts = ()
        for i in range(0, 61) {
          let t = i / 60 * 6.2832
          let wob = 1 + 0.10 * calc.sin(t * 3 + lvl * 0.8 + seed) + 0.06 * calc.sin(t * 5 - lvl * 1.1)
          pts.push((cx + rx * wob * calc.cos(t), cy + ry * wob * calc.sin(t)))
        }
        line(..pts, close: true, stroke: (paint: if lvl == 3 { c2 } else { c1.transparentize(58% - 6% * lvl) }, thickness: if lvl == 3 { 1.4pt } else { 0.75pt }))
      }
      for i in range(1, 6) {
        line((w * i / 6, 0), (w * i / 6, 0.22), stroke: (paint: c1.transparentize(60%), thickness: 0.6pt))
      }
      for (px, py) in ((0.30, 0.40), (0.62, 0.56), (0.47, 0.28)) {
        circle((w * px, h * py), radius: 0.13, fill: c2, stroke: none)
        circle((w * px, h * py), radius: 0.28, stroke: (paint: c2.transparentize(40%), thickness: 0.8pt), fill: none)
      }
    } else if name == "prism" {
      let A = (w * 0.40, h * 0.84)
      let B = (w * 0.34, h * 0.20)
      let C = (w * 0.64, h * 0.20)
      line(A, B, C, close: true, fill: c1.transparentize(84%), stroke: (paint: c1, thickness: 1.6pt))
      for k in range(7) {
        let ty = h * (0.68 - 0.075 * k)
        line((0, h * 0.50), (w * 0.37, ty), stroke: (paint: c1.transparentize(65%), thickness: 0.7pt))
      }
      for k in range(7) {
        let ey = h * (0.90 - 0.115 * k)
        let col = if k == 3 { c2 } else { c1.transparentize(62%) }
        let th = if k == 3 { 1.5pt } else { 0.7pt }
        line((w * 0.50, h * 0.50), (w, ey), stroke: (paint: col, thickness: th))
      }
      line((0, h * 0.60), (w, h * 0.86), stroke: (paint: c2, thickness: 1.4pt))
      line((0, h * 0.40), (w, h * 0.14), stroke: (paint: c2.transparentize(40%), thickness: 1pt))
    } else if name == "arches" {
      let n = 5
      let base = h * 0.16
      let span = w * 0.86 / n
      let top = base + h * 0.46
      // 背景圆（暖色光晕）
      circle((w * 0.5, base + h * 0.46 + h * 0.15), radius: calc.min(w, h) * 0.16, fill: c2.transparentize(88%), stroke: (paint: c2.transparentize(60%), thickness: 0.8pt))
      for i in range(n) {
        let x0 = w * 0.07 + i * span
        let x1 = x0 + span
        let cx = (x0 + x1) / 2
        let r = span / 2
        line((x0, base), (x0, top), stroke: (paint: c1.transparentize(38%), thickness: 1.3pt))
        line((x1, base), (x1, top), stroke: (paint: c1.transparentize(38%), thickness: 1.3pt))
        arc((cx + r, top), start: 0deg, stop: 180deg, radius: r, stroke: (paint: c1, thickness: 1.4pt))
        arc((cx + r * 0.60, top), start: 0deg, stop: 180deg, radius: r * 0.60, stroke: (paint: c2.transparentize(30%), thickness: 0.9pt))
        circle((cx, top + r * 0.30), radius: 0.10, fill: c2, stroke: none)
      }
      line((w * 0.04, base), (w * 0.96, base), stroke: (paint: c1, thickness: 1.5pt))
    } else if name == "rings" {
      let cx = w * 0.55
      let cy = h * 0.50
      for k in range(8) {
        circle((cx, cy), radius: calc.min(w, h) * (0.06 + 0.052 * k), stroke: (paint: if k == 2 { c2 } else { c1.transparentize(72% - 6% * k) }, thickness: if k == 2 { 1.5pt } else { 0.8pt }), fill: none)
      }
      for (dx, dy, r, col) in ((0.32, 0.44, 0.22, c2), (0.66, 0.54, 0.26, c1), (0.46, 0.68, 0.18, c2)) {
        circle((w * dx, h * dy), radius: calc.min(w, h) * r, fill: col.transparentize(78%), stroke: (paint: col.transparentize(35%), thickness: 1pt))
      }
    }
  })
]

// ------------------------------------------------------------
// 标题与信息块
// ------------------------------------------------------------
#let title-block(cfg, ink, accent, subink, size, tf) = {
  for (i, l) in cfg.title.enumerate() {
    if i > 0 { v(0.08em) }
    text(font: tf, size: size, weight: "bold", fill: ink, tracking: 0.01em)[#l]
  }
  if cfg.at("zhsub", default: "") != "" {
    v(4.2mm)
    text(font: tf, size: cfg.at("subsize", default: 18pt), weight: "bold", fill: accent)[#cfg.zhsub]
  }
  if cfg.at("orig", default: "") != "" {
    v(5.5mm)
    block(width: 94%)[
      #text(font: latin, size: cfg.at("origsize", default: 11pt), fill: subink, style: "italic")[#cfg.orig]
    ]
  }
  v(5.5mm)
  rect(width: 34mm, height: 1.3mm, fill: accent, stroke: none)
  if cfg.at("tags", default: "") != "" {
    v(4.2mm)
    text(font: sans, size: 8.3pt, fill: subink, tracking: 0.14em)[#cfg.tags]
  }
}

// ------------------------------------------------------------
// 主入口
// ------------------------------------------------------------
#let cover-page-kit(cfg) = {
  let W = cfg.at("w", default: 210mm)
  let H = cfg.at("h", default: 297mm)
  let layout = cfg.at("layout", default: "dark")
  let serif = cfg.at("serif", default: false)
  let tf = if serif { serif-cn } else { sans }
  let bg = cfg.bg
  let deep = cfg.at("deep", default: bg)
  let ink = cfg.ink
  let subink = cfg.at("subink", default: ink.transparentize(35%))
  let accent = cfg.accent
  let accent2 = cfg.at("accent2", default: accent)
  let panel = cfg.at("panel", default: deep)
  let mx = if W >= 200mm { 20mm } else { 16mm }
  let mw = W - 2 * mx
  let size = cfg.at("size", default: 40pt)
  let motif-name = cfg.at("motif", default: "dots")
  let seed = cfg.at("seed", default: 1)
  let m1 = cfg.at("m1", default: accent)
  let m2 = cfg.at("m2", default: accent2)
  let m3 = cfg.at("m3", default: panel)
  let series = cfg.at("series", default: "")
  let authors = cfg.at("authors", default: "")
  let authors-orig = cfg.at("authors_orig", default: "")
  let translator = cfg.at("translator", default: "坟头草　译")
  let pub = cfg.at("pub", default: "")
  let foot = cfg.at("foot", default: "")
  let accent-ink = cfg.at("accent_ink", default: accent)
  let ondeep = cfg.at("ondeep", default: rgb("#f7f2e7"))
  let ondeep-sub = cfg.at("ondeep_sub", default: ondeep.transparentize(35%))
  let bodyink = cfg.at("bodyink", default: rgb("#1a2430"))

  page(width: W, height: H, margin: 0pt, numbering: none, header: none, footer: none, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.7em)
    set text(lang: "zh", region: "cn", font: ("Times New Roman", "Noto Serif SC", "SimSun"))

    block(width: W, height: H, fill: bg, clip: true, {
      if layout == "dark" {
        // 顶部强调条 + 系列标签
        place(top + left, rect(width: W, height: 3mm, fill: accent, stroke: none))
        if series != "" {
          place(top + left, dx: mx, dy: H * 0.062, block(width: mw)[
            #text(font: sans, size: 8.4pt, fill: accent, tracking: 0.18em)[#series]
          ])
        }
        // 标题区
        place(top + left, dx: mx, dy: H * 0.128, block(width: mw)[
          #title-block(cfg, ink, accent, subink, size, tf)
        ])
        // 主视觉面板
        let panel-y = H * (0.385 + 0.045 * (cfg.title.len() - 1))
        let panel-h = H * 0.375
        place(top + left, dy: panel-y, block(width: W, height: panel-h, fill: panel, clip: true, {
          place(top + left, dx: 0mm, dy: 0mm, motif(motif-name, W, panel-h, m1, m2, m3, seed, panel))
          // 面板上下细线
          place(top + left, rect(width: W, height: 0.5mm, fill: accent.transparentize(60%), stroke: none))
          place(bottom + left, rect(width: W, height: 0.5mm, fill: accent.transparentize(60%), stroke: none))
        }))
        // 作者 / 译者
        place(top + left, dx: mx, dy: panel-y + panel-h + 7mm, block(width: mw)[
          #text(font: tf, size: 12.5pt, fill: ink, weight: "bold")[#authors]
          #if authors-orig != "" {
            v(2mm)
            text(font: latin, size: 9pt, fill: subink)[#authors-orig]
          }
          #v(3.5mm)
          #text(font: tf, size: 11pt, fill: accent, weight: "bold")[#translator]
        ])
        // 页脚
        place(top + left, dx: mx, dy: H * 0.912, line(length: mw, stroke: 0.5pt + subink.transparentize(55%)))
        place(top + left, dx: mx, dy: H * 0.924, block(width: mw)[
          #grid(columns: (1fr, auto),
            text(font: latin, size: 8.8pt, fill: subink)[#pub],
            text(font: sans, size: 8.4pt, fill: subink)[#foot],
          )
        ])
      } else if layout == "light" {
        // 顶部色带
        let band-h = H * 0.168
        place(top + left, block(width: W, height: band-h, fill: deep, clip: true, {
          place(top + left, dx: mx, dy: H * 0.060, block(width: mw)[
            #text(font: sans, size: 8.4pt, fill: accent2.lighten(20%), tracking: 0.18em)[#series]
          ])
          place(top + left, dx: mx, dy: H * 0.095, block(width: mw)[
            #if authors-orig != "" {
              text(font: latin, size: 9pt, fill: ondeep-sub)[#authors-orig]
            }
          ])
          place(bottom + left, rect(width: W, height: 3mm, fill: accent, stroke: none))
          // 右上角装饰圆
          place(top + right, dx: 18mm, dy: -22mm, circle(radius: 42mm, fill: accent.transparentize(82%), stroke: none))
          place(top + right, dx: -8mm, dy: -10mm, circle(radius: 20mm, stroke: (paint: accent.transparentize(55%), thickness: 1pt), fill: none))
        }))
        // 标题区：按实际高度避让，防止标签被下方主视觉面板盖住
        let title-y = H * 0.222
        let title-content = block(width: mw)[
          #title-block(cfg, ink, accent, subink, size, tf)
        ]
        context {
          place(top + left, dx: mx, dy: title-y, title-content)
          // 主视觉面板
          let panel-y = calc.max(
            H * (0.425 + 0.052 * (cfg.title.len() - 1)),
            title-y + measure(title-content).height + 7mm,
          )
          let panel-h = H * 0.845 - panel-y
          place(top + left, dy: panel-y, block(width: W, height: panel-h, fill: panel, clip: true, {
            place(top + left, dx: 0mm, dy: 0mm, motif(motif-name, W, panel-h, m1, m2, m3, seed, panel))
            place(top + left, rect(width: W, height: 0.6mm, fill: accent, stroke: none))
          }))
        }
        // 底部信息带
        place(top + left, dy: H * 0.855, block(width: W, height: H * 0.145, fill: deep, clip: true, {
          place(top + left, rect(width: W, height: 2.6mm, fill: accent, stroke: none))
          place(top + left, dx: mx, dy: H * 0.028, block(width: mw)[
            #text(font: tf, size: 12pt, fill: ondeep, weight: "bold")[#authors]
            #v(2.5mm)
            #text(font: tf, size: 10.5pt, fill: accent2.lighten(15%), weight: "bold")[#translator]
          ])
          place(top + right, dx: -mx, dy: H * 0.033, block(align(right)[
            #text(font: latin, size: 8.8pt, fill: ondeep-sub)[#pub]
            #v(1.6mm)
            #text(font: sans, size: 8.2pt, fill: ondeep.transparentize(45%))[#foot]
          ]))
        }))
      } else if layout == "split" {
        let band-h = H * 0.400
        // 上半深色区
        place(top + left, block(width: W, height: band-h, fill: deep, clip: true, {
          place(top + left, rect(width: W, height: 3mm, fill: accent, stroke: none))
          if series != "" {
            place(top + left, dx: mx, dy: H * 0.060, block(width: mw)[
              #text(font: sans, size: 8.4pt, fill: accent2.lighten(15%), tracking: 0.18em)[#series]
            ])
          }
          place(top + left, dx: mx, dy: H * (if cfg.title.len() == 1 { 0.185 } else { 0.128 }), block(width: mw)[
            #title-block(cfg, ink, accent, ondeep-sub, size, tf)
          ])
          // 大装饰弧
          place(top + right, dx: 12mm, dy: -10mm, circle(radius: 46mm, stroke: (paint: accent.transparentize(55%), thickness: 1pt), fill: none))
          place(top + right, dx: -8mm, dy: 14mm, circle(radius: 24mm, fill: accent.transparentize(86%), stroke: none))
        }))
        // 主视觉
        let my = band-h + H * 0.035
        let mh = H * 0.825 - my
        place(top + left, dy: my, block(width: W, height: mh, clip: true, {
          place(top + left, dx: 0mm, dy: 0mm, motif(motif-name, W, mh, m1, m2, m3, seed, bg))
        }))
        // 作者 / 译者 / 页脚
        place(top + left, dx: mx, dy: H * 0.832, block(width: mw)[
          #text(font: tf, size: 12.5pt, fill: bodyink, weight: "bold")[#authors]
          #if authors-orig != "" {
            v(1.8mm)
            text(font: latin, size: 9pt, fill: subink)[#authors-orig]
          }
          #v(2.8mm)
          #text(font: tf, size: 11pt, fill: accent-ink, weight: "bold")[#translator]
        ])
        place(top + left, dx: mx, dy: H * 0.930, line(length: mw, stroke: 0.5pt + bodyink.transparentize(60%)))
        place(top + left, dx: mx, dy: H * 0.940, block(width: mw)[
          #grid(columns: (1fr, auto),
            text(font: latin, size: 8.8pt, fill: bodyink.transparentize(25%))[#pub],
            text(font: sans, size: 8.2pt, fill: bodyink.transparentize(30%))[#foot],
          )
        ])
      }
    })
  })
}
