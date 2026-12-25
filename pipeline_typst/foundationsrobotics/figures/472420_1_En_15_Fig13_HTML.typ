// 图 15.13  强化学习中的转移：智能体与环境交互
// 原图 886×609
#import "_kit.typ": *
#fig(886, 609, wcm: 12, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 3pt)
  // 虚线外框
  rect(2, 40, 878, 490, fill: none, stroke: st(blk, 3.2pt, dash: "dashed"), radius: 18pt)
  txt(430, 18, "转移", size: 32pt)
  // 环境框
  rect(252, 92, 578, 228, fill: white, stroke: lw, radius: 22pt)
  txt(415, 160, "环境", size: 32pt)
  // 智能体（火柴人）
  let ax = 420
  circle(ax, 366, 30, fill: white, stroke: lw)
  ln((ax, 396), (ax, 488), stroke: lw)
  ln((ax - 72, 430), (ax + 72, 430), stroke: lw)
  ln((ax, 488), (ax - 55, 560), stroke: lw)
  ln((ax, 488), (ax + 55, 560), stroke: lw)
  txt(ax, 586, "智能体", size: 32pt)
  // reward 向下箭头
  arr((415, 228), (415, 328), col: blk, t: 3.2pt, scale: 0.65)
  txt(430, 286, "奖励", size: 30pt, anchor: "west")
  // observation：从环境右侧弯到智能体右侧
  pl(((578, 140), (656, 140), (672, 156), (672, 446), (660, 458), (520, 458)), stroke: lw)
  arr((520, 458), (450, 458), col: blk, t: 3.2pt, scale: 0.65)
  txt(680, 300, "观测", size: 30pt, anchor: "west")
  // action：从智能体左侧弯到环境左侧
  pl(((350, 452), (150, 452), (134, 436), (134, 182), (150, 166), (200, 166)), stroke: lw)
  arr((200, 166), (252, 166), col: blk, t: 3.2pt, scale: 0.65)
  txt(30, 300, "动作", size: 30pt, anchor: "west")
  // 底部虚线框回环箭头
  arr((724, 488), (500, 488), col: blk, t: 3.2pt, scale: 0.65)
  ln((724, 488), (724, 488), stroke: lw)
  ln((724, 466), (724, 488), stroke: lw)
})
