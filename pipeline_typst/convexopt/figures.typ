#import "style.typ": *
// 全书插图（CeTZ 重绘）——依据 Ryu & Yin《Large-Scale Convex Optimization》原图重绘，
// 图中文字作了中文化处理。
#import "@preview/cetz:0.5.3": canvas, draw

#let _ink = rgb("#2b2b2b")
#let _blue = rgb("#2471a3")
#let _red = rgb("#c0392b")
#let _orange = rgb("#e67e22")
#let _green = rgb("#1e8449")
#let _soft = luma(100)

#let _box(x, y, w, h, body, fill: white, stroke-col: _ink, size: 8pt, weight: "regular") = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: fill, stroke: (paint: stroke-col, thickness: 0.7pt))
  draw.content((x, y), text(size: size, weight: weight, fill: _ink, body), anchor: "center")
}

// =====================================================================
// 图 1（前言）：章节依赖关系
// =====================================================================
#let fig-dependencies() = canvas(length: 1.15cm, {
  draw.set-style(stroke: 0.6pt + _ink)
  let lx = -1.6
  let rx = 1.5
  let bx(n) = {
    let x = if n <= 6 { lx } else if n <= 12 { rx } else { 0.0 }
    let y = if n <= 6 { 2.4 - (n - 1) * 0.8 } else if n <= 12 { 2.4 - (n - 7) * 0.8 } else { -4.1 }
    (x, y)
  }
  let pos = range(1, 14).map(bx)
  for (idx, p) in pos.enumerate() {
    _box(p.at(0), p.at(1), 0.78, 0.40, [第 #(idx + 1) 章], size: 7.2pt)
  }
  let arrow(a, b, dashed: false, thick: 0.55pt) = {
    let (p, q) = (pos.at(a - 1), pos.at(b - 1))
    let trim(p, q, r: 0.40) = {
      let dx = q.at(0) - p.at(0)
      let dy = q.at(1) - p.at(1)
      let d = calc.sqrt(dx * dx + dy * dy)
      ((p.at(0) + dx / d * r, p.at(1) + dy / d * r * 0.55), (q.at(0) - dx / d * r, q.at(1) - dy / d * r * 0.55))
    }
    let (u, v) = trim(p, q)
    let st = if dashed { (paint: _ink, thickness: thick, dash: "dashed") } else { (paint: _ink, thickness: thick) }
    draw.line(u, v, stroke: st, mark: (end: "stealth", scale: 0.45))
  }
  // 硬依赖（实线）
  for k in range(1, 6) { arrow(k, k + 1) }
  arrow(2, 8)
  arrow(2, 9)
  arrow(2, 10)
  arrow(2, 11)
  arrow(2, 12)
  arrow(2, 13)
  arrow(4, 11)
  // 软依赖（虚线）
  arrow(2, 7, dashed: true)
  arrow(3, 8, dashed: true)
  arrow(5, 12, dashed: true)
})

// ---------- 第 1 章：示意图 ----------
#let _axis(x0, y0, x1, y1) = {
  draw.line((x0, 0), (x1, 0), stroke: (paint: luma(120), thickness: 0.5pt), mark: (end: "stealth", scale: 0.35))
  draw.line((0, y0), (0, y1), stroke: (paint: luma(120), thickness: 0.5pt), mark: (end: "stealth", scale: 0.35))
}

#let fig-ex11() = canvas(length: 0.95cm, {
  let panel(ox, title, dots: true) = {
    draw.line((ox - 0.35, -0.35), (ox + 1.35, -0.35), stroke: 0.4pt + luma(120))
    draw.line((ox, -0.85), (ox, 0.9), stroke: 0.4pt + luma(120))
    draw.line((ox + 0.5, -0.85), (ox + 1.0, 0.75), stroke: 1pt + _blue)
    if dots {
      draw.circle((ox + 0.5, -0.85), radius: 0.07, fill: _blue)
      draw.circle((ox + 1.0, 0.75), radius: 0.07, fill: _blue)
    }
    draw.content((ox + 0.75, -1.25), text(size: 7pt, title))
  }
  panel(-0.9, [S])
  panel(0.9, [ri S], dots: false)
})

#let fig-ex12() = canvas(length: 0.95cm, {
  let panel(ox, title, closed: true) = {
    draw.line((ox, -0.5), (ox, 1.1), stroke: 0.4pt + luma(120))
    draw.line((ox - 0.2, 0), (ox + 1.2, 0), stroke: 0.4pt + luma(120))
    let pts = range(0, 17).map(i => {
      let t = i / 16
      (ox + 0.1 + 1.0 * t, 0.15 + 0.75 * t * t)
    })
    draw.line(..pts, stroke: 0.9pt + _blue)
    if closed {
      draw.circle((ox + 0.1, 0.15), radius: 0.06, fill: _blue)
      draw.line((ox + 0.1, 0.15), (ox + 0.1, 1.0), stroke: (paint: luma(120), thickness: 0.4pt, dash: "dashed"))
    } else {
      draw.circle((ox + 0.1, 0.15), radius: 0.06, fill: white, stroke: 0.8pt + _blue)
      draw.line((ox + 0.1, 0.15), (ox + 0.1, 1.0), stroke: (paint: luma(120), thickness: 0.4pt, dash: "dashed"))
    }
    draw.content((ox + 0.55, -0.45), text(size: 6.8pt, title))
  }
  panel(-0.8, [闭凸函数], closed: true)
  panel(0.9, [凸但非闭], closed: false)
})

#let fig-ex13() = canvas(length: 0.95cm, {
  draw.line((-0.3, 0), (1.4, 0), stroke: 0.4pt + luma(120))
  draw.line((0, -0.3), (0, 1.2), stroke: 0.4pt + luma(120))
  let pts = range(0, 20).map(i => {
    let t = 0.06 + 1.1 * i / 19
    (t, -calc.ln(t) * 0.5)
  })
  draw.line(..pts, stroke: 0.95pt + _blue)
  let upper = pts.rev().map(p => (p.at(0), 1.15))
  draw.line(..pts, ..upper, ..pts.slice(0, 1), stroke: (paint: _blue.lighten(65%), thickness: 0.3pt))
  draw.content((0.62, -0.35), text(size: 7pt)[epi $(-log)$])
})

#let fig-ex14() = canvas(length: 0.95cm, {
  let panel(ox, title, body) = {
    draw.line((ox - 0.9, 0), (ox + 0.9, 0), stroke: 0.4pt + luma(120))
    draw.line((ox, -0.6), (ox, 0.9), stroke: 0.4pt + luma(120))
    body(ox)
    draw.content((ox, -0.95), text(size: 6.8pt, title))
  }
  panel(-0.65, [$f(x) = abs(x)$], ox => {
    draw.line((ox - 0.7, 0.65), (ox, 0), (ox + 0.7, 0.65), stroke: 0.95pt + _blue)
  })
  panel(1.05, [$partial f(x)$], ox => {
    draw.line((ox - 0.7, -0.6), (ox, -0.6), stroke: 0.9pt + _blue)
    draw.line((ox, -0.6), (ox, 0.6), stroke: 0.9pt + _blue)
    draw.line((ox, 0.6), (ox + 0.7, 0.6), stroke: 0.9pt + _blue)
  })
})

#let fig-ex15() = canvas(length: 0.95cm, {
  draw.line((-0.2, 0), (1.7, 0), stroke: 0.4pt + luma(120))
  draw.line((0, -0.2), (0, 1.2), stroke: 0.4pt + luma(120))
  let f(x) = 0.15 + 0.8 * x * x
  let pts = range(0, 21).map(i => {
    let x = 1.55 * i / 20
    (x, f(x))
  })
  draw.line(..pts, stroke: 0.95pt + _blue)
  let x1 = 0.45
  let x2 = 1.05
  let d(x) = 1.6 * x
  // 在 x1 处的切线
  let m1 = d(x1)
  draw.line((x1 - 0.35, f(x1) - m1 * 0.35), (x1 + 0.35, f(x1) + m1 * 0.35), stroke: 0.6pt + _green)
  draw.circle((x1, f(x1)), radius: 0.06, fill: _green)
  // 在 x2 处的两条次梯度线
  let m2a = 2.2 * x2
  let m2b = 1.0 * x2
  draw.line((x2 - 0.35, f(x2) - m2a * 0.35), (x2 + 0.3, f(x2) + m2a * 0.3), stroke: (paint: _red, thickness: 0.55pt, dash: "dashed"))
  draw.line((x2 - 0.35, f(x2) - m2b * 0.35), (x2 + 0.3, f(x2) + m2b * 0.3), stroke: (paint: _red, thickness: 0.55pt, dash: "dashed"))
  draw.circle((x2, f(x2)), radius: 0.06, fill: _red)
  draw.content((x1, -0.22), text(size: 7pt)[$x_1$])
  draw.content((x2, -0.22), text(size: 7pt)[$x_2$])
})

#let fig-ex16() = canvas(length: 0.95cm, {
  draw.line((-1.1, -0.7), (0.8, -0.7), (1.5, 0.1), (0.9, 0.9), (-0.2, 0.7), (-0.8, 0.25), close: true, fill: luma(235), stroke: 0.8pt + _ink)
  draw.content((0.25, 0.15), text(size: 7.5pt)[$C$])
  let p1 = (-0.45, 0.5)
  let p2 = (0.75, -0.35)
  draw.line(p1, (p1.at(0) - 0.55, p1.at(1) + 0.35), stroke: 0.8pt + _red, mark: (end: "stealth", scale: 0.4))
  draw.line(p2, (p2.at(0) + 0.1, p2.at(1) - 0.55), stroke: 0.8pt + _red, mark: (end: "stealth", scale: 0.4))
  draw.circle(p1, radius: 0.06, fill: _red)
  draw.circle(p2, radius: 0.06, fill: _red)
  draw.content((-1.0, 0.9), text(size: 6.8pt)[$NN_C(x_1)$])
  draw.content((0.95, -0.95), text(size: 6.8pt)[$NN_C(x_2)$])
})

#let fig-ex17() = canvas(length: 0.95cm, {
  draw.line((-0.2, 0), (1.4, 0), stroke: 0.4pt + luma(120))
  draw.line((0, -0.9), (0, 0.4), stroke: 0.4pt + luma(120))
  let pts = range(0, 20).map(i => {
    let x = 1.3 * i / 19
    (x, -calc.sqrt(x) * 0.8)
  })
  draw.line(..pts, stroke: 0.95pt + _blue)
  draw.circle((0, 0), radius: 0.06, fill: _blue)
})

#let fig-ex112() = canvas(length: 0.95cm, {
  draw.line((-1.2, 0), (1.2, 0), stroke: 0.4pt + luma(120))
  draw.line((0, -0.9), (0, 0.9), stroke: 0.4pt + luma(120))
  draw.line((-1.1, -0.6), (-0.45, -0.05), stroke: 0.95pt + _blue)
  draw.line((-0.45, 0), (0.45, 0), stroke: 0.95pt + _blue)
  draw.line((0.45, 0.05), (1.1, 0.6), stroke: 0.95pt + _blue)
  draw.line((-0.45, -0.05), (-0.45, 0), stroke: (paint: luma(100), thickness: 0.4pt, dash: "dashed"))
  draw.line((0.45, 0), (0.45, 0.05), stroke: (paint: luma(100), thickness: 0.4pt, dash: "dashed"))
  draw.content((-0.45, -0.25), text(size: 6.8pt)[$-kappa$])
  draw.content((0.45, -0.25), text(size: 6.8pt)[$kappa$])
})

#let fig-ex18() = canvas(length: 0.95cm, {
  let panel(ox, title, kind) = {
    draw.line((ox - 0.9, 0), (ox + 0.9, 0), stroke: 0.4pt + luma(120))
    draw.line((ox, -0.25), (ox, 1.1), stroke: 0.4pt + luma(120))
    let pts = range(0, 21).map(i => {
      let t = i / 20
      let x = -0.75 + 1.5 * t
      let y = if kind == "sharp" { 0.15 + 0.65 * calc.abs(x) } else { 0.35 + 0.22 * x * x }
      (ox + x, y)
    })
    draw.line(..pts, stroke: 0.95pt + _blue)
    draw.content((ox, -0.5), text(size: 6.6pt, title))
  }
  panel(-0.7, [强凸但非光滑], "sharp")
  panel(0.9, [光滑但非强凸], "flat")
})

// ---------- 第 2 章：示意图 ----------
#let fig-op-inverse() = canvas(length: 0.9cm, {
  let panel(ox, title, mirror: false) = {
    draw.line((ox - 0.9, 0), (ox + 0.9, 0), stroke: 0.4pt + luma(120))
    draw.line((ox, -0.9), (ox, 0.9), stroke: 0.4pt + luma(120))
    if not mirror {
      let pts = range(0, 21).map(i => {
        let t = i / 20
        (ox - 0.55 + 1.1 * t, 0.75 * t * t * t - 0.2)
      })
      draw.line(..pts, stroke: 0.95pt + _blue)
    } else {
      let pts = range(0, 21).map(i => {
        let t = i / 20
        let y = -0.55 + 1.1 * t
        (ox - 0.2 + 0.75 * y * y * y, y)
      })
      draw.line(..pts, stroke: 0.95pt + _blue)
    }
    draw.content((ox, -1.15), text(size: 7pt, title))
  }
  panel(-0.95, [$gra bb(T)$])
  panel(0.95, [$gra bb(T)^(-1)$], mirror: true)
})

#let fig-heaviside() = canvas(length: 0.9cm, {
  let panel(ox, title, multi: false) = {
    draw.line((ox - 0.9, 0), (ox + 0.9, 0), stroke: 0.4pt + luma(120))
    draw.line((ox, -0.3), (ox, 1.0), stroke: 0.4pt + luma(120))
    if not multi {
      draw.line((ox - 0.75, 0), (ox, 0), stroke: 0.95pt + _blue)
      draw.line((ox, 0.7), (ox + 0.75, 0.7), stroke: 0.95pt + _blue)
      draw.circle((ox, 0), radius: 0.055, fill: _blue)
      draw.circle((ox, 0.7), radius: 0.055, fill: white, stroke: 0.8pt + _blue)
    } else {
      draw.line((ox - 0.75, 0), (ox, 0), stroke: 0.95pt + _blue)
      draw.line((ox, 0.7), (ox + 0.75, 0.7), stroke: 0.95pt + _blue)
      draw.line((ox, 0), (ox, 0.7), stroke: 0.95pt + _blue)
    }
    draw.content((ox, -0.65), text(size: 7pt, title))
  }
  panel(-0.95, [$gra u$], multi: false)
  panel(0.95, [$gra U$], multi: true)
})

#let fig-line-operators() = canvas(length: 0.82cm, {
  let mini(ox, oy, title, pts, extra: none) = {
    draw.line((ox - 0.55, oy), (ox + 0.55, oy), stroke: 0.35pt + luma(140))
    draw.line((ox, oy - 0.5), (ox, oy + 0.55), stroke: 0.35pt + luma(140))
    draw.line(..pts.map(p => (ox + p.at(0), oy + p.at(1))), stroke: 0.85pt + _blue)
    if extra != none { extra(ox, oy) }
    draw.content((ox, oy - 0.78), text(size: 6.1pt, title))
  }
  let wave = range(0, 17).map(i => {
    let x = -0.45 + 0.9 * i / 16
    (x, 0.28 * calc.sin(x * 9))
  })
  let inc = range(0, 17).map(i => {
    let x = -0.45 + 0.9 * i / 16
    (x, 0.28 * x + 0.05 * x * x * x)
  })
  let gap = range(0, 9).map(i => {
    let x = -0.45 + 0.35 * i / 8
    (x, 0.35 * x)
  }) + range(9, 17).map(i => {
    let x = 0.05 + 0.4 * (i - 8) / 8
    (x, 0.35 * x + 0.12)
  })
  let steep = range(0, 17).map(i => {
    let x = -0.4 + 0.8 * i / 16
    (x, 0.52 * calc.sinh(x * 2.2) / 2.2)
  })
  let flat = range(0, 17).map(i => {
    let x = -0.45 + 0.9 * i / 16
    (x, 0.12 * x * x * x + 0.02)
  })
  mini(-1.55, 0.95, [非单调], wave)
  mini(0.0, 0.95, [单调非极大], gap)
  mini(1.55, 0.95, [极大且单值], inc)
  mini(-1.55, -0.95, [极大且多值], inc, extra: (ox, oy) => {
    draw.line((ox - 0.1, oy - 0.3), (ox - 0.1, oy + 0.35), stroke: 0.85pt + _blue)
  })
  mini(0.0, -0.95, [强单调非 Lipschitz], steep)
  mini(1.55, -0.95, [Lipschitz 非强单调], flat)
})

#let fig-ex24() = canvas(length: 0.9cm, {
  draw.line((-1.2, 0), (1.4, 0), stroke: 0.4pt + luma(120))
  draw.line((0, -0.9), (0, 1.1), stroke: 0.4pt + luma(120))
  draw.line((0, -0.8), (0, 1.0), stroke: (paint: _red, thickness: 0.9pt, dash: "dashed"))
  draw.content((0.55, 0.85), text(size: 6.8pt, fill: _red)[$Fix bb(T)$])
  let pts = ((-0.8, 0.75), (-0.35, 0.58), (-0.12, 0.52), (-0.04, 0.51))
  for i in range(0, 3) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: 0.5pt + _blue, mark: (end: "stealth", scale: 0.35))
  }
  for (i, p) in pts.enumerate() {
    draw.circle(p, radius: 0.045, fill: _blue)
    draw.content((p.at(0) - 0.12, p.at(1) + 0.12), text(size: 5.8pt)[$x_#i$])
  }
})

#let fig-ex26() = canvas(length: 0.9cm, {
  draw.line((-1.1, 0), (1.4, 0), stroke: 0.4pt + luma(120))
  draw.line((0, -1.0), (0, 1.0), stroke: 0.4pt + luma(120))
  // 右半平面阴影
  draw.rect((0, -0.85), (1.1, 0.85), fill: _blue.lighten(88%), stroke: none)
  draw.circle((0.45, 0), radius: 0.45, fill: none, stroke: 0.8pt + _red)
  draw.circle((0.45, 0), radius: 0.035, fill: _red)
  draw.content((0.9, 0.95), text(size: 6.4pt)[$op("Re") z >= 0$])
  draw.content((0.15, -0.65), text(size: 6.4pt, fill: _red)[$(1+z)^(-1)$])
  draw.content((0.38, -0.12), text(size: 5.8pt)[$1/2$])
})

#let fig-averaged-classes() = canvas(length: 1.15cm, {
  draw.circle((-0.55, 0), radius: 0.62, fill: luma(242), stroke: 0.7pt + luma(120))
  draw.circle((-0.15, 0), radius: 0.48, fill: luma(230), stroke: 0.7pt + luma(120))
  draw.circle((0.22, 0), radius: 0.32, fill: luma(214), stroke: 0.7pt + luma(120))
  // 类别标签：分别置于各自圆的上方，用细引线指明所属圆
  draw.content((-1.12, 0.82), text(size: 7.2pt)[压缩])
  draw.content((-0.12, 0.82), text(size: 7.2pt)[平均])
  draw.content((0.78, 0.82), text(size: 7.2pt)[非扩张])
  let leader = 0.35pt + luma(160)
  draw.line((-1.02, 0.68), (-0.93, 0.49), stroke: leader)
  draw.line((-0.12, 0.68), (-0.12, 0.48), stroke: leader)
  draw.line((0.66, 0.68), (0.45, 0.22), stroke: leader)
  // 符号注释：分别置于各自圆的下方
  draw.content((-1.30, -0.78), text(size: 7pt)[$L < 1$])
  draw.content((-0.12, -0.78), text(size: 7pt)[$theta in (0, 1)$])
  draw.content((1.14, -0.66), text(size: 7pt)[1-Lipschitz])
  draw.line((-1.18, -0.66), (-1.02, -0.40), stroke: leader)
  draw.line((-0.12, -0.68), (-0.12, -0.48), stroke: leader)
  draw.line((0.94, -0.57), (0.50, -0.16), stroke: leader)
})

// ---------- 第 4 章：并行归约示意图 ----------
#let fig-reduction8() = canvas(length: 0.72cm, {
  draw.set-style(stroke: 0.6pt + luma(70))
  let lvl0 = (0, 1, 2, 3, 4, 5, 6, 7)
  // 第 1 层：8 个输入
  for i in lvl0 {
    draw.content((i * 1.15, 0), text(size: 6.2pt)[$x_#(i + 1)$])
  }
  // 第 2 层：4 个两两和
  for j in range(0, 4) {
    let x = j * 2.3 + 0.575
    draw.line((j * 2.3, 0.35), (x, 0.85), (j * 2.3 + 1.15, 0.35))
    draw.content((x, 1.12), text(size: 6.2pt)[$x_#(2 * j + 1) + x_#(2 * j + 2)$])
  }
  // 第 3 层：2 个和
  for j in range(0, 2) {
    let x = j * 4.6 + 1.725
    draw.line((j * 4.6 + 0.575, 1.45), (x, 1.95), (j * 4.6 + 2.875, 1.45))
    draw.content((x, 2.22), text(size: 6.2pt)[$x_#(4 * j + 1) + dots.c + x_#(4 * j + 4)$])
  }
  // 顶层
  draw.line((1.725, 2.55), (4.025, 3.05), (6.325, 2.55))
  draw.content((4.025, 3.32), text(size: 6.4pt)[$x_"sum"$])
  draw.content((9.4, 0.3), text(size: 5.8pt)[第 1 步])
  draw.content((9.4, 1.2), text(size: 5.8pt)[第 2 步])
  draw.content((9.4, 2.3), text(size: 5.8pt)[第 3 步])
})

#let fig-reduction40() = canvas(length: 0.72cm, {
  draw.set-style(stroke: 0.6pt + luma(70))
  // 四个块
  for j in range(0, 4) {
    draw.rect((j * 2.35, -0.35), (j * 2.35 + 1.55, 0.35), stroke: 0.6pt + luma(100), fill: luma(244))
    draw.content((j * 2.35 + 0.775, 0), text(size: 5.8pt)[$x_#(10 * j + 1) + dots.c + x_#(10 * j + 10)$])
  }
  // 归约到四项
  draw.line((2.35, 0.55), (2.35, 1.0), stroke: (paint: luma(90), thickness: 0.5pt, dash: "dashed"))
  draw.line((4.7, 0.55), (4.7, 1.0), stroke: (paint: luma(90), thickness: 0.5pt, dash: "dashed"))
  draw.line((7.05, 0.55), (7.05, 1.0), stroke: (paint: luma(90), thickness: 0.5pt, dash: "dashed"))
  // 两项
  draw.line((0.775, 1.0), (0.775, 1.35), (2.35, 1.85), (3.925, 1.35), (3.925, 1.0))
  draw.content((2.35, 2.08), text(size: 6pt)[$x_1 + dots.c + x_20$])
  draw.line((5.475, 1.0), (5.475, 1.35), (7.05, 1.85), (8.625, 1.35), (8.625, 1.0))
  draw.content((7.05, 2.08), text(size: 6pt)[$x_21 + dots.c + x_40$])
  // 顶层
  draw.line((2.35, 2.35), (4.7, 2.85), (7.05, 2.35))
  draw.content((4.7, 3.12), text(size: 6.4pt)[$x_"sum"$])
  draw.content((9.35, 0.0), text(size: 5.8pt)[第 1–9 步])
  draw.content((9.35, 1.45), text(size: 5.8pt)[第 10 步])
  draw.content((9.35, 2.6), text(size: 5.8pt)[第 11 步])
})

// 供后续各章调用的图函数将在相应章节中补充
#let fig-async-timeline() = canvas(length: 0.78cm, {
  draw.set-style(stroke: 0.55pt + luma(80))
  let rows = 5
  for r in range(0, rows) {
    let y = -r * 0.72
    draw.content((-0.35, y), text(size: 6pt)[块 #(r + 1)])
    draw.line((0.55, y), (7.2, y), stroke: 0.4pt + luma(180))
  }
  // 时间刻度
  for (i, lbl) in ("k-1", "k", "k+1", "k+2", "k+3").enumerate() {
    let x = 0.7 + i * 1.25
    draw.line((x, 0.45), (x, -3.05), stroke: (paint: luma(170), thickness: 0.35pt, dash: "dashed"))
    draw.content((x, 0.72), text(size: 5.6pt)[$#lbl$])
  }
  // 事件标注
  draw.rect((0.95, -0.1), (1.65, 0.1), fill: _blue.lighten(80%), stroke: 0.4pt + _blue)
  draw.content((1.3, 0), text(size: 5.4pt)[主体 2 写])
  draw.content((1.92, -0.25), text(size: 5.4pt)[$x_1^k$])
  draw.rect((0.7, -0.82), (1.45, -0.62), fill: _orange.lighten(80%), stroke: 0.4pt + _orange)
  draw.content((1.08, -0.72), text(size: 5.2pt)[主体 6 写])
  draw.content((1.92, -0.72), text(size: 5.4pt)[$x_2^k$])
  draw.content((3.1, -0.72), text(size: 5.2pt, fill: luma(140))[未定义])
  draw.content((3.1, -1.44), text(size: 5.4pt, fill: _blue)[$x_3^k$])
  draw.rect((2.55, -2.26), (3.35, -2.06), fill: _green.lighten(82%), stroke: 0.4pt + _green)
  draw.content((2.95, -2.16), text(size: 5.2pt)[主体 3 读])
  draw.content((3.95, -2.16), text(size: 5.4pt)[$x_4^k$])
  draw.content((2.45, -2.88), text(size: 5.4pt)[$x_5^k$])
  draw.rect((3.3, -2.98), (4.1, -2.78), fill: _red.lighten(82%), stroke: 0.4pt + _red)
  draw.content((3.7, -2.88), text(size: 5.2pt)[主体 5 写])
})

#let fig-inconsistent-read() = canvas(length: 0.72cm, {
  draw.set-style(stroke: 0.5pt + luma(100))
  let vals = (("y[1]", ("0", "1", "1", "1", "1")), ("y[2]", ("0", "0", "1", "1", "1")), ("y[3]", ("0", "0", "0", "1", "1")), ("y[4]", ("0", "0", "0", "0", "1")))
  for (r, row) in vals.enumerate() {
    let y = -r * 0.62
    draw.content((-0.35, y), text(size: 5.8pt)[$#row.at(0)$])
    for (c, v) in row.at(1).enumerate() {
      let x = c * 1.05
      draw.rect((x - 0.08, y - 0.22), (x + 0.92, y + 0.22), fill: if v == "1" { _blue.lighten(78%) } else { luma(244) }, stroke: 0.35pt + luma(180))
      draw.content((x + 0.42, y), text(size: 5.8pt)[#v])
    }
  }
  draw.content((0.42, 0.55), text(size: 5.6pt)[实际时间演化])
  // 读者箭头
  draw.line((0.42, 0.82), (2.9, 0.82), stroke: 0.4pt + luma(120), mark: (end: "stealth", scale: 0.35))
  draw.content((3.95, 0.82), text(size: 5.4pt)[主体 2 依次读 y[1], y[2], y[3], y[4]])
  draw.content((5.15, 0.42), text(size: 5.4pt)[得到 $y = [1, 1, 0, 1]$，未曾出现])
})

#let fig-inconsistent-write() = canvas(length: 0.72cm, {
  draw.set-style(stroke: 0.5pt + luma(100))
  let vals = (("y[1]", ("0", "1", "2", "2", "2", "2")), ("y[2]", ("0", "0", "0", "2", "1", "1")), ("y[3]", ("0", "0", "0", "0", "2", "1")))
  for (r, row) in vals.enumerate() {
    let y = -r * 0.62
    draw.content((-0.35, y), text(size: 5.8pt)[$#row.at(0)$])
    for (c, v) in row.at(1).enumerate() {
      let x = c * 1.0
      draw.rect((x - 0.08, y - 0.22), (x + 0.88, y + 0.22), fill: if v == "0" { luma(245) } else if v == "2" { _red.lighten(82%) } else { _blue.lighten(80%) }, stroke: 0.35pt + luma(180))
      draw.content((x + 0.4, y), text(size: 5.8pt)[#v])
    }
  }
  draw.content((0.42, 0.55), text(size: 5.6pt)[主体 1 与 2 并发写])
  draw.content((6.0, -0.62), anchor: "west", text(size: 5.4pt, fill: _red)[结果 $y=[2,1,1]$])
})

#let fig-spherical-triangle() = canvas(length: 0.85cm, {
  let R = 1.15
  draw.circle((0, 0), radius: R, stroke: 0.6pt + luma(90))
  let p1 = (R * calc.cos(25deg), R * calc.sin(25deg))
  let p2 = (R * calc.cos(75deg), R * calc.sin(75deg))
  let p3 = (R * calc.cos(135deg), R * calc.sin(135deg))
  draw.circle(p1, radius: 0.055, fill: _blue)
  draw.circle(p2, radius: 0.055, fill: _blue)
  draw.circle(p3, radius: 0.055, fill: _blue)
  draw.line((0, 0), p1, stroke: 0.45pt + luma(150))
  draw.line((0, 0), p2, stroke: 0.45pt + luma(150))
  draw.line((0, 0), p3, stroke: 0.45pt + luma(150))
  draw.line(p1, p2, stroke: 0.7pt + _red)
  draw.line(p2, p3, stroke: 0.7pt + _red)
  draw.line(p1, p3, stroke: 0.7pt + luma(110))
  draw.content((0.4, 0.3), text(size: 6pt)[$theta$])
  draw.content((0.05, 0.55), text(size: 6pt)[$phi$])
  draw.content((-0.45, 0.35), text(size: 6pt)[$psi$])
})
#let fig-chord() = canvas(length: 0.85cm, {
  draw.line((-0.2, 0), (1.5, 0), stroke: 0.4pt + luma(140))
  draw.line((0, -0.2), (0, 1.6), stroke: 0.4pt + luma(140))
  let p = (0.8, 1.2)
  let q = (0.8, 1.2)
  draw.circle(p, radius: 0.06, fill: _blue)
  draw.content((1.02, 1.2), text(size: 6.5pt)[$z$])
  draw.circle((0.8, -0.35), radius: 0.06, fill: _blue)
  draw.line((0.8, 1.2), (0.8, -0.35), stroke: 0.8pt + _red)
  draw.content((1.02, -0.35), text(size: 6.5pt)[$overline(z)$])
})
#let fig-arc() = canvas(length: 0.85cm, {
  let panel(ox, title, right: true) = {
    draw.line((ox - 0.9, 0), (ox + 0.9, 0), stroke: 0.4pt + luma(140))
    draw.line((ox, -0.8), (ox, 0.95), stroke: 0.4pt + luma(140))
    let p = (ox + 0.55, 0.55)
    let q = (ox + 0.55, -0.55)
    draw.circle(p, radius: 0.05, fill: _blue)
    draw.circle(q, radius: 0.05, fill: _blue)
    draw.content((ox + 0.78, 0.55), text(size: 6pt)[$z$])
    draw.content((ox + 0.78, -0.55), text(size: 6pt)[$overline(z)$])
    // 简单画右侧或左侧弧
    let pts = range(0, 13).map(i => {
      let t = i / 12
      let ang = if right { -60deg + 120deg * t } else { 120deg + 120deg * t }
      (ox + 0.55, 0.55)
    })
    if right {
      draw.line((ox + 0.55, 0.55), (ox + 0.55, -0.55), stroke: 0.7pt + _red)
      draw.content((ox + 0.18, 0.0), text(size: 5.5pt, fill: _red)[$op("Arc")_+$])
    } else {
      draw.line((ox + 0.55, 0.55), (ox + 0.55, -0.55), stroke: 0.7pt + _green)
      draw.content((ox - 0.25, 0.0), text(size: 5.5pt, fill: _green)[$op("Arc")_-$])
    }
    draw.content((ox, -1.0), text(size: 6.2pt, title))
  }
  panel(-0.8, [右弧性质], right: true)
  panel(0.9, [左弧性质], right: false)
})
#let fig-hahn-banach() = canvas(length: 0.85cm, {
  draw.set-style(stroke: 0.55pt + luma(100))
  draw.line((-0.2, 0), (3.2, 0), stroke: 0.4pt + luma(140))
  draw.line((0, -0.2), (0, 2.1), stroke: 0.4pt + luma(140))
  let fpts = range(0, 25).map(i => {
    let x = 0.15 + 2.8 * i / 24
    (x, 1.55 - 1.05 * calc.exp(-(x - 1.35) * (x - 1.35) * 1.6) + 0.18 * (x - 1.4) * (x - 1.4))
  })
  draw.line(..fpts, stroke: 1pt + _blue)
  draw.content((2.75, 1.75), text(size: 6.6pt, fill: _blue)[$f(x)$])
  // negative g curve
  let gpts = range(0, 25).map(i => {
    let x = 0.15 + 2.8 * i / 24
    (x, 0.25 + 0.12 * (x - 1.3) * (x - 1.3))
  })
  draw.line(..gpts, stroke: 1pt + _red)
  draw.content((2.75, 0.15), text(size: 6.6pt, fill: _red)[$-g(x)$])
  // affine sandwich line
  draw.line((0.15, 1.15), (2.95, 0.55), stroke: 0.9pt + _green)
  draw.content((2.35, 1.05), text(size: 6.6pt, fill: _green)[$a(x)$])
})
#let fig-parameter-server() = canvas(length: 0.85cm, {
  draw.set-style(stroke: 0.65pt + luma(70))
  draw.rect((-1.0, 0.75), (5.4, 1.35), fill: luma(238), stroke: 0.7pt + _blue, radius: 0.08)
  draw.content((2.2, 1.05), text(size: 7.2pt, fill: _blue)[参数服务器])
  for i in range(0, 4) {
    let x = -0.45 + i * 1.75
    draw.rect((x - 0.42, -1.05), (x + 0.42, -0.55), fill: luma(246), stroke: 0.7pt + luma(90), radius: 0.06)
    draw.content((x, -0.8), text(size: 6.4pt)[主体 #(i + 1)])
    draw.line((x, -0.52), (x, 0.72), stroke: 0.5pt + luma(120), mark: (end: "stealth", scale: 0.35))
    draw.line((x + 0.16, 0.72), (x + 0.16, -0.52), stroke: 0.5pt + luma(120), mark: (end: "stealth", scale: 0.35))
  }
  draw.content((4.55, -0.8), text(size: 6.4pt)[$dots.c$])
})
#let fig-decentralized() = canvas(length: 0.85cm, {
  draw.set-style(stroke: 0.65pt + luma(70))
  let pos = ((0.0, 1.6), (1.75, 1.15), (2.5, -0.1), (1.65, -1.15), (0.1, -0.65), (3.6, -0.75))
  let edges = ((0, 1), (0, 3), (1, 2), (2, 3), (3, 4), (3, 5))
  for (a, b) in edges {
    draw.line(pos.at(a), pos.at(b), stroke: 0.7pt + luma(100))
  }
  for (i, p) in pos.enumerate() {
    draw.circle(p, radius: 0.28, fill: _blue.lighten(82%), stroke: 0.7pt + _blue)
    draw.content(p, text(size: 6.4pt)[#(i + 1)])
  }
  for (i, p) in pos.enumerate() {
    draw.content((p.at(0), p.at(1) + 0.42), text(size: 5.6pt, fill: luma(100))[主体 #(i + 1)])
  }
})
#let fig-graph8() = canvas(length: 0.85cm, {
  draw.set-style(stroke: 0.6pt + luma(80))
  // 8 节点近似环形布局
  let pos = ((0.5, 1.25), (1.55, 1.45), (2.45, 0.95), (2.55, -0.1), (1.75, -0.85), (0.65, -0.75), (-0.1, -0.1), (0.05, 0.75))
  let edges = ((0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (7, 0), (1, 7), (2, 7), (1, 3), (1, 6), (2, 6), (0, 2), (0, 6), (3, 5), (4, 6))
  for (a, b) in edges {
    draw.line(pos.at(a), pos.at(b), stroke: 0.55pt + luma(110))
  }
  for (i, p) in pos.enumerate() {
    draw.circle(p, radius: 0.17, fill: _blue.lighten(82%), stroke: 0.6pt + _blue)
    draw.content(p, text(size: 5pt)[#(i + 1)])
  }
  draw.content((1.6, 1.95), text(size: 5.4pt)[最优对称权重标于边与节点上])
})
#let fig-spherical-triangle() = canvas(length: 0.85cm, {
  let R = 1.15
  draw.circle((0, 0), radius: R, stroke: 0.6pt + luma(90))
  let p1 = (R * calc.cos(25deg), R * calc.sin(25deg))
  let p2 = (R * calc.cos(75deg), R * calc.sin(75deg))
  let p3 = (R * calc.cos(135deg), R * calc.sin(135deg))
  draw.circle(p1, radius: 0.055, fill: _blue)
  draw.circle(p2, radius: 0.055, fill: _blue)
  draw.circle(p3, radius: 0.055, fill: _blue)
  draw.line((0, 0), p1, stroke: 0.45pt + luma(150))
  draw.line((0, 0), p2, stroke: 0.45pt + luma(150))
  draw.line((0, 0), p3, stroke: 0.45pt + luma(150))
  draw.line(p1, p2, stroke: 0.7pt + _red)
  draw.line(p2, p3, stroke: 0.7pt + _red)
  draw.line(p1, p3, stroke: 0.7pt + luma(110))
  draw.content((0.4, 0.3), text(size: 6pt)[$theta$])
  draw.content((0.05, 0.55), text(size: 6pt)[$phi$])
  draw.content((-0.45, 0.35), text(size: 6pt)[$psi$])
})
#let fig-chord() = canvas(length: 0.85cm, {
  draw.line((-0.2, 0), (1.5, 0), stroke: 0.4pt + luma(140))
  draw.line((0, -0.2), (0, 1.6), stroke: 0.4pt + luma(140))
  let p = (0.8, 1.2)
  let q = (0.8, 1.2)
  draw.circle(p, radius: 0.06, fill: _blue)
  draw.content((1.02, 1.2), text(size: 6.5pt)[$z$])
  draw.circle((0.8, -0.35), radius: 0.06, fill: _blue)
  draw.line((0.8, 1.2), (0.8, -0.35), stroke: 0.8pt + _red)
  draw.content((1.02, -0.35), text(size: 6.5pt)[$overline(z)$])
})
#let fig-arc() = canvas(length: 0.85cm, {
  let panel(ox, title, right: true) = {
    draw.line((ox - 0.9, 0), (ox + 0.9, 0), stroke: 0.4pt + luma(140))
    draw.line((ox, -0.8), (ox, 0.95), stroke: 0.4pt + luma(140))
    let p = (ox + 0.55, 0.55)
    let q = (ox + 0.55, -0.55)
    draw.circle(p, radius: 0.05, fill: _blue)
    draw.circle(q, radius: 0.05, fill: _blue)
    draw.content((ox + 0.78, 0.55), text(size: 6pt)[$z$])
    draw.content((ox + 0.78, -0.55), text(size: 6pt)[$overline(z)$])
    // 简单画右侧或左侧弧
    let pts = range(0, 13).map(i => {
      let t = i / 12
      let ang = if right { -60deg + 120deg * t } else { 120deg + 120deg * t }
      (ox + 0.55, 0.55)
    })
    if right {
      draw.line((ox + 0.55, 0.55), (ox + 0.55, -0.55), stroke: 0.7pt + _red)
      draw.content((ox + 0.18, 0.0), text(size: 5.5pt, fill: _red)[$op("Arc")_+$])
    } else {
      draw.line((ox + 0.55, 0.55), (ox + 0.55, -0.55), stroke: 0.7pt + _green)
      draw.content((ox - 0.25, 0.0), text(size: 5.5pt, fill: _green)[$op("Arc")_-$])
    }
    draw.content((ox, -1.0), text(size: 6.2pt, title))
  }
  panel(-0.8, [右弧性质], right: true)
  panel(0.9, [左弧性质], right: false)
})
#let fig-srg-regions() = canvas(length: 1.0cm, {
  let panel(ox, oy, title) = {
    draw.line((ox - 0.55, oy), (ox + 0.55, oy), stroke: 0.35pt + luma(150))
    draw.line((ox, oy - 0.55), (ox, oy + 0.55), stroke: 0.35pt + luma(150))
    // 虚线圆：定理 27 给出的 G(N_theta) 范围
    draw.circle((ox, oy), radius: 0.36, stroke: (paint: _red, thickness: 0.55pt, dash: "dashed"))
    // 蓝填充区域：G(N_theta1 N_theta2)
    draw.circle((ox + 0.05, oy), radius: 0.28, fill: _blue.lighten(80%), stroke: 0.4pt + _blue)
    draw.content((ox, oy - 0.62), text(size: 5.8pt, title))
  }
  panel(-1.0, 1.60, [$theta_1=2\/3, theta_2=1\/4$])
  panel(1.0, 1.60, [$theta_1=1\/4, theta_2=3\/4$])
  panel(-1.0, 0.40, [$theta_1=2\/3, theta_2=3\/4$])
  panel(1.0, 0.40, [$theta_1=theta_2=1\/4$])
  panel(-1.0, -0.80, [$theta_1=theta_2=1\/2$])
  panel(1.0, -0.80, [$theta_1=theta_2=3\/4$])
})

// ---------- 第 13 章补充图 ----------
#let fig-inversion-disk() = canvas(length: 0.78cm, {
  let panel(ox, inv: false) = {
    draw.line((ox - 1.0, 0), (ox + 1.0, 0), stroke: 0.4pt + luma(140))
    draw.line((ox, -0.7), (ox, 0.8), stroke: 0.4pt + luma(140))
    draw.circle((ox + 0.55, 0), radius: 0.42, fill: if inv { luma(246) } else { luma(238) }, stroke: 0.7pt + if inv { _red } else { _blue })
    draw.circle((ox + 0.55, 0), radius: 0.045, fill: if inv { _red } else { _blue })
    draw.content((ox + 0.55, -0.62), text(size: 5.5pt)[$#(if inv { "x^(-1)" } else { "x" })$])
    draw.content((ox + 0.98, 0.15), text(size: 5.5pt)[$#(if inv { "y^(-1)" } else { "y" })$])
  }
  panel(-0.65)
  panel(1.1, inv: true)
})

#let fig-inversion-pairs() = canvas(length: 0.78cm, {
  for k in range(0, 3) {
    let ox = -0.8 + k * 1.45
    draw.line((ox - 0.5, 0), (ox + 0.5, 0), stroke: 0.4pt + luma(140))
    draw.line((ox, -0.55), (ox, 0.65), stroke: 0.4pt + luma(140))
    draw.circle((ox + 0.15, 0), radius: 0.05, fill: _blue)
    draw.circle((ox + 0.35, 0), radius: 0.05, fill: _blue)
    draw.circle((ox - 0.25, 0), radius: 0.05, fill: _red)
    draw.circle((ox - 0.4, 0), radius: 0.05, fill: _red)
    draw.content((ox, -0.75), text(size: 5.2pt)[情形 #(k + 1)])
  }
})

#let fig-srg-ex13-3() = canvas(length: 0.78cm, {
  let panel(ox, title, kind) = {
    draw.line((ox - 0.8, 0), (ox + 0.8, 0), stroke: 0.35pt + luma(150))
    draw.line((ox, -0.65), (ox, 0.75), stroke: 0.35pt + luma(150))
    if kind == "proj" {
      draw.line((ox, 0), (ox + 0.62, 0), stroke: 1.1pt + _blue)
    } else if kind == "rot" {
      draw.circle((ox, 0.45), radius: 0.04, fill: _blue)
      draw.circle((ox, -0.45), radius: 0.04, fill: _blue)
      draw.content((ox + 0.18, 0.45), text(size: 6pt)[$i$])
      draw.content((ox + 0.18, -0.45), text(size: 6pt)[$-i$])
    } else if kind == "half" {
      draw.rect((ox, -0.55), (ox + 0.75, 0.65), fill: _blue.lighten(85%), stroke: none)
      draw.line((ox, -0.55), (ox, 0.65), stroke: 0.7pt + _blue)
      draw.circle((ox, 0), radius: 0.04, fill: _blue)
    } else {
      for (i, v) in ("1", "2", "3").enumerate() {
        draw.circle((ox + 0.2 + i * 0.25, 0), radius: 0.04, fill: _red)
        draw.content((ox + 0.2 + i * 0.25, -0.24), text(size: 5.2pt)[$#v$])
      }
    }
    draw.content((ox, -0.95), text(size: 5.4pt, title))
  }
  panel(-1.5, [$cal(G)(Pi_L)$], "proj")
  panel(-0.3, [$cal(G)(bb(A))$], "rot")
  panel(0.9, [$cal(G)(partial norm(dot))$], "half")
  panel(2.1, [$cal(G)(bb(B))$], "diag")
})

#let fig-srg-normal() = canvas(length: 0.78cm, {
  draw.line((-1.5, 0), (1.7, 0), stroke: 0.45pt + luma(130))
  for (lbl, x) in (($lambda_1$, -1.2), ($lambda_2$, -0.75), ($lambda_3$, -0.25), ($lambda_4$, 0.25), ($lambda_5$, 0.75), ($lambda_6$, 1.3)) {
    draw.circle((x, 0), radius: 0.045, fill: _blue)
    draw.content((x, -0.28), text(size: 5.4pt)[#lbl])
  }
})
