// =====================================================================
// 图 10.7 —— 地球辐射带（Van Allen belts）截面：内辐射带（青色）与外辐射带（灰色）
// 以及自转轴/磁轴倾角。
// 原图：fig_10.7.png（617×333 px）
// 纯 CeTZ：椭圆弧线带（用密集线段填充）、中央地球经纬网格、标注箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 333
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let gray = rgb("#8a8a8a")
#let cyan = rgb("#8ad4e0")
#let orange = rgb("#e0602a")

// 画椭圆弧带：中心(cx,cy)，半轴 a,b，角度范围 a0..a1，厚度 th
#let arcband(cx, cy, a, b, a0, a1, th, color) = {
  let n = 60
  let prev = P(cx + a * calc.cos(a0 * 1deg), cy + b * calc.sin(a0 * 1deg))
  for i in range(1, n + 1) {
    let ang = (a0 + (a1 - a0) * i / n) * 1deg
    let cur = P(cx + a * calc.cos(ang), cy + b * calc.sin(ang))
    draw.line(prev, cur, stroke: (paint: color, thickness: th))
    prev = cur
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 背景淡蓝渐变（水平色带）
  for i in range(20) {
    let t = i / 19
    let c = rgb(int(245 - 20 * t), int(248 - 15 * t), int(252 - 8 * t))
    draw.rect(P(0, i * H / 20), P(W, (i + 1) * H / 20), fill: c, stroke: none)
  }

  // ================= 外辐射带（灰色大弧） =================
  // 左侧
  arcband(255, 160, 240, 90, 95, 245, 42pt, gray)
  // 右侧
  arcband(365, 160, 240, 90, -65, 85, 42pt, gray)
  // 顶部连接？原图左右灰带在顶部连成一片，近似留空中间
  // 中心左侧外带下弧
  arcband(255, 180, 230, 80, 250, 280, 30pt, gray)
  arcband(365, 180, 230, 80, 260, 290, 30pt, gray)

  // ================= 内辐射带（青色小弧） =================
  arcband(235, 150, 125, 55, 100, 250, 42pt, cyan)
  arcband(385, 160, 125, 55, -70, 80, 42pt, cyan)

  // ================= 中央地球 =================
  let cx = 308
  let cy = 160
  draw.circle(P(cx, cy), radius: 63 * u, fill: orange, stroke: none)
  // 纬线
  for k in range(-3, 4) {
    let yy = cy + k * 17
    let half = calc.sqrt(calc.max(63 * 63 - (yy - cy) * (yy - cy), 0))
    draw.line(P(cx - half, yy), P(cx + half, yy), stroke: (paint: rgb("#f8c8a8"), thickness: 1pt))
  }
  // 经线
  for k in range(-3, 4) {
    let off = k * 15
    let prev = none
    for i in range(0, 21) {
      let t = i / 20
      let yy = cy - 63 + t * 126
      let half = calc.sqrt(calc.max(63 * 63 - (yy - cy) * (yy - cy), 0))
      let xx = cx + off * (half / 63)
      if prev != none {
        draw.line(prev, P(xx, yy), stroke: (paint: rgb("#f8c8a8"), thickness: 1pt))
      }
      prev = P(xx, yy)
    }
  }

  // ================= 轴线 =================
  // 自转轴（竖直，黑粗）
  let prev = P(310, 35)
  for i in range(1, 16) {
    let t = i / 15
    let y = 35 + t * 255
    draw.line(prev, P(310 + t * 4, y), stroke: (paint: black, thickness: 3.4pt))
    prev = P(310 + t * 4, y)
  }
  // 磁轴（略斜，左侧）
  draw.line(P(296, 30), P(332, 310), stroke: (paint: black, thickness: 3.4pt))

  // ================= 标注 =================
  // Rotational Axis
  T(355, 38, [自转], size: 13pt)
  T(355, 58, [轴], size: 13pt)
  draw.line(P(360, 70), P(322, 90), stroke: (paint: black, thickness: 1.8pt))
  draw.line(P(322, 90), P(332, 86), stroke: 1.8pt)
  draw.line(P(322, 90), P(333, 94), stroke: 1.8pt)
  // Magnetic Axis
  T(210, 285, [磁], size: 13pt)
  T(210, 307, [轴], size: 13pt)
  draw.line(P(240, 280), P(292, 250), stroke: (paint: black, thickness: 1.8pt))
  draw.line(P(292, 250), P(280, 254), stroke: 1.8pt)
  draw.line(P(292, 250), P(283, 261), stroke: 1.8pt)

  // 带标签
  T(60, 140, [外辐射带], size: 13pt)
  T(170, 155, [内辐射带], size: 13pt)
  T(540, 170, [外辐射带], size: 13pt)
  T(420, 185, [内辐射带], size: 13pt)
})
