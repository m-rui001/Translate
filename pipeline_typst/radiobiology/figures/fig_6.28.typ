// =====================================================================
// 图 6.28 —— OER 与 RBE 随 LET 变化的关系示意
// 原图：fig_6.28.png 与 fig_6.29.png 相同（均为“光子 vs 碳离子”楔形对照）；
// 按图题重绘为 OER（左轴，蓝）与 RBE（右轴，红）随 LET 变化的双轴曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 598
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)

#let c-oer = rgb("#2f6fa0")
#let c-rbe = rgb("#c0392b")
#let c-gray = rgb("#888888")

// x: LET 1..1000 keV/µm（对数）→ 130..1120
#let lx(L) = 130 + calc.log(L, base: 10) / 3 * 990
// 左轴 OER 0..3；右轴 RBE 0..6；y 底 510，顶 90
#let oy(v) = 510 - v / 3 * 420
#let ry(v) = 510 - v / 6 * 420

#let curve(pts, col, th: 2pt) = {
  let pp = ()
  for (L, v) in pts { pp.push(P(lx(L), v)) }
  draw.line(..pp, stroke: (paint: col, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  T(624, 38, [OER 与 RBE 随 LET 的变化], size: 16pt, weight: "bold")

  // 低/高 LET 背景分区
  draw.rect(P(lx(1), 90), P(lx(10), 510), fill: rgb("#eef6fb"), stroke: none)
  draw.rect(P(lx(100), 90), P(lx(1000), 510), fill: rgb("#fbf0ef"), stroke: none)
  T(270, 482, [低 LET（稀疏电离）], size: 11pt, fill: rgb("#3a6a8a"))
  T(930, 482, [高 LET（密集电离）], size: 11pt, fill: rgb("#9a4a3a"))

  // 坐标轴
  draw.line(P(130, 90), P(130, 510), P(1120, 510), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(1120, 90), P(1120, 510), stroke: (paint: black, thickness: 1.6pt))
  // x 轴刻度（对数）
  for (L, lab) in ((1, "1"), (10, "10"), (100, "100"), (1000, "1000")) {
    let x = lx(L)
    draw.line(P(x, 510), P(x, 520), stroke: 1.2pt + black)
    T(x, 540, [#lab], size: 11pt)
  }
  for L in (2, 5, 20, 50, 200, 500) {
    let x = lx(L)
    draw.line(P(x, 510), P(x, 516), stroke: 0.8pt + black)
  }
  T(625, 574, [LET（keV/µm）], size: 12pt, weight: "bold")
  // 左轴 OER 0..3
  for k in range(0, 4) {
    let y = oy(k)
    draw.line(P(130, y), P(138, y), stroke: 1.2pt + black)
    T(112, y, [#k], size: 11pt, fill: c-oer)
  }
  draw.content(P(62, 300), text(size: 13pt, weight: "bold", fill: c-oer, rotate(-90deg, reflow: true)[OER]), anchor: "center")
  // 右轴 RBE 0..6
  for k in range(0, 7) {
    let y = ry(k)
    draw.line(P(1112, y), P(1120, y), stroke: 1.2pt + black)
    T(1138, y, [#k], size: 11pt, fill: c-rbe)
  }
  draw.content(P(1192, 300), text(size: 13pt, weight: "bold", fill: c-rbe, rotate(90deg, reflow: true)[RBE]), anchor: "center")

  // OER 曲线（左轴）
  let oer = ((1, 3.0), (2, 2.9), (5, 2.7), (10, 2.45), (20, 2.1), (40, 1.85), (70, 1.68), (100, 1.55), (200, 1.36), (500, 1.15), (1000, 1.0))
  let oer-p = ((1, 3.0), (2, 2.9), (5, 2.7), (10, 2.45), (20, 2.1), (40, 1.85), (70, 1.68), (100, 1.55), (200, 1.36), (500, 1.15), (1000, 1.0)).map(t => (lx(t.at(0)), oy(t.at(1))))
  draw.line(..oer-p, stroke: (paint: c-oer, thickness: 2.4pt))
  // RBE 曲线（右轴）
  let rbe = ((1, 1.0), (2, 1.0), (5, 1.05), (10, 1.1), (20, 1.2), (40, 1.5), (70, 2.0), (100, 2.7), (150, 3.6), (200, 4.2), (300, 4.0), (500, 3.2), (1000, 2.2))
  let rbe-p = rbe.map(t => (lx(t.at(0)), ry(t.at(1))))
  draw.line(..rbe-p, stroke: (paint: c-rbe, thickness: 2.4pt))

  // 数据点
  for (L, v) in ((1, 3.0), (10, 2.45), (100, 1.55), (1000, 1.0)) {
    draw.circle(P(lx(L), oy(v)), radius: 5 * u, fill: white, stroke: c-oer + 1.6pt)
  }
  for (L, v) in ((1, 1.0), (10, 1.1), (100, 2.7), (200, 4.2), (1000, 2.2)) {
    draw.circle(P(lx(L), ry(v)), radius: 5 * u, fill: white, stroke: c-rbe + 1.6pt)
  }

  // 图例
  draw.rect(P(790, 112), P(1080, 188), fill: white, stroke: (paint: rgb("#aaaaaa"), thickness: 0.8pt), radius: 6 * u)
  draw.line(P(808, 136), P(852, 136), stroke: 2.4pt + c-oer)
  T(866, 136, [OER（左轴）], size: 11pt, anchor: "west", fill: c-oer, weight: "bold")
  draw.line(P(808, 166), P(852, 166), stroke: 2.4pt + c-rbe)
  T(866, 166, [RBE（右轴）], size: 11pt, anchor: "west", fill: c-rbe, weight: "bold")

  // 关键标注
  T(985, 330, [RBE 在约 100–200 keV/µm 达峰值], size: 10pt, fill: c-rbe, anchor: "center")
  draw.line(P(930, 345), P(890, 224), stroke: 1.2pt + c-rbe)
  draw.line(P(890, 224), P(898, 233), stroke: 1.2pt + c-rbe)
  draw.line(P(890, 224), P(887, 236), stroke: 1.2pt + c-rbe)
  T(930, 402, [OER 随 LET 升高逐渐降至 1], size: 10pt, fill: c-oer)
  draw.line(P(1000, 385), P(1070, 374), stroke: 1.2pt + c-oer)
  // 虚线参考：OER=1
  draw.line(P(130, oy(1)), P(1120, oy(1)), stroke: (paint: c-gray, thickness: 1pt, dash: "dashed"))
})
