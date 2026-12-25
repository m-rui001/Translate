// =====================================================================
// 图 10.6  双房间室内导航环境：机器人、货架与点状规划路径
// 原图：fig_10_6.png（627×373 px）。左房浅绿（4 个蓝圆、上下紫色目标区），
// 右房浅橙（6 个灰色货架、3 个蓝圆）；白色圆角矩形为机器人（斜向）；
// 点线为带箭头的穿越路径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 627
#let H = 373
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#9fc4e0")
#let blue-stroke = rgb("#3f7fbf")
#let green-bg = rgb("#e6f2dd")
#let green-stroke = rgb("#7aa85a")
#let orange-bg = rgb("#fbead8")
#let orange-stroke = rgb("#d99a4e")
#let purple = rgb("#c7a6d0")
#let purple-stroke = rgb("#8a4a9a")
#let shelf = rgb("#b8b8b8")
#let path-col = rgb("#1f1f1f")

// 斜向白色机器人
#let robot(cx, cy, w, h, rot) = {
  let pts = ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2))
  let c = calc.cos(rot); let s = calc.sin(rot)
  let tp = pts.map(p => (cx + p.at(0) * c - p.at(1) * s, cy + p.at(0) * s + p.at(1) * c))
  draw.line(..tp.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.3pt + black)
}

#canvas({
  draw.rect(P(0, 0), P(627, 373), fill: white, stroke: none)
  // 左房
  draw.rect(P(8, 6), P(308, 366), fill: green-bg, stroke: 1.5pt + green-stroke)
  // 右房
  draw.rect(P(314, 6), P(622, 366), fill: orange-bg, stroke: 1.5pt + orange-stroke)
  // 目标区（紫色矩形）
  draw.rect(P(120, 15), P(242, 48), fill: purple, stroke: 1.2pt + purple-stroke)
  draw.rect(P(120, 275), P(242, 308), fill: purple, stroke: 1.2pt + purple-stroke)
  // 蓝色圆（左房 4 个）
  for p in ((42, 70), (298, 65), (40, 270), (296, 268)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 12 * u, fill: blue, stroke: 1pt + blue-stroke)
  }
  // 蓝色圆（右房 3 个）
  for p in ((462, 300), (548, 60), (548, 295)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 12 * u, fill: blue, stroke: 1pt + blue-stroke)
  }
  // 货架（右房 6 个灰色矩形）
  for r in ((370, 98, 398, 158), (432, 98, 460, 158), (490, 98, 518, 158), (360, 205, 388, 280), (418, 205, 446, 280), (480, 205, 508, 280)) {
    draw.rect(P(r.at(0), r.at(1)), P(r.at(2), r.at(3)), fill: shelf, stroke: 1pt + luma(120))
  }
  // 机器人
  robot(185, 168, 56, 30, 0.75)
  robot(414, 194, 56, 30, -0.35)
  // 路径 1：左机器人 → 上目标区
  let path(pts, end-mark: true) = {
    let p = pts.map(q => P(q.at(0), q.at(1)))
    draw.line(..p, stroke: (paint: path-col, thickness: 1.3pt, dash: ("dot", 1pt, 3pt)), mark: if end-mark { (end: ">", fill: path-col, scale: 0.5) } else { none })
  }
  path(((175, 148), (128, 108), (140, 66), (168, 50)))
  // 路径 2：下目标区 → 左机器人 → 右机器人 → 货架
  path(((174, 272), (150, 232), (150, 190), (176, 172)), end-mark: false)
  path(((206, 150), (260, 100), (300, 86), (336, 78), (360, 84), (388, 74), (440, 82), (465, 88)))
  path(((470, 96), (462, 130), (462, 160), (468, 192), (492, 196), (500, 210)))
})
