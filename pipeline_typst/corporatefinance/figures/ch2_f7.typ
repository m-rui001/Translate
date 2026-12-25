// 图 2.7 Ambuja Cements 的环境和社会影响（价值创造轮廓与调整后价值）
#import "../cf_common.typ": *

#fig(685, 358, {
  let ybase = 246
  // 左侧利润柱
  rect(38, 140, 22, ybase - 140, fill: rgb("#4472c4"), stroke: none)
  line(26, 30, 26, 250, color: black, w: 1.4, arrow: true)
  tc(18, 22, "$", size: 18, anchor: "east")
  tr(46, 252, "利润", size: 11, anchor: "north", rot: 90)
  let envx = 68
  let envpos = ("运营中使用粉煤灰", "雨水收集", "替代燃料", "采石场修复", "可再生能源")
  let envneg = ("CO₂ 排放", "SOₓ、NOₓ、VOC 与粉尘排放", "取水", "扰动土地")
  let socpos = ("经济增加值", "农业生计", "人类发展", "社区教育")
  let socneg = ("废弃物", "行政与治理低效", "健康与安全")
  // 顶部标题条
  rect(envx, 18, 336, 22, fill: rgb("#2e9b3a"), stroke: none)
  tc(envx + 168, 29, "环境", size: 12, fill: white)
  rect(418, 18, 250, 22, fill: rgb("#d92020"), stroke: none)
  tc(543, 29, "社会", size: 12, fill: white)
  // 环境正影响（5 列）
  rect(envx, 70, 184, 176, fill: rgb("#2e9b3a"), stroke: none)
  tc(envx + 92, 158, "+", size: 32, fill: white)
  for i in range(envpos.len()) {
    tr(envx + 20 + i * 36, 254, envpos.at(i), size: 9)
  }
  // 环境负影响（4 列）
  rect(envx + 192, 100, 144, 146, fill: rgb("#3aa64a"), stroke: none)
  tc(envx + 264, 173, "−", size: 32, fill: white)
  for i in range(envneg.len()) {
    tr(envx + 210 + i * 36, 254, envneg.at(i), size: 9)
  }
  // 社会正影响（4 列）
  rect(418, 70, 148, 176, fill: rgb("#d92020"), stroke: none)
  tc(492, 158, "+", size: 32, fill: white)
  for i in range(socpos.len()) {
    tr(418 + 19 + i * 37, 254, socpos.at(i), size: 9)
  }
  // 社会负影响（3 列）
  rect(574, 100, 108, 146, fill: rgb("#e04040"), stroke: none)
  tc(628, 173, "−", size: 32, fill: white)
  for i in range(socneg.len()) {
    tr(588 + i * 34, 254, socneg.at(i), size: 9)
  }
  // 右侧调整后价值柱
  rect(606, 86, 24, ybase - 86, fill: rgb("#4472c4"), stroke: none)
  rect(606, 86, 24, 62, fill: rgb("#a6c5e8"), stroke: none)
  tr(620, 252, "调整后价值", size: 10, anchor: "north", rot: 90)
  // 净环境与社会价值括号
  line(630, 94, 644, 94, color: rgb("#4472c4"), w: 1.4)
  line(644, 94, 644, 240, color: rgb("#4472c4"), w: 1.4)
  line(644, 240, 630, 240, color: rgb("#4472c4"), w: 1.4)
  tc(648, 148, "净额", size: 7, anchor: "west")
  tc(648, 158, "环境与", size: 7, anchor: "west")
  tc(648, 168, "社会价值", size: 7, anchor: "west")
})
