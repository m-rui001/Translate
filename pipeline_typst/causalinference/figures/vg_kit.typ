// ============================================================
//  causal inference 图件绘图工具箱（CeTZ 0.5.3）
//  坐标一律沿用原图像素（左上原点、y 向下），按原图比例自适应字号；
//  所有图均由显式节点/连线数据手写绘制，不做自动描摹。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = luma(15)
#let _stroke = (paint: ink, thickness: 0.75pt)
#let _arrow = (mark: (end: "stealth", scale: 0.55, fill: ink))
#let _arrow-both = (mark: (start: "stealth", end: "stealth", scale: 0.55, fill: ink))

// 通用 DAG 页面：nodes = ((id, x, y, label), ...)
// edges = ((from, to, kind, bend), ...)；kind: "->" "-" "both" "dash" "thick" "arc+"/"arc-"/"dash+"/"dash-"
// boxes = ((id, padx, pady), ...) 画出选择框；texts = ((x, y, content, size), ...) 额外标注。
#let dag-page(W, H, wcm, nodes: (), edges: (), boxes: (), texts: (), xoffset: 0, fs: none) = {
  let base = if fs == none { calc.min(12, calc.max(5, 3400 / W)) * wcm / 8.52 } else { fs }
  set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
  set text(font: ("Times New Roman", "Noto Serif SC"), size: base * 1pt, lang: "zh", region: "cn")
  let u = wcm * 1cm / W
  let P(x, y) = ((x - xoffset) * u, (H - y) * u)
  context canvas({
    draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
    let pos = (:)
    for n in nodes { pos.insert(n.at(0), (n.at(1), n.at(2))) }
    let gap = base * 2.66 * 0.62
    let a_scale = 0.55 + base * 0.012
    // 选择框（先画，位于文字与箭头之下）
    for b in boxes {
      let (id, px, py) = b
      let p = pos.at(id)
      let hw = 0.50 * base * 2.6 + if px != none { px } else { 0 }
      // 用原图比例近似半宽：单字符约 0.55em，按 1pt=2.66px 换算
      let wv = (if id.len() <= 1 { 0.55 } else { 0.55 * id.len() }) * base * 2.66 + 8
      let hv = base * 2.66 * 0.72 + 4
      draw.rect(
        P(p.at(0) - wv, p.at(1) + hv),
        P(p.at(0) + wv, p.at(1) - hv),
        stroke: 0.7pt + ink, fill: white,
      )
    }
    // 连线
    for e in edges {
      let a = e.at(0); let b = e.at(1)
      let kind = if e.len() > 2 { e.at(2) } else { "->" }
      let bend = if e.len() > 3 { e.at(3) } else { 0.34 }
      let p1 = pos.at(a); let p2 = pos.at(b)
      let x1 = p1.at(0); let y1 = p1.at(1); let x2 = p2.at(0); let y2 = p2.at(1)
      let dx = x2 - x1; let dy = y2 - y1
      let L = calc.sqrt(dx * dx + dy * dy)
      if L == 0 { continue }
      let ux = dx / L; let uy = dy / L
      // 针对弧线在端点外再留一点距离
      let g = if kind.starts-with("arc") or kind.starts-with("dash+") or kind.starts-with("dash-") { gap * 0.85 } else { gap }
      let sx = x1 + ux * g; let sy = y1 + uy * g
      let tx = x2 - ux * g; let ty = y2 - uy * g
      let st = _stroke
      let mk = (mark: (end: "stealth", scale: a_scale, fill: ink))
      if kind == "-" { mk = (mark: none) }
      if kind == "both" { mk = (mark: (start: "stealth", end: "stealth", scale: a_scale, fill: ink)) }
      if kind == "thick" { st = (paint: ink, thickness: 1.25pt) }
      if kind == "dash" or kind == "dash+" or kind == "dash-" {
        st = (paint: ink, thickness: 0.75pt, dash: "dashed")
      }
      if kind == "arc+" or kind == "arc-" or kind == "dash+" or kind == "dash-" {
        let sgn = if kind == "arc+" or kind == "dash+" { 1 } else { -1 }
        let off = bend * L * sgn
        let nx = dy / L; let ny = -dx / L
        let c1x = sx + dx * 0.28 + nx * off
        let c1y = sy + dy * 0.28 + ny * off
        let c2x = tx - dx * 0.28 + nx * off
        let c2y = ty - dy * 0.28 + ny * off
        draw.bezier(
          P(sx, sy), P(tx, ty), P(c1x, c1y), P(c2x, c2y),
          stroke: st, ..mk,
        )
      } else {
        draw.line(P(sx, sy), P(tx, ty), stroke: st, ..mk)
      }
    }
    // 节点文字（最后画，保持清晰）
    for n in nodes {
      let (id, x, y, lab) = n
      draw.content(P(x, y), text(size: base * 1pt, weight: "regular", lab), anchor: "center")
    }
    // 额外标注（通常用于图内小字、边标签）
    for t in texts {
      let (x, y, lab, sz) = t
      draw.content(P(x, y), text(size: (if sz == none { base } else { sz }) * 1pt, lab), anchor: "center")
    }
  })
}

// 手工图元页：body 接收 P、u、base 等工具，用于树图/曲线图等非标准 DAG
#let raw-page(W, H, wcm, body) = {
  let base = calc.min(12, calc.max(5, 3400 / W)) * wcm / 8.52
  set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
  set text(font: ("Times New Roman", "Noto Serif SC"), size: base * 1pt, lang: "zh", region: "cn")
  let u = wcm * 1cm / W
  let P(x, y) = (x * u, (H - y) * u)
  context canvas({
    draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
    body(draw, P, base, u)
  })
}

// ============================================================
//  坐标图页面：box 为绘图区像素框（左、上、右、下）；
//  xr/yr 为坐标范围；xticks/yticks 为 (数值, 标签) 数组。
//  body 接收 (draw, Q, P, base)，其中 Q(x, y) 把数据坐标映射到页面坐标。
// ============================================================
#let plot-page(W, H, wcm, box, xr, yr, xticks: (), yticks: (), xlabel: none, ylabel: none, body) = {
  let base = calc.min(12, calc.max(5, 3400 / W)) * wcm / 8.52
  set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
  set text(font: ("Times New Roman", "Noto Serif SC"), size: base * 1pt, lang: "zh", region: "cn")
  let u = wcm * 1cm / W
  let P(x, y) = (x * u, (H - y) * u)
  context canvas({
    draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
    let (bx0, by0, bx1, by1) = box
    // 坐标轴
    draw.line(P(bx0, by1), P(bx1, by1), stroke: _stroke)
    draw.line(P(bx0, by0), P(bx0, by1), stroke: _stroke)
    // 数据坐标 -> 页面坐标
    let Q(x, y) = P(
      bx0 + (x - xr.at(0)) / (xr.at(1) - xr.at(0)) * (bx1 - bx0),
      by1 - (y - yr.at(0)) / (yr.at(1) - yr.at(0)) * (by1 - by0),
    )
    // 刻度与刻度标签
    for t in xticks {
      let (v, lab) = t
      let p = Q(v, yr.at(0))
      draw.line((p.at(0), p.at(1)), (p.at(0), p.at(1) - base * 0.55 * u), stroke: _stroke)
      draw.content((p.at(0), p.at(1) + base * 0.95 * u), text(size: base * 0.82 * 1pt, lab), anchor: "center")
    }
    for t in yticks {
      let (v, lab) = t
      let p = Q(xr.at(0), v)
      draw.line((p.at(0), p.at(1)), (p.at(0) - base * 0.55 * u, p.at(1)), stroke: _stroke)
      draw.content((p.at(0) - base * 0.95 * u, p.at(1)), text(size: base * 0.82 * 1pt, lab), anchor: "center")
    }
    if xlabel != none {
      draw.content(P((bx0 + bx1) / 2, by1 + base * 2.25 * 2.66), text(size: base * 0.95 * 1pt, xlabel), anchor: "center")
    }
    if ylabel != none {
      draw.content(P(bx0 - base * 2.35 * 2.66, (by0 + by1) / 2), text(size: base * 0.95 * 1pt, ylabel), anchor: "center")
    }
    body(draw, Q, P, base)
  })
}

// 圆形分支节点：圆内由两条弦分成上/下两块标签区（书中的树图节点样式）
#let tree-node(draw, P, base, x, y, r, top, bot) = {
  let rl = P(x + r, y).at(0) - P(x, y).at(0)
  draw.circle(P(x, y), radius: rl, fill: white, stroke: _stroke)
  // 两条弦：左中点到右上/右下，形成中间空带
  draw.line(P(x - r * 0.96, y + r * 0.06), P(x + r * 0.92, y - r * 0.36), stroke: _stroke)
  draw.line(P(x - r * 0.96, y + r * 0.06), P(x + r * 0.92, y + r * 0.42), stroke: _stroke)
  draw.content(P(x - r * 0.05, y - r * 0.44), text(size: base * 0.86 * 1pt, top), anchor: "center")
  draw.content(P(x - r * 0.05, y + r * 0.56), text(size: base * 0.86 * 1pt, bot), anchor: "center")
}
