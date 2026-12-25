// ============================================================
// 图 12.6 R 输出图形：网络元分析证据网络（节点/边粗细表示研究数量）
// 原图：ch12_ch12-0146_0_unnamed-chunk-363-1.png（1344×1344）
// 7 种干预措施与 21 条直接比较边，数字为对应研究数量。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1344
#let H = 1344
#let k = kit(W, H, wcm: 11.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 11.5cm, height: 11.5cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let nodes = (
  "G": (618, 243), "C": (975, 330), "GS": (338, 470), "I": (338, 838),
  "W": (1130, 655), "T": (625, 1058), "U": (975, 970),
)
// 边 (起, 止, 研究数)
#let edges = (
  ("G", "C", 21), ("G", "GS", 5), ("G", "I", 7), ("G", "W", 18),
  ("G", "T", 1), ("G", "U", 8),
  ("C", "GS", 36), ("C", "I", 30), ("C", "W", 9), ("C", "U", 9), ("C", "T", 6),
  ("GS", "I", 4), ("GS", "W", 16), ("GS", "T", 5), ("GS", "U", 8),
  ("I", "W", 18), ("I", "T", 4), ("I", "U", 1),
  ("W", "T", 6), ("W", "U", 11), ("T", "U", 6),
)
// 边上数字标签（位置固定，与原图一致）
#let labels = (
  ("21", 795, 282), ("5", 475, 360), ("8", 648, 395), ("18", 860, 450),
  ("7", 470, 530), ("30", 650, 550), ("36", 750, 570), ("1", 810, 600),
  ("4", 325, 655), ("5", 650, 730), ("6", 795, 660), ("18", 730, 750),
  ("9", 970, 640), ("4", 470, 925), ("1", 870, 830), ("11", 1040, 800),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 边（线宽随研究数增加） ----
  for (a, b, n) in edges {
    let pa = nodes.at(a)
    let pb = nodes.at(b)
    let w = 0.8 + (n - 1) * 0.10
    ln((pa.at(0), pa.at(1)), (pb.at(0), pb.at(1)), stroke: st(ink, w * 1pt))
  }
  // ---- 节点 ----
  for (name, pos) in nodes { dot(pos.at(0), pos.at(1), 17, fill: ink) }
  // ---- 边上数字 ----
  for (s, x, y) in labels {
    // 白底描边效果：先画白色粗体文字底，再叠黑色数字
    txt(x, y, s, size: 14pt, fill: white, weight: "bold")
    txt(x, y, s, size: 14pt, fill: ink, weight: "bold")
  }
  // ---- 节点标签 ----
  txt(520, 205, [团体], size: 13pt)
  txt(1155, 290, [常规照护], size: 13pt)
  txt(195, 395, [引导式\ 自助], size: 13pt)
  txt(205, 808, [个体], size: 13pt)
  txt(1210, 682, [等候名单], size: 13pt)
  txt(470, 1112, [电话], size: 13pt)
  txt(1090, 1020, [非引导式\ 自助], size: 13pt)
})
