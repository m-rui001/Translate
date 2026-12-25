// 图 1.3 不同层次的可持续发展挑战（经济—社会—环境三层漏斗）
#import "../cf_common.typ": *

#fig(685, 646, {
  // 环境层（底部最大绿色圆环）
  ell(340, 470, 332, 140, fill: rgb("#5cb85c"), stroke: none)
  ell(340, 470, 160, 68, fill: white, stroke: none)
  // 社会层（中部红色圆环）
  ell(340, 230, 182, 88, fill: rgb("#e2231a"), stroke: none)
  ell(340, 224, 86, 36, fill: white, stroke: none)
  // 经济层（顶部橙色圆柱）
  rect(260, 38, 160, 62, fill: rgb("#e86a24"), stroke: none)
  ell(340, 38, 80, 20, fill: rgb("#f08c4b"), stroke: 2, color: rgb("#c55a11"))
  ell(340, 100, 80, 20, fill: rgb("#e86a24"), stroke: 2, color: rgb("#c55a11"))
  rect(260, 38, 160, 62, fill: rgb("#e86a24"), stroke: none)
  ell(340, 38, 80, 20, fill: rgb("#f08c4b"), stroke: 2, color: rgb("#c55a11"))
  tc(340, 78, "经济", size: 13, fill: white, weight: "bold")
  tc(340, 270, "社会", size: 13, fill: white, weight: "bold")
  tc(340, 590, "环境", size: 15, fill: white, weight: "bold")
  // 虚线轮廓与连接
  line(260, 20, 260, 118, color: rgb("#2e75b6"), w: 1, dash: "dashed")
  line(420, 20, 420, 118, color: rgb("#2e75b6"), w: 1, dash: "dashed")
  line(260, 20, 420, 20, color: rgb("#2e75b6"), w: 1, dash: "dashed")
  line(158, 230, 158, 470, color: rgb("#2e75b6"), w: 1, dash: "dashed")
  line(522, 230, 522, 470, color: rgb("#2e75b6"), w: 1, dash: "dashed")
  // 左侧由外向内的影响箭头
  line(40, 120, 235, 120, color: rgb("#2e75b6"), w: 2, arrow: true)
  line(40, 360, 225, 360, color: rgb("#2e75b6"), w: 2, arrow: true)
})
