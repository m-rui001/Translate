// ============================================================
// 练习题图(p120 第 2 题)-- "Expressivity"(表达性):求婚/献爱心场景线稿
// 左侧单膝跪地的人物向右侧站立人物递上心意,两人头部之间有爱心,
// 身后是浅灰大圆作为视觉背景。顶部为衬线标题 Expressivity。
// 原图:figures/fig_ex_p120_2.png(180×299 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 180
#let H = 299
#let wcm = 5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#3e3e3e")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 6pt)

#let L(pts, th: 1.15pt, paint: ink, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
#let E(cx, cy, rx, ry, rot: 0deg, fill: white, th: 1.15pt) = {
  let pts = range(0, 41).map(i => {
    let a = i / 40 * 2 * calc.pi
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    let c = calc.cos(rot)
    let s = calc.sin(rot)
    (cx + x * c - y * s, cy + x * s + y * c)
  })
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill,
    stroke: (paint: ink, thickness: th), close: true)
}
// 爱心(参数采样)
#let heart(cx, cy, s) = {
  let pts = range(0, 41).map(i => {
    let t = i / 40 * 2 * calc.pi
    let x = 16 * calc.pow(calc.sin(t), 3)
    let y = -(13 * calc.cos(t) - 5 * calc.cos(2 * t) - 2 * calc.cos(3 * t) - calc.cos(4 * t))
    (cx + x * s / 16, cy + y * s / 16)
  })
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: white,
    stroke: (paint: ink, thickness: 1.0pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题
  draw.content(P(90, 24), anchor: "center",
    text(font: serif, size: 11pt, fill: ink)[Expressivity])

  // ---------- 背景大圆 ----------
  E(102, 105, 60, 54, fill: rgb("#f6f6f6"), th: 0.8pt)

  // ---------- 右侧站立人物 ----------
  // 头
  E(138, 100, 16, 22, rot: -12deg, fill: white, th: 1.2pt)
  // 后脑发髻/另一侧轮廓
  E(152, 108, 9, 13, rot: -15deg, fill: white, th: 1.0pt)
  // 身体(长衣)
  L(((122, 126), (132, 118), (148, 122), (156, 140), (158, 180), (156, 225),
     (150, 262), (138, 270), (128, 262), (120, 268), (112, 258), (116, 205),
     (114, 165)), fill: white, th: 1.2pt, close: true)
  // 手臂(抬在胸前)
  L(((128, 140), (116, 148), (108, 142), (118, 130), (132, 128)), fill: white, th: 1.1pt, close: true)
  L(((142, 146), (128, 156), (120, 150)), th: 1.1pt)

  // ---------- 爱的信物(手部之间) ----------
  E(112, 150, 7, 9, rot: 20deg, fill: white, th: 1.0pt)

  // ---------- 左侧单膝跪地人物 ----------
  // 头
  E(64, 124, 15, 20, rot: -8deg, fill: white, th: 1.2pt)
  // 上身(前倾)
  L(((52, 142), (68, 138), (82, 148), (88, 170), (84, 204), (70, 220), (46, 214),
     (40, 190), (44, 162)), fill: white, th: 1.2pt, close: true)
  // 伸出的手臂与手
  L(((72, 152), (88, 160), (104, 170), (110, 182), (100, 190), (86, 178), (74, 170)),
    fill: white, th: 1.15pt, close: true)
  // 跪地的腿(左膝着地)
  L(((46, 214), (30, 226), (16, 238), (10, 252), (22, 260), (44, 250), (64, 238)), th: 1.2pt)
  L(((70, 218), (78, 244), (88, 266), (96, 286), (110, 288), (112, 276), (98, 262),
     (92, 236), (86, 214)), fill: white, th: 1.2pt, close: true)
  // 后脚
  L(((10, 252), (4, 262), (14, 268), (28, 262)), th: 1.15pt)

  // ---------- 两人头顶之间的爱心 ----------
  heart(100, 88, 9)
}, length: 1cm)
