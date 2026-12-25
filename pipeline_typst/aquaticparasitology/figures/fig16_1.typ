// =====================================================================
// 图 16.1 —— 核素图（Chart of nuclides）与同位素丰度表
// 原图：figures/fig16_1.png（1675 × 1254 px）
//   · 左上标题：Isotopes — Nuclides having the same atomic number,
//     but different mass numbers. Same Z, different N.
//   · 主体：以中子数 N（横轴 1–15，列从 N=0 起）与质子数 Z（纵轴 1–11）
//     为坐标的核素方格图，每格左上标质量数 A、左下标质子数 Z、右侧元素符号；
//     黑色粗框 = 稳定核素，浅青色底 = 与生态/寄生生物相关的轻同位素
//     （¹H、²H、¹²C、¹³C、¹⁴N、¹⁵N、¹⁶O、¹⁸O、³²S、³⁴S）。
//   · 顶部一行以硫（Z = 16）为例展示同位素链 ²⁶S…³²S–³⁶S…⁴⁸S，
//     中间用省略号表示省略的核素；右下方斜向省略号对应 Na 行向右上延伸。
//   · 右侧：“Isotopic abundance (mole fraction)”表，列出 10 个轻同位素的
//     摩尔分数（含不确定度）。
//   · 图中左下角 Z = 1 行内以箭头 + “Isotopes” 标注氢同位素系列。
// 全部为手工坐标绘制的 CeTZ 方格与文字，未使用自动描摹。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1675
#let H = 1254
#let u = 15.0 / W
#let S(x) = x * u * 1cm
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(34), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(34), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 网格几何常量（由原图逐格量取）
#let X0 = 75.9        // N = 0 列左边界
#let DX = 88.7        // 每列（中子数加 1）宽度
#let YB = 1145.5      // Z = 1 行下边界
#let DY = 83.0        // 每行（质子数加 1）高度
#let xl(n) = X0 + n * DX
#let yt(z) = YB - z * DY
#let yc(z) = yt(z) + DY / 2

// 核素方格：A 为上标、Z 为下标、sym 为元素符号
#let cell(n, z, sym, fill: none, thick: 0) = {
  let x = xl(n); let y = yt(z)
  draw.rect(P(x, y), P(x + DX, y + DY), fill: fill,
            stroke: if thick > 0 { (paint: black, thickness: S(thick)) } else { (paint: rgb("#3a3a3a"), thickness: S(1.5)) })
  let a = n + z
  T(x + 22, y + 25, str(a), size: S(25))
  T(x + 22, y + 60, str(z), size: S(25))
  T(x + 58, y + 43, sym, size: S(37))
}
// 稳定核素的粗框（覆盖在同组格子上）
#let bold-frame(n0, n1, z) = {
  let x0 = xl(n0); let x1 = xl(n1 + 1); let y0 = yt(z); let y1 = y0 + DY
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: black, thickness: S(7)))
}
// 顶部示例格（与主图同式，但无坐标格线）
#let top-cell(x, y, a, z, sym, fill: none) = {
  draw.rect(P(x, y), P(x + 90, y + 66), fill: fill, stroke: (paint: rgb("#3a3a3a"), thickness: S(1.5)))
  T(x + 22, y + 21, str(a), size: S(22))
  T(x + 22, y + 50, str(z), size: S(22))
  T(x + 60, y + 36, sym, size: S(34))
}

// 各元素行内存在的核素（N 起止范围，含端点）
#let ranges = (
  (1, 0, 5), (2, 1, 8), (3, 2, 8), (4, 2, 10), (5, 3, 10),
  (6, 3, 11), (7, 5, 12), (8, 5, 13), (9, 7, 13), (10, 7, 14), (11, 10, 16),
)
#let syms = (none, "H", "He", "Li", "Be", "B", "C", "N", "O", "F", "Ne", "Na")
// 浅青色“生态相关轻同位素”集合（N 为键、Z 为值）
#let cyan = ((0, 1), (1, 1), (6, 6), (7, 6), (7, 7), (8, 7), (8, 8), (10, 8))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左上标题 =====================
  T(120, 16, [同位素], size: S(40), anchor: "west", weight: "bold")
  T(120, 54, [具有相同的原子序数，], size: S(36), anchor: "west")
  T(120, 92, [但质量数不同的核素。], size: S(36), anchor: "west")
  T(120, 130, [Z 相同，N 不同。], size: S(36), anchor: "west")

  // ===================== 顶部硫同位素链示例 =====================
  top-cell(793, 8, 26, 16, [S])
  for k in range(0, 3) { draw.circle(P(922 + k * 16, 40), radius: S(4.5), fill: black, stroke: none) }
  top-cell(1004, 8, 32, 16, [S], fill: rgb("#cfe6ea"))
  top-cell(1094, 8, 33, 16, [S])
  top-cell(1184, 8, 34, 16, [S], fill: rgb("#cfe6ea"))
  top-cell(1274, 8, 35, 16, [S])
  top-cell(1364, 8, 36, 16, [S])
  for k in range(0, 3) { draw.circle(P(1478 + k * 16, 40), radius: S(4.5), fill: black, stroke: none) }
  top-cell(1579, 8, 48, 16, [S])
  // 斜向省略号（Na 行向右上延伸的省略）
  for k in range(0, 3) {
    let p = (1146 + k * 17, 172 - k * 17)
    draw.rect(P(p.at(0), p.at(1)), P(p.at(0) + 11, p.at(1) + 11), fill: black, stroke: none)
  }

  // ===================== 坐标轴 =====================
  // 纵轴（质子数 Z）
  draw.line(P(113, 232), P(113, 1146), stroke: (paint: black, thickness: S(5)))
  for z in range(1, 12) {
    let y = yc(z)
    draw.line(P(113, y), P(95, y), stroke: (paint: black, thickness: S(4)))
    T(88, y, str(z), size: S(40), anchor: "east", weight: "bold")
  }
  T(44, 690, [质子数 (Z)], size: S(44), ang: -90deg, weight: "bold")

  // 横轴（中子数 N）
  draw.line(P(72, 1146), P(1459, 1146), stroke: (paint: black, thickness: S(5)))
  for n in range(1, 16) {
    let x = xl(n) + DX / 2
    draw.line(P(x, 1146), P(x, 1162), stroke: (paint: black, thickness: S(4)))
    T(x, 1185, str(n), size: S(40), weight: "bold")
  }
  T(900, 1228, [中子数 (N)], size: S(46), weight: "bold")

  // ===================== 核素方格 =====================
  for r in ranges {
    let z = r.at(0); let n0 = r.at(1); let n1 = r.at(2)
    for n in range(n0, n1 + 1) {
      let fill = if (n, z) in cyan { rgb("#cfe6ea") } else { none }
      cell(n, z, syms.at(z), fill: fill)
    }
  }
  // 稳定核素的黑色粗框（成组圈出）
  bold-frame(0, 1, 1)      // ¹H–²H
  bold-frame(1, 2, 2)      // ³He–⁴He
  bold-frame(3, 4, 3)      // ⁶Li–⁷Li
  bold-frame(5, 6, 4)      // ⁹Be–¹⁰Be
  bold-frame(5, 6, 5)      // ¹⁰B–¹¹B
  bold-frame(6, 7, 6)      // ¹²C–¹³C
  bold-frame(7, 8, 7)      // ¹⁴N–¹⁵N
  bold-frame(8, 10, 8)     // ¹⁶O–¹⁸O
  bold-frame(10, 10, 9)    // ¹⁹F
  bold-frame(10, 12, 10)   // ²⁰Ne–²²Ne
  bold-frame(13, 13, 11)   // ²⁴Na

  // 左下 Z = 1 行的“Isotopes”箭头标注（空心三角箭头朝左）
  draw.line(P(692, 1104), P(752, 1104), stroke: (paint: black, thickness: S(5)))
  draw.line(P(650, 1104), P(692, 1088), P(692, 1120), close: true, fill: white, stroke: (paint: black, thickness: S(4)))
  T(770, 1104, [同位素], size: S(40), anchor: "west")

  // ===================== 右侧同位素丰度表 =====================
  T(1552, 468, [同位素], size: S(32), weight: "bold")
  T(1552, 508, [丰度], size: S(32), weight: "bold")
  T(1552, 548, [（摩尔分数）], size: S(28), weight: "bold")
  T(1480, 624, [同位素], size: S(32), weight: "bold")
  // 表格横线（每族元素之间一条，共 6 条）
  for y in (650, 737, 824, 911, 998, 1085) {
    draw.line(P(1310, y), P(1665, y), stroke: (paint: black, thickness: S(2.2)))
  }
  // 表格内容：同位素（右对齐，带上标）与摩尔分数（左对齐）
  let rows = (
    ("1", "H", "0.999 885(70)"),
    ("2", "H", "0.000115(70)"),
    ("12", "C", "0.9893(8)"),
    ("13", "C", "0.0107(8)"),
    ("14", "N", "0.996 36 (20)"),
    ("15", "N", "0.003 64(20)"),
    ("16", "O", "0.997 57(16)"),
    ("18", "O", "0.002 05 (14)"),
    ("32", "S", "0.9499(26)"),
    ("34", "S", "0.0425(24)"),
  )
  let ys = (676, 714, 763, 801, 850, 888, 937, 975, 1024, 1062)
  for i in range(0, rows.len()) {
    let r = rows.at(i)
    T(1424, ys.at(i), r.at(0), size: S(19), anchor: "east")
    T(1432, ys.at(i), r.at(1), size: S(27), anchor: "west")
    T(1510, ys.at(i), r.at(2), size: S(23), anchor: "west")
  }
})
