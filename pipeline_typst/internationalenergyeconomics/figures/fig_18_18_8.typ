// =====================================================================
// 图 18.8 —— 2019 年贸易参与度（Trade participation 2019）饼图
// 原图：fig_18_18_8.png（684×628 px）
// 说明：13 家贸易商份额用扇形绘制；扇区角度按原图像素量取换算，
//       右侧为原图图例（自上而下与顺时针扇区顺序一致）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 684
#let H0 = 628
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 圆心与半径（原图像素坐标）
#let cx = 270
#let cy = 303
#let r = 265

// 每个扇区的角度跨度（度，顺时针，从 12 点方向起）与颜色
#let slices = (
  ("壳牌",     93, rgb("#E3203F")),
  ("嘉能可",  44, rgb("#13607C")),
  ("Vitol",     38, rgb("#E3203F")),
  ("摩科瑞",  40, rgb("#5B5F9E")),
  ("Hartree",   35, rgb("#A00D5B")),
  ("BP",        30, rgb("#F2A900")),
  ("Gunvor",    18, rgb("#7B8F2C")),
  ("雪佛龙",   14, rgb("#7B1F1F")),
  ("Litasco",   16, rgb("#B4C84B")),
  ("TOTSA",     12, rgb("#F33580")),
  ("Petrolneos", 7, rgb("#F7C76B")),
  ("托克",  6, rgb("#9C1C32")),
  ("OMV",        5, rgb("#C8105A")),
)

// 扇形绘制：数学角度逆时针为正，屏幕 y 向下；由 a1 到 a0（顺时针）
#let wedge(a0, a1, col) = {
  let n = calc.max(2, calc.ceil((a1 - a0) / 2))
  let pts = ((cx, cy),)
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: col, stroke: (paint: white, thickness: 0.8pt), close: true)
}

// 图例纵坐标（原图 13 行，间距约 36 px）
#let ly0 = 130
#let ldy = 36

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)
  txt(340, 20, "贸易参与度（2019年）", size: 9pt)

  // 从 12 点（90°）顺时针累加角度
  let total = 0
  for (name, deg, col) in slices { total += deg }
  let start = 90.0
  for (name, deg, col) in slices {
    let span = 360 * deg / total
    wedge(start - span, start, col)
    start -= span
  }

  // 右侧图例
  for (i, (name, deg, col)) in slices.enumerate() {
    let y = ly0 + i * ldy
    draw.rect(P(573, y - 7), P(585, y + 7), fill: col, stroke: none)
    txt(592, y, name, size: 8pt, anchor: "west")
  }
})
