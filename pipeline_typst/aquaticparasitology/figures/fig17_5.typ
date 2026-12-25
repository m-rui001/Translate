// =====================================================================
// 图 17.5 —— 寄生虫群落三层次背景框架：种群—群落—动物地理
// 原图：figures/fig17_5.png（1670 × 1051 px）
//   · 三层嵌套色带（由内向外）：
//       白色  Population context（种群背景）—— 特定寄生虫种/组合 → 鱼类种群；
//       浅青  Community context（群落背景）—— 寄生虫组合作为生态系统标志物
//             → 宿主群落（多种类渔业、基于生态系统的渔业管理）；
//       青绿  Zoogeographic context（动物地理背景）—— 寄生虫组合作为
//             动物地理指示物 → 生态区规划（保护措施、保护区）。
//   · 每层底部有黑色标签带，层间以粗黑向下箭头连接，表示由局部到宏观的
//     尺度递进；文字旁以“—→”空心箭头串联“指标—应用”关系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1051
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(38), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(38), fill: black, anchor: "center", weight: "regular", style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, style: style, rotate(0deg, reflow: true, body)), anchor: anchor)

// 空心右向箭头（水平短线 + 空心三角形）
#let openarrow(x1, x2, y) = {
  draw.line(P(x1, y), P(x2 - 36, y), stroke: (paint: black, thickness: S(4)))
  draw.line(P(x2 - 40, y - 15), P(x2, y), P(x2 - 40, y + 15), close: true, fill: white, stroke: (paint: black, thickness: S(4)))
}
// 粗黑向下箭头
#let bigarrow(cx, y0, y1) = {
  draw.rect(P(cx - 17, y0), P(cx + 17, y1 - 24), fill: black, stroke: none)
  draw.line(P(cx - 42, y1 - 24), P(cx + 42, y1 - 24), P(cx, y1), close: true, fill: black, stroke: none)
}

#context canvas({
  // ===================== 三层背景色带 =====================
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外层：动物地理背景（青绿）
  draw.rect(P(22, 14), P(1634, 1044), fill: rgb("#74cfc4"), stroke: (paint: black, thickness: S(5)))
  // 中层：群落背景（浅青）
  draw.rect(P(36, 30), P(1592, 700), fill: rgb("#bfe6e6"), stroke: (paint: black, thickness: S(4)))
  // 内层：种群背景（白）
  draw.rect(P(78, 72), P(1294, 298), fill: white, stroke: (paint: black, thickness: S(4)))

  // ===================== 黑色标签带 =====================
  draw.rect(P(78, 298), P(1294, 360), fill: rgb("#1a1a1a"), stroke: none)
  T(96, 329, [种群背景], size: S(36), fill: white, anchor: "west")
  draw.rect(P(36, 645), P(1592, 706), fill: rgb("#1a1a1a"), stroke: none)
  T(96, 676, [群落背景], size: S(36), fill: white, anchor: "west")
  draw.rect(P(22, 979), P(1634, 1044), fill: rgb("#1a1a1a"), stroke: none)
  T(96, 1012, [动物地理背景], size: S(36), fill: white, anchor: "west")

  // ===================== 种群层（Population context） =====================
  T(110, 158, [寄生虫物种], size: S(42), anchor: "west", weight: "bold")
  T(110, 205, [与组合], size: S(42), anchor: "west", weight: "bold")
  draw.line(P(550, 178), P(660, 178), stroke: (paint: black, thickness: S(4)))
  T(676, 176, [生物标签], size: S(36), anchor: "west")
  openarrow(850, 925, 178)
  T(1020, 166, [资源种群], size: S(42), weight: "bold")
  T(1020, 210, [单鱼种渔业], size: S(34))

  // ===================== 层间粗箭头 =====================
  bigarrow(742, 366, 440)
  bigarrow(742, 706, 780)

  // ===================== 群落层（Community context） =====================
  T(140, 505, [寄生虫组合], size: S(42), anchor: "west", weight: "bold")
  draw.line(P(560, 512), P(660, 512), stroke: (paint: black, thickness: S(4)))
  T(676, 510, [生态标志], size: S(36), anchor: "west")
  openarrow(850, 925, 512)
  T(1146, 470, [宿主组合], size: S(42), anchor: "west", weight: "bold")
  T(1168, 524, [多鱼种渔业、], size: S(34), anchor: "west")
  T(1168, 560, [基于生态系统的], size: S(34), anchor: "west")
  T(1168, 596, [渔业管理], size: S(34), anchor: "west")

  // ===================== 动物地理层（Zoogeographic context） =====================
  T(140, 838, [寄生虫组合], size: S(42), anchor: "west", weight: "bold")
  draw.line(P(560, 838), P(660, 838), stroke: (paint: black, thickness: S(4)))
  T(676, 836, [地理指示], size: S(36), anchor: "west")
  openarrow(850, 925, 838)
  T(1250, 788, [生态区], size: S(42), weight: "bold")
  T(1270, 850, [规划策略、], size: S(34))
  T(1270, 886, [保护措施、], size: S(34))
  T(1270, 922, [保护区], size: S(34))
})
