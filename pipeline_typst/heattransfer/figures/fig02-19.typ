// =====================================================================
// 图 2.19 —— 水壶烧水的物理构型与串联热阻网络
// 原图：figures/fig02-19.png（1251×946 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 946
#let u = W / 1251
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#let hres(x0, x1, y, amp: 12) = {
  let pts = ()
  for i in range(11) {
    let x = x0 + (x1 - x0) * i / 10
    let dy = if calc.rem(i, 2) == 1 { -amp } else { 0 }
    pts.push(P(x, y + dy))
  }
  draw.line(..pts, stroke: 2pt)
}

#context canvas({
  draw.rect(P(0, 0), P(1251, 946), fill: white, stroke: none)

  // 标题
  draw.content(P(50, 120), text(size: fs(22))[物理构型], anchor: "west")
  draw.content(P(40, 620), text(size: fs(22))[热路], anchor: "west")

  // ---------- 水壶（截面） ----------
  // 壶身：U 形轮廓（左壁、底、右壁），壁厚
  let xl = 150
  let xr = 860
  let yt = 180
  let yb = 400
  // 外轮廓
  draw.line(..(P(xl, yt), P(xl - 10, 290), P(xl, yb), P(xr, yb), P(xr + 10, 290), P(xr, yt)), curve: "catmull-rom", stroke: 2pt)
  // 内轮廓
  draw.line(..(P(xl + 30, yt), P(xl + 25, 300), P(xl + 35, yb - 28), P(xr - 35, yb - 28), P(xr - 25, 300), P(xr - 30, yt)), curve: "catmull-rom", stroke: 2pt)
  // 底部斜线填充（壶底壁）
  for i in range(22) {
    let x = xl + 40 + i * 31
    draw.line(P(x, yb - 26), P(x + 12, yb), stroke: 1.1pt)
  }
  // 壶嘴（右上小突起）
  draw.line(P(xr, yt), P(960, 220), stroke: 2pt)
  draw.line(P(xr + 10, 290), P(980, 245), stroke: 2pt)
  // 壶嘴标注
  draw.line(P(930, 235), P(980, 200), stroke: 1.4pt)
  draw.content(P(1020, 195), text(size: fs(23))[水壶], anchor: "center")

  // 沸腾水与水泡/波纹
  draw.content(P(420, 150), text(size: fs(23))[沸水], anchor: "west")
  for i in range(36) {
    let x = 210 + calc.rem(i * 47, 560)
    let y = 220 + calc.rem(i * 31, 130)
    if calc.rem(i, 3) == 0 {
      draw.circle(P(x, y), radius: (6 + calc.rem(i, 4) * 3) * u * 1cm, stroke: 1.4pt)
    } else if calc.rem(i, 3) == 1 {
      draw.line(P(x - 12, y), P(x + 12, y), stroke: 1.2pt)
    } else {
      draw.circle(P(x, y), radius: 2 * u * 1cm, fill: black, stroke: none)
    }
  }
  // 不规则沸腾团
  draw.line(..(P(350, 225), P(380, 205), P(400, 230), P(380, 250)), close: true, fill: none, stroke: 1.4pt, curve: "catmull-rom")
  draw.line(..(P(560, 300), P(600, 280), P(630, 310), P(600, 335)), close: true, fill: none, stroke: 1.4pt, curve: "catmull-rom")
  draw.content(P(520, 330), text(size: fs(22))[$overline(h)_b$], anchor: "center")
  draw.content(P(520, 485), text(size: fs(22))[$overline(h)$], anchor: "center")

  // 底部火焰（4 朵）
  for fx in (270, 390, 540, 690) {
    draw.line(..(P(fx, 520), P(fx - 24, 570), P(fx - 8, 610), P(fx, 620), P(fx + 14, 580), P(fx + 18, 545)), close: true, fill: white, stroke: 1.8pt, curve: "catmull-rom")
    draw.line(..(P(fx, 560), P(fx - 8, 585), P(fx, 600), P(fx + 8, 580)), close: true, fill: none, stroke: 1.2pt, curve: "catmull-rom")
  }

  // 炉架（下方横板）
  draw.line(..(P(200, 650), P(210, 660), P(870, 660), P(880, 640)), curve: "catmull-rom", stroke: 2pt)
  draw.line(P(210, 660), P(210, 690), stroke: 2pt)
  draw.line(P(870, 660), P(870, 690), stroke: 2pt)
  draw.line(..(P(200, 690), P(220, 675), P(870, 675), P(880, 690)), curve: "catmull-rom", stroke: 2pt)
  // 炉架内斜线
  for i in range(26) {
    draw.line(P(230 + i * 25, 675), P(242 + i * 25, 690), stroke: 1.1pt)
  }

  // 壶壁厚度 L 标注
  draw.line(P(55, 300), P(120, 300), stroke: 1.4pt)
  draw.line(P(55, 300), P(72, 292), stroke: 1.4pt)
  draw.line(P(55, 300), P(72, 308), stroke: 1.4pt)
  draw.line(P(120, 300), P(103, 292), stroke: 1.4pt)
  draw.line(P(120, 300), P(103, 308), stroke: 1.4pt)
  draw.content(P(85, 275), text(size: fs(21))[$L$], anchor: "center")
  draw.line(P(55, 260), P(55, 340), stroke: 1.2pt)
  draw.line(P(120, 260), P(120, 340), stroke: 1.2pt)

  // ---------- 热阻回路 ----------
  let x0 = 370
  let x1 = 1040
  let yT = 760
  let yB = 880
  draw.line(P(x0, yT), P(440, yT), stroke: 2pt)
  hres(440, 530, yT)
  draw.line(P(530, yT), P(610, yT), stroke: 2pt)
  hres(610, 700, yT)
  draw.line(P(700, yT), P(770, yT), stroke: 2pt)
  hres(770, 860, yT)
  draw.line(P(860, yT), P(x1, yT), stroke: 2pt)
  draw.line(P(x0, yT), P(x0, yB), stroke: 2pt)
  draw.line(P(x1, yT), P(x1, yB), stroke: 2pt)
  draw.line(P(x0, yB), P(680, yB), stroke: 2pt)
  draw.line(P(790, yB), P(x1, yB), stroke: 2pt)
  // 电池
  for i in range(4) {
    let x = 690 + i * 18
    let h = if calc.rem(i, 2) == 0 { 46 } else { 26 }
    draw.line(P(x, yB - h / 2), P(x, yB + h / 2), stroke: 2.6pt)
  }
  draw.content(P(730, 925), text(size: fs(23))[$Delta T$], anchor: "center")
  // 电阻标签
  draw.content(P(485, 715), text(size: fs(21))[$R_("tconv")$], anchor: "center")
  draw.content(P(655, 715), text(size: fs(21))[$R_("tcond")$], anchor: "center")
  draw.content(P(815, 715), text(size: fs(21))[$R_("tboiling")$], anchor: "center")
})
