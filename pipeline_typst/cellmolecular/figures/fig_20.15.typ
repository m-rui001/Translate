// 图 20.15 今天的信息存储与提取：DNA、RNA、蛋白质与逆转录
#import "_kit.typ": *

#let wbox(P, x0, y0, x1, y1) = {
  rect(P(x0, y0), P(x1, y1), fill: white, color: white, lw: 0.1pt)
}

#fig(1310, 908, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4777
  let blue = rgb(20, 60, 180)
  let red = rgb(225, 20, 20)
  // 黑底
  rect(P(0, 0), P(1310, 908), fill: black, color: black, lw: 0.1pt)
  // 顶部标题白底
  wbox(P, 0, 10, 1310, 88)
  txt(P(663, 48), "当今的信息存储和检索", size: fs(64), weight: "bold")
  // DNA 白框
  wbox(P, 540, 125, 755, 245)
  txt(P(640, 185), "DNA", size: fs(80), weight: "bold")
  txt(P(525, 170), "1", size: fs(40), weight: "bold", fill: red, anchor: "right")
  // replication 框
  wbox(P, 780, 105, 1185, 190)
  txt(P(970, 145), "复制", size: fs(60), weight: "bold", fill: blue)
  // 虚线双向（seam）在 DNA-replication 下方
  for k in range(18) {
    let x = 880 + k * 12
    seg(P(x, 188), P(x, 204), lw: 3pt, color: black)
  }
  // transcription 框
  wbox(P, 685, 285, 1065, 390)
  txt(P(870, 335), "转录", size: fs(60), weight: "bold", fill: blue)
  txt(P(1078, 335), "2", size: fs(40), weight: "bold", fill: red, anchor: "left")
  // reverse transcription 框
  wbox(P, 240, 255, 625, 365)
  txtl(P(432, 280), ("逆转", "转录"), size: fs(54), lh: 1.05, weight: "bold", fill: blue)
  txt(P(215, 305), "4", size: fs(40), weight: "bold", fill: red, anchor: "right")
  // 箭头（白色折线示意）
  // 小白色短箭头连接 transcription 到 DNA
  arrow(P(780, 285), P(745, 265), lw: 5pt, color: white, head: 14)
  // reverse transcription 到 DNA
  arrow(P(560, 255), P(590, 235), lw: 5pt, color: white, head: 14)
  // RNA 框
  wbox(P, 540, 425, 755, 535)
  txt(P(640, 480), "RNA", size: fs(80), weight: "bold")
  // 下方说明框
  wbox(P, 430, 535, 1040, 610)
  txt(P(740, 572), "一些催化剂（例如核酶", size: fs(50), weight: "bold")
  // translation 框
  wbox(P, 665, 625, 1020, 710)
  txt(P(840, 668), "翻译", size: fs(60), weight: "bold", fill: blue)
  txt(P(1040, 668), "3", size: fs(40), weight: "bold", fill: red, anchor: "left")
  // Protein 框
  wbox(P, 510, 735, 790, 835)
  txt(P(650, 785), "蛋白质", size: fs(80), weight: "bold")
  // 底部说明
  wbox(P, 210, 840, 1080, 905)
  txt(P(645, 873), "结构、催化、通讯", size: fs(50), weight: "bold")
})
