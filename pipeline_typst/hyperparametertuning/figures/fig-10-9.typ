// 图 10.9：dl 超参数调优的决策树（节点为验证损失均值与样本占比，颜色越深占比越高）
#set page(width: 14cm, height: 14cm * 861 / 1433, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1433
#let H = 861
#let u = 14cm / W

// 节点绘制：中心 (cx, cy)，两行文字（损失、占比）
#let node(cx, cy, v, pct, shade: 0) = {
  let fills = (rgb("#E4EEF5"), rgb("#C6DDEC"), rgb("#9BC5DF"))
  rect(u, cx - 43, cy - 34, cx + 43, cy + 34, fill: fills.at(shade), color: rgb("#6F7F8A"), thick: 0.9pt, radius: 0.16cm)
  lbl(u, cx, cy - 13, v, size: 9.5pt)
  lbl(u, cx, cy + 15, pct, size: 9.5pt)
}
#let cond(x, y, body) = lbl(u, x, y, body, size: 10pt, weight: "bold")
#let eline(x1, y1, x2, y2) = seg(u, x1, y1, x2, y2, color: ink, thick: 1.1pt)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // ---------- 连线 ----------
  // 根节点到 "epochs < 48" 两侧
  eline(585, 120, 1252, 120)
  eline(585, 120, 585, 160)
  eline(1252, 120, 1252, 158)
  eline(585, 224, 585, 247)
  eline(1252, 222, 1252, 247)
  // units >= 3
  eline(372, 247, 801, 247)
  eline(372, 247, 372, 286)
  eline(801, 247, 801, 286)
  // units < 6
  eline(1128, 247, 1370, 247)
  eline(1128, 247, 1128, 286)
  eline(1370, 247, 1370, 743)
  // learning_rate >= 317e-6
  eline(187, 375, 560, 375)
  eline(187, 375, 187, 410)
  eline(560, 375, 560, 743)
  // two "layers < 2"
  eline(717, 375, 878, 375)
  eline(717, 375, 717, 743)
  eline(878, 375, 878, 743)
  eline(1048, 375, 1207, 375)
  eline(1048, 375, 1048, 743)
  eline(1207, 375, 1207, 743)
  // epsilon >= 3.9e-9
  eline(70, 503, 315, 503)
  eline(70, 503, 70, 743)
  eline(315, 503, 315, 543)
  // beta_1 >= 0.91
  eline(228, 655, 228, 743)
  eline(394, 655, 394, 743)

  // ---------- 节点 ----------
  node(920, 68, "0.37", "100%", shade: 0)
  node(585, 192, "0.36", "93%", shade: 0)
  node(1252, 190, "0.53", "7%", shade: 2)
  node(372, 318, "0.35", "86%", shade: 0)
  node(801, 318, "0.44", "7%", shade: 2)
  node(1128, 318, "0.42", "6%", shade: 2)
  node(187, 442, "0.35", "84%", shade: 0)
  node(315, 575, "0.4", "7%", shade: 1)
  node(70, 775, "0.34", "77%", shade: 0)
  node(228, 775, "0.37", "6%", shade: 0)
  node(394, 775, "0.56", "1%", shade: 2)
  node(560, 775, "0.47", "2%", shade: 2)
  node(717, 775, "0.36", "3%", shade: 0)
  node(878, 775, "0.49", "4%", shade: 2)
  node(1048, 775, "0.37", "5%", shade: 0)
  node(1207, 775, "0.58", "1%", shade: 2)
  node(1370, 775, "1.3", "1%", shade: 2)

  // ---------- 条件文字与 yes/no 小框 ----------
  rect(u, 774, 107, 816, 133, fill: white, color: ink, thick: 1.0pt, radius: 0.05cm)
  lbl(u, 795, 121, [是], size: 8.5pt)
  rect(u, 1002, 107, 1044, 133, fill: white, color: ink, thick: 1.0pt, radius: 0.05cm)
  lbl(u, 1023, 121, [否], size: 8.5pt)
  cond(916, 120, [epochs < 48])
  cond(588, 247, [units >= 3])
  cond(1240, 247, [units < 6])
  cond(374, 375, [learning_rate >= 317e−6])
  cond(801, 375, [layers < 2])
  cond(1128, 375, [layers < 2])
  cond(188, 503, [epsilon >= 3.9e−9])
  cond(315, 635, [beta_1 >= 0.91])
})
