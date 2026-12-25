// 图 9.11 检测概率随斜距变化（左上）与三幅等值线图（右上、左下、右下）
#set page(width: 12cm, height: 11.77cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1129
#let H = 1108
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(228)
#let blue = rgb("#1f3fa8")

// 等值线椭圆组（灰度）
#let contours(cx, cy, rx, ry, n, rot: 0deg) = {
  for k in range(1, n + 1) {
    let f = k / n
    let pts = ()
    for i in range(49) {
      let a = i * 7.5deg
      let xx = calc.cos(a) * rx * f
      let yy = calc.sin(a) * ry * f
      let xr = cx + xx * calc.cos(rot) - yy * calc.sin(rot)
      let yr = cy + xx * calc.sin(rot) + yy * calc.cos(rot)
      pts.push(P(xr, yr))
    }
    draw.line(..pts, close: true, stroke: 0.8pt + luma(80 + k * 12), fill: if k == 1 { luma(240) } else { none })
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左上：P(detection) vs Slant distance =====
  let x0 = 70
  let x1 = 500
  let y0 = 26
  let y1 = 436
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  let fx(d) = x0 + d / 8000 * (x1 - x0)
  let fy(v) = y1 - v * (y1 - y0)
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.35pt + gl)
    draw.content(P(x0 - 10, fy(v)), anchor: "east", text(size: 11pt, fill: ink)[#v])
  }
  for d in (0, 2000, 4000, 6000, 8000) {
    draw.line(P(fx(d), y0), P(fx(d), y1), stroke: 0.35pt + gl)
    draw.content(P(fx(d), y1 + 18), anchor: "center", text(size: 11pt, fill: ink)[#d])
  }
  draw.content(P((x0 + x1) / 2, y1 + 42), anchor: "center", text(size: 12pt, fill: ink)[斜距])
  draw.content(P(22, (y0 + y1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[P（检测）]))
  // 三条曲线：实线 S 形下降、短虚线、点虚线
  let psi(d) = 1 / (1 + calc.exp((d - 2100) / 480))
  let pts1 = ()
  let pts2 = ()
  let pts3 = ()
  for i in range(0, 161) {
    let d = i / 160 * 8000
    pts1.push(P(fx(d), fy(psi(d))))
    pts2.push(P(fx(d), fy(0.92 * psi(d + 120))))
    pts3.push(P(fx(d), fy(0.62 * psi(d - 80))))
  }
  draw.line(..pts1, stroke: 1.4pt + ink)
  draw.line(..pts2, stroke: (paint: ink, thickness: 1.2pt, dash: (3pt, 3pt)))
  draw.line(..pts3, stroke: (paint: ink, thickness: 1.2pt, dash: (8pt, 5pt)))

  // ===== 右上：Slant distance vs theta 等值线（极坐标型） =====
  let rx0 = 590
  let rx1 = 1090
  let ry0 = 26
  let ry1 = 436
  draw.rect(P(rx0, ry0), P(rx1, ry1), fill: white, stroke: 0.8pt + ink)
  // 同心弧（检测概率等值线）
  for k in range(1, 9) {
    let r = 30 + k * 22
    let a0 = -100 + k * 6
    let a1 = 100 - k * 6
    let pts = ()
    for i in range(0, 41) {
      let a = (a0 + (a1 - a0) * i / 40) * 1deg
      pts.push(P(rx0 + 250 + calc.sin(a) * r * 0.85, ry0 + 380 - calc.cos(a) * r * 1.2))
    }
    draw.line(..pts, stroke: 0.8pt + luma(70 + k * 10))
  }
  // 轴
  draw.line(P(rx0, ry0 + 380), P(rx1, ry0 + 380), stroke: 0.8pt + ink)
  draw.line(P(rx0 + 250, ry0), P(rx0 + 250, ry0 + 380), stroke: 0.8pt + ink)
  draw.content(P(rx0 + 250, ry0 + 408), anchor: "center", text(size: 11pt, fill: ink)[0])
  draw.content(P(rx0 + 250, ry0 - 12), anchor: "center", text(size: 12pt, fill: ink)[theta])
  draw.content(P(rx0 + 14, (ry0 + ry1) / 2), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[theta]))

  // ===== 左下：Slant distance vs theta 等值线 =====
  let lx0 = 70
  let lx1 = 500
  let ly0 = 530
  let ly1 = 1040
  draw.rect(P(lx0, ly0), P(lx1, ly1), fill: white, stroke: 0.8pt + ink)
  contours(lx0 + 170, ly0 + 260, 150, 210, 10, rot: -15deg)
  // 轴与刻度
  for v in (1000, 3000, 5000, 7000) {
    draw.content(P(lx0 + (v - 500) / 7000 * (lx1 - lx0), ly1 + 18), anchor: "center", text(size: 11pt, fill: ink)[#v])
  }
  for v in (-180, -90, 0, 90, 180) {
    draw.content(P(lx0 - 10, ly0 + (90 - v) / 180 * (ly1 - ly0)), anchor: "east", text(size: 11pt, fill: ink)[#v])
  }
  draw.content(P((lx0 + lx1) / 2, ly1 + 42), anchor: "center", text(size: 12pt, fill: ink)[斜距])
  draw.content(P(lx0 - 42, (ly0 + ly1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[theta]))

  // ===== 右下：另一组等值线 =====
  let dx0 = 590
  let dx1 = 1090
  draw.rect(P(dx0, ly0), P(dx1, ly1), fill: white, stroke: 0.8pt + ink)
  contours(dx0 + 240, ly0 + 270, 180, 220, 11, rot: 20deg)
  for v in (1000, 3000, 5000, 7000) {
    draw.content(P(dx0 + (v - 500) / 7000 * (dx1 - dx0), ly1 + 18), anchor: "center", text(size: 11pt, fill: ink)[#v])
  }
  for v in (-180, -90, 0, 90, 180) {
    draw.content(P(dx0 - 10, ly0 + (90 - v) / 180 * (ly1 - ly0)), anchor: "east", text(size: 11pt, fill: ink)[#v])
  }
  draw.content(P((dx0 + dx1) / 2, ly1 + 42), anchor: "center", text(size: 12pt, fill: ink)[斜距])
  draw.content(P(dx0 - 42, (ly0 + ly1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[theta]))
})
