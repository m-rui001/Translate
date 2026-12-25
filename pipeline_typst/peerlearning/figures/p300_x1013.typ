// 原图 p300_x1013.jpeg：原子结构概念图（上）与五个反思问题（下）
#set page(width: 12cm, height: 12 * 752 / 591 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 7.6pt, fill: luma(60))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 591
#let H = 752
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)

#let node-c = rgb("#504c96")
#let node(x0, y0, x1, y1, t) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 2 * u, fill: node-c, stroke: none)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 8.0pt, weight: "bold", fill: white, t), anchor: "center")
}
#let link(a, b, label, lx, ly) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1pt + luma(30), mark: (end: "stealth", scale: 0.65, fill: luma(20)))
  // 标签白色底衬，避免连线穿过文字
  let w = if label.len() < 6 { label.len() * 13.0 } else { label.len() * 6.0 }
  draw.rect(P(lx - w / 2, ly - 7), P(lx + w / 2, ly + 8), fill: white, stroke: none)
  draw.content(P(lx, ly), text(size: 8.2pt, fill: luma(55), label), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 连线与关系标签
  link((215, 351), (98, 197), "由…组成", 153, 267)
  link((233, 351), (242, 153), "由…组成", 238, 245)
  link((250, 351), (380, 209), "由…组成", 317, 279)
  link((75, 168), (245, 30), "具有", 175, 98)
  link((240, 124), (260, 30), "具有", 252, 83)
  link((385, 180), (295, 30), "具有", 335, 101)
  link((420, 180), (505, 71), "定义", 455, 125)
  link((477, 322), (425, 209), "多于", 435, 268)

  // 概念节点
  node(16, 0, 131, 25, [质量数])
  node(240, 2, 303, 30, [电荷])
  node(470, 42, 541, 71, [元素])
  node(206, 124, 277, 153, [电子])
  node(49, 168, 108, 197, [质子])
  node(366, 180, 435, 209, [中子])
  node(455, 322, 521, 350, [同位素])
  node(209, 351, 258, 379, [原子])

  // 反思问题与输入框
  let qs = (
    (420, "缺少哪些重要概念？", 1),
    (488, "你会如何改变概念图的结构？", 1),
    (553, "哪些连线可以改名以更有意义？", 1),
    (620, "应补充哪些例子？", 1),
    (684, "这幅概念图对理解该主题有何帮助", 1),
    (702, "（或为何没有帮助）？", 1),
  )
  let boxes = ((442, 469), (509, 535), (574, 601), (641, 668), (721, 747))
  for (i, q) in qs.enumerate() {
    let (yy, txt, nl) = q
    draw.content(P(18, yy), text(size: 8.5pt, fill: luma(45), txt), anchor: "west")
    if i == 0 or i == 1 or i == 2 or i == 3 or i == 4 {
      draw.content(P(580, yy + 2), text(size: 10pt, fill: rgb("#c0392b"), "*"), anchor: "center")
    }
  }
  for (i, b) in boxes.enumerate() {
    let (y0, y1) = b
    draw.rect(P(18, y0), P(589, y1), radius: 2 * u, fill: white, stroke: 0.8pt + luma(140))
  }
})
