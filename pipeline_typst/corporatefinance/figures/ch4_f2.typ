// 图 4.2 金融体系：投资者—储蓄者、金融市场与中介、资金使用者
#import "../cf_common.typ": *

#fig(685, 118, {
  let blue = rgb("#4472c4")
  let lblue = rgb("#d9e2f3")
  // 三个圆角方框
  rect(2, 4, 196, 112, fill: lblue, stroke: 2.4, color: rgb("#2e5b9e"), radius: 10)
  rect(296, 4, 202, 112, fill: lblue, stroke: 2.4, color: rgb("#2e5b9e"), radius: 10)
  rect(552, 4, 152, 112, fill: lblue, stroke: 2.4, color: rgb("#2e5b9e"), radius: 10)
  tc(16, 26, "投资者—储蓄者", size: 18, anchor: "west")
  tc(16, 54, "• 家庭", size: 13, anchor: "west")
  tc(16, 72, "• 企业", size: 13, anchor: "west")
  tc(16, 90, "• 政府", size: 13, anchor: "west")
  tb(397, 60, 190, [金融市场与中介机构], size: 18)
  tc(566, 26, "用户—支出者", size: 18, anchor: "west")
  tc(566, 54, "• 家庭", size: 13, anchor: "west")
  tc(566, 72, "• 企业", size: 13, anchor: "west")
  tc(566, 90, "• 政府", size: 13, anchor: "west")
  // 两个粗箭头
  let ar(x1, x2) = {
    rect(x1, 42, x2 - x1 - 22, 30, fill: rgb("#c9d3e8"), stroke: 1, color: rgb("#a6b4d0"))
    poly(((x2 - 26, 28), (x2, 57), (x2 - 26, 86)), fill: rgb("#c9d3e8"), stroke: 1, color: rgb("#a6b4d0"), close: true)
  }
  ar(212, 240)
  ar(504, 534)
})
