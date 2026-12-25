// ============================================================
// 图 30-3：Ray Density 网格、Ray Footprints 与三维光线网格
//（850×331 像素）。左为 3×3 蓝色数字表，中为橙色光斑/网格，
// 右为倾斜网格上的黄色光线。
// ============================================================
#set page(width: 850pt, height: 331pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 18pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gridc = rgb(110, 140, 190)
#let orange = rgb(250, 190, 120)
#let yellow = rgb(240, 205, 60)

// 椭圆辅助（点列）
#let ell(cx, cy, rx, ry, fill: none, stroke: none, rot: 0deg) = {
  let pts = ()
  for i in range(36) {
    let a = i * 10deg
    let ux = rx * calc.cos(a); let uy = ry * calc.sin(a)
    pts.push((cx + ux * calc.cos(rot) - uy * calc.sin(rot), -(cy + ux * calc.sin(rot) + uy * calc.cos(rot))))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(850, 331), fill: white, stroke: none)

  // ---------- 左：Ray Density ----------
  let x0 = 36; let y0 = 28; let cs = 78
  let dens = ((10, 9, 5), (4, 3, 17), (1, 5, 12))
  for r in range(3) {
    for c in range(3) {
      let x = x0 + c * cs; let y = y0 + r * cs
      draw.rect(P(x, y), P(x + cs, y + cs), fill: rgb(235, 240, 250), stroke: 2.4pt + gridc)
      draw.content(P(x + cs / 2, y + cs / 2), anchor: "center", text(size: 19pt, fill: rgb(40, 70, 150))[#dens.at(r).at(c)])
    }
  }
  draw.content(P(x0 + cs * 1.5, 300), anchor: "center", text(size: 19pt)[光线密度])

  // ---------- 中：Ray Footprints ----------
  let mx = 270; let my = 28
  for r in range(3) {
    for c in range(3) {
      let x = mx + c * cs; let y = my + r * cs
      draw.rect(P(x, y), P(x + cs, y + cs), fill: rgb(235, 240, 250), stroke: 2.4pt + gridc)
      // 橙色光斑
      let n = 3 + calc.rem(r * 3 + c, 4)
      for k in range(n) {
        let px = x + 14 + 13 * calc.rem(k, 4)
        let py = y + 14 + 13 * calc.quo(k, 4)
        draw.circle(P(px, py), radius: 5, fill: orange, stroke: 1pt + rgb(200, 130, 60))
      }
    }
  }
  draw.content(P(mx + cs * 1.5, 300), anchor: "center", text(size: 19pt)[光线足迹])

  // ---------- 右：倾斜网格与黄色射线 ----------
  // 倾斜平面网格（平行四边形）
  let gx = 560; let gy = 240; let a = (56, -22); let b = (38, 44)
  for i in range(4) {
    draw.line(P(gx + i * a.at(0), gy + i * a.at(1)), P(gx + i * a.at(0) + 3 * b.at(0), gy + i * a.at(1) + 3 * b.at(1)), stroke: 1.6pt + rgb(120, 120, 120))
  }
  for j in range(4) {
    draw.line(P(gx + j * b.at(0), gy + j * b.at(1)), P(gx + j * b.at(0) + 3 * a.at(0), gy + j * b.at(1) + 3 * a.at(1)), stroke: 1.6pt + rgb(120, 120, 120))
  }
  // 黄色斜射线与光斑
  for k in range(4) {
    let sx = 520; let sy = 30 + k * 12
    let ex = gx + 60 + k * 46; let ey = gy - 10 + k * 26
    draw.line(P(sx, sy), P(ex, ey), stroke: 2.4pt + yellow, mark: (end: "stealth", scale: 0.5, fill: yellow))
  }
  // 橙色光斑
  ell(gx + 100, gy + 8, 18, 8, fill: orange, stroke: 1pt + rgb(190, 130, 60), rot: -16deg)
  ell(gx + 132, gy + 40, 15, 7, fill: orange, stroke: 1pt + rgb(190, 130, 60), rot: -16deg)
  ell(gx + 72, gy + 42, 13, 6, fill: orange, stroke: 1pt + rgb(190, 130, 60), rot: -16deg)

  draw.line(P(14, 316), P(836, 316), stroke: 4pt + rgb(0, 71, 49))
})
