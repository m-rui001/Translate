// 图 10.1  脑内毒性 tau 蛋白的进展：医学分期（上）、各向异性 Fisher-KPP（中）、网络 Fisher-KPP（下）
#set page(width: 13cm, height: 11.83cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PXW = 841
#let PXH = 765
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 脑矢状面轮廓（归一化坐标，朝左）
#let brain-pts = ((-0.95, 0.10), (-0.86, -0.32), (-0.58, -0.60), (-0.14, -0.72), (0.38, -0.68),
  (0.78, -0.46), (0.95, -0.06), (0.86, 0.32), (0.52, 0.55), (0.16, 0.72),
  (-0.12, 0.55), (-0.52, 0.50), (-0.82, 0.36))
#let toxy(cx, cy, w, h, nx, ny) = (cx + nx * w, cy + ny * h)

#let brain-outline(cx, cy, w, h, fill: none, stroke: 1.0pt + rgb(70, 70, 70)) = {
  let pts = brain-pts.map(p => P(toxy(cx, cy, w, h, p.at(0), p.at(1)).at(0), toxy(cx, cy, w, h, p.at(0), p.at(1)).at(1)))
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 蓝色病变区域（不规则云团）
#let lesion(cx, cy, r, fill: rgb(40, 90, 200).transparentize(20%)) = {
  let pts = ()
  for k in range(14) {
    let a = k / 14 * 360deg
    let rr = r * (0.82 + 0.24 * calc.abs(calc.sin(k * 2.3)))
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a) * 0.86))
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: rgb(20, 50, 130), thickness: 0.5pt))
}

#let w-arrow(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: white, thickness: 1.6pt))
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let px = -uy
  let py = ux
  draw.line(P(x1, y1), P(x1 - ux * 14 + px * 7, y1 - uy * 14 + py * 7),
    P(x1 - ux * 14 - px * 7, y1 - uy * 14 - py * 7), close: true, fill: white, stroke: none)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  let cols = (125, 420, 710)
  let rows = (130, 385, 640)

  // 行标题（左上角小字）
  content(P(18, 14), anchor: "north-west", text(size: fs(17), fill: rgb(90, 90, 90))[医学分期])
  content(P(18, 264), anchor: "north-west", text(size: fs(17), fill: rgb(90, 90, 90))[各向异性 Fisher-KPP 模型])
  content(P(18, 516), anchor: "north-west", text(size: fs(17), fill: rgb(90, 90, 90))[网络 Fisher-KPP 模型])

  // 第一行：医学分期手绘切片（灰色线稿 + 蓝色病变 + 白色箭头）
  for (ci, cx) in cols.enumerate() {
    let cy = rows.at(0)
    brain-outline(cx, cy, 108, 92)
    // 内部脑沟线
    for k in range(3) {
      draw.line(P(cx - 70 + k * 12, cy - 30 + k * 28), P(cx + 20 - k * 8, cy - 52 + k * 34),
        stroke: (paint: rgb(120, 120, 120), thickness: 0.7pt))
    }
    let r = 20 + ci * 16
    lesion(cx - 12 + ci * 8, cy + 2, r, fill: rgb(45, 105, 210).transparentize(10%))
    w-arrow(cx - 50, cy - 55, cx + 5, cy - 18)
    w-arrow(cx + 30, cy + 45, cx + 55, cy + 18)
  }

  // 第二行：各向异性 Fisher-KPP（细线轮廓 + 等高线 + 蓝色填充 + 白色箭头）
  for (ci, cx) in cols.enumerate() {
    let cy = rows.at(1)
    brain-outline(cx, cy, 108, 92, stroke: 0.7pt + rgb(110, 110, 110))
    for k in range(2) {
      let s = 0.78 - k * 0.18
      let pts = brain-pts.map(p => P(cx + p.at(0) * 108 * s, cy + p.at(1) * 92 * s))
      draw.line(..pts, close: true, fill: none, stroke: (paint: rgb(150, 150, 150), thickness: 0.5pt))
    }
    let r = 18 + ci * 17
    lesion(cx - 10 + ci * 8, cy + 4, r)
    w-arrow(cx - 45, cy - 50, cx + 8, cy - 18)
    w-arrow(cx + 22, cy + 42, cx + 52, cy + 14)
  }

  // 第三行：网络 Fisher-KPP（半透明脑轮廓 + 蓝色圆斑）
  for (ci, cx) in cols.enumerate() {
    let cy = rows.at(2)
    brain-outline(cx, cy, 108, 92, fill: rgb(160, 160, 160).transparentize(35%), stroke: 0.7pt + rgb(130, 130, 130))
    for k in range(3 + ci * 3) {
      let a = k * 137.5deg
      let rr = 8 + k * 9
      let px = cx - 10 + rr * calc.cos(a)
      let py = cy - 2 + rr * calc.sin(a) * 0.85
      draw.circle(P(px, py), radius: (12 + ci * 4) * u, fill: rgb(45, 105, 210).transparentize(10%),
        stroke: (paint: rgb(25, 65, 150), thickness: 0.5pt))
    }
  }
})
