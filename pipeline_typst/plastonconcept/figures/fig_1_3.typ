// =====================================================================
// 图 1.3 —— 商用纯铝（1100-Al）与 IF 钢的抗拉强度柱状图
// 原图：figures/fig_1_3.png（670×547）
// 蓝柱：原始粗晶材料（d ≈ 20 µm）；红柱：ARB 加工超细晶材料（d ≈ 0.2 µm）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 670
#let H = 547
#let wcm = 10.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 10pt, lang: "en")

// 配色（取自原图）
#let c-blue = rgb("#a3c4e5")
#let c-red = rgb("#fb9b9c")
#let c-green = rgb("#d2f5cc")
#let c-gray = rgb("#c2c2c2")

// 坐标轴几何（像素）：左 x=109、右 x=654、上 y=16、下 y=484
#let x0 = 109.5
#let x1 = 654.5
#let ytop = 16.5
#let ybot = 483.5
// 纵轴：0–1200 MPa，100 MPa 对应 39.2 px（0 在 ybot）
#let scale = 39.2 / 100
#let yv(v) = ybot - v * scale

// 带边框的柱
#let bar(cx, w, v, fill) = {
  let xa = cx - w / 2
  let xb = cx + w / 2
  rect(xa, yv(v), xb, ybot, fill: fill, stroke: black + 1.0pt)
}

// 刻度短线
#let tick(xa, ya, xb, yb) = {
  draw.line(P(xa, ya), P(xb, yb), stroke: black + 1.0pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标框 ----------
  rect(x0, ytop, x1, ybot, fill: none, stroke: black + 1.2pt)
  // 左侧主刻度（每 100 MPa 一条内向短刻线）
  for k in range(0, 13) {
    let yy = yv(k * 100)
    tick(x0, yy, x0 + 9, yy)
  }
  // 右侧主刻度
  for k in range(0, 13) {
    let yy = yv(k * 100)
    tick(x1 - 9, yy, x1, yy)
  }
  // 底部主刻度（两根柱的组中心：x≈247 与 x≈519 处的小刻线）
  for xx in (247, 519) {
    tick(xx, ybot, xx, ybot - 8)
  }

  // 纵轴刻度数字
  txt(x0 - 8, yv(0), [0], size: 10pt, anchor: "east")
  txt(x0 - 8, yv(500), [500], size: 10pt, anchor: "east")
  txt(x0 - 8, yv(1000), [1000], size: 10pt, anchor: "east")

  // 纵轴标题（旋转 90°，由下向上读）
  txt(30, (ytop + ybot) / 2, [抗拉强度，$sigma_("B")$ / MPa], size: 10.5pt,
      rot: -90deg, anchor: "center")

  // ---------- 四根柱 ----------
  // 1100-Al：粗晶 84 MPa（蓝），UFG 330 MPa（红）
  bar(206, 73, 84, c-blue)
  bar(285, 71, 330, c-red)
  // IF 钢：粗晶 274 MPa（蓝），UFG 1030 MPa（红）
  bar(480, 73, 274, c-blue)
  bar(556, 68, 1030, c-red)

  // 柱顶数值标注
  txt(206, yv(84) - 12, [84], size: 10.5pt)
  txt(285, yv(330) - 12, [330], size: 10.5pt)
  txt(480, yv(274) - 12, [274], size: 10.5pt)
  txt(556, yv(1030) - 12, [1030], size: 10.5pt)

  // ---------- 底部类别标签色块 ----------
  rect(147, 496, 355, 531, fill: c-green, stroke: none)
  txt(251, 514, [1100-Al], size: 10.5pt)
  rect(446, 496, 604, 531, fill: c-gray, stroke: none)
  txt(525, 514, [IF 钢], size: 10.5pt)

  // ---------- 图例 ----------
  rect(162, 57, 203, 76, fill: c-blue, stroke: black + 1.0pt)
  txt(211, 67, [起始材料], size: 10pt, anchor: "west")
  rect(162, 88, 203, 107, fill: c-red, stroke: black + 1.0pt)
  txt(211, 97, [纳米结构金属], size: 10pt, anchor: "west")
  txt(211, 120, [（ARB 加工）], size: 10pt, anchor: "west")
})
