// =====================================================================
// 图 4.9 —— 量热计中的粒子簇射（(a) 带电粒子；(b) 光子入射）
// a：介质块中带电粒子簇射轨迹的三维分布；
// b：γ → e+/e− 对产生、韧致辐射光子发射、再对产生的级联过程。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1245
#set page(width: W * 1cm, height: 474 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(35, 70, 150)
#let c-teal = rgb(30, 140, 130)
#let c-mag = rgb(170, 55, 145)
#let c-red = rgb(200, 50, 50)

// 品红色波浪线（光子/韧致辐射）
#let wavy-line(x0, y0, x1, y1, col: c-mag, w: 2pt) = {
  let pts = ()
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  let n = int(len / 3)
  for i in range(n + 1) {
    let t = i / n
    let off = 5 * calc.sin(t * calc.pi * 8)
    pts.push(P(x0 + dx * t + nx * off, y0 + dy * t + ny * off))
  }
  draw.line(..pts, stroke: w + col)
}
// 直箭头
#let sarrow(x0, y0, x1, y1, col, w: 2.4pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + col)
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 14 * calc.cos(a), y1 + 14 * calc.sin(a)), stroke: w + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1245, 474), fill: white, stroke: none)

  // ================= 面板 a =================
  draw.content(P(38, 26), text(size: 14pt, weight: "bold")[a], anchor: "center")
  // 3D 介质块
  draw.line(P(40, 100), P(490, 100), P(490, 320), P(40, 320), stroke: rgb(160, 165, 180) + 1.2pt, close: true)
  draw.line(P(70, 72), P(520, 72), P(520, 292), P(490, 320), stroke: rgb(160, 165, 180) + 1.2pt, close: true)
  draw.line(P(40, 100), P(70, 72), stroke: rgb(160, 165, 180) + 1.2pt)
  draw.line(P(490, 100), P(520, 72), stroke: rgb(160, 165, 180) + 1.2pt)
  draw.rect(P(70, 72), P(520, 292), fill: rgb(232, 236, 245, 55%), stroke: none)
  // 入射红色线
  draw.line(P(40, 205), P(140, 215), stroke: 2.4pt + c-red)

  // 蓝色簇射轨迹（伪随机多条折线）
  let segs = 70
  for i in range(segs) {
    let a = i * 137.5deg
    let r = 6 + 3.6 * calc.sqrt(i)
    let x = 265 + r * calc.cos(a) * 1.8
    let y = 235 + r * calc.sin(a) * 0.62
    // 每条短折线两段
    let ang = (i * 53) * 1deg
    let len = 18 + calc.rem(i * 7, 20)
    let mx = x + len * calc.cos(ang)
    let my = y + len * calc.sin(ang)
    let x2 = mx + len * 0.8 * calc.cos(ang + 60deg)
    let y2 = my + len * 0.8 * calc.sin(ang + 60deg)
    draw.line(P(x, y), P(mx, my), P(x2, y2), stroke: 1.2pt + c-blue)
  }

  // ================= 面板 b =================
  draw.content(P(640, 26), text(size: 14pt, weight: "bold")[b], anchor: "center")
  draw.rect(P(680, 20), P(1215, 455), fill: rgb(228, 238, 246), stroke: rgb(180, 190, 205) + 1pt)
  draw.content(P(730, 55), text(size: 13pt)[晶体], anchor: "center")

  // 入射 γ
  draw.content(P(640, 200), text(size: 14pt)[γ], anchor: "center")
  wavy-line(605, 238, 690, 238)
  draw.line(P(690, 238), P(680, 232), stroke: 2.4pt + c-mag)
  draw.line(P(690, 238), P(680, 244), stroke: 2.4pt + c-mag)

  // 上分支：e+（蓝）
  draw.line(P(690, 238), P(735, 168), P(880, 100), P(1055, 165), stroke: 2.4pt + c-blue)
  draw.content(P(742, 160), text(size: 12pt)[e+], anchor: "center")
  sarrow(1055, 165, 1090, 132, c-blue, w: 2pt)
  // 上分支的韧致辐射光子
  wavy-line(800, 132, 862, 102)
  wavy-line(890, 104, 965, 128)
  wavy-line(940, 122, 995, 150)
  // 顶端对产生：e+ / e-
  draw.line(P(1035, 95), P(1078, 60), stroke: 2pt + c-blue)
  draw.line(P(1035, 95), P(1078, 92), stroke: 2pt + c-teal)
  sarrow(1050, 82, 1062, 68, c-blue, w: 1.8pt)
  sarrow(1078, 92, 1105, 84, c-teal, w: 1.8pt)
  draw.content(P(1048, 48), text(size: 12pt)[e+], anchor: "center")
  draw.content(P(1112, 122), text(size: 12pt)[e−], anchor: "center")

  // 下分支：e−（青绿）
  draw.line(P(690, 238), P(742, 318), P(890, 352), P(1050, 300), P(1140, 385), stroke: 2.4pt + c-teal)
  draw.content(P(700, 284), text(size: 12pt)[e−], anchor: "center")
  // 韧致辐射光子
  wavy-line(810, 340, 870, 378)
  wavy-line(900, 352, 975, 305)
  wavy-line(960, 318, 1010, 300)
  wavy-line(1080, 315, 1135, 330)
  // 下方对产生
  draw.line(P(885, 390), P(900, 440), stroke: 2pt + c-blue)
  draw.line(P(885, 390), P(920, 400), stroke: 2pt + c-teal)
  sarrow(900, 410, 898, 430, c-blue, w: 1.8pt)
  sarrow(900, 408, 918, 400, c-teal, w: 1.8pt)
  draw.content(P(868, 416), text(size: 12pt)[e−], anchor: "center")
  draw.content(P(900, 450), text(size: 12pt)[e+], anchor: "center")
  // 右侧对产生
  draw.line(P(1112, 372), P(1140, 420), stroke: 2pt + c-blue)
  draw.line(P(1112, 372), P(1148, 378), stroke: 2pt + c-teal)
  sarrow(1140, 400, 1140, 414, c-blue, w: 1.8pt)
  sarrow(1148, 378, 1165, 394, c-teal, w: 1.8pt)
  draw.content(P(1148, 348), text(size: 12pt)[e+], anchor: "center")
  draw.content(P(1120, 420), text(size: 12pt)[e−], anchor: "center")
  draw.content(P(1180, 412), text(size: 12pt)[e−], anchor: "center")
})
