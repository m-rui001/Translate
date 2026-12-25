// =====================================================================
// 图 4.4 —— 用量热计测定化学反应的 ΔH（Measuring ΔH in a Calorimeter）
// 原图：figures/fig_4.4.png（1352×809）
// 左侧说明文字；右侧为量热计示意：绿色水夹套、内部烧杯/水、右侧温度计。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1352
#let H = 809
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, poly, txt, u) = (k.P, k.rect, k.circle, k.ellipse, k.ln, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.55pt, lang: "zh", region: "cn")

#let greenc = rgb("#10a848")
#let teal = rgb("#1a8a96")
#let grayc = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(595, 55, [测量化学反应的ΔH], size: 9.24pt, weight: "bold")
  txt(680, 128, [在量热仪中], size: 9.24pt, weight: "bold")

  // ---------------- 左侧说明 ----------------
  let line(x, y, s, col: ink) = txt(x, y, s, size: 7.81pt, weight: "bold", fill: col, anchor: "west")
  line(5, 370, [反应将释放或])
  line(5, 420, [吸收热量，可测量])
  line(5, 470, [通过温度变化])
  line(5, 520, [量热仪中的水])
  line(5, 588, [水“夹套”], col: greenc)

  // ---------------- 量热计本体 ----------------
  // 绿色水夹套（外框）
  rect(560, 182, 1312, 809, fill: greenc, stroke: st(rgb("#0a7a34"), 1.2pt))
  // 内部空腔（白色）
  rect(670, 242, 1294, 750, fill: white, stroke: st(ink, 1.2pt))

  // ---------------- 烧杯与水 ----------------
  let cx = 985
  // 水体：从 y=615 到杯底 710
  rect(925, 615, 1045, 710, fill: teal, stroke: none)
  ellipse(cx, 710, 60, 18, fill: teal, stroke: st(ink, 1pt))
  ellipse(cx, 615, 60, 16, fill: teal, stroke: st(rgb("#0c6a74"), 1.2pt))
  // 烧杯玻璃壁与杯口
  ellipse(cx, 540, 60, 18, fill: none, stroke: st(ink, 1.2pt))
  ln((925, 540), (925, 710), stroke: st(ink, 1.2pt))
  ln((1045, 540), (1045, 710), stroke: st(ink, 1.2pt))
  ellipse(cx, 710, 60, 18, fill: none, stroke: st(ink, 1.2pt))
  // 杯口内壁（透视线）
  ln((925, 540), (925, 552), stroke: st(ink, 0.8pt))

  // ---------------- 温度计（右上） ----------------
  rect(1315, 60, 1340, 230, fill: white, stroke: st(ink, 1.2pt))
  rect(1315, 230, 1340, 455, fill: grayc, stroke: st(ink, 1.2pt))
  // 感温泡
  ellipse(1327, 432, 13, 26, fill: grayc, stroke: st(ink, 1.2pt))
  // 感温包接口
  ln((1315, 455), (1340, 455), stroke: st(ink, 1.2pt))
})
