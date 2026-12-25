// ============================================================
// 图 39-5：十组场景的代理几何与光线束示意（849×471 像素）
// 2 行 × 5 列透视线框面板：(a) Autoshop … (j) Workshop；
// 灰色半透明面片 + 黑色光线束（矢量示意近似），底部绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 471pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(215, 215, 215)

// 倾斜面板外形（左上/右上/右下/左下），返回四个角点并填充
#let slab(cx, cy, flip: false, fill-one: false) = {
  let dx = 52
  let dy = 82
  let sk = if flip { -26 } else { 26 }
  let pts = (
    P(cx - dx + sk, cy - dy),
    P(cx + dx + sk, cy - dy),
    P(cx + dx - sk, cy + dy),
    P(cx - dx - sk, cy + dy),
  )
  if fill-one {
    draw.line(..pts, close: true, fill: gray, stroke: 1pt + black)
  } else {
    draw.line(..pts, close: true, fill: gray.transparentize(50%), stroke: 1pt + black)
  }
}

// 产生一束平行/汇聚线
#let bundle(x0, y0, x1, y1, n, spread, col, th) = {
  for i in range(n) {
    let t = if n == 1 { 0.5 } else { i / (n - 1) }
    let ox = (t - 0.5) * spread
    let oy = (t - 0.5) * spread * 0.5
    draw.line(P(x0 + ox, y0 + oy), P(x1 + ox * 0.4, y1 + oy * 0.4), stroke: th + col)
  }
}

// 面板绘制：kind 控制线束形态
#let panel(cx, cy, idx) = {
  let flip = calc.rem(idx, 2) == 1
  slab(cx, cy, flip: flip, fill-one: idx >= 8)
  let dx = 40
  let dy = 66
  if idx == 0 {
    // Autoshop：斜向大量细线 + 中央竖线
    for i in range(18) {
      let t = i / 17
      draw.line(P(cx - dx + 20 * t, cy - dy + 30 * t), P(cx + dx - 30 + 40 * t, cy + dy - 60 * t), stroke: 0.9pt + black.transparentize(30%))
    }
    draw.line(P(cx + 4, cy - dy + 8), P(cx + 4, cy + dy - 8), stroke: 2pt + black)
  } else if idx == 1 {
    // Industrial：竖直粗条与斜线
    for i in range(3) {
      draw.line(P(cx - 10 + i * 14, cy - dy + 20), P(cx - 10 + i * 14, cy + dy - 30), stroke: 5pt + black)
    }
    for i in range(8) {
      let t = i / 7
      draw.line(P(cx - 42 + 50 * t, cy - dy + 30 * t), P(cx + 10 + 40 * t, cy + dy - 20 * t), stroke: 1.1pt + black)
    }
  } else if idx == 2 {
    // Night：右侧密线，左侧斜线
    for i in range(26) {
      let t = i / 25
      draw.line(P(cx - 30 + 25 * t, cy - dy + 20), P(cx - 5 + 50 * t, cy + dy - 15), stroke: 0.8pt + black.transparentize(25%))
    }
  } else if idx == 3 {
    // Park：稀疏斜线与竖直虚线
    draw.line(P(cx - 20, cy - dy + 12), P(cx + 6, cy + dy - 10), stroke: 1.4pt + black)
    draw.line(P(cx + 10, cy - dy + 8), P(cx + 2, cy + dy - 6), stroke: (paint: black, thickness: 1.2pt, dash: (4pt, 3pt)))
    for i in range(5) {
      draw.line(P(cx - 42 + 10 * i, cy + 20 + 8 * i), P(cx - 8 + 10 * i, cy - 40 + 8 * i), stroke: 0.7pt + black.transparentize(40%))
    }
  } else if idx == 4 {
    // Room：纵向细束
    for i in range(14) {
      let t = i / 13
      draw.line(P(cx - 34 + 20 * t, cy - dy + 30 + 30 * t), P(cx + 20 + 22 * t, cy + dy - 10 - 10 * t), stroke: 0.9pt + black.transparentize(25%))
    }
    draw.line(P(cx + 10, cy - dy + 14), P(cx - 4, cy + dy - 12), stroke: 1.8pt + black)
  } else if idx == 5 {
    // Shanghai：竖线束与水平线
    for i in range(20) {
      let t = i / 19
      draw.line(P(cx - 38 + 18 * t, cy - dy + 20 + 30 * t), P(cx - 18 + 26 * t, cy + dy - 20 - 10 * t), stroke: 1.0pt + black.transparentize(25%))
    }
    draw.line(P(cx - 34, cy + 20), P(cx + 34, cy + 44), stroke: 1.6pt + black)
  } else if idx == 6 {
    // Station：L 形粗墙与斜线
    for i in range(12) {
      let t = i / 11
      draw.line(P(cx - 34 + 8 * t, cy - dy + 30 + 10 * t), P(cx - 12 + 34 * t, cy + dy - 30 - 20 * t), stroke: 1.0pt + black)
    }
    draw.line(P(cx + 16, cy - dy + 16), P(cx + 16, cy + dy - 28), stroke: 6pt + black)
    draw.line(P(cx - 30, cy + 8), P(cx + 18, cy + 20), stroke: 5pt + black)
  } else if idx == 7 {
    // Studio：大块黑色与白色空隙
    let pts = (P(cx - 40, cy - dy + 20), P(cx + 6, cy - dy + 12), P(cx + 10, cy + dy - 30), P(cx - 38, cy + dy - 24))
    draw.line(..pts, close: true, fill: black, stroke: none)
    let pts2 = (P(cx + 8, cy - dy + 14), P(cx + 42, cy - dy + 8), P(cx + 42, cy + dy - 26), P(cx + 12, cy + dy - 20))
    draw.line(..pts2, close: true, fill: rgb(80, 80, 80), stroke: none)
    draw.circle(P(cx - 2, cy - 6), radius: 22, fill: white, stroke: none)
    draw.line(P(cx - 26, cy + 40), P(cx + 30, cy + 50), stroke: 6pt + black)
  } else if idx == 8 {
    // Sun：格子窗与斜线
    for i in range(10) {
      let t = i / 9
      draw.line(P(cx - 36 + 18 * t, cy - dy + 40 + 15 * t), P(cx - 10 + 10 * t, cy + dy - 38 - 10 * t), stroke: 0.9pt + black)
    }
    for i in range(12) {
      let t = i / 11
      draw.line(P(cx - 26 + 26 * t, cy - 22 + 44 * t / 2), P(cx - 26 + 26 * t, cy + 26), stroke: 0.7pt + black)
    }
  } else {
    // Workshop：斜向汇聚线束
    for i in range(16) {
      let t = i / 15
      draw.line(P(cx - 40 + 26 * t, cy - dy + 20 + 24 * t), P(cx - 2 + 26 * t, cy + dy - 12 - 16 * t), stroke: 1.1pt + black.transparentize(20%))
    }
    draw.line(P(cx - 30, cy - 20), P(cx + 5, cy + 40), stroke: 2pt + black)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 471), fill: white, stroke: none)
  let labels = (
    ("(a)", "Autoshop"), ("(b)", "Industrial"), ("(c)", "Night"), ("(d)", "Park"), ("(e)", "Room"),
    ("(f)", "Shanghai"), ("(g)", "Station"), ("(h)", "Studio"), ("(i)", "Sun"), ("(j)", "Workshop"),
  )
  let centers = (
    (160, 88), (302, 84), (444, 86), (586, 88), (728, 86),
    (160, 290), (302, 288), (444, 286), (586, 290), (728, 288),
  )
  for idx in range(10) {
    panel(centers.at(idx).at(0), centers.at(idx).at(1), idx)
    let (tag, name) = labels.at(idx)
    let cx = centers.at(idx).at(0)
    let cy = if idx < 5 { 190 } else { 388 }
    draw.content(P(cx - 28, cy), anchor: "center", text(size: 15pt, weight: "bold")[#tag])
    draw.content(P(cx + 10, cy), anchor: "center", text(size: 15pt, style: "italic")[#name])
  }
  // 底部绿色分隔线
  draw.line(P(16, 450), P(832, 450), stroke: 5pt + rgb(0, 71, 49))
})
