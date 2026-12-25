// 图 3.7 微柱压缩变形序列（(a)–(g)）与滑移系/晶体取向示意
// 原图 1033×265 px；按像素坐标（左上原点、y 向下）量取重绘。
// 左侧：原子环与四组原子簇组成的取向示意（30° 与 0° 标注、θ）；(a) 含滑移系小图的初始微柱；
// (b)–(g) 变形后的微柱显微像（示意灰度近似）：亮色变形区由下向上扩展，柱体呈剪切平行四边形。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 1033
#let P(x, y) = (x * u, -y * u)
#let px(k) = k * u * 1cm

#let ink = rgb("#111111")

#set page(width: W * 1cm, height: 265 * u * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 7pt, lang: "zh", region: "cn")

#let seg(a, b, w: 0.8pt, c: ink, dash: none) = {
  if dash == none {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c, thickness: w))
  } else {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c, thickness: w, dash: dash))
  }
}
#let poly(pts, w: 0.8pt, c: ink, fill: none, closed: false) = {
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), close: closed, fill: fill, stroke: (paint: c, thickness: w))
}
#let ahead(tip, dir, len, hw, c: ink) = {
  let n = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let ux = dir.at(0) / n
  let uy = dir.at(1) / n
  let bx = tip.at(0) - ux * len
  let by = tip.at(1) - uy * len
  let qx = -uy * hw
  let qy = ux * hw
  poly(((tip.at(0), tip.at(1)), (bx - qx, by - qy), (bx + qx, by + qy)), w: 0.2pt, c: c, fill: c, closed: true)
}
#let arrow(a, b, w: px(1.6), head: 5, hw: 2.2, c: ink) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  seg(a, (b.at(0) - dx / n * head * 0.8, b.at(1) - dy / n * head * 0.8), w: w, c: c)
  ahead(b, (dx, dy), head, hw, c: c)
}

// 微柱条带：深灰底 + 亮色变形区（多边形）+ 斑驳灰块 + 细划痕
#let pillar(pts, bright, mottles, x0, x1, y0, y1) = {
  poly(pts, w: 0.3pt, c: rgb("#333333"), fill: rgb("#3a3a3a"), closed: true)
  poly(bright, w: 0.3pt, c: rgb("#9a9a9a"), fill: rgb("#a8a8a8"), closed: true)
  for m in mottles {
    let (mp, col) = m
    poly(mp, w: 0.2pt, c: col, fill: col, closed: true)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1033, 265), fill: white, stroke: none)

  // ==================== 左侧圆形取向示意 ====================
  // 外圈原子环：30 个灰圆，灰度沿环渐变（上部较浅、下部较深）
  let cx = 57
  let cy = 183
  let nr = 30
  for k in range(nr) {
    let ang = k * 360deg / nr
    let xx = cx + 40 * calc.cos(ang)
    let yy = cy + 40 * calc.sin(ang)
    let shade = calc.round(110 + 60 * (0.5 + 0.5 * calc.sin(ang))) + 0
    let v = shade
    let col = rgb(v / 255 * 100%, v / 255 * 100%, v / 255 * 100%)
    draw.circle(P(xx, yy), radius: px(4.8), fill: col, stroke: none)
  }
  // 四个原子簇：中心深灰圆 + 周围 6 个小灰圆
  for (ax, ay) in ((58, 162), (22, 187), (68, 187), (58, 216)) {
    for k in range(6) {
      let ang = k * 60deg + 30deg
      draw.circle(P(ax + 7.6 * calc.cos(ang), ay + 7.6 * calc.sin(ang)), radius: px(3.4), fill: rgb("#9a9a9a"), stroke: (paint: rgb("#555555"), thickness: 0.4pt))
    }
    draw.circle(P(ax, ay), radius: px(3.8), fill: rgb("#2e2e2e"), stroke: none)
  }
  // 两段弧形小箭头（左右各一）
  draw.line(P(35, 181), P(39, 176), P(46, 176), P(50, 179), stroke: (paint: ink, thickness: px(1.4)))
  ahead((50, 174), (1, -0.3), 5, 2.4, c: ink)
  draw.line(P(79, 181), P(83, 176), P(90, 176), P(94, 179), stroke: (paint: ink, thickness: px(1.4)))
  ahead((94, 174), (1, -0.3), 5, 2.4, c: ink)
  // 中心 θ，上下角度标注
  draw.content(P(55, 186), text(size: 9pt, style: "italic")[θ])
  draw.content(P(56, 128), text(font: "Arial", size: 12pt)[30°])
  draw.content(P(58, 247), text(font: "Arial", size: 12pt)[0°])

  // ==================== 各微柱条带 ====================
  // ---------- (a) 初始微柱 + 滑移系小图 ----------
  draw.rect(P(113, 28), P(208, 248), fill: rgb("#3a3a3a"), stroke: none)
  // 小图底板
  draw.rect(P(125, 40), P(196, 131), fill: rgb("#d9d9d9"), stroke: none)
  // 微缩滑移系图（原子 + 细箭头 + 粗箭头）
  for c in ((151, 58), (168, 59), (136, 75), (180, 76), (151, 100), (168, 101), (159, 80)) {
    draw.circle(P(c.at(0), c.at(1)), radius: px(2.6), fill: rgb("#3d3d3d"), stroke: none)
  }
  for c in ((159, 65), (155, 88), (174, 88)) {
    draw.circle(P(c.at(0), c.at(1)), radius: px(2.6), fill: rgb("#c0c0c0"), stroke: (paint: rgb("#555555"), thickness: 0.3pt))
  }
  arrow((142, 108), (150, 92), w: px(0.7), head: 3, hw: 1.2, c: rgb("#666666"))
  arrow((148, 108), (155, 93), w: px(0.7), head: 3, hw: 1.2, c: rgb("#666666"))
  arrow((154, 108), (160, 94), w: px(0.7), head: 3, hw: 1.2, c: rgb("#666666"))
  arrow((138, 70), (177, 70), w: px(1.3), head: 5, hw: 2, c: ink)
  arrow((150, 103), (176, 49), w: px(1.3), head: 5, hw: 2, c: ink)
  arrow((143, 55), (168, 104), w: px(1.3), head: 5, hw: 2, c: ink)
  draw.content(P(134, 70), anchor: "east", text(font: "Arial", size: 3.6pt)[iii])
  draw.content(P(178, 45), text(font: "Arial", size: 3.6pt)[i])
  draw.content(P(170, 106), text(font: "Arial", size: 3.6pt)[ii])
  draw.content(P(160, 118), text(font: "Arial", size: 4.2pt)[滑移系])
  draw.content(P(97, 16), anchor: "north-west", text(size: 9.5pt)[(a)])

  // ---------- (b) ----------
  let x0 = 244
  poly(((x0, 28), (x0 + 97, 28), (x0 + 127, 248), (x0 + 30, 248)), w: 0.3pt, c: rgb("#333333"), fill: rgb("#3a3a3a"), closed: true)
  poly(((x0 + 13, 176), (x0 + 40, 168), (x0 + 95, 152), (x0 + 97, 190), (x0 + 125, 230), (x0 + 127, 248), (x0 + 30, 248), (x0 + 18, 210)), fill: rgb("#a8a8a8"), c: rgb("#9a9a9a"), closed: true, w: 0.2pt)
  for m in (
    (((x0 + 30, 190), (x0 + 55, 180), (x0 + 70, 200), (x0 + 45, 215)), rgb("#8c8c8c")),
    (((x0 + 60, 205), (x0 + 95, 195), (x0 + 105, 225), (x0 + 70, 235)), rgb("#b8b8b8")),
    (((x0 + 40, 225), (x0 + 60, 220), (x0 + 65, 245), (x0 + 35, 245)), rgb("#888888")),
  ) { poly(m.at(0), w: 0.2pt, c: m.at(1), fill: m.at(1), closed: true) }
  // b 的剪切角楔形与 0.7 标注
  poly(((x0 + 9, 174), (x0 + 39, 177), (x0 + 36, 207)), fill: white, c: ink, closed: true, w: px(1.6))
  draw.content(P(x0 + 27, 190), text(size: 8.5pt)[0.7])
  draw.line(P(x0 + 26, 201), P(x0 + 31, 198), P(x0 + 37, 201), stroke: (paint: ink, thickness: px(1.2)))
  draw.content(P(223, 16), anchor: "north-west", text(size: 9.5pt)[(b)])

  // ---------- (c) ----------
  let x0 = 374
  poly(((x0, 28), (x0 + 97, 28), (x0 + 127, 248), (x0 + 30, 248)), w: 0.3pt, c: rgb("#333333"), fill: rgb("#3a3a3a"), closed: true)
  poly(((x0 + 10, 152), (x0 + 60, 145), (x0 + 95, 130), (x0 + 97, 190), (x0 + 125, 230), (x0 + 127, 248), (x0 + 30, 248), (x0 + 14, 185)), fill: rgb("#a8a8a8"), c: rgb("#9a9a9a"), closed: true, w: 0.2pt)
  for m in (
    (((x0 + 20, 165), (x0 + 50, 155), (x0 + 65, 180), (x0 + 35, 195)), rgb("#8a8a8a")),
    (((x0 + 60, 190), (x0 + 95, 180), (x0 + 105, 215), (x0 + 70, 225)), rgb("#b8b8b8")),
    (((x0 + 35, 220), (x0 + 60, 212), (x0 + 70, 242), (x0 + 34, 242)), rgb("#868686")),
  ) { poly(m.at(0), w: 0.2pt, c: m.at(1), fill: m.at(1), closed: true) }
  draw.content(P(353, 16), anchor: "north-west", text(size: 9.5pt)[(c)])

  // ---------- (d) ----------
  let x0 = 505
  poly(((x0, 28), (x0 + 96, 28), (x0 + 126, 248), (x0 + 30, 248)), w: 0.3pt, c: rgb("#333333"), fill: rgb("#3a3a3a"), closed: true)
  poly(((x0 + 10, 132), (x0 + 55, 118), (x0 + 96, 108), (x0 + 96, 190), (x0 + 126, 230), (x0 + 126, 248), (x0 + 30, 248), (x0 + 12, 170)), fill: rgb("#a8a8a8"), c: rgb("#9a9a9a"), closed: true, w: 0.2pt)
  for m in (
    (((x0 + 30, 130), (x0 + 60, 120), (x0 + 70, 150), (x0 + 40, 160)), rgb("#8a8a8a")),
    (((x0 + 55, 170), (x0 + 95, 160), (x0 + 105, 205), (x0 + 65, 210)), rgb("#b6b6b6")),
    (((x0 + 35, 210), (x0 + 60, 205), (x0 + 70, 240), (x0 + 34, 240)), rgb("#848484")),
  ) { poly(m.at(0), w: 0.2pt, c: m.at(1), fill: m.at(1), closed: true) }
  draw.content(P(483, 16), anchor: "north-west", text(size: 9.5pt)[(d)])

  // ---------- (e) ----------
  let x0 = 635
  poly(((x0, 28), (x0 + 96, 28), (x0 + 126, 248), (x0 + 31, 248)), w: 0.3pt, c: rgb("#333333"), fill: rgb("#3a3a3a"), closed: true)
  poly(((x0 + 10, 105), (x0 + 60, 95), (x0 + 95, 84), (x0 + 96, 190), (x0 + 126, 230), (x0 + 126, 248), (x0 + 31, 248), (x0 + 12, 160)), fill: rgb("#a8a8a8"), c: rgb("#9a9a9a"), closed: true, w: 0.2pt)
  for m in (
    (((x0 + 25, 100), (x0 + 60, 92), (x0 + 70, 130), (x0 + 35, 140)), rgb("#8a8a8a")),
    (((x0 + 55, 160), (x0 + 95, 150), (x0 + 105, 200), (x0 + 65, 205)), rgb("#b6b6b6")),
    (((x0 + 35, 205), (x0 + 60, 200), (x0 + 70, 238), (x0 + 34, 238)), rgb("#848484")),
  ) { poly(m.at(0), w: 0.2pt, c: m.at(1), fill: m.at(1), closed: true) }
  draw.content(P(614, 16), anchor: "north-west", text(size: 9.5pt)[(e)])

  // ---------- (f) ----------
  let x0 = 764
  poly(((x0, 28), (x0 + 97, 28), (x0 + 126, 248), (x0 + 30, 248)), w: 0.3pt, c: rgb("#333333"), fill: rgb("#3a3a3a"), closed: true)
  poly(((x0 + 2, 56), (x0 + 60, 48), (x0 + 97, 40), (x0 + 97, 190), (x0 + 126, 230), (x0 + 126, 248), (x0 + 30, 248), (x0 + 6, 120)), fill: rgb("#a8a8a8"), c: rgb("#9a9a9a"), closed: true, w: 0.2pt)
  for m in (
    (((x0 + 25, 60), (x0 + 60, 55), (x0 + 70, 120), (x0 + 35, 125)), rgb("#8c8c8c")),
    (((x0 + 55, 150), (x0 + 95, 140), (x0 + 105, 195), (x0 + 65, 200)), rgb("#b4b4b4")),
    (((x0 + 35, 200), (x0 + 60, 195), (x0 + 70, 238), (x0 + 34, 238)), rgb("#828282")),
  ) { poly(m.at(0), w: 0.2pt, c: m.at(1), fill: m.at(1), closed: true) }
  draw.content(P(746, 16), anchor: "north-west", text(size: 9.5pt)[(f)])

  // ---------- (g) ----------
  let x0 = 924
  poly(((x0, 28), (x0 + 95, 28), (x0 + 95, 248), (x0, 248)), w: 0.3pt, c: rgb("#333333"), fill: rgb("#3a3a3a"), closed: true)
  poly(((x0 + 26, 40), (x0 + 70, 36), (x0 + 95, 36), (x0 + 95, 190), (x0 + 95, 248), (x0, 248), (x0 + 2, 120)), fill: rgb("#a8a8a8"), c: rgb("#9a9a9a"), closed: true, w: 0.2pt)
  for m in (
    (((x0 + 35, 50), (x0 + 70, 45), (x0 + 75, 120), (x0 + 42, 125)), rgb("#8c8c8c")),
    (((x0 + 50, 150), (x0 + 90, 140), (x0 + 92, 195), (x0 + 60, 200)), rgb("#b4b4b4")),
    (((x0 + 25, 200), (x0 + 55, 195), (x0 + 60, 240), (x0 + 20, 240)), rgb("#828282")),
  ) { poly(m.at(0), w: 0.2pt, c: m.at(1), fill: m.at(1), closed: true) }
  draw.content(P(896, 16), anchor: "north-west", text(size: 9.5pt)[(g)])
})
