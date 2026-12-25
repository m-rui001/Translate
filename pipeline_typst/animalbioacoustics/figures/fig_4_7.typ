// 图 4.7 简单录音链示意：水听器 → 放大器 → 声卡（中文标注）
#set page(width: 12cm, height: 6.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 827
#let H = 476
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#1f6fb5")
#let gear = luma(105)

// 齿轮图标
#let gear-icon(cx, cy, r, teeth: 10) = {
  let pts = ()
  for i in range(teeth * 2) {
    let a = i * 180deg / teeth
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.78 }
    pts.push(P(cx + calc.cos(a) * rr, cy + calc.sin(a) * rr))
  }
  draw.line(..pts, close: true, fill: gear, stroke: luma(75))
  draw.circle(P(cx, cy), radius: r * 0.32 * u, fill: white, stroke: luma(75))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左下：水听器（黑圆 + 蓝色水波） =====
  draw.circle(P(188, 430), radius: 26 * u, fill: luma(15), stroke: luma(5))
  // 水波（三组蓝色波浪线）
  for k in range(3) {
    let yy = 340 + k * 26
    let pts = ()
    for i in range(41) {
      let x = 20 + i * 4.6
      let y = yy + 10 * calc.sin(i * 30deg)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: 3.0pt + blue)
  }
  // 水听器标签
  draw.content(P(285, 410), anchor: "west", text(size: 13pt, fill: ink)[水听器])

  // 电缆：水听器 → 放大器
  let cable = ((188, 404), (188, 350), (215, 290), (270, 240), (330, 210))
  draw.line(..cable.map(((x, y)) => P(x, y)), stroke: 4.5pt + ink)

  // ===== 中上：放大器（灰色方框 + 两个齿轮 + 箭头） =====
  draw.rect(P(330, 120), P(530, 248), fill: luma(232), stroke: 0.8pt + luma(190))
  gear-icon(400, 186, 36, teeth: 12)
  gear-icon(460, 186, 36, teeth: 12)
  // 齿轮上的方向箭头
  draw.line(P(406, 196), P(430, 172), stroke: 2.2pt + ink)
  draw.line(..(P(430, 172), P(416, 170), P(426, 182)), close: true, fill: ink, stroke: none)
  draw.line(P(454, 172), P(430, 196), stroke: 2.2pt + ink)
  draw.line(..(P(430, 196), P(444, 198), P(434, 186)), close: true, fill: ink, stroke: none)
  draw.content(P(430, 276), anchor: "center", text(size: 13pt, fill: ink)[放大器])

  // 电缆：放大器 → 声卡（右侧电脑）
  let cable2 = ((530, 170), (575, 170), (600, 130), (640, 120), (670, 140))
  draw.line(..cable2.map(((x, y)) => P(x, y)), stroke: 4.5pt + ink)

  // ===== 右上：电脑/声卡 =====
  // 显示器外壳
  draw.line(..(P(672, 62), P(838, 62), P(838, 240), P(672, 240)), close: true, fill: luma(225), stroke: 5pt + luma(190))
  // 屏幕
  draw.rect(P(686, 78), P(824, 196), fill: luma(60), stroke: luma(40))
  // 屏幕高光
  draw.line(P(690, 82), P(820, 82), stroke: 1.0pt + luma(90))
  // 下边框按键与标志
  draw.circle(P(755, 220), radius: 10 * u, fill: luma(180), stroke: luma(140))
  draw.line(P(704, 214), P(724, 214), stroke: 2.5pt + luma(180))
  // 支架
  draw.line(..(P(738, 240), P(760, 240), P(755, 290), P(743, 290)), close: true, fill: luma(205), stroke: luma(170))
  // 底座
  draw.line(..(P(690, 372), P(634, 396), P(634, 414), P(700, 414), P(912, 414), P(912, 396), P(880, 372)), close: true, fill: luma(215), stroke: luma(170))
  // 键盘区（小格子）
  for i in range(4) {
    for j in range(2) {
      draw.rect(P(690 + i * 44, 386 + j * 12), P(726 + i * 44, 394 + j * 12), fill: luma(190), stroke: luma(160))
    }
  }
  draw.content(P(790, 450), anchor: "center", text(size: 13pt, fill: ink)[声卡])
})
