// =====================================================================
// 图 4.5 —— 包含稀疏波、接触间断面与激波的完整 P-x 波形结构
// 原图：figures/fig_4.5.png（1034×538 px）
//   从左至右：P_b 平台（左端锯齿）→ 稀疏波（缓降斜坡）→ 接触间断面（垂直小跃变）
//   → P_i 平台 → 激波（垂直跃降）→ P_a 平台；并标注各段速度 u_b、u_b-c_b、u_i、U_sh、u_a
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1034
#let H = 538
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let vline_arrow(x, ytop, ybot) = {
  draw.line(P(x, ybot), P(x, ytop), stroke: 1.1pt)
  draw.line(P(x, ytop), P(x - 5, ytop + 14), stroke: 1.1pt)
  draw.line(P(x, ytop), P(x + 5, ytop + 14), stroke: 1.1pt)
}
#let rarrow(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: 1.2pt)
  draw.line(P(x2, y), P(x2 - 9, y - 4), stroke: 1.2pt)
  draw.line(P(x2, y), P(x2 - 9, y + 4), stroke: 1.2pt)
}
#let spline(pts, stroke: 1.1pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(18, 8), P(18, 522), stroke: 1.2pt)
  draw.line(P(18, 8), P(13, 22), stroke: 1.2pt)
  draw.line(P(18, 8), P(23, 22), stroke: 1.2pt)
  draw.content(P(15, 2), text(size: 11pt)[P], anchor: "south")
  draw.line(P(18, 520), P(1012, 520), stroke: 1.2pt)
  draw.line(P(1012, 520), P(998, 514), stroke: 1.2pt)
  draw.line(P(1012, 520), P(998, 526), stroke: 1.2pt)
  draw.content(P(1024, 520), text(size: 11pt)[x], anchor: "center")

  // 压力剖面
  // 1) P_b 平台 + 左端锯齿
  draw.line(P(18, 112), P(60, 112), stroke: 1.6pt)
  let zig = ()
  for i in range(0, 13) {
    zig.push((60 + i * 4.5, 112 + (if calc.rem(i, 2) == 0 { -5 } else { 5 })))
  }
  draw.line(..zig.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
  draw.line(P(118, 112), P(185, 112), stroke: 1.6pt)
  // 2) 稀疏波：从 (185,112) 平滑降至 (490,162)
  let rare = ()
  for i in range(0, 81) {
    let t = i / 80
    rare.push((185 + 305 * t, 112 + 50 * t + 2.5 * calc.sin(calc.pi * t)))
  }
  spline(rare, stroke: 1.6pt)
  // 3) 接触间断面：小台阶 (490,162) → (490,156)
  draw.line(P(490, 162), P(490, 156), stroke: 1.6pt)
  // 4) P_i 平台
  draw.line(P(490, 156), P(805, 156), stroke: 1.6pt)
  // 5) 激波：垂直跃降 (805,156) → (805,320)
  draw.line(P(805, 156), P(805, 320), stroke: 1.6pt)
  // 6) P_a 平台
  draw.line(P(805, 320), P(995, 320), stroke: 1.6pt)

  // 竖直虚线（平台/间断面位置）
  for x in (185, 490, 805) {
    draw.line(P(x, 112), P(x, 520), stroke: (paint: black, thickness: 1pt, dash: (9pt, 7pt)))
  }

  // 高度标注：P_b、P_i、P_a
  vline_arrow(140, 116, 518)
  draw.content(P(142, 265), text(size: 11pt)[P#sub[b]], anchor: "center")
  vline_arrow(628, 160, 518)
  draw.content(P(628, 305), text(size: 11pt)[P#sub[i]], anchor: "center")
  vline_arrow(910, 324, 518)
  draw.content(P(910, 420), text(size: 11pt)[P#sub[a]], anchor: "center")

  // 速度箭头与标注
  draw.content(P(54, 390), text(size: 11pt)[u#sub[b]], anchor: "center")
  rarrow(42, 72, 428)
  draw.content(P(212, 355), text(size: 11pt)[u#sub[b]-c#sub[b]], anchor: "center")
  rarrow(182, 212, 397)
  draw.content(P(530, 222), text(size: 11pt)[u#sub[i]], anchor: "center")
  rarrow(504, 534, 250)
  draw.content(P(722, 334), text(size: 11pt)[u#sub[i]], anchor: "center")
  rarrow(706, 736, 368)
  draw.content(P(846, 224), text(size: 11pt)[U#sub[sh]], anchor: "center")
  rarrow(810, 840, 253)
  draw.content(P(968, 396), text(size: 11pt)[u#sub[a]], anchor: "center")
  rarrow(956, 986, 430)

  // 稀疏波文字标注（位于斜坡下方）
  draw.content(P(330, 232), text(size: 11pt)[稀疏], anchor: "center")
  draw.content(P(330, 262), text(size: 11pt)[波], anchor: "center")

  // 文字 + 弯折箭头
  draw.content(P(638, 75), text(size: 11pt)[接触], anchor: "center")
  draw.content(P(638, 102), text(size: 11pt)[间断], anchor: "center")
  // 弯折箭头指向接触间断面
  draw.line(P(575, 107), P(544, 130), stroke: 1pt)
  draw.line(P(544, 130), P(492, 155), stroke: 1pt)
  draw.line(P(492, 155), P(506, 144), stroke: 1pt)
  draw.line(P(492, 155), P(510, 153), stroke: 1pt)

  draw.content(P(915, 110), text(size: 11pt)[激波], anchor: "center")
  draw.line(P(855, 128), P(832, 136), stroke: 1pt)
  draw.line(P(832, 136), P(806, 155), stroke: 1pt)
  draw.line(P(806, 155), P(820, 143), stroke: 1pt)
  draw.line(P(806, 155), P(824, 152), stroke: 1pt)
})
