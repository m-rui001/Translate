// 图 12.2 四种耦合路径：传导、容性、感性、辐射耦合
#import "./_kit.typ": *
#fig(484, 481, 12.0, u => {
  let dk = rgb("#3a3a3a")
  // 左右方块
  rect(u, 42, 118, 118, 154, fill: dk, stroke: none)
  txt(u, 80, 130, "源", size: 7pt, fill: white)
  txt(u, 80, 142, "噪声", size: 7pt, fill: white)
  rect(u, 400, 120, 476, 158, fill: dk, stroke: none)
  txt(u, 438, 133, "接收器", size: 7pt, fill: white)
  txt(u, 438, 145, "（受害设备）", size: 7pt, fill: white)
  arr(u, (120, 136), (196, 136), col: dk, t: 2.0pt, scale: 0.6)
  arr(u, (330, 136), (398, 136), col: dk, t: 2.0pt, scale: 0.6)
  // 中央竖直“Coupling Path”块
  rect(u, 196, 12, 330, 424, fill: dk, stroke: none)
  txt(u, 263, 30, "耦合", size: 7.5pt, fill: white)
  txt(u, 263, 42, "路径", size: 7.5pt, fill: white)
  // ---- 传导耦合 ----
  txt(u, 263, 82, "传导耦合：", size: 6.5pt, fill: white)
  // 白线回路
  ln(u, (204, 104), (324, 104), stroke: 1.2pt + white)
  ln(u, (204, 104), (204, 112), stroke: 1.2pt + white)
  ln(u, (204, 112), (216, 112), stroke: 1.2pt + white)
  // 噪声源箭头
  arr(u, (246, 88), (246, 102), col: white, t: 1.0pt, scale: 0.4)
  txt(u, 250, 92, "噪声", size: 5pt, fill: white, anchor: "left")
  txt(u, 250, 100, "电流", size: 5pt, fill: white, anchor: "left")
  // 地符号
  ln(u, (216, 112), (216, 120), stroke: 1.2pt + white)
  ln(u, (208, 120), (224, 120), stroke: 1.2pt + white)
  ln(u, (211, 125), (221, 125), stroke: 1.2pt + white)
  ln(u, (214, 130), (218, 130), stroke: 1.2pt + white)
  // ---- 容性耦合 ----
  txt(u, 263, 178, "电容耦合：", size: 6.5pt, fill: white)
  ln(u, (204, 208), (246, 208), stroke: 1.2pt + white)
  ln(u, (254, 208), (258, 208), stroke: 1.2pt + white)
  ln(u, (246, 196), (246, 220), stroke: 1.5pt + white)
  ln(u, (254, 196), (254, 220), stroke: 1.5pt + white)
  ln(u, (258, 208), (324, 208), stroke: 1.2pt + white)
  // ---- 感性耦合 ----
  txt(u, 263, 258, "电感耦合：", size: 6.5pt, fill: white)
  ln(u, (204, 284), (240, 284), stroke: 1.2pt + white)
  for i in range(0, 4) { curve(u, ((240 + i * 10, 284), (243 + i * 10, 274), (248 + i * 10, 274), (250 + i * 10, 284)), stroke: 1.2pt + white) }
  ln(u, (280, 284), (324, 284), stroke: 1.2pt + white)
  ln(u, (204, 302), (240, 302), stroke: 1.2pt + white)
  for i in range(0, 4) { curve(u, ((240 + i * 10, 302), (243 + i * 10, 312), (248 + i * 10, 312), (250 + i * 10, 302)), stroke: 1.2pt + white) }
  ln(u, (280, 302), (324, 302), stroke: 1.2pt + white)
  // ---- 辐射耦合 ----
  txt(u, 263, 332, "辐射耦合", size: 6.5pt, fill: white)
  // 发射天线
  ln(u, (214, 410), (214, 370), stroke: 1.2pt + white)
  ln(u, (204, 370), (224, 370), stroke: 1.2pt + white)
  ln(u, (214, 370), (214, 358), stroke: 1.2pt + white)
  ln(u, (206, 370), (214, 358), stroke: 1.2pt + white)
  ln(u, (222, 370), (214, 358), stroke: 1.2pt + white)
  // 接收天线
  ln(u, (310, 410), (310, 370), stroke: 1.2pt + white)
  ln(u, (300, 370), (320, 370), stroke: 1.2pt + white)
  ln(u, (310, 370), (310, 358), stroke: 1.2pt + white)
  ln(u, (302, 370), (310, 358), stroke: 1.2pt + white)
  ln(u, (318, 370), (310, 358), stroke: 1.2pt + white)
  // 辐射波弧线
  for i in range(1, 5) {
    draw.arc(P(u, 263, 362), start: -55deg, stop: 55deg, radius: i * 12 * u, stroke: 1.1pt + white)
    draw.arc(P(u, 263, 362), start: 125deg, stop: 235deg, radius: i * 12 * u, stroke: 1.1pt + white)
  }
})
