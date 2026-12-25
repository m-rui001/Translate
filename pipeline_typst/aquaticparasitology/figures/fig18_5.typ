// =====================================================================
// 图 18.5 —— 密度与性状介导的寄生虫间接效应：竞争与消费—资源两类相互作用
// 原图：figures/fig18_5.png（1250 × 1154 px）
//   · 表头：左列 No parasite（无寄生虫对照）；右侧大标题
//     “Density- and trait-mediated indirect effects of parasites”（寄生虫
//     密度与性状介导的间接效应），下分 a–e（Competition 竞争行：外来宿主
//     三角 vs 本地宿主圆，双向箭头表示竞争）与 f–j（Consumer-resource
//     消费—资源行：外来宿主三角为消费者，本地宿主方块为资源，下行箭头）；
//   · 圆点表示寄生虫：紫色 = 本地寄生虫，黄色 = 外来寄生虫，
//     灰色 = 本地或外来寄生虫（通用）；a–e 与 f–j 各格中寄生虫分别位于
//     入侵宿主或本地宿主体内，示意不同寄生虫介导情形；
//   · 底部图例说明各图元含义。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1172
#let u = 10.0 / W
#let S(x) = x * u * 1cm
#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(34), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(34), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

#let red = rgb("#e23b2e")
#let green = rgb("#a6d89a")
#let purp = rgb("#7b5aa6")
#let yel = rgb("#f7e04a")
#let grey = rgb("#b3b3b3")
#let line2(a, b, th: 3) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: black, thickness: S(th)))

// 三角形（入侵宿主）
#let tri(cx, cy, s: 1) = draw.line(P(cx - 74 * s, cy + 62 * s), P(cx + 74 * s, cy + 62 * s), P(cx, cy - 64 * s), close: true,
                            fill: red, stroke: (paint: black, thickness: S(3.4)))
// 圆形（本地宿主）
#let circ(cx, cy, r: 67) = draw.circle(P(cx, cy), radius: S(r), fill: green, stroke: (paint: black, thickness: S(3.4)))
// 方块（本地宿主资源）
#let sqr(cx, cy, h: 60) = draw.rect(P(cx - h, cy - h), P(cx + h, cy + h), fill: green, stroke: (paint: black, thickness: S(3.4)))
// 寄生虫圆点
#let pd(cx, cy, col, r: 17) = draw.circle(P(cx, cy), radius: S(r), fill: col, stroke: (paint: black, thickness: S(2.6)))
// 双向箭头
#let darrow(cx, y0, y1, th: 3.4, hl: 22, hw: 13) = {
  draw.line(P(cx, y0 + hl), P(cx, y1 - hl), stroke: (paint: black, thickness: S(th)))
  draw.line(P(cx, y0), P(cx - hw, y0 + hl), P(cx + hw, y0 + hl), close: true, fill: black, stroke: none)
  draw.line(P(cx, y1), P(cx - hw, y1 - hl), P(cx + hw, y1 - hl), close: true, fill: black, stroke: none)
}
// 单向向下箭头
#let uarrow(cx, y0, y1, th: 3.4, hl: 26, hw: 13) = {
  draw.line(P(cx, y0), P(cx, y1 - hl), stroke: (paint: black, thickness: S(th)))
  draw.line(P(cx, y1), P(cx - hw, y1 - hl), P(cx + hw, y1 - hl), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 表格线 =====================
  draw.rect(P(3, 3), P(W - 3, H - 3), fill: none, stroke: (paint: black, thickness: S(4)))
  line2((0, 145), (W, 145), th: 4)
  line2((0, 605), (W, 605), th: 4)
  line2((0, 1068), (W, 1068), th: 4)
  line2((341, 0), (341, 1068), th: 4)
  T(207, 65, [无], size: S(38)); T(207, 107, [寄生虫], size: S(38))
  T(790, 48, [寄生虫的密度介导与], size: S(38))
  T(790, 92, [性状介导间接效应], size: S(38))
  T(49, 300, [竞争], size: S(36), ang: -90deg)
  T(49, 790, [消费者-资源], size: S(36), ang: -90deg)

  // ===================== Competition 行 =====================
  let xs = (207, 452, 616, 790, 966, 1142)
  // 对照列
  tri(xs.at(0), 267); circ(xs.at(0), 520); darrow(xs.at(0), 322, 452)
  // a：外来宿主带通用寄生虫，本地宿主无
  T(xs.at(1), 168, [a], size: S(36)); tri(xs.at(1), 267); pd(xs.at(1), 274, grey); circ(xs.at(1), 520); darrow(xs.at(1), 322, 452)
  // b：外来宿主带本地寄生虫，本地宿主带本地寄生虫
  T(xs.at(2), 168, [b], size: S(36)); tri(xs.at(2), 267); pd(xs.at(2), 274, purp); circ(xs.at(2), 520); pd(xs.at(2), 524, purp); darrow(xs.at(2), 322, 452)
  // c：外来宿主带本地寄生虫；本地宿主带 3 个本地寄生虫；竞争作用增强（粗箭头）
  T(xs.at(3), 168, [c], size: S(36)); tri(xs.at(3), 267); pd(xs.at(3), 274, purp)
  circ(xs.at(3), 520); pd(xs.at(3) - 36, 504, purp); pd(xs.at(3) + 38, 502, purp); pd(xs.at(3), 528, purp)
  darrow(xs.at(3), 322, 452, th: 5.5, hl: 26, hw: 16)
  // d：外来宿主无寄生虫；本地宿主带本地寄生虫
  T(xs.at(4), 168, [d], size: S(36)); tri(xs.at(4), 267); circ(xs.at(4), 520); pd(xs.at(4), 524, purp); darrow(xs.at(4), 322, 452)
  // e：外来宿主带外来寄生虫；本地宿主带外来寄生虫
  T(xs.at(5), 168, [e], size: S(36)); tri(xs.at(5), 267); pd(xs.at(5), 274, yel); circ(xs.at(5), 520); pd(xs.at(5), 524, yel); darrow(xs.at(5), 322, 452)

  // ===================== Consumer-resource 行 =====================
  // 对照列
  tri(xs.at(0), 702); draw.circle(P(xs.at(0), 792), radius: S(9), fill: black, stroke: none)
  uarrow(xs.at(0), 802, 896); sqr(xs.at(0), 978)
  // f：资源（本地宿主）带通用寄生虫
  T(xs.at(1), 626, [f], size: S(36)); tri(xs.at(1), 712); draw.circle(P(xs.at(1), 792), radius: S(9), fill: black, stroke: none)
  uarrow(xs.at(1), 802, 896); sqr(xs.at(1), 978); pd(xs.at(1), 978, grey)
  // g：消费者带通用寄生虫
  T(xs.at(2), 626, [g], size: S(36)); tri(xs.at(2), 712); pd(xs.at(2), 712, grey)
  draw.circle(P(xs.at(2), 792), radius: S(9), fill: black, stroke: none); uarrow(xs.at(2), 802, 896); sqr(xs.at(2), 978)
  // h：消费者带通用寄生虫
  T(xs.at(3), 626, [h], size: S(36)); tri(xs.at(3), 712); pd(xs.at(3), 712, grey)
  draw.circle(P(xs.at(3), 792), radius: S(9), fill: black, stroke: none); uarrow(xs.at(3), 802, 896); sqr(xs.at(3), 978)
  // i：消费者与资源均带通用寄生虫
  T(xs.at(4), 626, [i], size: S(36)); tri(xs.at(4), 712); pd(xs.at(4), 712, grey)
  draw.circle(P(xs.at(4), 792), radius: S(9), fill: black, stroke: none); uarrow(xs.at(4), 802, 896); sqr(xs.at(4), 978); pd(xs.at(4), 978, grey)
  // j：消费者与资源均带通用寄生虫
  T(xs.at(5), 626, [j], size: S(36)); tri(xs.at(5), 712); pd(xs.at(5), 712, grey)
  draw.circle(P(xs.at(5), 792), radius: S(9), fill: black, stroke: none); uarrow(xs.at(5), 802, 896); sqr(xs.at(5), 978); pd(xs.at(5), 978, grey)

  // ===================== 底部图例 =====================
  circ(45, 1100, r: 30); sqr(125, 1100, h: 30)
  T(180, 1085, [本地], size: S(30), anchor: "west"); T(180, 1117, [宿主], size: S(30), anchor: "west")
  tri(330, 1108, s: 0.72); T(405, 1085, [入侵], size: S(30), anchor: "west"); T(405, 1117, [宿主], size: S(30), anchor: "west")
  pd(545, 1100, purp, r: 18); T(585, 1100, [本地寄生虫], size: S(30), anchor: "west")
  pd(775, 1100, yel, r: 18); T(815, 1100, [入侵寄生虫], size: S(30), anchor: "west")
  pd(1005, 1100, grey, r: 18)
  T(1045, 1085, [本地或], size: S(28), anchor: "west"); T(1045, 1117, [入侵寄生虫], size: S(28), anchor: "west")
})
