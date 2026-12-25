// 图 6.9 平面波在空气-水界面的反射与透射：(左) 空气中声源→水中 (右) 水中声源→空气
#set page(width: 13cm, height: 6.93cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 816
#let H = 435
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#1f3fa8")
#let green = rgb("#1f6a2a")
#let red = rgb("#d03020")

// 直升机剪影
#let heli(cx, cy, s: 1.0) = {
  // 机身
  let ell = ()
  for i in range(28) {
    let a = i * 12.857deg
    ell.push(P(cx + calc.cos(a) * 30 * s, cy + calc.sin(a) * 18 * s))
  }
  draw.line(..ell, close: true, fill: ink, stroke: ink)
  // 尾梁
  draw.line(P(cx - 26 * s, cy - 4 * s), P(cx - 66 * s, cy - 10 * s), stroke: 4pt + ink)
  // 尾翼
  draw.line(P(cx - 58 * s, cy - 24 * s), P(cx - 60 * s, cy + 8 * s), stroke: 3pt + ink)
  // 旋翼
  draw.line(P(cx - 42 * s, cy - 24 * s), P(cx + 38 * s, cy - 24 * s), stroke: 3pt + ink)
  draw.line(P(cx, cy - 24 * s), P(cx, cy - 16 * s), stroke: 2.4pt + ink)
  // 起落架
  draw.line(P(cx - 16 * s, cy + 16 * s), P(cx - 22 * s, cy + 28 * s), stroke: 1.8pt + ink)
  draw.line(P(cx + 14 * s, cy + 16 * s), P(cx + 20 * s, cy + 28 * s), stroke: 1.8pt + ink)
  draw.line(P(cx - 30 * s, cy + 29 * s), P(cx + 26 * s, cy + 29 * s), stroke: 1.8pt + ink)
}

// 鱼剪影
#let fish(cx, cy, s: 1.0) = {
  let ell = ()
  for i in range(28) {
    let a = i * 12.857deg
    ell.push(P(cx + calc.cos(a) * 34 * s, cy + calc.sin(a) * 14 * s))
  }
  draw.line(..ell, close: true, fill: ink, stroke: ink)
  draw.line(..(P(cx - 30 * s, cy), P(cx - 52 * s, cy - 12 * s), P(cx - 46 * s, cy), P(cx - 52 * s, cy + 12 * s)), close: true, fill: ink, stroke: ink)
}

// 鸟剪影
#let bird(cx, cy, s: 1.0) = {
  draw.line(..(P(cx - 34 * s, cy - 10 * s), P(cx - 8 * s, cy - 4 * s), P(cx + 12 * s, cy - 24 * s), P(cx + 36 * s, cy - 16 * s), P(cx + 14 * s, cy + 2 * s), P(cx + 30 * s, cy + 18 * s), P(cx + 2 * s, cy + 8 * s), P(cx - 22 * s, cy + 18 * s)), close: true, fill: ink, stroke: ink)
}

// 潜艇剪影
#let subicon(cx, cy, s: 1.0) = {
  let ell = ()
  for i in range(28) {
    let a = i * 12.857deg
    ell.push(P(cx + calc.cos(a) * 54 * s, cy + calc.sin(a) * 16 * s))
  }
  draw.line(..ell, close: true, fill: ink, stroke: ink)
  // 指挥台
  draw.line(..(P(cx - 8 * s, cy - 14 * s), P(cx - 4 * s, cy - 30 * s), P(cx + 14 * s, cy - 30 * s), P(cx + 20 * s, cy - 14 * s)), close: true, fill: ink, stroke: ink)
  // 尾舵
  draw.line(..(P(cx - 52 * s, cy), P(cx - 66 * s, cy - 18 * s), P(cx - 60 * s, cy), P(cx - 66 * s, cy + 16 * s)), close: true, fill: ink, stroke: ink)
  // 螺旋桨
  draw.line(P(cx - 60 * s, cy), P(cx - 68 * s, cy), stroke: 3pt + ink)
}

// 红色角度弧
#let arc(cx, cy, r, a0, a1, col) = {
  let pts = ()
  for k in range(0, 25) {
    let a = (a0 + (a1 - a0) * k / 24) * 1deg
    pts.push(P(cx + calc.cos(a) * r, cy - calc.sin(a) * r))
  }
  draw.line(..pts, stroke: 1.8pt + col)
  // 箭头端
  let a = a1 * 1deg
  draw.line(..(P(cx + calc.cos(a) * r, cy - calc.sin(a) * r), P(cx + calc.cos(a) * r - 8, cy - calc.sin(a) * r - 8), P(cx + calc.cos(a) * r + 8, cy - calc.sin(a) * r - 6)), close: true, fill: col, stroke: none)
}

// 斜向射线箭头
#let ray(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.8pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(..(P(x1, y1), P(x1 - ux * 12 - uy * 6, y1 - uy * 12 + ux * 6), P(x1 - ux * 12 + uy * 6, y1 - uy * 12 - ux * 6)), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ========== 左面板：空气 → 水 ==========
  // 水（下半浅蓝）
  draw.rect(P(0, 232), P(402, 435), fill: rgb("#d0e2f0"), stroke: none)
  // 界面（蓝线）
  draw.line(P(0, 232), P(402, 232), stroke: 4pt + blue)
  // 法线（黑虚线）
  draw.line(P(200, 30), P(200, 420), stroke: (paint: ink, thickness: 1.0pt, dash: (6pt, 5pt)))
  // 反射与透射射线
  ray(200, 232, 360, 60)   // 反射（右上）
  ray(200, 232, 360, 330)  // 透射（右下）
  // 入射射线（左上）
  ray(120, 40, 200, 232)
  // 角度弧
  arc(200, 232, 82, 90, 142, red)
  arc(200, 232, 82, 38, 90, red)
  arc(200, 232, 76, -24, -90, red)
  // 角度标签
  draw.content(P(122, 132), anchor: "east", text(size: 15pt, fill: red)[θ#sub[1]])
  draw.content(P(272, 132), anchor: "west", text(size: 15pt, fill: red)[θ#sub[1]])
  draw.content(P(246, 286), anchor: "west", text(size: 15pt, fill: red)[θ#sub[2]])
  // 射线标注
  draw.content(P(132, 128), anchor: "east", text(size: 14pt, fill: ink)[p#sub[i]])
  draw.content(P(280, 140), anchor: "west", text(size: 14pt, fill: ink)[p#sub[r]])
  draw.content(P(360, 300), anchor: "west", text(size: 14pt, fill: ink)[p#sub[t]])
  // 介质标注
  draw.content(P(8, 146), anchor: "west", text(size: 15pt, fill: green)[介质 1])
  draw.content(P(20, 184), anchor: "west", text(size: 15pt, fill: green)[c#sub[1]])
  draw.content(P(8, 396), anchor: "west", text(size: 15pt, fill: green)[Medium 2, c#sub[2]])
  // 图标
  heli(70, 82, s: 1.0)
  fish(360, 350, s: 1.0)

  // ========== 右面板：水 → 空气 ==========
  // 水（左下/下半浅蓝）
  draw.rect(P(414, 232), P(816, 435), fill: rgb("#d0e2f0"), stroke: none)
  draw.line(P(414, 232), P(816, 232), stroke: 4pt + blue)
  draw.line(P(600, 30), P(600, 420), stroke: (paint: ink, thickness: 1.0pt, dash: (6pt, 5pt)))
  // 反射（右下）与透射（右上）
  ray(600, 232, 760, 330)
  ray(600, 232, 760, 60)
  // 入射（左下）
  ray(520, 390, 600, 232)
  // 弧
  arc(600, 232, 82, 90, 142, red)
  arc(600, 232, 82, 38, 90, red)
  arc(600, 232, 76, -90, -142, red)
  // 标签
  draw.content(P(682, 132), anchor: "west", text(size: 15pt, fill: red)[θ#sub[2]])
  draw.content(P(528, 132), anchor: "east", text(size: 15pt, fill: red)[θ#sub[1]])
  draw.content(P(556, 286), anchor: "east", text(size: 15pt, fill: red)[θ#sub[1]])
  draw.content(P(548, 128), anchor: "east", text(size: 14pt, fill: ink)[p#sub[t]])
  draw.content(P(662, 140), anchor: "west", text(size: 14pt, fill: ink)[p#sub[r]])
  draw.content(P(540, 330), anchor: "east", text(size: 14pt, fill: ink)[p#sub[i]])
  // 介质
  draw.content(P(424, 146), anchor: "west", text(size: 15pt, fill: green)[Medium 2, c#sub[2]])
  draw.content(P(640, 396), anchor: "west", text(size: 15pt, fill: green)[Medium 1, c#sub[1]])
  // 图标
  bird(748, 64, s: 1.0)
  subicon(522, 366, s: 1.0)
})
