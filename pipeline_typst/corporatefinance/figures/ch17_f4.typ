// 图 17.4 简化资产负债表及其失真（资产/负债/股权的低估与扭曲）
#import "../cf_common.typ": *

#fig(685, 257, {
  // 左侧资产区与 T 型账户竖线
  line(50, 2, 676, 2, color: black, w: 1.4)
  line(218, 2, 218, 208, color: black, w: 1.4)
  tc(64, 28, "资产", size: 17)
  tc(314, 28, "负债", size: 17)
  // 资产红色气泡
  ell(102, 128, 104, 46, fill: rgb("#d92020"), stroke: none)
  tb(102, 128, 170, "往往被低估", size: 14, fill: white)
  // 负债红色气泡
  ell(494, 66, 106, 44, fill: rgb("#d92020"), stroke: none)
  tb(494, 66, 170, "往往被低估", size: 14, fill: white)
  // 股权红色气泡
  ell(494, 166, 106, 44, fill: rgb("#d92020"), stroke: none)
  tb(494, 166, 170, "容易被扭曲", size: 14, fill: white)
  // 股权蓝色气泡
  ell(338, 222, 112, 44, fill: rgb("#4472c4"), stroke: none)
  tb(338, 222, 190, "= 资产与负债的平衡", size: 13, fill: white)
  tc(338, 158, "权益", size: 17)
  // 黑色弯箭头：资产低估 -> 股权扭曲；负债低估 -> 股权扭曲
  let curved1 = ((160, 96), (220, 62), (300, 60), (400, 95), (450, 128))
  poly(curved1, stroke: 8, color: rgb("#1f1f1f"))
  poly(((430, 112), (466, 142), (424, 146)), fill: rgb("#1f1f1f"), stroke: none, close: true)
  let curved2 = ((602, 70), (648, 90), (642, 140), (600, 162))
  poly(curved2, stroke: 8, color: rgb("#1f1f1f"))
  poly(((612, 144), (588, 172), (626, 176)), fill: rgb("#1f1f1f"), stroke: none, close: true)
})
