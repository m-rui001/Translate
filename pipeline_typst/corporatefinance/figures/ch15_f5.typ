// 图 15.5 融资选择的啄食顺序（内部股权—债务—外部股权）
#import "../cf_common.typ": *

#fig(685, 367, {
  let gray = rgb("#a6a6a6")
  // 三级台阶（阶梯状粗线）与三角形提示
  poly(((2, 128), (210, 128), (210, 92), (252, 92), (252, 128), (420, 128), (420, 62), (470, 62), (470, 2), (676, 2), (676, 26), (496, 26), (496, 90), (446, 90), (446, 152), (252, 152), (252, 122), (210, 122), (210, 154), (2, 154)), fill: gray, stroke: none, close: true)
  // 三个灰色小三角（台阶提示）
  poly(((186, 126), (210, 102), (210, 126)), fill: gray, stroke: none, close: true)
  poly(((396, 128), (420, 104), (420, 128)), fill: gray, stroke: none, close: true)
  poly(((560, 56), (584, 32), (584, 56)), fill: gray, stroke: none, close: true)
  // 文字
  tb(30, 206, 150, [现金（内部权益）], size: 20, anchor: "north", al: left)
  tb(260, 132, 110, [债务], size: 20, anchor: "north", al: left)
  tb(490, 42, 180, [股权发行（外部权益）], size: 20, anchor: "north", al: left)
  tc(676, 250, "最大估值效应来自", size: 14, anchor: "east")
  tc(676, 270, "信息不对称", size: 14, anchor: "east")
  // 底部红色向右箭头
  rect(2, 300, 664, 22, fill: rgb("#e03020"), stroke: none)
  poly(((666, 284), (684, 311), (666, 338)), fill: rgb("#e03020"), stroke: none, close: true)
  // 底部绿色向左箭头
  poly(((20, 316), (2, 338), (20, 360), (20, 349), (682, 349), (682, 327), (20, 327)), fill: rgb("#00b050"), stroke: none, close: true)
  tc(210, 368, "最受偏好", size: 20)
})
