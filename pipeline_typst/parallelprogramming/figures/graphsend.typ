// =====================================================================
// 图 4.10  发送/接收模式不平衡的处理器
// 原图：pipeline_typst/parallelprogramming/figures/graphsend.png（3798×2328 px）
// 中间灰带代表一组处理器（4 个）；上排 3 个、下排 2 个节点分别接收/发出消息，
// 每个处理器把数据发给相邻的一对上层或下层处理器，形成不平衡的收发模式。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1568
#let H = 961 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1568, 961), fill: white, stroke: none)

  // 中间灰色处理器带
  rc(P(4, 372), P(1560, 597), fill: rgb("#cccccc"), stroke: 1.4pt + ink)

  let top = (353, 783, 1213)
  let mid = (141, 567, 1000, 1430)
  let bot = (353, 1213)
  let r = 47

  // 上层消息线：从中间处理器斜向上到上排节点
  let pairs-top = ((mid.at(0), top.at(0)), (mid.at(1), top.at(0)), (mid.at(1), top.at(1)), (mid.at(2), top.at(1)), (mid.at(2), top.at(2)), (mid.at(3), top.at(2)))
  for (mx, ux) in pairs-top {
    ln(P(mx, 380), P(ux, 125), thick: 1.8pt, arrow: true, scale: 1.0)
  }
  // 下层消息线：从下排节点斜向上到中间处理器
  let pairs-bot = ((mid.at(0), bot.at(0)), (mid.at(1), bot.at(0)), (mid.at(2), bot.at(1)), (mid.at(3), bot.at(1)))
  for (mx, bx) in pairs-bot {
    ln(P(bx, 800), P(mx, 480), thick: 1.8pt, arrow: true, scale: 1.0)
  }

  // 节点圆
  for x in top {
    cir(P(x, 47), r * u, fill: ink, stroke: none)
  }
  for x in mid {
    cir(P(x, 461), r * u, fill: ink, stroke: none)
  }
  for x in bot {
    cir(P(x, 865), r * u, fill: ink, stroke: none)
  }
})
