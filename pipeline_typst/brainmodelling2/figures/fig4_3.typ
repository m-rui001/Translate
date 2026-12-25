// 图 4.3  a）由图像导出的网格；b）由图像导出的脑室系统网格
#set page(width: 13cm, height: 6.96cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PXW = 926
#let PXH = 496
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 归一化矢状脑轮廓
#let brain = ((-0.92, 0.10), (-0.84, -0.28), (-0.60, -0.55), (-0.22, -0.68), (0.18, -0.66),
  (0.55, -0.50), (0.84, -0.28), (0.95, 0.02), (0.84, 0.32), (0.55, 0.50),
  (0.28, 0.46), (0.12, 0.60), (-0.10, 0.46), (-0.42, 0.52), (-0.74, 0.38))
#let map-pts(cx, cy, w, h, pts, sc: 1.0, dx: 0.0, dy: 0.0) = {
  pts.map(p => P(cx + (p.at(0) * sc + dx) * w, cy + (p.at(1) * sc + dy) * h))
}
// 在形状内填充网格线（裁剪）
#let mesh-fill(cx, cy, w, h, pts, fill, stroke, lines: 14) = {
  let region = { draw.line(..map-pts(cx, cy, w, h, pts), close: true, fill: fill, stroke: none) }
  draw.clip(region, {
    for k in range(lines) {
      let t = -1 + 2 * k / (lines - 1)
      draw.line(P(cx + t * w, cy - h), P(cx + t * w + 0.18 * w, cy + h), stroke: (paint: stroke, thickness: 0.4pt))
      draw.line(P(cx - w, cy + t * h), P(cx + w, cy + t * h + 0.12 * h), stroke: (paint: stroke, thickness: 0.4pt))
    }
  })
  draw.line(..map-pts(cx, cy, w, h, pts), close: true, fill: none, stroke: (paint: stroke, thickness: 0.9pt))
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 左：图像导出网格（黄色外缘 + 紫色内部 + 绿色脑室）
  let cx = 235
  let cy = 245
  mesh-fill(cx, cy, 200, 185, brain, rgb(245, 225, 90), rgb(150, 130, 30), lines: 18)
  let inner = brain.map(p => (p.at(0) * 0.88, p.at(1) * 0.88))
  mesh-fill(cx, cy, 200, 185, inner, rgb(150, 110, 180), rgb(85, 55, 110), lines: 16)
  // 绿色脑室
  let vent = ((-0.42, -0.10), (-0.20, -0.24), (0.05, -0.18), (0.26, -0.02), (0.20, 0.14),
    (-0.05, 0.20), (-0.30, 0.14))
  mesh-fill(cx, cy, 200, 185, vent, rgb(105, 180, 105), rgb(45, 110, 45), lines: 9)
  // 青色小区域（脑干/小脑）
  let stem = ((0.10, 0.30), (0.32, 0.28), (0.38, 0.58), (0.16, 0.62))
  mesh-fill(cx, cy, 200, 185, stem, rgb(100, 180, 190), rgb(40, 105, 115), lines: 6)

  // 右：脑室系统网格（绿色/黄色/青色）
  let cx2 = 670
  let cy2 = 240
  // 外层绿色不规则轮廓
  let vbig = ((-0.52, -0.12), (-0.36, -0.32), (-0.08, -0.40), (0.18, -0.30), (0.36, -0.08),
    (0.30, 0.22), (0.10, 0.42), (-0.10, 0.38), (-0.28, 0.34), (-0.48, 0.14))
  mesh-fill(cx2, cy2, 210, 180, vbig, rgb(120, 190, 110), rgb(50, 115, 45), lines: 14)
  // 内部黄色区域
  let vy = ((-0.38, -0.08), (-0.18, -0.24), (0.06, -0.20), (0.22, -0.02), (0.16, 0.16),
    (-0.04, 0.26), (-0.26, 0.20))
  mesh-fill(cx2, cy2, 210, 180, vy, rgb(245, 225, 90), rgb(150, 130, 30), lines: 10)
  // 青色小区域
  let vc = ((0.12, 0.08), (0.28, 0.04), (0.34, 0.24), (0.18, 0.32))
  mesh-fill(cx2, cy2, 210, 180, vc, rgb(100, 185, 195), rgb(40, 105, 115), lines: 5)

  // 面板标号
  content(P(25, 20), text(size: fs(30), weight: "bold")[a])
  content(P(470, 20), text(size: fs(30), weight: "bold")[b])
})
