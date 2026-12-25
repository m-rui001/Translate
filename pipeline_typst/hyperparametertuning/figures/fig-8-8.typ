// 图 8.8：ranger 调优的决策树（节点为 MMCE 均值与样本占比）
#set page(width: 14cm, height: 14cm * 636 / 1415, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1415
#let H = 636
#let u = 14cm / W

#let node(cx, cy, v, pct, shade: 0) = {
  let fills = (rgb("#E4EEF5"), rgb("#C6DDEC"), rgb("#9BC5DF"))
  rect(u, cx - 38, cy - 30, cx + 38, cy + 30, fill: fills.at(shade), color: rgb("#6F7F8A"), thick: 0.9pt, radius: 0.14cm)
  lbl(u, cx, cy - 11, v, size: 9pt)
  lbl(u, cx, cy + 14, pct, size: 9pt)
}
#let cond(x, y, body) = lbl(u, x, y, body, size: 10pt, weight: "bold")
#let el(x1, y1, x2, y2) = seg(u, x1, y1, x2, y2, color: ink, thick: 1.1pt)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 连线
  el(910, 150, 1210, 150)
  el(910, 150, 910, 205)
  el(1210, 150, 1210, 180)
  el(1000, 265, 1000, 335)
  el(745, 335, 1240, 335)
  el(745, 335, 745, 395)
  el(1240, 335, 1240, 280)
  el(855, 450, 855, 480)
  el(1070, 420, 1390, 420)
  el(1070, 420, 1070, 480)
  el(1390, 420, 1390, 480)
  el(870, 255, 1000, 335)
  el(670, 440, 890, 440)
  el(670, 440, 670, 500)
  el(890, 440, 890, 500)
  el(1120, 290, 1390, 420)
  el(1390, 240, 1390, 300)

  // 节点
  node(1060, 82, "0.18", "100%", shade: 0)
  node(1000, 236, "0.18", "96%", shade: 0)
  node(1390, 206, "0.2", "4%", shade: 2)
  node(855, 395, "0.18", "94%", shade: 0)
  node(745, 530, "0.18", "89%", shade: 0)
  node(920, 530, "0.18", "5%", shade: 1)
  node(1070, 530, "0.19", "2%", shade: 1)
  node(1270, 530, "0.19", "2%", shade: 1)
  node(1390, 530, "0.21", "2%", shade: 2)

  // 条件文字与 yes/no
  rect(u, 878, 138, 916, 162, fill: white, color: ink, thick: 0.9pt, radius: 0.04cm)
  lbl(u, 897, 151, [是], size: 7.5pt)
  rect(u, 1204, 138, 1242, 162, fill: white, color: ink, thick: 0.9pt, radius: 0.04cm)
  lbl(u, 1223, 151, [否], size: 7.5pt)
  cond(1060, 150, [sample.fraction < 0.48])
  cond(900, 335, [respect.unordered.factors >= 2])
  cond(1285, 420, [num.trees >= 6.7])
  cond(780, 440, [num.trees >= 7.7])
})
