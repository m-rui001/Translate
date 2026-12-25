// 图 15.17 聚丙烯酰胺凝胶电泳手动 DNA 测序模拟结果
#import "_kit.typ": *

#fig(973, 590, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6387
  // 标题
  txtl(P(486, 26), (
    "手动DNA测序的模拟结果，在",
    "聚丙烯酰胺凝胶电泳",
  ), size: fs(24), lh: 1.15, weight: "bold")
  // 泳道标题
  for (i, ch) in ("A", "C", "G", "T").enumerate() {
    txt(P(352 + i * 71, 120), ch, size: fs(30), weight: "bold")
  }
  // 凝胶板
  rect(P(300, 142), P(613, 520), fill: rgb(240, 240, 240), color: black, lw: 0.7pt)
  // 条带：按泳道列出 (lane, y)
  let lanes = (350, 421, 492, 563)
  let bands = (
    (0, 160), (0, 176), (0, 192), (0, 208), (0, 226), (0, 491),
    (1, 272), (1, 315), (1, 396), (1, 406), (1, 521),
    (2, 211), (2, 317), (2, 400), (2, 412), (2, 508),
    (3, 290), (3, 305), (3, 320), (3, 345), (3, 463),
  )
  for (li, y) in bands {
    rect(P(lanes.at(li) - 22, y), P(lanes.at(li) + 22, y + 7), fill: rgb(15, 15, 15), color: rgb(15, 15, 15), lw: 0.1pt)
  }
  // 右侧说明
  txtl(P(640, 180), (
    "每条条带来自一个",
    "二脱氧核苷酸-",
    "终止的DNA",
    "片段。",
  ), size: fs(26), lh: 1.25, weight: "bold", anchor: "left")
  txtl(P(640, 395), (
    "片段不同",
    "长度相差一个",
    "碱基被分辨",
  ), size: fs(26), lh: 1.25, weight: "bold", anchor: "left")
  // 左侧说明
  txt(P(20, 395), "读取", size: fs(26), weight: "bold", anchor: "left")
  txt(P(108, 395), "顺序", size: fs(26), weight: "bold", anchor: "left", fill: rgb(50, 120, 200))
  txtl(P(20, 425), (
    "从",
    "放射自显影",
    "以得到：",
  ), size: fs(26), lh: 1.25, weight: "bold", anchor: "left")
  // 底部读出的序列
  let seq = "CGATGGCCTGTCTTCAGAAA"
  // 逐字符等距绘制（蓝色粗体）
  let x0 = 60
  let dx = 43.0
  for (i, ch) in seq.clusters().enumerate() {
    txt(P(x0 + i * dx, 555), ch, size: fs(32), weight: "bold", fill: rgb(30, 110, 210))
  }
})
