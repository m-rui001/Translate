// 本书图 3.1、3.2、3.3、5.1、7.1、7.2、9.2 的 CeTZ / Typst 重绘。
// 仅保留图 9.1 为原始位图。

#import "@preview/cetz:0.5.3": canvas, draw

#let fig-font = ("Times New Roman", "Noto Serif SC")
#let ink = rgb("#1f1f1f")

// ---- 基础几何与绘图辅助 ----

// 椭圆上朝向 t 的边界点
#let ell-pt(c, t, rx, ry) = {
  let dx = t.at(0) - c.at(0)
  let dy = t.at(1) - c.at(1)
  let k = 1 / calc.sqrt((dx / rx) * (dx / rx) + (dy / ry) * (dy / ry))
  (c.at(0) + dx * k, c.at(1) + dy * k)
}

// 矩形上朝向 t 的边界点
#let rect-pt(c, t, hw, hh) = {
  let dx = t.at(0) - c.at(0)
  let dy = t.at(1) - c.at(1)
  let kx = if dx == 0 { 1e9 } else { hw / calc.abs(dx) }
  let ky = if dy == 0 { 1e9 } else { hh / calc.abs(dy) }
  let k = calc.min(kx, ky)
  (c.at(0) + dx * k, c.at(1) + dy * k)
}

#let tLabel(pos, body, size: 8pt, weight: "regular", fill: ink, anchor: none) = {
  draw.content(
    pos,
    text(font: fig-font, size: size, weight: weight, fill: fill, body),
    anchor: anchor,
  )
}

#let dbl-line(a, b, paint: ink, w: 0.58pt, scale: 0.7) = {
  draw.line(
    a,
    b,
    stroke: (paint: paint, thickness: w),
    mark: (start: ">", end: ">", fill: paint, scale: scale),
  )
}

#let subject-node(c, rx: 0.55, ry: 0.66, fill: white, size: 6.3pt) = {
  draw.circle(c, radius: (rx, ry), fill: fill, stroke: (paint: ink, thickness: 0.65pt))
  draw.content(
    c,
    text(font: fig-font, size: size, [法律#linebreak()主体]),
  )
}

// ---- 图 3.1 绝对权与相对权 ----
#let fig3-1() = canvas({
  import draw: *
  let gray = rgb("#9e9e9e")
  let nodefill = rgb("#d9d9d9")
  let boxfill = rgb("#d1d1d1")
  let rx = 0.48
  let ry = 0.58

  // 左右分栏竖线
  line((7.56, 0.02), (7.56, 8.42), stroke: (paint: rgb("#737373"), thickness: 0.5pt))

  // 左栏：绝对权——中心主体与周围所有主体互负不干涉义务
  let c = (3.63, 4.71)
  let outer = ((3.14, 7.19), (0.84, 5.82), (5.82, 6.07), (0.46, 3.30), (4.40, 2.61))
  let lo = (6.62, 3.82)
  for p in outer {
    dbl-line(ell-pt(p, c, rx, ry), ell-pt(c, p, rx, ry), paint: ink, w: 0.6pt, scale: 0.68)
  }
  line(
    ell-pt(c, lo, rx, ry),
    rect-pt(lo, c, 0.575, 0.26),
    stroke: (paint: gray, thickness: 0.55pt),
    mark: (end: ">", fill: gray, scale: 0.65),
  )
  rect((lo.at(0) - 0.575, lo.at(1) - 0.26), (lo.at(0) + 0.575, lo.at(1) + 0.26), fill: boxfill, stroke: (paint: ink, thickness: 0.55pt))
  tLabel(lo, [法律客体], size: 6pt)
  subject-node(c, rx: rx, ry: ry, fill: white, size: 6.3pt)
  for p in outer {
    subject-node(p, rx: rx, ry: ry, fill: nodefill, size: 6.3pt)
  }

  // 右栏：相对权——仅存在于特定主体之间
  let rnodes = (
    ((9.19, 7.86), nodefill),
    ((11.68, 6.47), nodefill),
    ((13.88, 7.19), nodefill),
    ((10.42, 5.29), white),
    ((13.72, 5.29), white),
    ((9.82, 3.16), nodefill),
  )
  let ml = rnodes.at(3).at(0)
  let mr = rnodes.at(4).at(0)
  dbl-line(ell-pt(ml, mr, rx, ry), ell-pt(mr, ml, rx, ry), paint: ink, w: 0.6pt, scale: 0.68)
  let lo2 = (12.24, 3.44)
  rect((lo2.at(0) - 0.575, lo2.at(1) - 0.26), (lo2.at(0) + 0.575, lo2.at(1) + 0.26), fill: boxfill, stroke: (paint: ink, thickness: 0.55pt))
  tLabel(lo2, [法律客体], size: 6pt)
  for item in rnodes {
    subject-node(item.at(0), rx: rx, ry: ry, fill: item.at(1), size: 6.3pt)
  }

  // 图内说明框
  let box-text(body) = block(width: 4.9cm, {
    set par(first-line-indent: 0em, leading: 0.62em, spacing: 0.35em, justify: false)
    set text(font: fig-font, size: 8pt, fill: ink)
    body
  })
  rect((0.79, 0.05), (6.44, 1.65), stroke: (paint: rgb("#8c8c8c"), thickness: 0.45pt))
  content(((0.79 + 6.44) / 2, (0.05 + 1.65) / 2), box-text([
    *绝对权：*#linebreak()所有法律主体均负#linebreak()有不干涉义务
  ]))
  rect((8.72, 0.05), (14.36, 1.65), stroke: (paint: rgb("#8c8c8c"), thickness: 0.45pt))
  content(((8.72 + 14.36) / 2, (0.05 + 1.65) / 2), box-text([
    *相对权：*#linebreak()仅存在于#linebreak()特定法律主体之间
  ]))
})

// ---- 图 3.2 作为法律关系架构的公法 ----
#let fig3-2() = canvas({
  import draw: *
  let gray = rgb("#9e9e9e")
  let rx = 0.55
  let ry = 0.66

  // 坐标按原图比例缩放：国家在上方，九个法律主体环绕并位于其下方
  let pts = (
    (0.64, 5.06),   // 左上
    (3.40, 4.71),   // 上中偏左
    (1.66, 3.20),   // 左中
    (5.14, 2.96),   // 中左
    (8.15, 2.59),   // 中央
    (11.39, 3.05),  // 中右
    (14.59, 2.35),  // 最右
    (5.74, 0.68),   // 下中偏左
    (11.19, 0.97),  // 下中偏右
  )
  let state-c = (7.38, 6.43)
  let shw = 0.94
  let shh = 0.48

  // 公民之间的灰色双向连线（忠实保留原图所示连线）
  let gray-edges = (
    (0, 2), (0, 1), (0, 3), (0, 4), (2, 3), (3, 4), (3, 7),
    (2, 7), (8, 7), (4, 7), (4, 5), (3, 8), (7, 5), (2, 8),
    (7, 6), (6, 8), (5, 6),
  )
  for (i, j) in gray-edges {
    let p = pts.at(i)
    let q = pts.at(j)
    dbl-line(ell-pt(p, q, rx, ry), ell-pt(q, p, rx, ry), paint: gray, w: 0.55pt, scale: 0.66)
  }

  // 国家与每个法律主体之间的黑色双向箭头
  for p in pts {
    dbl-line(ell-pt(p, state-c, rx, ry), rect-pt(state-c, p, shw, shh), paint: ink, w: 0.6pt, scale: 0.68)
  }
  // 原图中，国家与中央法律主体之间另有一条并列箭线
  dbl-line((7.10, 5.95), (8.42, 3.165), paint: ink, w: 0.6pt, scale: 0.68)

  // 国家框
  rect(
    (state-c.at(0) - shw, state-c.at(1) - shh),
    (state-c.at(0) + shw, state-c.at(1) + shh),
    fill: white,
    stroke: (paint: ink, thickness: 0.7pt),
  )
  tLabel(state-c, [国家], size: 9pt)

  // 九个法律主体
  for p in pts {
    subject-node(p, rx: rx, ry: ry, fill: white, size: 6.3pt)
  }

  // 图内说明
  content(
    (7.55, -0.92),
    block(width: 11.5cm, align(center, text(font: fig-font, size: 8.2pt, fill: ink)[
      公法在所有公民之间创设了公共权威的法律关系，#linebreak()公民因此也彼此处于法律关系之中。
    ])),
  )
  content(
    (7.55, -1.52),
    text(font: fig-font, size: 7pt, fill: rgb("#6b6b6b"))[（注：所有法律主体之间均应以灰线相连）],
  )
})

// ---- 图 3.3 不法行为与犯罪行为 ----
#let fig3-3() = canvas({
  import draw: *
  circle((0, 0), radius: (5.36, 4.53), stroke: (paint: ink, thickness: 0.9pt))
  circle((-0.24, -2.92), radius: (1.65, 1.45), stroke: (paint: ink, thickness: 0.9pt))

  let lx = -3.21
  tLabel((lx, 1.45), [*不法行为：*], size: 8.8pt, anchor: "west")
  tLabel((lx, 0.89), [— 侵权], size: 8.8pt, anchor: "west")
  tLabel((lx, 0.33), [— 违约], size: 8.8pt, anchor: "west")
  tLabel((lx, -0.23), [— 违反行政法], size: 8.8pt, anchor: "west")

  tLabel(
    (-0.24, -2.92),
    block(width: 2.5cm, align(center, text(font: fig-font, size: 7.8pt, fill: ink)[
      被犯罪化的#linebreak()行为
    ])),
  )
})

// ---- 图 5.1 隐私权与数据保护基本权利的维恩图 ----
#let fig5-1() = canvas({
  import draw: *
  circle((0, 0), radius: (4.92, 2.55), stroke: (paint: ink, thickness: 0.9pt))
  circle((1.77, 1.76), radius: (4.48, 2.38), stroke: (paint: ink, thickness: 0.9pt))
  tLabel((-2.13, -0.45), [隐私权], size: 9.5pt)
  tLabel((2.73, 2.83), [数据保护], size: 9.5pt)
})

// ---- 图 7.1 / 7.2 共用：CC 条件图标 ----
#let cc-glyph(kind, color: black, s: 1.0, w: 1.2pt, at: (0, 0)) = {
  let (ox, oy) = at
  let p(x, y) = (ox + x * s, oy + y * s)
  if kind == "by" {
    // 人形：头部 + 肩部
    draw.circle(p(0, 0.10), radius: 0.075 * s, fill: color, stroke: none)
    draw.circle(p(0, -0.13), radius: (0.19 * s, 0.13 * s), fill: color, stroke: none)
  } else if kind == "sa" {
    // 环形箭头
    draw.arc(
      p(0, 0),
      start: 35deg,
      delta: 290deg,
      radius: 0.21 * s,
      stroke: (paint: color, thickness: w),
      mark: (end: ">", fill: color, scale: 0.5 * s),
    )
  } else if kind == "nc" {
    // 货币符号加斜线
    draw.content(p(0, 0), text(font: "Times New Roman", weight: "bold", size: 10pt * s, fill: color)[\$])
    draw.line(p(-0.22, -0.22), p(0.22, 0.22), stroke: (paint: color, thickness: w))
  } else if kind == "nd" {
    // 等号
    draw.line(p(-0.18, 0.06), p(0.18, 0.06), stroke: (paint: color, thickness: w * 1.25))
    draw.line(p(-0.18, -0.06), p(0.18, -0.06), stroke: (paint: color, thickness: w * 1.25))
  }
}

#let cc-row-icon(kind) = canvas({
  import draw: *
  circle((0, 0), radius: 0.36, fill: none, stroke: (paint: ink, thickness: 1.35pt))
  cc-glyph(kind, color: ink, s: 1.0, w: 1.25pt)
})

#let cc-badge(conds) = canvas({
  import draw: *
  let badge-ink = rgb("#333333")
  if conds.len() == 0 {
    rect((-0.50, -0.25), (0.50, 0.25), radius: 0.07, fill: badge-ink, stroke: none)
    content((0, 0), text(font: fig-font, size: 6.8pt, weight: "bold", fill: white)[CC0])
  } else {
    let hw = 0.38 + 0.18 * (conds.len() - 1)
    rect((-hw, -0.26), (hw, 0.26), radius: 0.07, fill: badge-ink, stroke: none)
    let ccx = -hw + 0.21
    circle((ccx, 0), radius: 0.115, fill: none, stroke: (paint: white, thickness: 0.55pt))
    content((ccx, 0), text(font: fig-font, size: 3.8pt, weight: "bold", fill: white)[CC])
    for (i, k) in conds.enumerate() {
      cc-glyph(k, color: white, s: 0.5, w: 0.55pt, at: (-hw + 0.54 + 0.36 * i, 0))
    }
  }
})

// ---- 图 7.1 知识共享许可条件 ----
#let fig7-1() = {
  let rows = (
    ("by", [署名（BY）], [允许他人复制、分发、展示和表演作品及其演绎作品，前提是按作者要求的方式署名。]),
    ("sa", [相同方式共享（SA）], [允许他人分发演绎作品，但须采用与本作品相同的许可协议。]),
    ("nc", [非商业性使用（NC）], [允许他人复制、分发、展示和表演作品及其演绎作品，但仅限于非商业目的。]),
    ("nd", [禁止演绎（ND）], [允许他人复制、分发、展示和表演作品的原样副本，但不得创作演绎作品。]),
  )
  let cells = ()
  for (kind, title, desc) in rows {
    cells += (
      cc-row-icon(kind),
      block({
        set par(first-line-indent: 0em, leading: 0.62em, spacing: 0.18em, justify: true)
        set text(font: fig-font, size: 8.8pt, fill: ink)
        text(weight: "bold", size: 9.2pt, title)
        linebreak()
        desc
      }),
    )
  }
  set text(font: fig-font, fill: ink)
  block(width: 100%, {
    grid(
      columns: (1.5cm, 1fr),
      column-gutter: 0.8em,
      row-gutter: 0.85em,
      align: (center + horizon, left + horizon),
      ..cells,
    )
  })
}

// ---- 图 7.2 许可类型表 ----
#let fig7-2() = {
  let rows = (
    ((), [全球范围内无限制地释放内容], [CC0], true, true, true),
    (("by",), [仅署名], [BY], true, true, true),
    (("by", "sa"), [署名 + 相同方式共享], [BY-SA], true, true, true),
    (("by", "nc"), [署名 + 非商业性使用], [BY-NC], false, true, false),
    (("by", "nd"), [署名 + 禁止演绎], [BY-ND], false, false, true),
    (("by", "nc", "sa"), [署名 + 非商业性使用 + 相同方式共享], [BY-NC-SA], false, true, false),
    (("by", "nc", "nd"), [署名 + 非商业性使用 + 禁止演绎], [BY-NC-ND], false, false, false),
  )
  let yn(v) = if v { [是] } else { [否] }
  let bg(v) = if v { rgb("#f4f4f4") } else { rgb("#c9c9c9") }
  let hdr = rgb("#e6e6e6")
  let body-cells = ()
  for (conds, desc, acr, fcw, remix, comm) in rows {
    body-cells += (
      table.cell(fill: none, align: center + horizon, inset: (x: 3pt, y: 4.5pt))[#cc-badge(conds)],
      table.cell(fill: none, align: left + horizon, inset: (x: 4pt, y: 4.5pt))[#desc],
      table.cell(fill: none, align: center + horizon)[#acr],
      table.cell(fill: bg(fcw), align: center + horizon)[#yn(fcw)],
      table.cell(fill: bg(remix), align: center + horizon)[#yn(remix)],
      table.cell(fill: bg(comm), align: center + horizon)[#yn(comm)],
    )
  }
  set text(font: fig-font, size: 8.3pt, fill: ink)
  block(width: 100%, {
    table(
      columns: (2.55cm, 1fr, 2.05cm, 2.15cm, 1.75cm, 1.9cm),
      stroke: (paint: rgb("#404040"), thickness: 0.45pt),
      inset: (x: 4pt, y: 4.5pt),
      align: (center + horizon, left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
      table.header(
        table.cell(fill: hdr)[图标],
        table.cell(fill: hdr)[说明],
        table.cell(fill: hdr)[缩写],
        table.cell(fill: hdr)[自由文化作品],
        table.cell(fill: hdr)[混编文化],
        table.cell(fill: hdr)[商业使用],
      ),
      ..body-cells,
    )
  })
}

// ---- 图 9.2 代理关系 ----
#let fig9-2() = canvas({
  import draw: *
  let light = rgb("#e3e3e3")
  let dark = rgb("#a9a9a9")

  // 三个矩形框：本人（左上）、代理人（左下）、第三人（右下）
  let principal = (0, 6.26, 3.8, 7.98)   // x0, y0, x1, y1
  let agent = (0, 0, 3.8, 1.71)
  let third = (9.72, 0, 13.52, 1.71)
  let draw-box(x0, y0, x1, y1, fill, label) = {
    rect((x0, y0), (x1, y1), fill: fill, stroke: (paint: ink, thickness: 0.65pt))
    content(((x0 + x1) / 2, (y0 + y1) / 2), text(font: fig-font, size: 9pt, fill: ink, label))
  }

  // 实际授权：本人 -> 代理人（实线）
  line(
    (1.81, 6.26),
    (1.81, 1.71),
    stroke: (paint: ink, thickness: 0.6pt),
    mark: (end: ">", fill: ink, scale: 0.75),
  )
  // 代理人 -> 第三人（实线）
  line(
    (3.8, 0.86),
    (9.72, 0.86),
    stroke: (paint: ink, thickness: 0.6pt),
    mark: (end: ">", fill: ink, scale: 0.75),
  )
  // 表见授权：本人 -> 第三人（虚线）
  line(
    (3.8, 7.12),
    (11.94, 1.71),
    stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"),
    mark: (end: ">", fill: ink, scale: 0.75),
  )

  draw-box(principal.at(0), principal.at(1), principal.at(2), principal.at(3), dark, [本人])
  draw-box(agent.at(0), agent.at(1), agent.at(2), agent.at(3), light, [代理人])
  draw-box(third.at(0), third.at(1), third.at(2), third.at(3), dark, [第三人])

  tLabel(
    (0.80, 4.02),
    block(width: 1.5cm, align(center, text(font: fig-font, size: 7.5pt, fill: ink)[
      实际授权：#linebreak()明示或默示
    ])),
  )
  tLabel((8.15, 5.33), [表见授权], size: 8pt)
})
