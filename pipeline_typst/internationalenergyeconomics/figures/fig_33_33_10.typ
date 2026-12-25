// =====================================================================
// 图 33.10 —— 阿拉伯地区电力/能源供应结构饼图（按国家）
// 原图：fig_33_33_10.png（474×436 px）
// 扇区（顺时针自 12 点）：Sudan 51%、Egypt 20%、Morocco 11%、Tunisia 7%、
// Mauritania 3%、Jordan 2%、Lebanon 1%、Iraq 1%、Palestine 1%、
// Rest of the Arab region 3%。外置引线标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 474
#let H0 = 436
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 扇区配色与数据（顺时针从 12 点）
#let slices = (
  ("苏丹", 51, rgb("#7F6000")),
  ("埃及", 20, rgb("#2E5A9A")),
  ("摩洛哥", 11, rgb("#FFC000")),
  ("突尼斯", 7, rgb("#70AD47")),
  ("毛里塔尼亚", 3, rgb("#7030A0")),
  ("约旦", 2, rgb("#5B9BD5")),
  ("黎巴嫩", 1, rgb("#A9D18E")),
  ("伊拉克", 1, rgb("#A5A5A5")),
  ("巴勒斯坦", 1, rgb("#9DC3E6")),
  ("阿拉伯地区其余国家", 3, rgb("#C5E0B4")),
)

// 圆心半径
#let cx = 250
#let cy = 222
#let r = 188

#let wedge(a0, a1, fill) = {
  let n = calc.max(2, calc.ceil((a1 - a0) / 2))
  let pts = ((cx, cy),)
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: white, thickness: 1.6pt))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  let start = 90.0
  for (name, pct, col) in slices {
    let span = 360 * pct / 100
    wedge(start - span, start, col)
    start -= span
  }

  // 扇区内部标签（大份额）
  txt(405, 270, "苏丹", size: 10pt, fill: white)
  txt(405, 294, "51%", size: 10pt, fill: white)
  txt(192, 348, "埃及", size: 10pt, fill: white)
  txt(192, 372, "20%", size: 10pt, fill: white)
  txt(140, 236, "摩洛哥", size: 10pt)
  txt(140, 260, "11%", size: 10pt)

  // 外部标签与引线
  let ext = (
    ("突尼斯", "7%", 28, 126, 74, 130, 150, 160),
    ("毛里塔尼亚", "3%", 48, 70, 96, 74, 150, 120),
    ("约旦", "2%", 40, 24, 66, 42, 190, 98),
    ("黎巴嫩", "1%", 140, 24, 166, 42, 225, 92),
    ("伊拉克", "1%", 206, 12, 232, 30, 252, 86),
    ("巴勒斯坦", "1%", 270, 10, 300, 28, 275, 82),
    ("阿拉伯地区\n其余国家", "3%", 468, 20, 400, 46, 300, 70),
  )
  for (name, pct, tx, ty, px, py, lx, ly) in ext {
    // 引线：从扇区外缘到标签
    draw.line(P(lx, ly), P(px, py), stroke: (paint: luma(120), thickness: 0.8pt))
    let an = if tx > 400 { "east" } else { "west" }
    let lines = name.split("\n")
    for (li, line) in lines.enumerate() {
      txt(tx, ty + li * 16, line, size: 8.6pt, anchor: an)
    }
    txt(tx, ty + lines.len() * 16, pct, size: 8.6pt, anchor: an)
  }
})
