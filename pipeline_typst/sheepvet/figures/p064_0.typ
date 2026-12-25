// =====================================================================
// p064_0 —— 各细度羊毛产量与产值双轴柱状图
// 原图：p064_0.jpg（979×554）
// 内容：左轴 Weight of wool produced (tonnes) 0–120000（蓝柱），
//       右轴 Value ($Am) 0–1200（红柱）；横轴 6 个细度类别。
//       蓝柱顶部标注产量数字：96、6219、55220、107940、71760、66700。
// 说明：柱位/柱高按原图像素量取，左右轴共用同一基线 y=454。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 979
#let H = 554
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let blue-col = rgb("#2f8de0")
#let red-col = rgb("#c90000")
#let axis-col = rgb("#555555")

// 坐标换算：左轴 0 在 y=454，120000 在 y=46；右轴 0 在 y=454，1200 在 y=46
#let YL(v) = 454 - v * 408 / 120000
#let YR(v) = 454 - v * 408 / 1200

// 六个类别：中心 x、名称、左轴产量（吨）、右轴产值（$Am）、标注 y
#let cats = (
  (222.5, "超细型", "(<14.5)", 96, 0, 427),
  (332.5, "特细型", "(14.5-16.5)", 6219, 85, 410),
  (445, "细特型", "(16.5-18.4)", 55220, 640, 216),
  (556.5, "细型 (18.5-", "20.4)", 107940, 1075, 77),
  (667.5, "中型", "(20.5-22.4)", 71760, 655, 192),
  (779.5, "粗型", "(>22.4)", 66700, 385, 216),
)
// 注：Fine 类别的单位说明原图排为两行 "Fine (18.5-" / "20.4)"，为单行括号说明

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 绘图区边框 ----------------
  rect(166, 46, 833, 454, fill: none, stroke: st(axis-col, 0.7pt))

  // ---------------- 左轴刻度与标题 ----------------
  for i in range(0, 7) {
    let v = i * 20000
    let y = YL(v)
    draw.line(P(166, y), P(158, y), stroke: st(axis-col, 0.6pt))
    txt(152, y, if v == 0 {[0]} else {str(v)}, size: 9pt, anchor: "east")
  }
  txt(60, 250, [产毛量（吨）], size: 10pt, angle: -90deg)

  // ---------------- 右轴刻度与标题 ----------------
  for i in range(0, 7) {
    let v = i * 200
    let y = YR(v)
    draw.line(P(833, y), P(841, y), stroke: st(axis-col, 0.6pt))
    txt(848, y, if v == 0 {[0]} else {str(v)}, size: 9pt, anchor: "west")
  }
  txt(900, 250, [产值（百万澳元）], size: 10pt, angle: -90deg)

  // ---------------- 柱与标签 ----------------
  for c in cats {
    let cx = c.at(0)
    let yb = YL(c.at(3))
    let yr = YR(c.at(4))
    // 蓝柱（宽 59px）
    rect(cx - 29.5, yb, cx + 29.5, 454, fill: blue-col, stroke: st(rgb("#1a5fa8"), 0.6pt))
    // 红柱（宽 25px，居中覆盖蓝柱）
    if c.at(4) > 0 {
      rect(cx - 12.5, yr, cx + 12.5, 454, fill: red-col, stroke: st(rgb("#7a0000"), 0.6pt))
    }
    // 产量数字（蓝柱顶上方）
    txt(cx, c.at(5), str(c.at(3)), size: 8.5pt, fill: rgb("#444444"))
    // 类别名称两行
    txt(cx, 483, c.at(1), size: 8.6pt)
    txt(cx, 506, c.at(2), size: 8.6pt)
  }
})
