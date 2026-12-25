// 图 8.7 公司债券收益率的构成部分（无风险利率+信用利差+流动性利差）
#import "../cf_common.typ": *

#fig(685, 528, {
  tc(340, 18, "公司债券收益率", size: 15)
  let bx0 = 228
  let bw = 180
  // 自底向上分段：无风险利率、信用风险溢价、预期信用损失、流动性风险溢价、预期流动性成本
  let segs = (
    (rgb("#b7b7b7"), 260, "无风险利率"),
    (rgb("#f2f2f2"), 88, "信用风险溢价"),
    (rgb("#e7e6e6"), 86, "预期信用损失"),
    (rgb("#f2f2f2"), 48, "流动性风险溢价"),
    (rgb("#e7e6e6"), 46, "预期流动性成本"),
  )
  let y = 510
  // 由下往上堆叠
  for s in segs.rev() {
    let (col, h, lab) = s
    y -= h
    rect(bx0, y, bw, h, fill: col, stroke: 0.9, color: rgb("#595959"))
    if h > 60 {
      tb(bx0 + bw / 2, y + h / 2, bw - 20, lab, size: 12, al: center)
    } else {
      tb(bx0 + bw / 2, y + h / 2, bw - 20, lab, size: 11, al: center)
    }
  }
  // 左侧花括号：Yield spread（覆盖风险利率以上的全部部分）
  let ytop = 32
  let yrf = 510 - 260
  poly(((205, ytop), (212, ytop + 2), (212, (ytop + yrf) / 2 - 4), (218, (ytop + yrf) / 2), (212, (ytop + yrf) / 2 + 4), (212, yrf - 2), (205, yrf)), stroke: 1.1, color: black)
  tc(198, (ytop + yrf) / 2, "收益率利差", size: 13, anchor: "east")
  // 右侧花括号：Liquidity spread（顶部两段）
  poly(((427, ytop), (434, ytop + 2), (434, 58), (440, 62), (434, 66), (434, 126 - 2), (427, 126)), stroke: 1.1, color: black)
  tc(448, 82, "流动性利差", size: 13, anchor: "west")
  // 右侧花括号：Credit spread（信用风险溢价+预期信用损失）
  poly(((427, 130), (434, 132), (434, 150), (440, 154), (434, 158), (434, 214 - 2), (427, 214)), stroke: 1.1, color: black)
  tc(448, 172, "信用利差", size: 13, anchor: "west")
})
