// 图 22.1：两类主导动力学示意（(a) 交互主导 dynamics；(b) 组分主导 dynamics）
// 原图 902×592 px；左图含时间线交互图与下方网络图，右图含组分关系图与下方加法规则。
#import "/figures/ch1922_util.typ": *
#let W = 902
#let H = 592
#let u = 13.2cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 7pt, fill: INK)

// 圆节点
#let node(P, u, x, y, r, lab, fs: 7pt, filled: true) = {
  draw.circle(P(x, y), radius: r * u, fill: if filled { white } else { none }, stroke: 1.3pt + INK)
  draw.content(P(x, y), text(font: "Arial", size: fs, lab), padding: 0pt)
}
// 方节点
#let sqnode(P, u, x, y, h, lab, fs: 7pt) = {
  draw.rect(P(x - h, y - h), P(x + h, y + h), fill: white, stroke: 1.3pt + INK)
  draw.content(P(x, y), text(font: "Arial", size: fs, lab), padding: 0pt)
}
// 自环（side: top / right / bottom / left）
#let loop(P, u, x, y, r, side: "top") = {
  if side == "top" {
    draw.bezier(P(x - 5, y - r), P(x + 5, y - r), P(x - 10, y - r - 18), P(x + 10, y - r - 18),
      stroke: 1.1pt + INK, mark: (end: "stealth", fill: INK, scale: 0.6))
  } else if side == "right" {
    draw.bezier(P(x + r, y - 5), P(x + r, y + 5), P(x + r + 18, y - 10), P(x + r + 18, y + 10),
      stroke: 1.1pt + INK, mark: (end: "stealth", fill: INK, scale: 0.6))
  } else if side == "bottom" {
    draw.bezier(P(x + 5, y + r), P(x - 5, y + r), P(x + 10, y + r + 18), P(x - 10, y + r + 18),
      stroke: 1.1pt + INK, mark: (end: "stealth", fill: INK, scale: 0.6))
  } else {
    draw.bezier(P(x - r, y + 5), P(x - r, y - 5), P(x - r - 18, y + 10), P(x - r - 18, y - 10),
      stroke: 1.1pt + INK, mark: (end: "stealth", fill: INK, scale: 0.6))
  }
}

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // ================= (a) 交互主导 =================
  T(P, 220, 20, "(a) Interactions dominant", size: 9.5pt, weight: "bold")
  T(P, 220, 46, "dynamics", size: 9.5pt, weight: "bold")
  // 四条时间线
  for yy in (116, 159, 207, 257) {
    draw.line(P(85, yy), P(318, yy), stroke: 1.2pt + INK)
  }
  // 时间线节点（先画竖线箭头，再画节点覆盖）
  let tl = (
    ("A", 91, 116), ("H", 169, 116), ("H", 247, 116),
    ("B", 94, 159), ("G", 126, 159), ("G", 200, 159),
    ("C", 163, 207), ("C", 205, 207), ("C", 271, 207),
    ("D", 126, 257), ("G", 237, 257), ("B", 274, 257),
  )
  for (lab, x, y) in tl {
    node(P, u, x, y, 9, lab, fs: 6.5pt)
  }
  // 竖线交互箭头
  let arr(x1, y1, x2, y2, w: 1.3pt, both: false) = {
    let m = if both { (start: "stealth", end: "stealth", fill: INK, scale: 0.7) } else { (end: "stealth", fill: INK, scale: 0.7) }
    draw.line(P(x1, y1), P(x2, y2), stroke: w + INK, mark: m)
  }
  arr(91, 126, 93, 149, w: 1.2pt)
  arr(126, 169, 126, 247, both: true)
  arr(169, 126, 169, 197, w: 3.2pt)
  arr(200, 169, 200, 197, both: true)
  arr(237, 247, 237, 126, w: 3.2pt)
  arr(271, 217, 271, 247, both: true)
  // 时间刻度
  let ts = (("t", 100), ("t", 133), ("t", 170), ("t", 207), ("t", 245), ("t", 280))
  for (i, t) in ts.enumerate() {
    T(P, 98 + i * 37, 288, $t_#(i + 1)$, size: 9pt, style: "italic")
  }
  // 大黑箭头
  draw.line(..((165, 318), (197, 318), (197, 344), (220, 344), (181, 372), (142, 344), (165, 344)).map(q => P(q.at(0), q.at(1))), close: true, fill: INK, stroke: none)
  // 下方网络节点
  let L = (
    ("A", 183, 418), ("B", 252, 441), ("C", 276, 506), ("D", 218, 556),
    ("E", 138, 553), ("F", 83, 505),
  )
  // 虚线边（先画）
  let d = (paint: INK, thickness: 1.1pt, dash: "dashed")
  let da(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: d, mark: (end: "stealth", fill: INK, scale: 0.55))
  da(165, 421, 124, 433)    // A -> G
  da(174, 434, 143, 535)    // A -> E
  da(235, 436, 202, 419)    // B -> A
  da(252, 459, 270, 488)    // B -> C
  da(236, 549, 266, 521)    // D -> C
  da(200, 557, 156, 555)    // D -> E
  da(110, 448, 139, 535)    // G -> E
  da(94, 445, 91, 487)      // G -> F
  da(95, 520, 125, 540)     // F -> E
  // 实线弧
  draw.bezier(P(123, 433), P(258, 506), P(190, 468), P(230, 490), stroke: 1.2pt + INK, mark: (end: "stealth", fill: INK, scale: 0.6))
  draw.bezier(P(232, 545), P(252, 459), P(246, 505), P(240, 478), stroke: 1.2pt + INK, mark: (end: "stealth", fill: INK, scale: 0.6))
  // 节点与自环
  for (lab, x, y) in L {
    node(P, u, x, y, 18, lab, fs: 8.5pt)
  }
  sqnode(P, u, 105, 430, 18, "G", fs: 8.5pt)
  loop(P, u, 183, 418, 18, side: "top")
  loop(P, u, 252, 441, 18, side: "top")
  loop(P, u, 276, 506, 18, side: "right")
  loop(P, u, 218, 556, 18, side: "bottom")
  loop(P, u, 138, 553, 18, side: "bottom")
  loop(P, u, 83, 505, 18, side: "left")
  loop(P, u, 105, 430, 18, side: "left")

  // ================= (b) 组分主导 =================
  T(P, 700, 20, "(b) Component dominant", size: 9.5pt, weight: "bold")
  T(P, 700, 46, "dynamics", size: 9.5pt, weight: "bold")
  node(P, u, 530, 133, 30, "A", fs: 8pt)
  node(P, u, 530, 220, 30, "B", fs: 8pt)
  node(P, u, 656, 164, 36, "C", fs: 8pt)
  node(P, u, 755, 164, 36, "D", fs: 8pt)
  sqnode(P, u, 865, 118, 23, "G", fs: 8pt)
  sqnode(P, u, 865, 220, 23, "H", fs: 8pt)
  draw.line(P(558, 148), P(620, 160), stroke: 1.2pt + INK, mark: (end: "stealth", fill: INK, scale: 0.5))
  draw.line(P(558, 205), P(620, 170), stroke: 1.2pt + INK, mark: (end: "stealth", fill: INK, scale: 0.5))
  draw.line(P(692, 164), P(719, 164), stroke: 1.2pt + INK, mark: (end: "stealth", fill: INK, scale: 0.5))
  draw.line(P(786, 148), P(842, 122), stroke: 1.2pt + INK, mark: (end: "stealth", fill: INK, scale: 0.5))
  draw.line(P(786, 180), P(842, 216), stroke: 1.2pt + INK, mark: (end: "stealth", fill: INK, scale: 0.5))
  // 大黑箭头（右）
  draw.line(..((684, 300), (718, 300), (718, 330), (742, 330), (701, 358), (660, 330), (684, 330)).map(q => P(q.at(0), q.at(1))), close: true, fill: INK, stroke: none)
  // 下方方块 A + B → C
  sqnode(P, u, 560, 447, 42, "A", fs: 10pt)
  sqnode(P, u, 700, 447, 42, "B", fs: 10pt)
  sqnode(P, u, 850, 447, 42, "C", fs: 10pt)
  T(P, 630, 447, "+", size: 10pt, weight: "bold")
  draw.line(P(742, 447), P(808, 447), stroke: 1.4pt + INK, mark: (end: "stealth", fill: INK, scale: 0.5))
})
