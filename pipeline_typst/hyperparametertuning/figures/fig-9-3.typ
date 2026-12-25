// 图 9.3：xgboost 调优的决策树（alpha < 6.7 分支）
#set page(width: 14cm, height: 14cm * 736 / 1238, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1238
#let H = 736
#let u = 14cm / W

#let node(cx, cy, v, pct, shade: 0) = {
  let fills = (rgb("#E4EEF5"), rgb("#C6DDEC"), rgb("#9BC5DF"))
  rect(u, cx - 35, cy - 28, cx + 35, cy + 28, fill: fills.at(shade), color: rgb("#6F7F8A"), thick: 0.9pt, radius: 0.14cm)
  lbl(u, cx, cy - 10, v, size: 9pt)
  lbl(u, cx, cy + 13, pct, size: 9pt)
}
#let cond(x, y, body) = lbl(u, x, y, body, size: 10pt, weight: "bold")
#let el(x1, y1, x2, y2) = seg(u, x1, y1, x2, y2, color: ink, thick: 1.2pt)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 连线
  el(800, 131, 1085, 131)
  el(800, 131, 800, 131)
  el(755, 131, 755, 158)
  el(1085, 131, 1085, 90)
  el(1112, 131, 1208, 131)
  el(1208, 131, 1208, 430)
  el(655, 254, 950, 254)
  el(655, 254, 655, 290)
  el(950, 254, 950, 428)
  el(540, 359, 750, 359)
  el(540, 359, 540, 430)
  el(750, 359, 750, 430)
  el(760, 195, 800, 131)
  el(680, 275, 655, 254)

  // 节点
  node(1000, 68, "0.2", "100%", shade: 1)
  node(800, 182, "0.19", "93%", shade: 0)
  node(700, 302, "0.19", "88%", shade: 0)
  node(540, 480, "0.18", "82%", shade: 0)
  node(750, 480, "0.22", "6%", shade: 1)
  node(950, 480, "0.26", "5%", shade: 2)
  node(1208, 480, "0.34", "7%", shade: 2)

  // 条件与 yes/no
  rect(u, 880, 119, 916, 143, fill: white, color: ink, thick: 0.9pt, radius: 0.04cm)
  lbl(u, 898, 132, [是], size: 7.5pt)
  rect(u, 1082, 119, 1118, 143, fill: white, color: ink, thick: 0.9pt, radius: 0.04cm)
  lbl(u, 1100, 132, [否], size: 7.5pt)
  cond(998, 132, [alpha < 6.7])
  cond(795, 254, [gamma < 5.5])
  cond(645, 359, [nrounds >= 3.3])
})
