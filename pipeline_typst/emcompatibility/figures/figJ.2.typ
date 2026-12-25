// 图 J.2 ANATEL 认证标志（黄色月牙、蓝色圆、绿色 ANATEL、编号 HHHHH-AA-FFFFF）
#import "./_kit.typ": *
#fig(138, 166, 7.5, u => {
  let yellow = rgb("#f5d21b")
  let blue = rgb("#2f6fb5")
  let green = rgb("#1e8a4c")
  // 黄色月牙：先画大圆，再用白色圆挖出弧形
  circ(u, 70, 58, 48, fill: yellow, stroke: none)
  circ(u, 60, 44, 38, fill: white, stroke: none)
  // 蓝色圆
  circ(u, 33, 76, 16, fill: blue, stroke: none)
  // 绿色 ANATEL 斜体
  txt(u, 68, 112, text(style: "italic", weight: "bold", size: 15pt, "ANATEL"), fill: green)
  // 编号
  txt(u, 68, 136, "哈哈哈哈-AA-FFFFF", size: 8.5pt)
})
