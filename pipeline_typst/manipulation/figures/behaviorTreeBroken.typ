// =====================================================================
// behaviorTreeBroken —— 损坏的行为树（Place Ball 顺序错误）
// 原图：pipeline_typst/manipulation/figures/behaviorTreeBroken.png（1454×872 px）
// 根 → 结构：左走 Bin 1 Empty；中间 Fallback 下依次为
//   ? Randomize Bin、→ [物体已抓取，抓取物体]、
//   ? [抓取物体位于箱 2 上方，运输物体至箱 2]、
//   ? [物体在箱 2 内，放下抓取物体]。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1454
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 872 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 椭圆轮廓：CeTZ 无 draw.ellipse，用闭合折线近似
#let ellipse(cx, cy, rx, ry, stroke: 1pt) = {
  let pts = range(48).map(i => {
    let t = 2 * calc.pi * i / 48
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, stroke: stroke)
}
// 方框节点（→ 或 ?）
#let sq(x1, y1, x2, y2, sym) = {
  draw.rect(P(x1, y1), P(x2, y2), stroke: 1.2pt)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 16pt)[#sym], anchor: "center")
}
// 圆角动作框
#let act(x1, y1, x2, y2, label) = {
  draw.rect(P(x1, y1), P(x2, y2), radius: 8pt, stroke: 1.1pt)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 8pt)[#label], anchor: "center")
}
// 椭圆条件节点
#let cond(cx, cy, rx, ry, label) = {
  ellipse(cx, cy, rx, ry, stroke: 1.1pt)
  draw.content(P(cx, cy), text(size: 8pt)[#label], anchor: "center")
}
// 连线
#let link(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 1.1pt)

#context canvas({
  draw.rect(P(0, 0), P(1454, 872), fill: white, stroke: none)

  // ---- 第一层 ----
  sq(448, 14, 558, 104, [→])
  cond(200, 152, 115, 46, [箱 1 空])
  link(448, 62, 312, 138)
  link(500, 104, 612, 180)

  // ---- 第二层 Fallback ----
  sq(573, 177, 683, 270, [?])
  link(627, 270, 72, 343)
  link(627, 270, 418, 387)
  link(627, 270, 825, 380)
  link(627, 270, 1377, 363)

  // ---- 第三层节点 ----
  sq(17, 343, 127, 433, [?])
  sq(363, 387, 473, 480, [→])
  sq(770, 380, 880, 466, [?])
  sq(1322, 363, 1432, 453, [?])

  // ---- 第四层叶子及其连线 ----
  link(72, 433, 120, 726)
  act(40, 726, 210, 822, [随机化 \ 箱])

  link(418, 480, 382, 725)
  link(418, 480, 638, 721)
  cond(382, 770, 88, 45, [物体 \ 已抓取])
  act(551, 721, 724, 812, [抓取物体])

  link(825, 466, 833, 558)
  link(825, 466, 1074, 570)
  cond(833, 615, 107, 58, [抓取物体 \ 在箱 2 上方])
  act(968, 570, 1180, 663, [运输物体 \ 至箱 2])

  link(1377, 453, 1160, 714)
  link(1377, 453, 1356, 714)
  act(1073, 714, 1246, 809, [物体在 \ 箱 2 内])
  act(1272, 714, 1440, 809, [放下抓取 \ 物体])
})
