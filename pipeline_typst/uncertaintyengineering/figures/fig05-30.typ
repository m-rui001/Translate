// =====================================================================
// 图 5.30 —— 成形过程力—时间曲线（含模具行程振动峰与热缩段）
// 原图：figures/fig05-30.png（938×448）
// 说明：横轴 0~4 s 后断轴至 17 s；纵轴 0~8 kN。曲线按原图轮廓与峰值近似重建：
//       0.6~1.85 s 为增幅振动峰（峰值约 8.4 kN），随后衰减至约 1.3 kN 基线；
//       断轴后约 17 s 处为 2 kN 附近的“热缩”平缓段。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 938
#let H = 448
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 8pt, anchor: "center", fill: black, rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)

// 坐标换算：t(s) → 像素 x；F(kN) → 像素 y
#let X(t) = 72 + t / 4.35 * 610
#let Y(f) = 375 - f * 36

// 分段线性插值
#let interp(x, table) = {
  if x <= table.at(0).at(0) { return table.at(0).at(1) }
  for i in range(table.len() - 1) {
    let a = table.at(i)
    let b = table.at(i + 1)
    if x <= b.at(0) {
      let k = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + k * (b.at(1) - a.at(1))
    }
  }
  return table.at(table.len() - 1).at(1)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(72, 375), P(946, 375), stroke: st(1pt, black))
  draw.line(P(72, 375), P(72, 6), stroke: st(1pt, black))
  // x 刻度
  for (t, label) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4")) {
    let px = X(t)
    draw.line(P(px, 375), P(px, 384), stroke: st(0.8pt, black))
    txt(px, 400, label, size: 9pt)
  }
  draw.line(P(832, 375), P(832, 384), stroke: st(0.8pt, black))
  txt(832, 400, "17", size: 9pt)
  // y 刻度
  for i in (0, 2, 4, 6, 8) {
    let py = Y(i)
    draw.line(P(72, py), P(63, py), stroke: st(0.8pt, black))
    txt(44, py, str(i), size: 9pt)
  }
  // 轴标题
  txt(504, 428, [时间  以s], size: 10.5pt)
  txt(22, 186, [力  以kN], size: 10.5pt, rot: 90deg)

  // ---------- 曲线：基线/包络 ----------
  // 下基线 b(t) 与峰值抬升 amp(t)
  let btab = ((0.0, 1.65), (0.55, 1.65), (1.0, 1.55), (1.6, 1.55), (2.0, 1.25),
    (2.2, 1.1), (2.6, 1.35), (3.0, 1.55), (3.4, 1.32), (4.35, 1.28))
  let atab = ((0.55, 0.0), (0.9, 0.12), (1.2, 0.25), (1.45, 0.55), (1.6, 0.9),
    (1.72, 1.9), (1.8, 4.2), (1.86, 6.65), (1.9, 5.2), (1.96, 2.4),
    (2.03, 0.55), (2.1, 0.35), (2.2, 0.55), (2.45, 1.15), (2.6, 1.2),
    (2.75, 0.9), (2.95, 0.45), (3.15, 0.3), (3.4, 0.12), (3.7, 0.1), (4.35, 0.08))
  // 画连续振荡折线（频率约 22 Hz）
  let pts = ()
  for i in range(0, 480) {
    let t = i / 110.0
    if t > 4.35 { break }
    let b = interp(t, btab)
    let a = interp(t, atab)
    let high = b + a
    let low = b - 0.12 * a
    let y = if calc.rem(i, 2) == 0 { high } else { low }
    pts.push(P(X(t), Y(y)))
  }
  draw.line(..pts, stroke: st(0.7pt, rgb("#333333")))
  // 起始段水平线（0~0.55）
  draw.line(P(X(0), Y(1.65)), P(X(0.55), Y(1.65)), stroke: st(0.9pt, rgb("#333333")))

  // ---------- 断轴符号 ----------
  draw.line(P(686, 366), P(696, 384), P(704, 366), P(712, 384), P(722, 366), stroke: st(1.1pt, black))

  // ---------- 17 s 热缩段 ----------
  draw.line(P(724, Y(2.05)), P(820, Y(2.08)), P(890, Y(2.08)), P(938, Y(2.06)), stroke: st(0.9pt, rgb("#333333")))
  // 热缩标注与箭头
  draw.line(P(812, 252), P(828, 310), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.5))
  txt(752, 244, [热缩], size: 10.5pt)

  // ---------- 调整/预载标注（双向竖箭头）----------
  draw.line(P(80, Y(0.0)), P(80, Y(1.65)), stroke: st(1.2pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45))
  txt(148, 338, [调整], size: 10.5pt)
  txt(216, 338, [预载], size: 10.5pt)

  // ---------- 成形 / 模具行程标注（顶部两条引线指向峰区）----------
  txt(392, 40, [成形], size: 10.5pt)
  txt(530, 40, [模具行程], size: 10.5pt)
  draw.line(P(300, 58), P(318, 62), stroke: st(0.8pt, black))
  draw.line(P(318, 62), P(360, 52), stroke: st(0.8pt, black))
  draw.line(P(452, 60), P(318, 62), stroke: st(0.8pt, black))
})
