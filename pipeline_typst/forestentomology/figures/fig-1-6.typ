// 图 1.6 直翅目（a、b）与双翅目（c）头部/成虫照片（矢量示意近似）
// 原图 1376×1135 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 1135
#let W = 14cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

// 蝗虫头部侧面（示意）：cx,cy 中心，s 尺度，eyeCol 复眼颜色，dark 是否深色型
#let hopper-head(cx, cy, s, eyeCol, faceCol, dark: false) = {
  // 头部轮廓（卵圆）
  let head = ()
  for k in range(36) {
    let a = 2 * calc.pi * k / 36
    let rx = 210 * s
    let ry = 260 * s
    let wob = 1 + 0.08 * calc.cos(a * 2 + 0.4)
    head.push((cx + rx * wob * calc.cos(a), cy + ry * wob * calc.sin(a)))
  }
  draw.line(..head.map(p => P(p.at(0), p.at(1))), close: true,
    fill: faceCol, stroke: 1.2pt + faceCol.darken(30%))
  // 口器（下方大块）
  draw.line(P(cx - 140 * s, cy + 150 * s), P(cx - 20 * s, cy + 130 * s),
    P(cx + 60 * s, cy + 190 * s), P(cx - 20 * s, cy + 270 * s),
    P(cx - 130 * s, cy + 240 * s), close: true,
    fill: faceCol.darken(12%), stroke: 1pt + faceCol.darken(35%))
  // 复眼（大椭圆，偏左上）
  let eye = ()
  for k in range(28) {
    let a = 2 * calc.pi * k / 28
    eye.push((cx - 90 * s + 95 * s * calc.cos(a), cy - 80 * s + 120 * s * calc.sin(a)))
  }
  draw.line(..eye.map(p => P(p.at(0), p.at(1))), close: true,
    fill: eyeCol, stroke: 1pt + eyeCol.darken(30%))
  // 眼内高光
  draw.circle(P(cx - 70 * s, cy - 120 * s), radius: 28 * s * u, fill: eyeCol.lighten(40%), stroke: none)
  // 触角（细长，分节，向上）
  for k in range(5) {
    draw.line(P(cx + 30 * s + k * 22 * s, cy - 200 * s), P(cx + 26 * s + k * 22 * s, cy - 250 * s),
      stroke: 2pt + faceCol.darken(30%))
  }
  // 面颊纹理/条纹
  for i in range(4) {
    draw.line(P(cx - 150 * s + i * 24 * s, cy + 40 * s), P(cx - 130 * s + i * 24 * s, cy + 160 * s),
      stroke: 1.6pt + faceCol.lighten(20%))
  }
  // 唇基/口器小点
  draw.circle(P(cx - 40 * s, cy + 205 * s), radius: 26 * s * u, fill: faceCol.darken(30%), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 面板 a：右上（棕色蝗虫头）----
  draw.content(P(820, 30), anchor: "west", text(size: 34pt, weight: "bold")[a])
  hopper-head(1090, 300, 1.0, rgb("#3A2E26"), rgb("#8A6A3E"))
  // 棕色头部的眼与亮斑
  draw.circle(P(1040, 240), radius: 80 * u, fill: rgb("#2E241E"), stroke: 1pt + rgb("#1A1410"))
  draw.circle(P(1030, 220), radius: 26 * u, fill: rgb("#6E5E4A"), stroke: none)

  // ---- 面板 b：左下（深色型蝗虫头，红眼）----
  draw.content(P(22, 620), anchor: "west", text(size: 34pt, weight: "bold")[b])
  hopper-head(430, 850, 1.08, rgb("#B53A2E"), rgb("#4A423A"), dark: true)
  // 红眼高光
  draw.circle(P(408, 760), radius: 30 * u, fill: rgb("#E07A6A"), stroke: none)

  // ---- 面板 c：右下（双翅目小蝇，落于皮肤）----
  draw.content(P(800, 760), anchor: "west", text(size: 34pt, weight: "bold")[c])
  // 背景白/浅灰（皮肤纹理）
  draw.line(P(900, 990), P(1300, 1020), stroke: 1pt + rgb("#D8D0C8"))
  draw.line(P(880, 1050), P(1330, 1075), stroke: 1pt + rgb("#DDD6CE"))
  draw.line(P(920, 1100), P(1280, 1118), stroke: 1pt + rgb("#E0DAD2"))
  // 蝇体（灰褐色，略斜）
  let cx = 1080
  let cy = 960
  draw.line(P(cx - 120, cy - 30), P(cx + 130, cy - 10), P(cx + 150, cy + 30),
    P(cx + 90, cy + 58), P(cx - 80, cy + 55), P(cx - 135, cy + 18), close: true,
    fill: rgb("#8A7A66"), stroke: 1.2pt + rgb("#4A4036"))
  // 头（小圆，灰色）
  draw.circle(P(cx - 140, cy + 5), radius: 36 * u, fill: rgb("#5A5048"), stroke: 1pt + rgb("#2E2822"))
  // 复眼（暗红）
  draw.circle(P(cx - 152, cy - 8), radius: 20 * u, fill: rgb("#7A2A22"), stroke: none)
  // 足
  for (dx, dy) in ((-60, 40), (-10, 50), (50, 45), (-70, -30), (20, -40)) {
    draw.line(P(cx + dx, cy + dy), P(cx + dx - 20, cy + dy + 45), P(cx + dx + 6, cy + dy + 85),
      stroke: 2.4pt + rgb("#3E352C"))
  }
  // 翅膀（半透明浅灰）
  draw.line(P(cx - 50, cy - 28), P(cx + 120, cy - 55), P(cx + 150, cy - 25), P(cx - 20, cy - 8), close: true,
    fill: rgb("#E8E4DC"), stroke: 0.8pt + rgb("#9A9488"))
})
