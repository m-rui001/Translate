// 图 1.1：基因组选择中的训练集（TRN）与测试集（TST）示意图
#import "../fig_common.typ": *
#let W = 1382
#let H = 875
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题与分隔线
  ltext(P, 8, 22, "基因组选择中的训练（TRN）与测试（TST）群体", size: 12.5pt, fill: rgb("#1c6b4a"), font: ("Arial",), weight: "bold")
  ln(P, 0, 62, 1382, 62, color: rgb("#1c6b4a"), w: 2pt)
  // 玉米植株简笔图标
  let corn(x, y) = {
    ln(P, x, y + 65, x, y + 8, color: rgb("#3d7a2a"), w: 1.2pt)
    // 叶片
    poly(P, ((x, y + 28), (x - 13, y + 16), (x - 10, y + 26), (x, y + 38)), fill: rgb("#4f9a34"), stroke: rgb("#2f6b20"), w: 0.5pt, close: true)
    poly(P, ((x, y + 36), (x + 13, y + 22), (x + 11, y + 33), (x, y + 44)), fill: rgb("#5aa83c"), stroke: rgb("#2f6b20"), w: 0.5pt, close: true)
    poly(P, ((x, y + 48), (x - 10, y + 40), (x - 8, y + 49), (x, y + 55)), fill: rgb("#4f9a34"), stroke: rgb("#2f6b20"), w: 0.5pt, close: true)
    // 雄穗
    ln(P, x, y + 8, x - 3, y - 2, color: rgb("#8a6a3a"), w: 0.8pt)
    ln(P, x, y + 8, x + 4, y, color: rgb("#8a6a3a"), w: 0.8pt)
    ln(P, x, y + 8, x, y - 3, color: rgb("#8a6a3a"), w: 0.8pt)
  }
  // 上方训练群（10 列 × 4 行）
  for r in range(4) {
    for c in range(10) { corn(22 + c * 39, 104 + r * 86) }
  }
  // 下方测试群（10 列 × 2 行）
  for r in range(2) {
    for c in range(10) { corn(22 + c * 39, 584 + r * 86) }
  }
  // 绿色结果框
  rect(P, 552, 178, 710, 230, fill: rgb("#4c9a6b"), stroke: none)
  ctext(P, 631, 204, "表型", size: 9pt, fill: white, font: ("Arial",), weight: "bold")
  rect(P, 540, 278, 748, 445, fill: rgb("#4c9a6b"), stroke: none)
  ctext-lines(P, 644, 330, ("基因型", "含全基因组", "标记"), size: 9pt, lh: 28, fill: white, font: ("Arial",))
  rect(P, 540, 585, 748, 752, fill: rgb("#4c9a6b"), stroke: none)
  ctext-lines(P, 644, 637, ("基因型", "含全基因组", "标记"), size: 9pt, lh: 28, fill: white, font: ("Arial",))
  // 黄色箭头（块状）
  let yarrow(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x1, y2), P(x2, y2), P(x2, y1), close: true, fill: rgb("#f6e58d"), stroke: rgb("#b5a642"), thickness: 0.7pt)
    poly(P, ((x2, y1), (x2 + 14, (y1 + y2) / 2), (x2, y2)), fill: rgb("#f6e58d"), stroke: rgb("#b5a642"), w: 0.7pt, close: true)
    poly(P, ((x2, y1), (x2 + 14, (y1 + y2) / 2), (x2, y2)), fill: rgb("#f6e58d"), stroke: none, close: true)
  }
  yarrow(400, 184, 520, 212)
  yarrow(400, 330, 520, 358)
  yarrow(400, 638, 520, 666)
  yarrow(765, 180, 890, 208)
  yarrow(765, 330, 890, 358)
  yarrow(765, 638, 890, 666)
  // 红字说明
  ctext-lines(P, 805, 230, ("训练", "（TRN）", "群体"), size: 8pt, lh: 22, fill: rgb("#d9534f"), font: ("Arial",))
  ctext-lines(P, 805, 530, ("测试", "（TST）", "群体"), size: 8pt, lh: 22, fill: rgb("#d9534f"), font: ("Arial",))
  // 右侧结果框
  rect(P, 1105, 388, 1275, 548, fill: rgb("#4c9a6b"), stroke: none)
  ctext-lines(P, 1190, 425, ("建立", "预测", "方程"), size: 9pt, lh: 28, fill: white, font: ("Arial",))
  yarrow(1165, 575, 1165, 700)
  rect(P, 1040, 718, 1345, 868, fill: rgb("#4c9a6b"), stroke: none)
  ctext-lines(P, 1192, 752, ("预测", "育种值", "个体", "in TST"), size: 9pt, lh: 26, fill: white, font: ("Arial",))
  // 弯曲黄色箭头（训练 → 预测）：用三次 Bezier 采样画粗弧带
  let bez(t) = {
    let (p0, p1, p2, p3) = ((948, 225), (1140, 320), (1125, 560), (968, 648))
    let mt = 1 - t
    let x = mt * mt * mt * p0.at(0) + 3 * mt * mt * t * p1.at(0) + 3 * mt * t * t * p2.at(0) + t * t * t * p3.at(0)
    let y = mt * mt * mt * p0.at(1) + 3 * mt * mt * t * p1.at(1) + 3 * mt * t * t * p2.at(1) + t * t * t * p3.at(1)
    (x, y)
  }
  let pts = range(25).map(i => bez(i / 24))
  for i in range(24) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: (paint: rgb("#f6e58d"), thickness: 13pt))
  }
  poly(P, ((938, 642), (972, 648), (950, 676)), fill: rgb("#f6e58d"), stroke: none, close: true)
})
