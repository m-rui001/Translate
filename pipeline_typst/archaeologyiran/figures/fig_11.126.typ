// =====================================================================
// 图 11.126 —— Tol-e Ajori：带有楔形文字铭文的釉面砖碎片（巴塞罗 2017: pls 2a、3a）
// 原图：figures/fig_11.126.jpg（977×382）
// 说明：上排为两件釉面砖照片（左：褐色/橄榄色釉残片，右：浅灰蓝色釉刻铭残片），
//       各附 1 cm 比例尺；下排为对应铭文的线图：黑色实心楔形笔划、
//       蓝色/粉红斜线填充的复原补块、红色虚线与点线复原边界，
//       左下残片编号 96，右下残片编号 9。
//       照片质感与楔形笔划为简化矢量示意（位置、配色、比例尺一致）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 977
#let H = 382
#let u = 17.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 17.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let blue = rgb("#5b86b5")
#let red = rgb("#c44a4a")
#let pink = rgb("#d98a9a")
#let brickl = rgb("#a89b72")
#let brickd = rgb("#6e6544")
#let brickr = rgb("#b9b9ad")
#let brickr2 = rgb("#8f8f86")

// 折线
#let pl(pts, th: 0.7pt, col: ink, close: false) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if close { draw.line(close: true, ..arr, stroke: (paint: col, thickness: th)) }
  else { draw.line(..arr, stroke: (paint: col, thickness: th, join: "round")) }
}
// 多边形
#let poly(pts, fill: none, th: 0.7pt, col: ink, close: true) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, fill: fill, stroke: (paint: col, thickness: th))
}
// 斜线填充区（用细斜线近似排线；clip 不易做，这里直接画在区域内的多条短线）
#let hatch(x0, y0, x1, y1, step: 5, col: blue, ang: 45deg) = {
  // 以水平线 + 旋转裁剪的方式过于复杂，改为在包围盒内画平行斜线（在矩形内）
  let n = int(((x1 - x0) + (y1 - y0)) / step)
  for i in range(n) {
    let t = i * step
    let xa = x0 + calc.max(0, t - (y1 - y0))
    let xb = x0 + calc.min(t, x1 - x0)
    let ya = y0 + calc.max(0, t - (x1 - x0))
    let yb = y0 + calc.min(t, y1 - y0)
    draw.line(P(xa, yb), P(xb, ya), stroke: (paint: col, thickness: 0.5pt))
  }
}
// 楔形（三角形笔划）：尖端在 (x,y)，向 angle 方向伸展长 Lw、宽 Ww
#let wedge(x, y, len: 30, wid: 8, ang: 0deg, head: 12) = {
  // 简化：主三角 + 尾部长条（用多边形按屏幕坐标近似）
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  let tip = (x, y)
  let nx = -sa
  let ny = ca
  let pts = (
    (x, y),
    (x + ca * head + nx * wid, y + sa * head + ny * wid),
    (x + ca * len + nx * wid * 0.45, y + sa * len + ny * wid * 0.45),
    (x + ca * len - nx * wid * 0.45, y + sa * len - ny * wid * 0.45),
    (x + ca * head - nx * wid, y + sa * head - ny * wid),
  )
  poly(pts, fill: ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左上：残片照片（褐色釉） ====================
  // 砖块外形（左侧破损的斜角）
  poly(((38, 30), (60, 16), (150, 12), (300, 16), (440, 12), (505, 22), (508, 60), (500, 110), (505, 150), (300, 144), (180, 152), (120, 140), (80, 128), (55, 120), (42, 100), (36, 60)), fill: brickl, th: 0.8pt, col: rgb("#4a4430"))
  // 釉色斑块（深浅不一的褐色/橄榄色/赭色）
  poly(((60, 30), (160, 20), (250, 26), (230, 60), (140, 66), (70, 58)), fill: brickd)
  poly(((170, 70), (300, 60), (380, 70), (370, 110), (250, 116), (170, 100)), fill: rgb("#8d7a45"))
  poly(((70, 76), (160, 82), (200, 120), (120, 128), (60, 110)), fill: rgb("#7a6a3c"))
  poly(((300, 20), (430, 18), (470, 40), (460, 76), (350, 80), (300, 60)), fill: rgb("#8b8350"))
  poly(((380, 84), (500, 80), (504, 140), (390, 136), (360, 112)), fill: rgb("#6c6340"))
  poly(((240, 120), (360, 118), (360, 140), (250, 142)), fill: rgb("#5a5133"))
  poly(((120, 30), (160, 26), (170, 60), (130, 66)), fill: rgb("#c9b98a"))
  // 表面颗粒（小点）
  for i in range(40) {
    let xx = 60 + calc.rem(i * 37, 430)
    let yy = 24 + calc.rem(i * 53, 110)
    draw.circle(P(xx, yy), radius: 0.9 * L, fill: rgb("#4e4830"), stroke: none)
  }
  // 1 cm 比例尺
  draw.rect(P(520, 128), P(548, 134), fill: ink, stroke: none)
  draw.content(P(534, 120), text(size: 6pt)[1 cm], anchor: "center")

  // ==================== 右上：残片照片（浅灰蓝色釉，带铭文） ====================
  poly(((618, 22), (640, 8), (760, 6), (880, 10), (940, 18), (944, 60), (938, 100), (942, 140), (860, 146), (760, 140), (680, 146), (616, 138), (610, 100), (614, 60)), fill: brickr, th: 0.8pt, col: rgb("#55554e"))
  // 釉面深浅斑块
  poly(((630, 26), (760, 16), (860, 24), (850, 70), (720, 76), (634, 62)), fill: rgb("#d2d2c6"))
  poly(((620, 76), (730, 80), (720, 132), (630, 130)), fill: rgb("#96968c"))
  poly(((760, 84), (930, 80), (936, 134), (780, 138)), fill: rgb("#a6a69a"))
  poly(((780, 20), (930, 24), (928, 70), (790, 72)), fill: rgb("#c2c2b4"))
  // 楔形刻铭残迹（浅灰蓝横竖线）
  for i in range(9) {
    draw.line(P(650 + i * 26, 30 + i * 3), P(690 + i * 26, 26 + i * 3), stroke: (paint: rgb("#7b8494"), thickness: 1.2pt))
  }
  for i in range(6) {
    draw.line(P(640, 50 + i * 14), P(660, 56 + i * 14), stroke: (paint: rgb("#7b8494"), thickness: 1.0pt))
  }
  for i in range(8) {
    draw.circle(P(660 + calc.rem(i * 41, 260), 40 + calc.rem(i * 31, 90)), radius: 1.4 * L, fill: rgb("#5f5f55"), stroke: none)
  }
  // 1 cm 比例尺
  draw.rect(P(950, 146), P(975, 152), fill: ink, stroke: none)
  draw.content(P(962, 138), text(size: 6pt)[1 cm], anchor: "center")

  // ==================== 左下：编号 96 铭文线图 ====================
  // 蓝灰色外轮廓（砖形，略不规则）
  pl(((92, 232), (110, 220), (160, 214), (240, 210), (330, 208), (420, 212), (500, 218), (516, 238), (510, 280), (514, 320), (506, 360), (400, 370), (300, 366), (200, 372), (120, 368), (86, 352), (92, 320), (90, 280)), th: 0.8pt, col: blue, close: true)
  // 左端复原区（红色虚线与点线）
  pl(((84, 356), (24, 350), (30, 300), (60, 250), (96, 222)), th: 0.6pt, col: red, close: true)
  draw.line(P(20, 348), P(28, 300), stroke: (paint: red, thickness: 0.5pt, dash: (2pt, 2pt)))
  draw.line(P(28, 300), P(58, 250), stroke: (paint: red, thickness: 0.5pt, dash: (2pt, 2pt)))
  draw.line(P(58, 250), P(96, 222), stroke: (paint: red, thickness: 0.5pt, dash: (2pt, 2pt)))
  draw.line(P(84, 356), P(96, 360), stroke: (paint: red, thickness: 0.5pt, dash: (2pt, 2pt)))
  // 蓝色斜线补块（两处）
  hatch(120, 244, 170, 268, step: 5, col: blue)
  hatch(228, 252, 274, 280, step: 5, col: blue)
  // 粉红斜线补块（顶部一处）
  hatch(252, 222, 320, 250, step: 5, col: pink)
  // 黑色楔形笔划（依原图位置简化）
  // 左下斜向长笔
  poly(((112, 276), (132, 266), (188, 344), (178, 356)), fill: ink)
  // 竖笔（上粗下细）
  poly(((150, 240), (176, 236), (196, 290), (190, 310), (176, 300)), fill: ink)
  // 主横笔（向右的长楔）
  poly(((190, 286), (250, 262), (340, 282), (372, 286), (360, 298), (280, 292), (210, 310)), fill: ink)
  // 中部竖笔与斜笔
  poly(((250, 240), (268, 244), (280, 268), (260, 268)), fill: ink)
  poly(((200, 286), (228, 296), (180, 350), (168, 344)), fill: ink)
  // 底部弧形笔
  pl(((180, 330), (230, 356), (290, 360)), th: 5pt, col: ink)
  // 编号 96
  draw.content(P(100, 362), text(size: 6.5pt, fill: blue)[96], anchor: "center")

  // ==================== 右下：编号 9 铭文线图 ====================
  // 蓝灰色外轮廓
  pl(((610, 226), (640, 212), (720, 206), (820, 204), (910, 208), (930, 220), (934, 280), (930, 340), (936, 362), (860, 368), (760, 364), (660, 368), (612, 360), (606, 300)), th: 0.8pt, col: blue, close: true)
  // 右侧复原区（虚线/点线）
  pl(((912, 240), (950, 236), (952, 300), (948, 360), (920, 366)), th: 0.6pt, col: red)
  draw.line(P(950, 236), P(952, 300), stroke: (paint: red, thickness: 0.5pt, dash: (2pt, 2pt)))
  draw.line(P(952, 300), P(948, 360), stroke: (paint: red, thickness: 0.5pt, dash: (2pt, 2pt)))
  // 粉红小块（右缘）
  hatch(900, 252, 922, 292, step: 5, col: pink)
  // 黑色楔形笔划（依原图：左侧竖笔 + 中央横笔 + 上下分叉）
  // 左侧大竖笔（上下分叉）
  poly(((686, 232), (710, 228), (722, 280), (716, 320), (720, 356), (694, 360), (684, 320), (680, 280)), fill: ink)
  // 上部分叉斜笔
  poly(((720, 236), (760, 248), (800, 270), (790, 284), (740, 268), (716, 260)), fill: ink)
  poly(((770, 250), (810, 230), (826, 244), (800, 270)), fill: ink)
  // 中央长横笔
  poly(((718, 286), (800, 288), (890, 284), (892, 296), (806, 300), (720, 302)), fill: ink)
  // 下部分叉
  poly(((716, 318), (770, 320), (820, 300), (830, 310), (770, 338), (718, 336)), fill: ink)
  poly(((740, 340), (790, 344), (824, 354), (812, 364), (760, 356)), fill: ink)
  // 右缘小笔
  poly(((896, 240), (918, 236), (926, 258), (908, 266)), fill: ink)
  poly(((900, 302), (922, 300), (926, 324), (906, 328)), fill: ink)
  // 编号 9
  draw.content(P(926, 366), text(size: 6.5pt, fill: blue)[9], anchor: "center")
})
