// =====================================================================
// 图 17.1 —— 寄生虫群落统计分析取样设计示意（STATISTICAL ANALYSES）
// 原图：figures/fig17_1.png（1670 × 1372 px）
//   · 顶部黑底白字标题“STATISTICAL ANALYSES”；右侧黑色竖带白字
//     “MODELLING WHEN EXPLANATORY VARIABLES AVAILABLE”（自下而上）。
//   · a（两样本 Two Samples）：左右各一组鱼（椭圆圈出，表示两个采样点/
//     宿主个体群），中间上框“Individual Hosts”列出个体水平指标
//     （Infrapopulations、Infracommunities、Infracommunity descriptors），
//     下框“Host Sample”列出样本水平指标（Component population/community）。
//   · b（多于两个样本 More Than Two Samples）：两侧各 5 个含多条小鱼的小椭圆，
//     中央列出增加分析复杂度、提高统计功效、检测格局/梯度。
//   · c：两侧各 5 条鱼（左侧蓝色为特异寄生虫宿主，右侧青绿/蓝色混合为
//     非特异寄生虫），中央“Idem A and B for unspecific parasites”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1372
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(40), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(40), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 侧视小鱼：cx,cy 中心，s 缩放；variant = "blue" / "teal" / "red"
#let fish(cx, cy, s: 1.5, variant: "blue") = {
  let body = rgb("#aac8df")
  let fin = rgb("#2e4f7c")
  if variant == "teal" { body = rgb("#8fcdc6"); fin = rgb("#2e6f6a") }
  let a(pts) = pts.map(p => (cx + p.at(0) * s, cy + p.at(1) * s))
  // 尾鳍（叉形）
  draw.line(..a(((-34, 0), (-52, -16), (-56, -2), (-53, 13), (-34, 4))).map(p => P(p.at(0), p.at(1))),
            close: true, fill: fin, stroke: (paint: black, thickness: S(2.4 * s)))
  // 背鳍
  draw.line(..a(((-10, -14), (2, -26), (-22, -16))).map(p => P(p.at(0), p.at(1))),
            close: true, fill: fin, stroke: (paint: black, thickness: S(2.2 * s)))
  // 腹鳍
  draw.line(..a(((-8, 14), (-16, 24), (-24, 12))).map(p => P(p.at(0), p.at(1))),
            close: true, fill: fin, stroke: (paint: black, thickness: S(2 * s)))
  // 体
  let bd = a(((46, 0), (30, -13), (8, -17), (-12, -14), (-28, -6), (-32, 0), (-28, 6), (-12, 14), (8, 17), (30, 13)))
  draw.line(..bd.map(p => P(p.at(0), p.at(1))), close: true, fill: body, stroke: (paint: black, thickness: S(2.6 * s)))
  // 红腹（部分个体）
  if variant == "red" {
    draw.line(..a(((-24, 4), (0, 10), (24, 8), (30, 4), (4, 6), (-22, 0))).map(p => P(p.at(0), p.at(1))),
              close: true, fill: rgb("#c96a6a"), stroke: none)
  }
  // 眼与鳃盖
  draw.circle(P(cx + 30 * s, cy - 3 * s), radius: S(3.6 * s), fill: black, stroke: none)
  draw.line(P(cx + 18 * s, cy - 11 * s), P(cx + 14 * s, cy), P(cx + 18 * s, cy + 11 * s), stroke: (paint: black, thickness: S(1.8 * s)))
  // 口
  draw.line(P(cx + 46 * s, cy + 1 * s), P(cx + 38 * s, cy + 4 * s), stroke: (paint: black, thickness: S(1.8 * s)))
}
// 上方带开放三角头的引线箭头
#let arrow(pts, dir: 1) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: S(5)))
  let e = pts.at(pts.len() - 1); let y = e.at(1)
  if dir > 0 {
    draw.line(P(e.at(0) + 32, y), P(e.at(0), y - 22), P(e.at(0), y + 22), close: true, fill: white, stroke: (paint: black, thickness: S(4.5)))
  } else {
    draw.line(P(e.at(0) - 32, y), P(e.at(0), y - 22), P(e.at(0), y + 22), close: true, fill: white, stroke: (paint: black, thickness: S(4.5)))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 顶栏与右侧竖栏 =====================
  draw.rect(P(0, 0), P(1670, 79), fill: black, stroke: none)
  T(806, 40, [统计分析], size: S(46), fill: white, weight: "bold")
  draw.rect(P(1612, 79), P(1670, 1372), fill: black, stroke: none)
  T(1641, 725, [有解释变量时的建模], size: S(38), fill: white, ang: -90deg, weight: "bold")

  // 分栏横线
  draw.line(P(0, 817), P(1612, 817), stroke: (paint: black, thickness: S(5)))
  draw.line(P(0, 1090), P(1612, 1090), stroke: (paint: black, thickness: S(5)))

  // ===================== a：Two Samples =====================
  T(40, 128, [a], size: S(72), anchor: "west", weight: "bold")
  draw.rect(P(652, 88), P(1032, 138), fill: white, stroke: (paint: black, thickness: S(5)))
  T(842, 113, [两个样本], size: S(42), weight: "bold")

  // Individual Hosts 框
  draw.rect(P(452, 175), P(1141, 501), fill: white, stroke: (paint: black, thickness: S(5)))
  T(790, 210, [个体宿主], size: S(42), weight: "bold")
  let lh1 = (
    (263, "体内种群：平均/中位丰度"),
    (346, "体内群落：组成、多元丰度"),
    (430, "体内群落描述指标：物种"),
    (470, "丰富度、多样性、均匀度"),
  )
  for (y, txt) in lh1 { T(500, y, txt, size: S(31), anchor: "west") }

  // 左侧椭圆与鱼群
  draw.circle(P(261, 470), radius: (S(228), S(114)), fill: none, stroke: (paint: black, thickness: S(5)))
  fish(175, 413, s: 1.5, variant: "teal")
  fish(342, 410, s: 1.5, variant: "blue")
  fish(235, 455, s: 1.5, variant: "blue")
  fish(175, 493, s: 1.5, variant: "red")
  fish(326, 501, s: 1.5, variant: "red")
  // 右侧椭圆与鱼群
  draw.circle(P(1320, 455), radius: (S(162), S(104)), fill: none, stroke: (paint: black, thickness: S(5)))
  fish(1256, 392, s: 1.35, variant: "teal")
  fish(1392, 417, s: 1.35, variant: "blue")
  fish(1320, 463, s: 1.35, variant: "blue")
  fish(1256, 508, s: 1.35, variant: "red")
  fish(1392, 516, s: 1.35, variant: "red")

  // Host Sample 框
  draw.rect(P(452, 560), P(1141, 770), fill: white, stroke: (paint: black, thickness: S(5)))
  T(790, 592, [宿主样本], size: S(42), weight: "bold")
  let lh2 = (
    (641, "组分种群：流行率"),
    (686, "组分群落：物种丰富度、"),
    (726, "多样性、均匀度"),
  )
  for (y, txt) in lh2 { T(506, y, txt, size: S(36), anchor: "west") }

  // 箭头（椭圆 → Host Sample）
  arrow(((240, 586), (240, 666), (420, 666)), dir: 1)
  arrow(((1420, 584), (1420, 666), (1172, 666)), dir: -1)

  // ===================== b：More Than Two Samples =====================
  T(40, 870, [b], size: S(72), anchor: "west", weight: "bold")
  draw.rect(P(531, 847), P(1063, 896), fill: white, stroke: (paint: black, thickness: S(5)))
  T(797, 871, [多于两个样本], size: S(42), weight: "bold")
  // 小椭圆与小鱼群
  let mini = (
    (106, 941, "blue"), (235, 956, "blue"), (364, 941, "blue"), (114, 1032, "blue"), (334, 1040, "blue"),
    (1252, 964, "blue"), (1359, 941, "blue"), (1495, 949, "blue"), (1245, 1025, "red"), (1465, 1032, "blue"),
  )
  for m in mini {
    let (cx, cy, v) = m
    draw.circle(P(cx, cy), radius: (S(73), S(42)), fill: none, stroke: (paint: black, thickness: S(4.5)))
    let offs = ((-36, -12), (12, -16), (-8, 2), (34, 6), (-22, 18))
    for (dx, dy) in offs { fish(cx + dx, cy + dy, s: 0.46, variant: v) }
  }
  T(530, 953, [分析复杂度增加], size: S(31), anchor: "west")
  T(530, 989, [统计功效更高], size: S(31), anchor: "west")
  T(530, 1025, [可检测格局/梯度], size: S(31), anchor: "west")

  // ===================== c：Idem A and B for unspecific parasites =====================
  T(40, 1150, [c], size: S(72), anchor: "west", weight: "bold")
  draw.rect(P(546, 1146), P(1100, 1199), fill: white, stroke: (paint: black, thickness: S(5)))
  T(823, 1172, [未定种寄生虫同 A、B], size: S(30), weight: "bold")
  for p in ((197, 1118), (425, 1112), (304, 1180), (197, 1236), (417, 1236)) { fish(p.at(0), p.at(1), s: 1.5, variant: "blue") }
  for p in ((1230, 1138), (1381, 1168), (1518, 1122), (1214, 1236), (1442, 1236)) { fish(p.at(0), p.at(1), s: 1.5, variant: "teal") }
})
