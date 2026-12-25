// =====================================================================
// 图 5.24 —— 点阵设计中的应力集中（Altair Inspire）
// 原图：figures/fig5.24.jpg（610×350）
// 结构：左：蓝色拓扑优化桁架（上、下水平板，X 形支撑），左上角以
//       红框标出局部；右：放大图（红框与引线），白色三角点阵杆与
//       红色应力高亮，两个红圈标出应力集中节点；左下角小坐标轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 610
#let H = 350
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#3a4a9a")
#let blue2 = rgb("#2a3a7a")
#let blue3 = rgb("#5a6ab8")
#let red = rgb("#d83a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：蓝色桁架 =================
  // 下水平板（长条，两端略细）
  draw.rect(P(28, 286), P(322, 300), fill: blue, stroke: 0.7pt + blue2, radius: 2pt)
  // 上水平板
  draw.rect(P(28, 74), P(322, 88), fill: blue, stroke: 0.7pt + blue2, radius: 2pt)
  // X 形支撑（两条宽斜带，中间收腰）
  pl(((84, 82), (140, 82), (270, 288), (214, 288)), close: true, fill: blue, stroke: 0.7pt + blue2)
  pl(((266, 82), (210, 82), (80, 288), (136, 288)), close: true, fill: blue3, stroke: 0.7pt + blue2)
  // 中心镂空（白）
  pl(((150, 150), (200, 150), (186, 196), (162, 196)), close: true, fill: white, stroke: 0.5pt + blue2)
  // 上下板上的红色载荷/约束点
  for x in (60, 146, 226, 296) {
    circle(x, 78, 4, fill: red, stroke: none)
  }
  circle(160, 294, 4, fill: red, stroke: none)
  // 点阵孔纹理（沿斜带的淡色小孔）
  for k in range(8) {
    let y = 110 + k * 20
    let xl = 110 + (y - 82) * 0.65
    let xr = 250 - (y - 82) * 0.65
    circle(xl, y, 3.5, fill: rgb("#8a9ad0"), stroke: none)
    circle(xr, y, 3.5, fill: rgb("#8a9ad0"), stroke: none)
  }

  // ================= 红色放大框 =================
  // 左上小框
  let bx0 = 180
  let by0 = 68
  let bw = 72
  let bh = 64
  draw.rect(P(bx0, by0), P(bx0 + bw, by0 + bh), fill: none, stroke: 1.8pt + red)
  // 引线到右侧大框
  let tx0 = 316
  let ty0 = 36
  let tx1 = 598
  let ty1 = 264
  ln((bx0 + bw, by0), (tx0, ty0), stroke: st(red, 1.6pt))
  ln((bx0 + bw, by0 + bh), (tx0, ty1), stroke: st(red, 1.6pt))
  draw.rect(P(tx0, ty0), P(tx1, ty1), fill: white, stroke: 2.0pt + red)

  // ================= 右上放大图：点阵杆件 =================
  // 斜向主杆（白/灰带蓝阴影），从左下到右上
  // 杆 1（白）
  pl(((334, 204), (352, 220), (452, 92), (434, 78)), close: true, fill: rgb("#f0f0f0"), stroke: 0.7pt + rgb("#a0a0a0"))
  // 杆 1 的阴影侧
  pl(((334, 204), (346, 214), (446, 86), (434, 78)), close: true, fill: rgb("#c8c8c8"), stroke: none)
  // 杆 2（下方，蓝白渐变用浅蓝）
  pl(((356, 234), (376, 246), (488, 130), (468, 118)), close: true, fill: rgb("#e8ecf8"), stroke: 0.7pt + rgb("#a0a8c8"))
  // 杆 3（下方蓝色）
  pl(((382, 258), (404, 264), (520, 180), (500, 168)), close: true, fill: rgb("#3a4a9a"), stroke: 0.6pt + blue2)
  // 横向连杆（浅棕/白）
  pl(((348, 128), (404, 154), (432, 130), (376, 104)), close: true, fill: rgb("#f4e8d8"), stroke: 0.6pt + rgb("#b0a090"))
  pl(((396, 170), (466, 190), (494, 168), (424, 148)), close: true, fill: rgb("#f4e8d8"), stroke: 0.6pt + rgb("#b0a090"))
  // 竖向/对角短杆
  pl(((424, 74), (448, 66), (468, 162), (444, 170)), close: true, fill: rgb("#f0e0d0"), stroke: 0.6pt + rgb("#b8a090"))
  // 红色应力高亮（节点处）
  let redhl = ((430, 148), (462, 150), (470, 182), (438, 176))
  pl(redhl, close: true, fill: rgb("#f08a70"), stroke: 0.5pt + red)
  let redhl2 = ((352, 196), (382, 204), (386, 230), (356, 220))
  pl(redhl2, close: true, fill: rgb("#f0a090"), stroke: 0.5pt + red)
  // 两个红圈标出应力集中
  circle(462, 130, 22, fill: none, stroke: 2.4pt + red)
  circle(438, 116, 20, fill: none, stroke: 2.4pt + red)
  // 右下角蓝色三角区域（支座/局部）
  pl(((496, 250), (514, 212), (578, 196), (598, 208), (598, 264), (506, 264)), close: true, fill: rgb("#2a3a8a"), stroke: 0.7pt + blue2)
  pl(((506, 250), (520, 220), (562, 208), (588, 218), (588, 258)), close: true, fill: rgb("#3a4a9a"), stroke: 0.5pt + blue3)

  // 左下角小坐标轴
  draw.line(P(8, 320), P(34, 320), stroke: st(rgb("#d83a2a"), 1.4pt))
  draw.line(P(8, 320), P(8, 296), stroke: st(rgb("#3a9a3a"), 1.4pt))
  draw.line(P(8, 320), P(-8, 330), stroke: st(rgb("#3a5ac8"), 1.4pt))
})
