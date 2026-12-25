// 图 15.21 Southern 印迹鉴定基因组 DNA 片段（四步流程）
#import "_kit.typ": *

#fig(1217, 723, (u, P) => {
  let fs(n) = fpt(n, u)
  txtl(P(608, 8), (
    "Southern 印迹法鉴定基因组 DNA 片段",
    "待克隆和测序",
  ), size: fs(32), lh: 1.08, weight: "bold")
  // ---- 1. 琼脂糖凝胶电泳 ----
  rect(P(25, 110), P(145, 428), fill: rgb(130, 130, 130), color: rgb(80, 80, 80), lw: 1pt)
  for i in range(4) {
    let x = 40 + i * 27
    rect(P(x, 112), P(x + 18, 420), fill: rgb(235, 235, 235), color: rgb(235, 235, 235), lw: 0.1pt)
    rect(P(x, 112), P(x + 18, 122), fill: rgb(255, 255, 255), color: rgb(255, 255, 255), lw: 0.1pt)
  }
  txtl(P(85, 443), (
    "1. 琼脂糖凝胶",
    "电泳",
    "每个泳道包含",
    "相同的基因组",
    "DNA样品，每个",
    "用……消化",
    "不同组的",
    "限制性内切酶。",
  ), size: fs(16), lh: 1.2, weight: "bold")
  // 箭头 1→2
  arrow(P(155, 280), P(235, 280), lw: 2.5pt, color: black, head: 16)
  // ---- 2. 印迹装置（堆叠层） ----
  // 纸巾堆
  poly((P(270, 125), P(510, 125), P(530, 105), P(290, 105)), close: true, fill: rgb(245, 200, 110), color: black, lw: 1.2pt)
  rect(P(270, 125), P(510, 160), fill: rgb(245, 200, 110), color: black, lw: 1.2pt)
  txt(P(390, 143), "纸巾", size: fs(22), weight: "bold")
  // 尼龙膜
  poly((P(255, 175), P(535, 175), P(555, 160), P(275, 160)), close: true, fill: rgb(210, 225, 240), color: rgb(60, 60, 60), lw: 1pt)
  rect(P(255, 175), P(535, 195), fill: rgb(210, 225, 240), color: rgb(60, 60, 60), lw: 1pt)
  txt(P(390, 185), "尼龙滤膜", size: fs(22), weight: "bold")
  // 琼脂糖凝胶
  poly((P(255, 220), P(535, 220), P(555, 200), P(275, 200)), close: true, fill: rgb(235, 240, 245), color: black, lw: 1pt)
  rect(P(255, 220), P(535, 245), fill: rgb(235, 240, 245), color: black, lw: 1pt)
  txt(P(390, 232), "琼脂糖凝胶", size: fs(22), weight: "bold")
  // 滤纸
  poly((P(250, 265), P(540, 265), P(560, 250), P(270, 250)), close: true, fill: rgb(200, 220, 240), color: rgb(60, 60, 60), lw: 1pt)
  rect(P(250, 265), P(540, 292), fill: rgb(200, 220, 240), color: rgb(60, 60, 60), lw: 1pt)
  txt(P(390, 278), "滤纸", size: fs(22), weight: "bold")
  // 缓冲液槽
  rect(P(250, 320), P(540, 375), fill: rgb(190, 230, 245), color: black, lw: 1.2pt)
  poly((P(540, 320), P(560, 305), P(560, 360), P(540, 375)), close: true, fill: rgb(150, 210, 230), color: black, lw: 1pt)
  poly((P(250, 320), P(270, 305), P(560, 305), P(540, 320)), close: true, fill: rgb(220, 240, 250), color: black, lw: 1pt)
  txt(P(390, 348), "印迹缓冲液", size: fs(22), weight: "bold")
  txtl(P(370, 392), (
    "2. 凝胶印迹",
    "纸巾吸取",
    "印迹缓冲液，含有",
    "通过...消化的DNA",
    "滤纸、凝胶和",
    "尼龙滤膜。DNA",
    "当其与",
    "尼龙滤膜，永远不会",
    "到达纸巾。",
  ), size: fs(16), lh: 1.2, weight: "bold")
  // 箭头 2→3
  arrow(P(580, 280), P(640, 280), lw: 2.5pt, color: black, head: 16)
  // ---- 3. Southern 印迹 ----
  rect(P(650, 110), P(755, 428), fill: rgb(245, 245, 245), color: black, lw: 1pt)
  for i in range(4) {
    let x = 662 + i * 22
    rect(P(x, 112), P(x + 14, 420), fill: rgb(250, 250, 250), color: rgb(250, 250, 250), lw: 0.1pt)
    rect(P(x, 112), P(x + 14, 122), fill: white, color: rgb(160, 160, 160), lw: 0.5pt)
  }
  txtl(P(715, 443), (
    "3. Southern 印迹",
    "尼龙滤膜结合",
    "消化的DNA",
    "片段，待",
    "杂交至",
    "放射性cDNA",
    "编码……的基因",
    "目标。",
  ), size: fs(16), lh: 1.2, weight: "bold")
  // 箭头 3→4
  arrow(P(790, 280), P(840, 280), lw: 2.5pt, color: black, head: 16)
  // ---- 4. 放射自显影 ----
  rect(P(845, 110), P(975, 428), fill: rgb(240, 240, 240), color: black, lw: 1pt)
  for i in range(4) {
    let x = 860 + i * 27
    rect(P(x, 112), P(x + 18, 122), fill: white, color: rgb(160, 160, 160), lw: 0.5pt)
  }
  // 杂交条带
  let bands = (
    (0, 290), (1, 240), (2, 335), (3, 335),
  )
  for (lane, y) in bands {
    let x = 860 + lane * 27
    rect(P(x, y), P(x + 22, y + 10), fill: rgb(120, 120, 120), color: rgb(120, 120, 120), lw: 0.1pt)
  }
  txt(P(1000, 250), "200 Kbp", size: fs(24), weight: "bold", anchor: "left")
  txt(P(1000, 345), "180 Kbp", size: fs(24), weight: "bold", anchor: "left")
  txtl(P(920, 443), (
    "4. 放射自显影",
    "深色条带是DNA",
    "消化片段",
    "已知大小/长度",
    "与",
    "“热”cDNA。",
  ), size: fs(16), lh: 1.2, weight: "bold")
})
