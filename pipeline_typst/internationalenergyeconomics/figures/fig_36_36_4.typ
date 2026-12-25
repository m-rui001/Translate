// =====================================================================
// 图 36.4 —— 欧洲及美国汽油与柴油零售价构成比较
// 原图：fig_36_36_4.png（879×387 px）
// 21 国分组柱：Gasoline（蓝）与 Diesel（橙）；两条水平线为欧洲均值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 879
#let H0 = 452
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-gas = rgb("#4472C4")
#let c-die = rgb("#ED7D31")

// 绘图区：x=46..752，y=8（100）..320（0）
#let xl = 46
#let xr = 752
#let ytop = 8
#let ybot = 320
#let yy(v) = ybot - v * (ybot - ytop) / 100

#let data = (
  ("奥地利", 55, 47), ("比利时", 59, 54), ("捷克", 56, 51),
  ("芬兰", 65, 53), ("法国", 61, 54), ("德国", 56, 48),
  ("匈牙利", 52, 48), ("爱尔兰", 59, 54), ("意大利", 63, 52),
  ("荷兰", 66, 52), ("挪威", 60, 51), ("波兰", 62, 52),
  ("葡萄牙", 51, 46), ("斯洛伐克", 59, 51), ("斯洛文尼亚", 60, 52),
  ("西班牙", 53, 47), ("瑞典", 63, 51), ("瑞士", 51, 49),
  ("土耳其", 51, 43), ("英国", 61, 56), ("美国", 21, 18),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(11) {
    let v = k * 10
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v), size: 8.5pt, anchor: "east")
  }
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(70), thickness: 0.7pt))

  let n = data.len()
  let slot = (xr - xl) / n
  let bw = 13
  for (i, (name, g, d)) in data.enumerate() {
    let gx = xl + (i + 0.5) * slot
    draw.rect(P(gx - bw - 1, yy(g)), P(gx - 1, ybot), fill: c-gas, stroke: none)
    draw.rect(P(gx + 1, yy(d)), P(gx + bw + 1, ybot), fill: c-die, stroke: none)
    draw.content(P(gx + 4, 322), rotate(-90deg, reflow: true, text(size: 7.2pt)[#name]), anchor: "north-east")
  }

  // 欧洲平均值线
  draw.line(P(xl, yy(56.2)), P(xr, yy(56.2)), stroke: (paint: c-gas, thickness: 1.4pt))
  draw.line(P(xl, yy(51.5)), P(xr, yy(51.5)), stroke: (paint: c-die, thickness: 1.4pt))
  txt(874, yy(56.2) - 14, "部分欧洲国家", size: 8pt, fill: c-gas, weight: "bold", anchor: "east")
  txt(874, yy(56.2) + 2, "平均", size: 8pt, fill: c-gas, weight: "bold", anchor: "east")
  txt(874, yy(51.5) + 14, "部分欧洲国家", size: 8pt, fill: c-die, weight: "bold", anchor: "east")
  txt(874, yy(51.5) + 30, "平均", size: 8pt, fill: c-die, weight: "bold", anchor: "east")

  // 底部图例
  draw.rect(P(355, 426), P(368, 436), fill: c-gas, stroke: none)
  txt(372, 431, "汽油", size: 8.5pt, anchor: "west")
  draw.rect(P(437, 426), P(450, 436), fill: c-die, stroke: none)
  txt(454, 431, "柴油", size: 8.5pt, anchor: "west")
})
