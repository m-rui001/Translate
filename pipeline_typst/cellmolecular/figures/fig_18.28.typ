// 图 18.28 纳米金免疫染色显示肌联蛋白的弹性（不同拉伸程度）
#import "_kit.typ": *

// 一根肌纤维/肌节示意条（两行：anti-N2A、anti-120/122）
#let myofiber(P, y0, x0, x1, gapw) = {
  // 背景条（左右深灰、中间亮带）
  let h = 42
  rect(P(x0, y0), P(x1, y0 + h), fill: rgb(225, 225, 225), color: rgb(160, 160, 160), lw: 1pt)
  // 左右两端暗区（A 带/M 线外）
  rect(P(x0, y0), P(x0 + 55, y0 + h), fill: rgb(120, 120, 120), color: rgb(120, 120, 120), lw: 0.1pt)
  rect(P(x1 - 55, y0), P(x1, y0 + h), fill: rgb(120, 120, 120), color: rgb(120, 120, 120), lw: 0.1pt)
  // 中部竖纹（肌丝）
  for k in range(30) {
    let x = x0 + 60 + k * (x1 - x0 - 120) / 30
    seg(P(x, y0 + 2), P(x, y0 + h - 2), lw: 0.8pt, color: rgb(170, 170, 170))
  }
  // 中央 Z 线（黑色粗竖线）
  let zx = (x0 + x1) / 2 + 8
  seg(P(zx, y0), P(zx, y0 + h), lw: 5pt, color: black)
  // 两侧 I 带虚线
  for dx in (-gapw, gapw) {
    let x = zx + dx
    for k in range(4) {
      seg(P(x, y0 + 4 + k * 10), P(x, y0 + 10 + k * 10), lw: 2pt, color: rgb(90, 90, 90))
    }
  }
  // 紫色矩形（PEVK 结构域）
  let pw = 28
  let yb = y0 + h - 8
  rect(P(zx - gapw - 30, yb), P(zx - gapw - 30 + pw, yb + 7), fill: rgb(100, 60, 160), color: rgb(100, 60, 160), lw: 0.1pt)
  rect(P(zx + gapw + 4, yb), P(zx + gapw + 4 + pw, yb + 7), fill: rgb(100, 60, 160), color: rgb(100, 60, 160), lw: 0.1pt)
}

#fig(1218, 747, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5711
  let pur = rgb(100, 60, 160)
  txtl(P(609, 18), (
    "纳米金免疫染色显示肌联蛋白",
    "甘油肌纤维的弹性",
  ), size: fs(44), lh: 1.08, weight: "bold")
  // 顶部标注 M | I | Z | I | M
  let ym = 115
  txt(P(480, ym), "M", size: fs(42), weight: "bold")
  seg(P(540, ym - 14), P(540, ym + 10), lw: 2.5pt, color: black)
  txt(P(575, ym), "I", size: fs(42), weight: "bold")
  seg(P(612, ym - 14), P(612, ym + 10), lw: 2.5pt, color: black)
  txt(P(640, ym), "Z", size: fs(42), weight: "bold")
  seg(P(672, ym - 14), P(672, ym + 10), lw: 2.5pt, color: black)
  txt(P(700, ym), "I", size: fs(42), weight: "bold")
  seg(P(735, ym - 14), P(735, ym + 10), lw: 2.5pt, color: black)
  txt(P(870, ym), "M", size: fs(42), weight: "bold")
  // 三组拉伸状态
  let rows = (
    (160, 30, "LOW", "STRETCH"),
    (365, 55, "MODERATE", "STRETCH"),
    (555, 105, "HIGH", "STRETCH"),
  )
  for (y0, gapw) in ((165, 28), (368, 58), (558, 112)) {
    myofiber(P, y0, 400, 985, gapw)
    myofiber(P, y0 + 55, 400, 985, gapw)
  }
  // 左侧说明
  txtl(P(150, 185), ("LOW", "STRETCH"), size: fs(44), lh: 1.0, weight: "bold", style: "italic")
  txtl(P(150, 365), ("MODERATE", "STRETCH"), size: fs(44), lh: 1.0, weight: "bold", style: "italic", anchor: "right")
  // 上面用中心对齐可能导致裁切，改为 right 锚点定位到 x=360
  txtl(P(345, 365), ("MODERATE", "STRETCH"), size: fs(44), lh: 1.0, weight: "bold", style: "italic", anchor: "right")
  txtl(P(345, 560), ("HIGH", "STRETCH"), size: fs(44), lh: 1.0, weight: "bold", style: "italic", anchor: "right")
  // 行标签
  txt(P(380, 178), "anti-N2A", size: fs(38), weight: "bold", anchor: "right")
  txt(P(380, 238), "anti-120/122", size: fs(38), weight: "bold", anchor: "right")
  txt(P(380, 380), "anti-N2A", size: fs(38), weight: "bold", anchor: "right")
  txt(P(380, 438), "anti-120/122", size: fs(38), weight: "bold", anchor: "right")
  txt(P(380, 570), "anti-N2A", size: fs(38), weight: "bold", anchor: "right")
  txt(P(380, 640), "anti-120/122", size: fs(38), weight: "bold", anchor: "right")
  // 右侧说明 & 引线
  txtl(P(1085, 265), ("anti-N2A", "纳米金", "颗粒", "（模拟）"), size: fs(38), lh: 1.08, weight: "bold", anchor: "left")
  seg(P(1030, 280), P(900, 200), lw: 2pt, color: black)
  seg(P(1030, 320), P(900, 420), lw: 2pt, color: black)
  seg(P(1030, 300), P(960, 600), lw: 2pt, color: black)
  // 底部标注
  txt(P(480, 675), "M", size: fs(42), weight: "bold")
  seg(P(530, 670), P(530, 700), lw: 2.5pt, color: black)
  txt(P(575, 675), "I 带", size: fs(42), weight: "bold")
  seg(P(650, 670), P(650, 700), lw: 2.5pt, color: black)
  txt(P(685, 675), "Z", size: fs(42), weight: "bold")
  seg(P(720, 670), P(720, 700), lw: 2.5pt, color: black)
  txt(P(765, 675), "I 带", size: fs(42), weight: "bold")
  seg(P(850, 670), P(850, 700), lw: 2.5pt, color: black)
  txt(P(940, 675), "M", size: fs(42), weight: "bold")
  // 图例
  rect(P(65, 725), P(190, 745), fill: pur, color: pur, lw: 0.1pt)
  txt(P(210, 738), "PEVK结构域长度", size: fs(38), weight: "bold", fill: pur, anchor: "left", style: "italic")
  txt(P(545, 738), "（N2A 和 120/122 区域之间的距离）", size: fs(36), weight: "bold", anchor: "left")
})
