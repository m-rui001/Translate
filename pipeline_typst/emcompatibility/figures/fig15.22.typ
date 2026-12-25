// 图 15.22 尖峰消除算法（Spike remover）流程图
#import "./_kit.typ": *
#fig(509, 257, 11.5, u => {
  let dk = rgb("#333333")
  let bc = rgb("#1f4e9c")
  // 顶部圆角框
  rect(u, 202, 12, 388, 54, fill: white, stroke: 0.9pt + dk, radius: 10pt)
  txt(u, 295, 26, "输入数据到尖峰去除器：", size: 6pt)
  txt(u, 295, 42, "$x[n], x[n-1], x[n-2]$", size: 6pt)
  arr(u, (295, 54), (295, 70), t: 0.7pt)
  // 菱形 1
  let diamond(cx, cy, hw, hh) = pl(u, ((cx, cy - hh), (cx + hw, cy), (cx, cy + hh), (cx - hw, cy)), close: true, fill: white, stroke: 0.9pt + dk)
  diamond(295, 94, 118, 22)
  txt(u, 295, 86, "是 $x[n]$ 和 $x[n-2]$", size: 6pt)
  txt(u, 295, 100, "类似？", size: 6pt)
  arr(u, (295, 116), (295, 132), t: 0.7pt)
  txt(u, 300, 126, "是的", size: 5.5pt, anchor: "left")
  // 右侧 "不" 分支
  arr(u, (413, 94), (456, 94), t: 0.7pt)
  txt(u, 418, 86, "不", size: 5.5pt)
  rect(u, 456, 74, 506, 114, fill: white, stroke: 0.9pt + dk, radius: 8pt)
  txt(u, 481, 86, "尖峰检测不", size: 4.8pt)
  txt(u, 481, 96, "可能的。", size: 4.8pt)
  txt(u, 481, 106, "$y[n] = x[n-1]$", size: 5.2pt, fill: bc)
  // 菱形 2
  diamond(295, 160, 146, 26)
  txt(u, 295, 148, "$(|x[n-1]-x[n]|>\"Spike\")$ &&", size: 5.8pt)
  txt(u, 295, 160, "$(|x[n-1]-x[n-2]|>\"Spike\")$", size: 5.8pt)
  arr(u, (441, 160), (456, 160), t: 0.7pt)
  txt(u, 446, 152, "不", size: 5.5pt)
  rect(u, 456, 140, 506, 180, fill: white, stroke: 0.9pt + dk, radius: 8pt)
  txt(u, 481, 154, "没有尖峰存在。", size: 5pt)
  txt(u, 481, 168, "$y[n] = x[n-1].$", size: 5.2pt, fill: bc)
  // 底部
  arr(u, (295, 186), (295, 200), t: 0.7pt)
  txt(u, 300, 196, "是的", size: 5.5pt, anchor: "left")
  rect(u, 180, 200, 406, 242, fill: white, stroke: 0.9pt + dk, radius: 10pt)
  txt(u, 293, 214, "检测到尖峰，删除尖峰：", size: 6pt)
  txt(u, 293, 230, "$y[n] = (x[n]+x[n-2])/2$", size: 6.5pt, fill: bc)
})
