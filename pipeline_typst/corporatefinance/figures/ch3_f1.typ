// 图 3.1 公司治理的两大主要问题（信息不对称与代理问题）
#import "../cf_common.typ": *

#fig(685, 505, {
  // 顶部与底部说明文字
  tb(342, 20, 670, [1. 委托人与代理人之间的信息不对称：], size: 14, weight: "bold")
  tb(342, 44, 670, [代理人往往拥有更充分的信息], size: 14, weight: "bold")
  tb(342, 470, 670, [2. 代理问题：], size: 14, weight: "bold")
  tb(342, 494, 670, [代理人可能不按委托人的利益行事], size: 14, weight: "bold")
  // 顶部大括号状线条
  line(10, 62, 672, 62, color: black, w: 2)
  line(10, 62, 10, 90, color: black, w: 2)
  line(672, 62, 672, 90, color: black, w: 2)
  line(342, 62, 342, 76, color: black, w: 2)
  // 左侧箭头：公司管理层（代理人）
  poly(((2, 176), (215, 176), (215, 92), (332, 255), (215, 418), (215, 334), (2, 334)), fill: rgb("#5b9bd5"), stroke: none, close: true)
  tb(150, 255, 190, [公司管理层（代理人）], size: 15, fill: white)
  // 右侧箭头：股东与利益相关方（委托人）
  poly(((682, 176), (470, 176), (470, 92), (352, 255), (470, 418), (470, 334), (682, 334)), fill: rgb("#70ad47"), stroke: none, close: true)
  tb(548, 255, 190, [股东与利益相关方（委托人）], size: 15, fill: white)
  // 底部大括号
  line(10, 440, 672, 440, color: black, w: 2)
  line(10, 440, 10, 412, color: black, w: 2)
  line(672, 440, 672, 412, color: black, w: 2)
  line(342, 440, 342, 452, color: black, w: 2)
})
