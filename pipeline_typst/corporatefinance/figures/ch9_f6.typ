// 图 9.6 综合价值的组成部分（FV 企业价值与 E/S 成分）
#import "../cf_common.typ": *

#fig(685, 252, {
  // 顶部综合价值横框
  rect(2, 2, 680, 60, fill: white, stroke: 2, color: rgb("#4472c4"), radius: 6)
  tc(342, 32, "综合价值", size: 15)
  // FV 部分
  rect(2, 82, 326, 72, fill: white, stroke: 2, color: black, radius: 4)
  tc(165, 118, "FV：企业价值", size: 14)
  rect(2, 170, 160, 72, fill: white, stroke: 2, color: black, radius: 4)
  tc(82, 206, "权益", size: 13)
  rect(168, 170, 160, 72, fill: white, stroke: 2, color: black, radius: 4)
  tc(248, 206, "债务", size: 13)
  // EV 与 SV 部分
  rect(338, 82, 164, 72, fill: white, stroke: 2, color: rgb("#70ad47"), radius: 4)
  tc(420, 118, "EV", size: 14)
  rect(338, 170, 164, 72, fill: white, stroke: 2, color: rgb("#70ad47"), radius: 4)
  tb(420, 206, 150, [E 的组成部分 × 其价格], size: 12)
  rect(514, 82, 168, 72, fill: white, stroke: 2, color: rgb("#ed7d31"), radius: 4)
  tc(598, 118, "SV", size: 14)
  rect(514, 170, 168, 72, fill: white, stroke: 2, color: rgb("#ed7d31"), radius: 4)
  tb(598, 206, 150, [S 的组成部分 × 其价格], size: 12)
})
