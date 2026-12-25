// ============================================================
// 练习题图(p120 第 4 题)-- "Physicalness"(身体性/实体感):人物抱物的线稿
// 顶部衬线标题 Physicalness;下方为侧身低头、双臂环抱大件物品的人物轮廓。
// 原图:figures/fig_ex_p120_4.png(184×299 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 184
#let H = 299
#let wcm = 5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#4a4a4a")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 6pt)

#let L(pts, th: 1.2pt, paint: ink, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
#let E(cx, cy, rx, ry, rot: 0deg, fill: white, th: 1.2pt) = {
  let pts = range(0, 37).map(i => {
    let a = i / 36 * 2 * calc.pi
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    let c = calc.cos(rot)
    let s = calc.sin(rot)
    (cx + x * c - y * s, cy + x * s + y * c)
  })
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill,
    stroke: (paint: ink, thickness: th), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题
  draw.content(P(92, 26), anchor: "center",
    text(font: serif, size: 12pt, fill: rgb("#222222"))[Physicalness])

  // ---------- 头部(低头侧向左) ----------
  E(84, 88, 24, 19, rot: -28deg, fill: white, th: 1.3pt)
  // 后脑/头发轮廓
  L(((96, 72), (112, 78), (116, 96), (106, 110), (94, 106), (102, 92)), th: 1.2pt)

  // ---------- 上身(前倾,宽厚) ----------
  L(((94, 104), (114, 108), (127, 126), (130, 158), (124, 196), (110, 220),
     (86, 218), (78, 190), (84, 150), (80, 118)), fill: white, th: 1.3pt, close: true)

  // ---------- 环抱的双臂与怀中物 ----------
  // 左臂大弧
  L(((80, 116), (56, 128), (38, 146), (34, 166), (48, 180), (74, 180), (98, 176),
     (108, 164), (96, 152), (72, 154)), fill: white, th: 1.3pt, close: true)
  // 右臂
  L(((126, 132), (138, 150), (138, 172), (128, 188), (106, 190), (92, 180),
     (104, 170), (120, 164), (116, 146)), fill: white, th: 1.3pt, close: true)
  // 怀中物(圆润大包裹)
  E(96, 156, 30, 26, rot: -8deg, fill: white, th: 1.2pt)
  L(((74, 150), (86, 144), (104, 144), (114, 150)), th: 1.0pt)
  L(((82, 172), (94, 178), (108, 176)), th: 1.0pt)

  // ---------- 双腿 ----------
  // 左腿
  L(((80, 212), (72, 240), (70, 268), (76, 288), (92, 292), (102, 284), (96, 264),
     (98, 236), (102, 216)), fill: white, th: 1.3pt, close: true)
  // 右腿
  L(((106, 210), (108, 240), (114, 268), (122, 286), (136, 288), (142, 278),
     (132, 258), (128, 230), (126, 204)), fill: white, th: 1.3pt, close: true)
}, length: 1cm)
