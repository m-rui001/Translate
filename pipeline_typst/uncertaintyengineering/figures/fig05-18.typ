// =====================================================================
// 图 5.18 —— 成形模拟 → STL 文件 → 网格重划分/二维单元提取 → 机加工模拟
// 原图：figures/fig05-18.png（923×379）
// 说明：三维模型与网格用线框/灰度示意近似（定性重绘）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 923
#let H = 379
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let arr(a, b, t: 12pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, rgb("#c8c8c8")),
  mark: (end: "triangle", fill: rgb("#c8c8c8"), scale: 0.9),
)
// 线框立方体（两条平行六面体投影）
#let wire(x, y, w, h, d: 34, col: rgb("#9a9a9a")) = {
  draw.line(P(x, y), P(x + w, y), P(x + w, y + h), P(x, y + h), close: true, stroke: st(0.5pt, col))
  draw.line(P(x + d, y - d), P(x + w + d, y - d), P(x + w + d, y + h - d), P(x + d, y + h - d), close: true, stroke: st(0.5pt, col))
  draw.line(P(x, y), P(x + d, y - d), stroke: st(0.5pt, col))
  draw.line(P(x + w, y), P(x + w + d, y - d), stroke: st(0.5pt, col))
  draw.line(P(x + w, y + h), P(x + w + d, y + h - d), stroke: st(0.5pt, col))
  draw.line(P(x, y + h), P(x + d, y + h - d), stroke: st(0.5pt, col))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左上：成形模拟 ----------
  txt(96, 22, [成形模拟], size: 8.5pt)
  // 上模（灰色块）
  draw.rect(P(22, 58), P(190, 72), fill: rgb("#b4b4b4"), stroke: none)
  draw.rect(P(22, 72), P(72, 86), fill: rgb("#b4b4b4"), stroke: none)
  draw.rect(P(140, 72), P(190, 86), fill: rgb("#b4b4b4"), stroke: none)
  // 变形工件（椭圆网格）
  draw.circle(P(105, 92), radius: (78 * u, 28 * u), fill: rgb("#d8d8d8"), stroke: st(0.5pt, rgb("#777777")))
  for i in range(9) {
    let t = i / 8
    let rx = 78 * calc.sin(t * 180deg)
    draw.line(
      P(105 - rx, 92), P(105 - rx * 0.3, 92 - 26), P(105, 92 - 28 - 4 * calc.sin(t * 180deg)), P(105 + rx * 0.3, 92 - 26), P(105 + rx, 92),
      stroke: st(0.35pt, rgb("#666666")),
    )
  }
  for i in range(5) {
    let yy = 72 + i * 12
    let rx = 78 * calc.sqrt(calc.max(0, 1 - ((yy - 92) / 28) * ((yy - 92) / 28)))
    draw.line(P(105 - rx, yy), P(105 + rx, yy), stroke: st(0.35pt, rgb("#666666")))
  }
  // 下模
  draw.rect(P(22, 104), P(190, 120), fill: rgb("#b4b4b4"), stroke: none)
  // 中心杆
  draw.rect(P(95, 32), P(114, 168), fill: rgb("#9e9e9e"), stroke: st(0.4pt, rgb("#666666")))
  draw.line(P(105, 24), P(105, 176), stroke: (paint: black, thickness: 0.4pt, dash: "dashed"))

  // ---------- 中上：STL 文件（圆盘状网格模型 + 传送大箭头）----------
  // 圆盘模型
  draw.circle(P(452, 112), radius: (168 * u, 48 * u), fill: rgb("#4f4f4f"), stroke: none)
  draw.circle(P(452, 106), radius: (160 * u, 44 * u), fill: rgb("#757575"), stroke: none)
  draw.circle(P(452, 96), radius: (150 * u, 34 * u), fill: rgb("#5d5d5d"), stroke: none)
  for i in range(24) {
    let a = i * 15deg
    draw.circle(
      P(452 + 150 * calc.cos(a), 112 + 40 * calc.sin(a)), radius: 6 * u,
      fill: rgb("#3f3f3f"), stroke: none,
    )
  }
  txt(452, 142, [STL 文件], size: 10pt, fill: white)
  // 传送大箭头（横跨圆盘）
  draw.line(P(268, 84), P(642, 84), stroke: st(22pt, rgb("#cfcfcf")), mark: (end: "triangle", fill: rgb("#cfcfcf"), scale: 1.0))
  // 选中单元框
  draw.rect(P(428, 60), P(466, 80), fill: none, stroke: st(0.9pt, white))

  // ---------- 右上：机加工模拟 ----------
  txt(855, 36, [机加工模拟], size: 8.5pt)
  draw.rect(P(778, 50), P(924, 160), fill: white, stroke: st(0.4pt, rgb("#cccccc")))
  // 模拟流程小框图
  draw.rect(P(790, 58), P(824, 74), fill: rgb("#dcdcdc"), stroke: st(0.4pt, rgb("#888888")))
  draw.rect(P(850, 56), P(890, 72), fill: rgb("#e8e8e8"), stroke: st(0.4pt, rgb("#888888")))
  draw.rect(P(888, 86), P(916, 110), fill: rgb("#333333"), stroke: none, radius: 6pt)
  draw.line(P(882, 100), P(924, 62), stroke: st(3pt, rgb("#333333")))
  draw.circle(P(862, 122), radius: 14 * u, fill: rgb("#e8e8e8"), stroke: st(0.4pt, rgb("#888888")))
  draw.rect(P(786, 112), P(816, 128), fill: rgb("#dcdcdc"), stroke: st(0.4pt, rgb("#888888")))
  draw.rect(P(786, 140), P(816, 154), fill: rgb("#dcdcdc"), stroke: st(0.4pt, rgb("#888888")))
  draw.rect(P(896, 130), P(924, 144), fill: rgb("#e0e0e0"), stroke: st(0.4pt, rgb("#888888")))
  for (a, b) in (((824, 66), (850, 64)), ((860, 72), (880, 88)), ((850, 80), (840, 112)),
      ((800, 128), (820, 112)), ((800, 146), (850, 132)), ((876, 126), (896, 136))) {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(0.35pt, rgb("#888888")))
  }

  // 引线：圆盘 → 下方网格
  draw.line(P(428, 112), P(252, 182), stroke: st(0.6pt, rgb("#999999")), mark: (end: "stealth", fill: rgb("#999999"), scale: 0.5))

  // ---------- 底部：三组网格 ----------
  // 1) 初始六面体网格
  wire(28, 202, 170, 104, d: 26)
  for i in range(1, 9) {
    draw.line(P(28 + i * 19, 202), P(28 + i * 19 + 26, 178), stroke: st(0.35pt, rgb("#b0b0b0")))
    draw.line(P(28 + i * 19, 306), P(28 + i * 19 + 26, 280), stroke: st(0.35pt, rgb("#b0b0b0")))
  }
  for i in range(1, 6) {
    draw.line(P(28, 202 + i * 17), P(54, 178 + i * 17), stroke: st(0.35pt, rgb("#b0b0b0")))
    draw.line(P(198, 202 + i * 17), P(224, 178 + i * 17), stroke: st(0.35pt, rgb("#b0b0b0")))
  }
  // 网格内部小点（节点）
  for row in range(6) {
    for col in range(8) {
      draw.circle(P(40 + col * 19 + row * 4, 216 + row * 15 - col * 1.5), radius: 0.7 * u, fill: rgb("#777777"), stroke: none)
    }
  }

  // 2) 重划分网格（曲面贴合）
  arr((222, 250), (290, 250))
  txt(300, 272, [重划分网格], size: 8.5pt)
  wire(352, 206, 176, 88, d: 28)
  // 曲面顶部（弧面）
  draw.line(P(352, 206), P(420, 194), P(480, 198), P(528, 208), stroke: st(0.6pt, rgb("#999999")))
  for i in range(1, 10) {
    let xx = 352 + i * 17.6
    draw.line(P(xx, 206), P(xx + 28, 178), stroke: st(0.35pt, rgb("#a8a8a8")))
    let mid = 206 + 14 * calc.sin((i / 10) * 180deg)
    draw.line(P(xx, mid), P(xx + 28, mid - 28), stroke: st(0.35pt, rgb("#a8a8a8")))
  }
  for i in range(1, 6) {
    draw.line(P(352, 206 + i * 17), P(380, 178 + i * 17), stroke: st(0.35pt, rgb("#a8a8a8")))
    draw.line(P(528, 206 + i * 17), P(556, 178 + i * 17), stroke: st(0.35pt, rgb("#a8a8a8")))
  }

  // 3) 提取二维单元（分层块体）
  arr((636, 250), (690, 250))
  txt(660, 288, [提取], size: 8.5pt)
  txt(652, 312, [二维单元], size: 8.5pt)
  wire(700, 198, 170, 110, d: 26)
  // 左侧暗块与右侧层状竖条
  draw.line(P(700, 198), P(752, 198), P(762, 262), P(762, 320), P(710, 320), P(700, 308), close: true, fill: rgb("#333333"), stroke: none)
  for i in range(16) {
    let xx = 760 + i * 6.8
    draw.line(P(xx, 192 + i * 1.6), P(xx, 282), stroke: st(1.6pt, rgb("#3a3a3a")))
  }
  draw.line(P(868, 190), P(898, 170), P(898, 280), P(870, 302), close: true, fill: rgb("#4a4a4a"), stroke: none)
})
