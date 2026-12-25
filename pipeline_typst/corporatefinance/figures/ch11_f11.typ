// 图 11.11 Inditex 的假设性投资者演示文稿幻灯片（价值创造战略与价值驱动因素影响）
#import "../cf_common.typ": *

#fig(685, 354, {
  let blue = rgb("#4472c4")
  let lblue = rgb("#c9d3ea")
  let lgreen = rgb("#d9e9c9")
  let green = rgb("#70ad47")
  tc(2, 20, "价值创造战略与价值驱动因素效应", size: 18, fill: rgb("#2e75b6"), anchor: "west")
  tc(2, 42, "通过以下方式大幅减少 SV 与 EV 的价值毁损：", size: 12, anchor: "west")
  // 三列表头与内容背景
  let cols = ((4, 205), (230, 210), (461, 220))
  for (x, w) in cols {
    rect(x, 60, w, 54, fill: blue, stroke: none)
    rect(x, 114, w, 92, fill: lblue, stroke: none)
  }
  tb(106.5, 74, 197, [供应链责任计划], size: 11.5, fill: white)
  tb(335, 80, 200, [租赁品牌], size: 11.5, fill: white)
  tb(571, 80, 210, [降低收集频率], size: 11.5, fill: white)
  // 三列要点
  tb(12, 126, 190, [• Ensure living wages in every part of the supply chain \ \ • More local staff \ \ • Higher prices and longer term contracts for suppliers], size: 9.3, anchor: "north", al: left, lh: 0.35em)
  tb(238, 126, 195, [• Inditex remains owner of clothing \ \ • Monthly fees for rental \ \ • Sticky clients], size: 9.3, anchor: "north", al: left, lh: 0.35em)
  tb(469, 126, 205, [• Fewer new collections \ \ • No cancellations \ \ • No burning of unsold clothing], size: 9.3, anchor: "north", al: left, lh: 0.35em)
  // 三个向下箭头
  let ar(x) = poly(((x - 16, 206), (x + 16, 206), (x + 16, 224), (x + 28, 224), (x, 248), (x - 28, 224), (x - 16, 224)), fill: white, stroke: 1.2, color: black, close: true)
  ar(106)
  ar(335)
  ar(571)
  // 结果表格：3 行（FV/SV/EV），总高 100
  let y0 = 250
  let y1 = y0 + 42
  let y2 = y1 + 30
  let y3 = y2 + 30
  let xl = 4
  let xa = 122
  let xb = 344
  let xc = 570
  // 左侧标签列
  for (ya, yb) in ((y0, y1), (y1, y2), (y2, y3)) {
    rect(xl, ya, xa - xl, yb - ya, fill: lgreen, stroke: 1.0, color: green)
    rect(xa, ya, xb - xa, yb - ya, fill: if ya == y0 { white } else { rgb("#eef5e4") }, stroke: 1.0, color: green)
    rect(xb, ya, xc - xb, yb - ya, fill: if ya == y0 { white } else { rgb("#eef5e4") }, stroke: 1.0, color: green)
    rect(xc, ya, 682 - xc, yb - ya, fill: if ya == y0 { white } else { rgb("#eef5e4") }, stroke: 1.0, color: green)
  }
  tc(8, (y0 + y1) / 2, "FV 效应", size: 11, anchor: "west")
  tc(8, (y1 + y2) / 2, "SV 效应", size: 11, anchor: "west")
  tc(8, (y2 + y3) / 2, "EV 效应", size: 11, anchor: "west")
  // FV effect 行文字
  tb((xa + xb) / 2, (y0 + y1) / 2, 208, "成本上升（-），定价上升（+）", size: 10)
  tb((xb + xc) / 2, (y0 + y1) / 2, 212, "品牌投资导致资本开支与成本上升（-）", size: 10)
  tb((xc + 682) / 2, (y0 + y1) / 2, 106, "产量增长放缓（-），价格上涨（+），服务增长（+）", size: 9)
  // SV / EV 符号
  let sx = ((xa + xb) / 2, (xb + xc) / 2, (xc + 682) / 2)
  let sv = ("++", "+", "+")
  let ev = ("+", "++", "++")
  for i in range(3) {
    tc(sx.at(i), (y1 + y2) / 2, sv.at(i), size: 12)
    tc(sx.at(i), (y2 + y3) / 2, ev.at(i), size: 12)
  }
})
