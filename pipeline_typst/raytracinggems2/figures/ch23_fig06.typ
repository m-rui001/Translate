// ============================================================
// 图 23-6：网格、含蓄水池池的单元与蓄水池内容的层次放大示意
// 左侧 3D 网格体（正面为风景画、覆盖网格线），右上放大单元，
// 右下为蓄水池内容（Light Sample / Sampling Weight）。849×326 像素。
// ============================================================
#set page(width: 849pt, height: 326pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let paleg = rgb(214, 230, 200)
#let lgreen = rgb(170, 200, 100)
#let dark = rgb(65, 82, 40)
#let sunfill = rgb(60, 74, 38)

// 太阳图标：小圆 + 8 条射线（filled 为实心或空心）
#let sun(cx, cy, r, filled: false, col: rgb(55, 68, 35)) = {
  if filled {
    draw.circle(P(cx, cy), radius: r, fill: col, stroke: none)
  } else {
    draw.circle(P(cx, cy), radius: r, fill: none, stroke: 1.8pt + col)
  }
  for k in range(8) {
    let a = k * 45deg
    let dx = calc.cos(a); let dy = calc.sin(a)
    draw.line(P(cx + dx * (r + 3), cy + dy * (r + 3)), P(cx + dx * (r + 8), cy + dy * (r + 8)), stroke: 1.8pt + col)
  }
}

// 植物（两片叶子与茎）
#let plant(cx, base, s) = {
  draw.line(P(cx, base), P(cx, base - 34 * s), stroke: 2.2pt + dark)
  draw.line(..(P(cx, base - 22 * s), P(cx - 14 * s, base - 40 * s), P(cx - 4 * s, base - 26 * s)), close: true, fill: dark, stroke: none)
  draw.line(..(P(cx, base - 24 * s), P(cx + 14 * s, base - 42 * s), P(cx + 4 * s, base - 28 * s)), close: true, fill: dark, stroke: none)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 326), fill: white, stroke: none)

  // ---------- 3D 网格立方体 ----------
  // 偏移量（顶面/右侧面）
  let ox = 38; let oy = -42
  // 正面：风景（先铺淡绿底）
  draw.rect(P(88, 78), P(278, 276), fill: rgb(205, 222, 190), stroke: none)
  // 正面下半：深橄榄山丘与田地
  draw.line(..(P(96, 270), P(96, 190), P(130, 172), P(190, 190), P(220, 220), P(230, 270)), close: true, fill: dark, stroke: none)
  draw.line(..(P(170, 270), P(185, 236), P(230, 215), P(272, 236), P(272, 270)), close: true, fill: rgb(80, 98, 48), stroke: none)
  // 浅色田垄
  for (a, b, c, d) in (
    ((120, 206), (220, 206), (222, 214), (120, 214)),
    ((150, 224), (230, 246), (226, 252), (150, 230)),
    ((110, 236), (220, 262), (218, 268), (110, 242)),
  ) {
    draw.line(..(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), P(d.at(0), d.at(1))), close: true, fill: rgb(200, 214, 150), stroke: none)
  }
  // 正面小太阳与植物
  sun(112, 104, 9, filled: false)
  sun(188, 112, 13, filled: true)
  sun(266, 128, 7, filled: false)
  sun(205, 164, 6, filled: false)
  plant(122, 180, 0.8)
  plant(238, 180, 0.9)

  // 顶面与右侧面
  draw.line(..(P(88, 78), P(88 + ox, 78 + oy), P(278 + ox, 78 + oy), P(278, 78)), close: true, fill: paleg, stroke: none)
  draw.line(..(P(278, 78), P(278 + ox, 78 + oy), P(278 + ox, 276 + oy), P(278, 276)), close: true, fill: paleg, stroke: none)

  // 网格线（白色）
  // 正面竖线
  for k in range(1, 6) {
    let x = 88 + k * 31.7
    draw.line(P(x, 78), P(x, 276), stroke: 1.2pt + white)
  }
  // 正面横线
  for k in range(1, 6) {
    let y = 78 + k * 33
    draw.line(P(88, y), P(278, y), stroke: 1.2pt + white)
  }
  // 顶面斜线
  for k in range(1, 6) {
    let t = k / 6
    draw.line(P(88 + (278 - 88) * t, 78), P(88 + ox + (278 - 88) * t, 78 + oy), stroke: 1.2pt + white)
    draw.line(P(88 + ox * t, 78 + oy * t), P(278 + ox * t, 78 + oy * t), stroke: 1.2pt + white)
  }
  // 右侧面斜线/竖线
  for k in range(1, 6) {
    let t = k / 6
    draw.line(P(278, 78 + (276 - 78) * t), P(278 + ox, 78 + oy + (276 - 78) * t), stroke: 1.2pt + white)
    draw.line(P(278 + ox * t, 78 + oy * t), P(278 + ox * t, 276 + oy * t), stroke: 1.2pt + white)
  }
  // 左花括号与标签 Grid
  draw.content(P(64, 190), anchor: "center", text(font: "Times New Roman", size: 90pt)[}])
  draw.content(P(30, 190), anchor: "center", text(font: "Times New Roman", size: 15pt)[网格])
  // 顶部省略号
  draw.content(P(190, 28), anchor: "center", text(size: 15pt)[...])

  // ---------- 右上：放大单元（小立方体）----------
  let bx = 420; let by = 58; let bs = 64; let bo = 20; let boy = -22
  draw.rect(P(bx, by), P(bx + bs, by + bs), fill: paleg, stroke: none)
  draw.line(..(P(bx, by), P(bx + bo, by + boy), P(bx + bs + bo, by + boy), P(bx + bs, by)), close: true, fill: rgb(220, 233, 210), stroke: none)
  draw.line(..(P(bx + bs, by), P(bx + bs + bo, by + boy), P(bx + bs + bo, by + bs + boy), P(bx + bs, by + bs)), close: true, fill: rgb(210, 226, 198), stroke: none)
  // 内部虚线（蓄水池池）
  for k in range(5) {
    let yy = by + 16 + k * 8
    draw.line(P(bx + 5, yy), P(bx + bs - 5, yy), stroke: (paint: rgb(120, 140, 110), thickness: 0.9pt, dash: "dotted"))
  }
  // 从立方体到放大单元的弯曲箭头
  draw.bezier(P(300, 162), P(412, 92), P(330, 140), P(355, 88), stroke: 2.2pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  draw.content(P(330, 128), anchor: "center", text(size: 15pt)[...])
  // 右侧花括号与标签
  draw.content(P(535, 92), anchor: "center", text(font: "Times New Roman", size: 80pt)[}])
  draw.content(P(560, 68), anchor: "west", text(font: "Times New Roman", size: 16pt)[含蓄水池的单元格])
  draw.content(P(560, 90), anchor: "west", text(font: "Times New Roman", size: 16pt)[蓄水池])

  // 从放大单元到内容框的弯曲箭头
  draw.bezier(P(480, 122), P(592, 250), P(495, 190), P(550, 220), stroke: 2.2pt + black, mark: (end: "stealth", scale: 0.7, fill: black))

  // ---------- 右下：蓄水池内容框 ----------
  draw.rect(P(588, 240), P(718, 312), fill: rgb(216, 230, 204), stroke: none)
  draw.circle(P(600, 262), radius: 2.5, fill: black, stroke: none)
  draw.content(P(606, 262), anchor: "west", text(font: "Times New Roman", size: 14pt)[光照样本])
  draw.circle(P(600, 290), radius: 2.5, fill: black, stroke: none)
  draw.content(P(606, 290), anchor: "west", text(font: "Times New Roman", size: 14pt)[采样权重])
  // 右侧花括号与 Reservoirs 标签
  draw.content(P(728, 276), anchor: "center", text(font: "Times New Roman", size: 90pt)[}])
  draw.content(P(752, 276), anchor: "center", text(font: "Times New Roman", size: 16pt)[蓄水池])

  draw.line(P(14, 308), P(836, 308), stroke: 4pt + rgb(0, 71, 49))
})
