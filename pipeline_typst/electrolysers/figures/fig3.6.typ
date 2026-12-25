// 图 3.6：多孔电极内的局部通量 N_⊥ 与穿过整个电极截面的净通量 N
// 蓝色圆为电极颗粒；黑色粗箭头为颗粒间/表面的局部传质通量 N_⊥（方向随孔道变化），
// 右侧长箭头为宏观净通量 N。原图 1043 × 498 px
#set page(width: 11cm, height: 11 * 498 / 1043 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1043
#let H = 498
#let CW = 11
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue-l = rgb("#bcd6ed")
#let c-blue-s = rgb("#6ea6ce")

// 实心三角箭头（屏幕坐标）
#let _head(tip, dir, len, half, col) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  let bx = tx - dx * len
  let by = ty - dy * len
  let nx = -dy
  let ny = dx
  draw.line(
    P(bx + nx * half, by + ny * half), P(tx, ty), P(bx - nx * half, by - ny * half),
    close: true, fill: col, stroke: none,
  )
}

// 任意方向箭头（屏幕坐标 from → tip）
#let _arrow(from, tip, half: 9, len: 18, thickness: 1.6pt) = {
  let dx = tip.at(0) - from.at(0)
  let dy = tip.at(1) - from.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(from.at(0), from.at(1)), P(tip.at(0) - ux * len, tip.at(1) - uy * len), stroke: thickness + c-ink)
  _head(tip, (ux, uy), len, half, c-ink)
}

// 颗粒（圆心 px、半径 px）
#let _grain(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: c-blue-l, stroke: 1.2pt + c-blue-s)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 颗粒（超出框部分用白色遮掉）=====================
  _grain(246, 157, 80)
  _grain(589, 132, 68)
  _grain(423, 188, 99)
  _grain(715, 138, 46.5)
  _grain(819, 122, 43)
  _grain(761, 273, 85.5)
  _grain(583, 266, 68)
  _grain(202, 291, 63.5)
  _grain(304, 327, 75)
  _grain(471, 356, 68)
  _grain(647, 377, 68)
  _grain(792, 394, 46.5)

  // 遮去框外部分
  draw.rect(P(0, 0), P(181, H), fill: white, stroke: none)
  draw.rect(P(862, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(181, 0), P(862, 78), fill: white, stroke: none)
  draw.rect(P(181, 418), P(862, H), fill: white, stroke: none)

  // ===================== 电极框 =====================
  draw.rect(P(181, 78), P(862, 418), fill: none, stroke: 1pt + c-ink)

  // ===================== 局部通量箭头 N_⊥ =====================
  _arrow((287, 117), (333, 98))
  _arrow((738, 146), (783, 175))
  _arrow((755, 235), (852, 192))
  _arrow((593, 230), (671, 212))
  _arrow((453, 228), (494, 288))
  _arrow((194, 350), (238, 333))
  _arrow((335, 345), (375, 406))
  _arrow((800, 385), (854, 357))
  _arrow((673, 383), (741, 365))

  // ===================== 净通量 N（框外右侧长箭头）=====================
  _arrow((866, 262), (983, 262), half: 10, len: 20, thickness: 1.8pt)

  // ===================== 文字 =====================
  draw.content(P(455, 183), text(size: 15pt)[$N_(perp)$], anchor: "center")
  draw.content(P(946, 326), text(size: 15pt)[$N$], anchor: "center")
})
