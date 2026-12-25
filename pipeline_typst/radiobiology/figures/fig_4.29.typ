// =====================================================================
// 图 4.28 —— 等效应数据经两种变换后的线性化分析（a、b）
// 原图：pipeline_typst/radiobiology/figures/fig_4.29.png（1248×496 px）
// a：总剂量的倒数对每次分次剂量（线性关系）；
// b：相对单次照射的效应比例对每次分次剂量（虚线为 α/β=3 Gy 的切线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 496 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(1248, 496), fill: white, stroke: none)

  // ================= 面板 a =================
  draw.content(P(32, 28), text(size: 14pt, weight: "bold")[a], anchor: "center")
  // 坐标映射：x −5..21 → 90..570；y 0..0.7 → 410..40
  let ax(x) = 90 + (x + 5) / 26 * 480
  let ay(y) = 410 - y / 0.7 * 370
  draw.line(P(ax(-5), ay(0)), P(ax(-5), ay(0.74)), stroke: 1.5pt + black)
  draw.line(P(ax(-5), ay(0)), P(ax(21), ay(0)), stroke: 1.5pt + black)
  // y 刻度
  for (t, v) in (("0.1", 0.1), ("0.2", 0.2), ("0.3", 0.3), ("0.4", 0.4), ("0.5", 0.5), ("0.6", 0.6), ("0.7", 0.7)) {
    draw.line(P(ax(-5), ay(v)), P(ax(-5) + 12, ay(v)), stroke: 2pt + black)
    draw.content(P(ax(-5) - 10, ay(v)), text(size: 12pt)[#t], anchor: "mid-east")
  }
  // x 刻度
  for (t, v) in (("-5", -5), ("0", 0), ("5", 5), ("10", 10), ("15", 15), ("20", 20)) {
    draw.line(P(ax(v), ay(0)), P(ax(v), ay(0) - 10), stroke: 1.2pt + black)
    draw.content(P(ax(v), ay(0) + 26), text(size: 12pt)[#t], anchor: "center")
  }
  draw.content(P(330, 468), text(size: 13pt)[每次分次剂量（Gy）], anchor: "center")
  draw.content(P(26, 230), rotate(-90deg, reflow: true, text(size: 12pt)[总剂量倒数（Gy#super[−1]）]), anchor: "center")

  // 直线
  draw.line(P(ax(-2.5), ay(0)), P(ax(17.5), ay(0.65)), stroke: 2pt + black)
  // 数据点（空心圆）
  for (x, y) in ((0.5, 0.14), (1.5, 0.155), (2.5, 0.185), (3.5, 0.195), (5, 0.25), (7, 0.33), (11, 0.45), (16.5, 0.615)) {
    draw.circle(P(ax(x), ay(y)), radius: 8 * u, fill: white, stroke: 2pt + black)
  }

  // ================= 面板 b =================
  draw.content(P(680, 28), text(size: 14pt, weight: "bold")[b], anchor: "center")
  // 坐标映射：x 0..20 → 740..1190；y 0（上）..1.0（下）→ 30..420
  let bx(x) = 740 + x / 20 * 450
  let by(y) = 30 + y * 390
  draw.line(P(bx(0), by(0)), P(bx(0), by(1.06)), stroke: 1.5pt + black)
  draw.line(P(bx(0), by(1.0)), P(bx(20.8), by(1.0)), stroke: 1.5pt + black)
  // y 刻度
  for (t, v) in (("0", 0.0), ("0.2", 0.2), ("0.4", 0.4), ("0.6", 0.6), ("0.8", 0.8), ("1.0", 1.0)) {
    draw.line(P(bx(0) - 10, by(v)), P(bx(0), by(v)), stroke: 1.5pt + black)
    draw.content(P(bx(0) - 16, by(v)), text(size: 12pt)[#t], anchor: "mid-east")
  }
  // x 刻度
  for (t, v) in (("0", 0), ("5", 5), ("10", 10), ("15", 15), ("20", 20)) {
    draw.line(P(bx(v), by(1.0)), P(bx(v), by(1.0) + 10), stroke: 1.2pt + black)
    draw.content(P(bx(v), by(1.0) + 26), text(size: 12pt)[#t], anchor: "center")
  }
  draw.content(P(965, 468), text(size: 13pt)[每次分次剂量（Gy）], anchor: "center")
  draw.content(P(668, 225), rotate(-90deg, reflow: true, text(size: 12pt)[占单次效应的比例]), anchor: "center")

  // 顶部水平虚线
  draw.line(P(bx(0), by(0)), P(bx(19.5), by(0)), stroke: (paint: black, thickness: 1.5pt, dash: "dashed"))
  // 点线（切线）
  draw.line(P(bx(0), by(0)), P(bx(12.5), by(0.168)), stroke: (paint: black, thickness: 1.5pt, dash: "dotted"))
  // 实线曲线与数据点
  let pts = ((0.2, 0.01), (0.8, 0.02), (1.5, 0.03), (2.5, 0.065), (5, 0.12), (7, 0.27), (11, 0.5), (16.5, 1.0))
  let ps = ()
  for (x, y) in pts { ps.push(P(bx(x), by(y))) }
  draw.line(..ps, stroke: 2pt + black)
  for (x, y) in pts {
    draw.circle(P(bx(x), by(y)), radius: 8 * u, fill: white, stroke: 2pt + black)
  }
  // 竖直箭头与 α/β 标注
  draw.line(P(bx(2.1), by(0.40)), P(bx(2.1), by(0.10)), stroke: 2pt + black)
  draw.line(P(bx(2.1), by(0.10)), P(bx(2.1) - 6, by(0.16)), stroke: 2pt + black)
  draw.line(P(bx(2.1), by(0.10)), P(bx(2.1) + 6, by(0.16)), stroke: 2pt + black)
  draw.content(P(bx(1.6), by(0.42)), text(size: 14pt, style: "italic")[α/β = 3 Gy], anchor: "mid-west")
})
