// 图 2.10 无形资源往往处于表外（资产负债表内的资产与表外资源对比）
#import "../cf_common.typ": *

#fig(685, 288, {
  let blue = rgb("#4472c4")
  tc(340, 20, "无形资源在哪里？", size: 13)
  // 左柱：资产负债表内
  rect(150, 70, 120, 190, fill: rgb("#d9e2f3"), stroke: 1.2, color: rgb("#2e75b6"))
  rect(150, 70, 120, 60, fill: rgb("#4472c4"), stroke: none)
  tc(210, 100, "财务", size: 12, fill: white, weight: "bold")
  rect(150, 130, 120, 60, fill: rgb("#8faadc"), stroke: none)
  tc(210, 160, "实物", size: 12, fill: white, weight: "bold")
  tc(210, 228, "表内", size: 10.5)
  tc(210, 244, "资产负债表", size: 10.5)
  // 右柱：表外
  rect(415, 70, 120, 190, fill: rgb("#e2f0d9"), stroke: 1.2, color: rgb("#548235"))
  let segs = (("人力", rgb("#a9d18e")), ("社会与关系", rgb("#70ad47")), ("自然", rgb("#548235")))
  for i in range(segs.len()) {
    let (lab, col) = segs.at(i)
    rect(415, 70 + i * 63.3, 120, 63.3, fill: col, stroke: 0.8, color: rgb("#548235"))
    tb(475, 70 + i * 63.3 + 31, 114, lab, size: 11, fill: white, weight: "bold")
  }
  tc(475, 228, "表外", size: 10.5)
  tc(475, 244, "资产负债表", size: 10.5)
  // 箭头与说明
  line(275, 165, 410, 165, color: rgb("#7f7f7f"), w: 1.4, arrow: true)
  tc(342, 145, "无形资源", size: 10, fill: rgb("#595959"))
  tc(55, 90, "资产", size: 11, anchor: "west")
  tc(55, 130, "报告", size: 11, anchor: "west")
})
