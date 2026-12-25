// =====================================================================
// 图 Textures_and_Materials__spheres-raydiffs —— 双球材质渲染对比：玻璃球（左）与镜面球（右）
// 原图：figures/Textures_and_Materials__spheres-raydiffs.jpg（1700×850 px，黑白）
// 语义：黑白透视方格地面；左球为透明玻璃材质（折射出弯曲的方格带与
//   内部黑白条带），右球为镜面金属材质（上半部黑色反射区、下半部
//   反射地面网格）；两球在格网上投下深色椭圆阴影。含光线差分（ray differentials）版本：镜面球反射网格更密、底部暗带更宽。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1700
#let H = 850
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
#let lw = (paint: ink, thickness: 0.75pt)
#let th = (paint: ink, thickness: 0.7pt)

#let ell(cx, cy, rx, ry, fill: none, stroke: none, t: 1.0pt) = {
  let pts = ()
  for k in range(44) {
    let a = k * 360deg / 44
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: t) })
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 透视方格地面（黑色网格线） ----------
  let vx = 850
  // 两组斜向平行线构成菱形透视格网（端点裁剪在页面矩形内）
  let slope = 850 / 600
  for i in range(-58, 59) {
    // 方向一：自左下向右上
    let x0 = i * 30
    let xa = calc.max(0, x0)
    let xb = calc.min(W, x0 + 600)
    if xb > xa {
      let ya = 850 - (xa - x0) * slope
      let yb = 850 - (xb - x0) * slope
      draw.line(P(xa, ya), P(xb, yb), stroke: lw)
    }
    // 方向二：自右下向左上
    let x1 = x0 + 1700
    let xc = calc.max(0, x1 - 600)
    let xd = calc.min(W, x1)
    if xd > xc {
      let yc = 850 - (x1 - xc) * slope
      let yd = 850 - (x1 - xd) * slope
      draw.line(P(xc, yc), P(xd, yd), stroke: lw)
    }
  }

  // ---------- 地面阴影（两球下方深色椭圆） ----------
  ell(430, 635, 255, 58, fill: rgb("#1a1a1a"))
  ell(1130, 600, 238, 54, fill: rgb("#1a1a1a"))
  ell(430, 632, 200, 42, fill: rgb("#3a3a3a"))
  ell(1130, 597, 185, 40, fill: rgb("#3a3a3a"))

  // ================= 左球：玻璃球 =================
  let lc = (470, 380)
  let lr = 232
  // 球体底色（透明玻璃的淡灰背景）
  draw.circle(P(lc.at(0), lc.at(1)), radius: lr * u, fill: rgb("#f2f2f2"), stroke: (paint: ink, thickness: 2.4pt))
  // 内部折射的黑白条带（沿球面弯曲的宽带 + 经线状细带）
  let band(pts, wpt) = draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: wpt))
  // 上下方向弯曲的纬向条带（仅在球内）
  band(((268, 360), (340, 320), (470, 305), (600, 330), (668, 380)), 8pt)
  band(((270, 470), (350, 520), (480, 545), (600, 525), (655, 480)), 9pt)
  band(((300, 250), (390, 210), (480, 205), (575, 230), (628, 275)), 5pt)
  band(((300, 560), (390, 600), (490, 610), (580, 590), (628, 555)), 6pt)
  // 经向细黑线（弯曲的“经线”）
  for k in range(5) {
    let xoff = 310 + k * 70
    draw.catmull(P(xoff, 190 + k * 12), P(xoff - 20 + k * 8, 360), P(xoff + 10, 560 - k * 14), stroke: (paint: ink, thickness: 2.4pt))
  }
  // 底部折射网格（较粗的格线，表现透过玻璃看到的地面网格）
  for k in range(4) {
    let yy = 450 + k * 28
    draw.catmull(P(300 + k * 6, yy), P(400, yy + 16), P(560 - k * 4, yy + 6), P(640 - k * 8, yy - 8), stroke: (paint: ink, thickness: 3.2pt))
  }
  for k in range(6) {
    let xx = 315 + k * 56
    draw.catmull(P(xx, 430), P(xx - 14 + k * 6, 520), P(xx + 8 - k * 4, 600), stroke: (paint: ink, thickness: 3pt))
  }
  // 球体高光轮廓小弧
  draw.arc(P(lc.at(0), lc.at(1)), start: 130deg, stop: 70deg, radius: (lr - 18) * u, stroke: (paint: rgb("#ffffff"), thickness: 2.2pt))
  // 球体下缘暗影
  draw.catmull(P(310, 560), P(400, 610), P(500, 618), P(610, 575), stroke: (paint: rgb("#555555"), thickness: 3pt))

  // ================= 右球：镜面球 =================
  let rc = (1130, 360)
  let rr = 222
  draw.circle(P(rc.at(0), rc.at(1)), radius: rr * u, fill: rgb("#f4f4f4"), stroke: (paint: ink, thickness: 2.4pt))
  // 上半部黑色反射区（大黑帽）
  let cap = ()
  for k in range(26) {
    let t = k / 25
    let ang = (200 + t * 130) * 1deg
    cap.push((rc.at(0) + (rr - 4) * calc.cos(ang), rc.at(1) + (rr - 4) * calc.sin(ang)))
  }
  // 黑帽底部弧线向球心收拢
  cap.push((rc.at(0) + 150, rc.at(1) + 85))
  cap.push((rc.at(0) + 50, rc.at(1) + 112))
  cap.push((rc.at(0) - 70, rc.at(1) + 102))
  cap.push((rc.at(0) - 170, rc.at(1) + 52))
  draw.line(..cap.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#0e0e0e"), stroke: none)
  // 黑帽内的白色反光块（球面反射的小亮斑）
  draw.circle(P(1120, 270), radius: (22 * u, 32 * u), fill: rgb("#f4f4f4"), stroke: none)
  draw.circle(P(1128, 268), radius: (10 * u, 18 * u), fill: rgb("#cccccc"), stroke: none)
  // 左侧小高光球（反射的亮球）
  draw.circle(P(980, 392), radius: 16 * u, fill: rgb("#e8e8e8"), stroke: none)
  // 下半部反射的地面网格（弯曲的细黑线）
  for k in range(6) {
    let yy = 408 + k * 26
    draw.catmull(P(936, yy + 10), P(1020, yy - 6), P(1130, yy - 12), P(1240, yy + 2), P(1322, yy + 28), stroke: (paint: ink, thickness: 2.4pt))
  }
  for k in range(6) {
    let xx = 962 + k * 60
    draw.catmull(P(xx, 400), P(xx + 30, 480), P(xx + 6 + k * 4, 568), stroke: (paint: ink, thickness: 2.4pt))
  }
  // 底部黑色反射带（更宽，体现光线差分后的暗区）
  draw.catmull(P(956, 540), P(1058, 570), P(1185, 570), P(1296, 540), stroke: (paint: ink, thickness: 3pt))
  // 下缘暗影
  draw.catmull(P(1000, 560), P(1080, 590), P(1170, 592), P(1250, 560), stroke: (paint: rgb("#666666"), thickness: 3pt))
})
