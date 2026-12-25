// 图 12.17 六瓣指向性：左为 r = |sin 3θ| 极坐标图，右为三维三轴胶囊状指向性曲面示意
#set page(width: 14cm, height: 7.22cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1117
#let H = 576
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

// 蓝–白–粉渐变的三维胶囊（圆端棒状体）
#let capsule(a, b, r) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let n = 18
  for k in range(n) {
    let t = k / (n - 1)
    let off = -r + 2 * r * t
    let col = rgb(int(calc.round(70 + 178*t)), int(calc.round(95 + 70*t)), int(calc.round(195 + -65*t)))
    draw.line(P(x0 + px * off, y0 + py * off), P(x1 + px * off, y1 + py * off), stroke: (2 * r / n) * u * 1cm + col)
  }
  // 圆端与轮廓
  draw.circle(P(x0, y0), radius: r * u, fill: none, stroke: 0.9pt + ink)
  draw.circle(P(x1, y1), radius: r * u, fill: none, stroke: 0.9pt + ink)
  draw.line(P(x0 + px * r, y0 + py * r), P(x1 + px * r, y1 + py * r), stroke: 0.8pt + ink)
  draw.line(P(x0 - px * r, y0 - py * r), P(x1 - px * r, y1 - py * r), stroke: 0.8pt + ink)
  // 环向网格线
  for k in range(1, 8) {
    let t = k / 8
    let cx = x0 + dx * t
    let cy = y0 + dy * t
    // 画椭圆环（用上下弧线近似）
    let arc1 = ()
    let arc2 = ()
    for j in range(13) {
      let a = -90deg + j * 15deg
      let ox = r * calc.cos(a)
      let oy = r * calc.sin(a)
      arc1.push(P(cx + ux * ox + px * oy * 0.35, cy + uy * ox + py * oy * 0.35))
      arc2.push(P(cx + ux * ox - px * oy * 0.35, cy + uy * ox - py * oy * 0.35))
    }
    draw.line(..arc1, stroke: 0.5pt + ink)
    draw.line(..arc2, stroke: 0.5pt + ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：r = |sin 3θ| =====
  let cx = 250
  let cy = 290
  let R = 235
  draw.rect(P(cx - R, cy - R), P(cx + R, cy + R), stroke: 0.9pt + ink)
  for k in (-1, -0.5, 0, 0.5, 1) {
    if k != 0 {
      draw.content(P(cx + k * R, cy + R + 14), anchor: "center", text(size: 7.5pt)[#k])
      draw.content(P(cx - R - 12, cy - k * R), anchor: "east", text(size: 7.5pt)[#k])
    }
    draw.line(P(cx + k * R, cy - R), P(cx + k * R, cy - R + 7), stroke: 0.7pt + ink)
    draw.line(P(cx - R, cy - k * R), P(cx - R + 7, cy - k * R), stroke: 0.7pt + ink)
  }
  let pts = ()
  for i in range(721) {
    let th = i * 0.5deg
    let r = calc.abs(calc.sin(3 * th))
    pts.push(P(cx + R * r * calc.cos(th), cy - R * r * calc.sin(th)))
  }
  draw.line(..pts, stroke: 1.3pt + ink)
  // ===== 右：三维三轴胶囊 =====
  // 立方体框线（示意）
  draw.line(..(P(600, 60), P(1050, 40), P(1085, 500), P(635, 530), P(600, 60)), stroke: 0.5pt + luma(150))
  // 后–前轴（斜向）
  capsule((735, 355), (960, 205), 55)
  // 左–右轴
  capsule((640, 300), (1010, 285), 62)
  // 竖直轴
  capsule((818, 100), (815, 485), 68)
  // 坐标刻度文字
  draw.content(P(690, 445), anchor: "center", text(size: 7pt)[−0.5])
  draw.content(P(760, 510), anchor: "center", text(size: 7pt)[0.0])
  draw.content(P(1010, 300), anchor: "center", text(size: 7pt)[0.5])
  draw.content(P(1065, 500), anchor: "center", text(size: 7pt)[1.0])
})
