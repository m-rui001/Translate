// 图 17.8 IFRS S2 中的气候相关披露要求（七项披露要素）
#import "../cf_common.typ": *

#fig(685, 354, {
  let cols = (rgb("#a9c94a"), rgb("#5cbf6b"), rgb("#5cbf8a"), rgb("#5cb8b2"), rgb("#5a9ec9"), rgb("#5b78b8"), rgb("#7b74b8"))
  let items = (
    "范围 1、2、3 温室气体排放，包括公司资产或售出产品的排放",
    "用于评估公司气候韧性的情景分析",
    "转型与实物风险",
    "气候相关机遇",
    "公司采用的内部碳价格",
    "气候目标（包括与巴黎协定相关的中期和最终目标）",
    "管理层薪酬与气候目标挂钩的比例",
  )
  for i in range(7) {
    let y = 2 + i * 49
    let col = cols.at(i)
    // 背景浅色小六边形与斜向连接线
    let hx = 16 + i * 10
    let pts = ()
    for k in range(6) {
      let a = (k * 60 + 30) * 1deg
      pts.push((hx + 20 * calc.cos(a), y + 24 + 20 * calc.sin(a)))
    }
    poly(pts, fill: white, stroke: 1.6, color: rgb("#bfbfbf"), close: true)
    rect(34, y + 2, 650, 38, fill: col, stroke: none)
    tc(48, y + 21, items.at(i), size: 12, fill: white, anchor: "west")
  }
  line(26, 24, 84, 318, color: rgb("#7b74b8"), w: 4)
})
