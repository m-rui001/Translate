// ============================================================
// 图 4-3：粗糙三角形网格的光滑阴影修正对比
// 左：平直三角形（蓝色）位于光滑曲面（虚线弧）之下，太阳光照在
// 平坦面上产生生硬阴影；右：曲面化后的蓝色区域，法线随位置变化。
// 坐标沿用原图 849×282 像素。
// ============================================================
#set page(width: 849pt, height: 282pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let sun-col = rgb(245, 225, 20)
#let blue = rgb(45, 160, 215)

// 太阳（圆 + 8 条三角/线状光芒）
#let draw-sun(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r, fill: sun-col, stroke: 2pt + sun-col)
  for k in range(8) {
    let a = k * 45 * calc.pi / 180
    let x0 = cx + (r + 6) * calc.cos(a)
    let y0 = cy + (r + 6) * calc.sin(a)
    let x1 = cx + (r + 17) * calc.cos(a)
    let y1 = cy + (r + 17) * calc.sin(a)
    draw.line(P(x0, y0), P(x1, y1), stroke: 5pt + sun-col)
  }
}

// 眼睛/相机小图标：白色三角形 + 灰色镜片 + 黑色轮廓
#let draw-eye(cx, cy) = {
  draw.line(..(P(cx - 26, cy - 18), P(cx + 20, cy + 8), P(cx - 10, cy + 22)), close: true, fill: rgb(235, 235, 235), stroke: 1.6pt + black)
  draw.line(..(P(cx - 4, cy - 2), P(cx + 16, cy + 6), P(cx + 8, cy + 18)), close: true, fill: rgb(165, 165, 165), stroke: 1.4pt + black)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 282), fill: white, stroke: none)

  // ================= 左图 =================
  // 光滑虚线穹顶
  let arc = ()
  for i in range(41) {
    let t = i / 40
    let x = 82 + 300 * t
    let y = 235 - 108 * calc.sin(calc.pi * t)
    arc += (P(x, y),)
  }
  draw.line(..arc, stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  // 蓝色平直三角形
  draw.line(..(P(88, 235), P(205, 155), P(310, 235)), close: true, fill: blue, stroke: none)
  // 太阳与眼睛
  draw-sun(352, 40, 25)
  draw-eye(45, 80)
  // 三条黄色太阳光线（射向三角形表面）
  for (tx, ty) in ((145, 200), (190, 167), (240, 185)) {
    draw.line(P(332, 52), P(tx, ty), stroke: 3pt + sun-col, mark: (end: "stealth", scale: 0.7, fill: sun-col))
  }

  // ================= 右图 =================
  // 光滑蓝色曲面（填充到基线 y=235）
  let surf = (P(470, 235),)
  for i in range(41) {
    let t = i / 40
    let x = 470 + 362 * t
    let y = 235 - 112 * calc.sin(calc.pi * t * 0.62)
    surf += (P(x, y),)
  }
  surf += (P(832, 235),)
  draw.line(..surf, close: true, fill: blue, stroke: 1.4pt + black)
  draw-sun(790, 42, 25)
  draw-eye(455, 82)
  // 表面两个法线（蓝色箭头 + 法线标记）
  for (px, py, nx, ny, ang) in ((575, 155, 572, 168, -95), (655, 132, 652, 140, -70)) {
    draw.line(P(px, py - 34), P(px, py + 10), stroke: 2pt + blue, mark: (end: "stealth", scale: 0.7, fill: blue))
    // 切向短棒（橙色）与法线弧
    let a = ang * calc.pi / 180
    let tx = px + 26 * calc.cos(a)
    let ty = py + 26 * calc.sin(a)
    draw.line(P(px - 22 * calc.cos(a), py - 22 * calc.sin(a)), P(tx, ty), stroke: 2pt + rgb(220, 130, 40))
    // 法线角弧
    let ap = ()
    for i in range(13) {
      let th = (ang - 90 + 90 * i / 12) * calc.pi / 180
      ap += (P(px + 20 * calc.cos(th), py + 20 * calc.sin(th)),)
    }
    draw.line(..ap, stroke: 1pt + blue)
  }
  // 太阳光线（射向两个表面点）
  for (tx, ty) in ((575, 155), (652, 140)) {
    draw.line(P(770, 55), P(tx, ty), stroke: 3pt + sun-col, mark: (end: "stealth", scale: 0.7, fill: sun-col))
  }

  // 底部绿色分隔线
  draw.line(P(14, 268), P(836, 268), stroke: 4pt + rgb(0, 71, 49))
})
