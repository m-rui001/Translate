// 图 2.79 —— 自然选择：甲虫基因型频率在鸟类捕食前后改变
// 原图 4086×1293，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 4086
#let H = 1293
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  // 椭圆容器与草
  let field(cx, cy) = {
    // 草叶（多个绿色弧形叶片）
    let greens = (rgb("#39b54a"), rgb("#7ed957"), rgb("#22a03a"), rgb("#5ecf5e"), rgb("#9be86a"), rgb("#1f9c3a"))
    for i in range(14) {
      let x = cx - 500 + i * 78
      let col = greens.at(calc.rem(i, 6))
      let top = cy - 420 - (if calc.rem(i, 3) == 0 { 30 } else { 0 })
      let pts = ((x - 40, cy + 560), (x - 55, cy + 100), (x - 10, top), (x + 45, cy + 60), (x + 55, cy + 560))
      pl(pts, fill: col, stroke: st(o, 4pt), close: true)
    }
    // 椭圆轮廓遮罩（用粗边重描，内部草叶略超界）
    curve(((cx - 620, cy), (cx - 610, cy - 280), (cx - 430, cy - 540), (cx - 150, cy - 600), (cx + 130, cy - 610), (cx + 450, cy - 480), (cx + 620, cy - 200), (cx + 640, cy + 100), (cx + 520, cy + 380), (cx + 250, cy + 560), (cx - 60, cy + 590), (cx - 400, cy + 500), (cx - 590, cy + 240)), stroke: st(o, 10pt), close: true)
    // 白色外侧遮罩（为简化：用白色弧带覆盖草叶超出部分）
    curve(((cx - 610, cy - 280), (cx - 600, cy - 360), (cx - 510, cy - 440)), stroke: st(white, 14pt))
  }
  field(640, 640)
  // 甲虫图标
  let bug(cx, cy, lab, col) = {
    // 身体
    circle(cx, cy, 44, fill: col, stroke: st(o, 4pt))
    circle(cx, cy - 44, 24, fill: col, stroke: st(o, 4pt))
    // 六条腿
    for (dy, dx) in ((-30, 52), (0, 60), (26, 52), (-30, -52), (0, -60), (26, -52)) {
      ln((cx, cy + dy), (cx + dx, cy + dy + (if dy < 0 { -22 } else { 22 })), stroke: st(o, 4pt))
    }
    txt(cx, cy, lab, size: 6.5pt)
    txt(cx, cy - 44, lab, size: 6.5pt)
  }
  let g = rgb("#9be86a")
  let b = rgb("#3fa9f5")
  let bl = rgb("#1f6fd0")
  // 左侧甲虫（AA 绿、Aa 浅蓝、aa 深蓝）
  bug(640, 230, "", g); bug(400, 700, "", b); bug(880, 580, "", b); bug(470, 470, "", b)
  bug(760, 800, "", g); bug(550, 870, "", g); bug(720, 540, "", bl); bug(340, 580, "", b)
  bug(990, 690, "", b); bug(330, 850, "", g); bug(280, 560, "", b); bug(310, 690, "", bl); bug(1010, 830, "", b)
  bug(560, 600, "", bl)
  // 鸟头
  circle(1650, 250, 180, fill: white, stroke: st(o, 4pt))
  // 鸟头形状
  curve(((1560, 400), (1600, 330), (1620, 270), (1660, 220), (1730, 190), (1790, 210), (1820, 260), (1810, 330), (1770, 390), (1700, 420), (1630, 415)), fill: rgb("#9a7a85"), stroke: st(o, 5pt), close: true)
  // 喙
  pl(((1610, 280), (1500, 300), (1510, 320), (1610, 330)), fill: rgb("#f0a030"), stroke: st(o, 4pt), close: true)
  circle(1720, 270, 20, fill: o, stroke: none)
  circle(1680, 270, 26, fill: o, stroke: none)
  // 选择箭头
  arr((1750, 300), (2700, 300), col: o, t: 16pt, scale: 1.4)
  txt(2230, 430, "选择", size: 12.7pt)
  // 右侧字段
  field(3300, 640)
  bug(3300, 300, "", g); bug(3470, 560, "", b); bug(3120, 460, "", b)
  bug(3410, 780, "", g); bug(3220, 850, "", g); bug(3500, 640, "", b)
  bug(3480, 900, "", b); bug(3110, 690, "", b)
})
