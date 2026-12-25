// 图 2.49 —— 商业事件的概念角色对应（买入/卖出/支付/费用 与 受试者/对象/针对/自/至）
// 原图：figures/2.49.png（744×775）
// 说明：四个棕色边框内的 A/B/C/D 角色用绿线连接语义对应关系；
// 中部为“商业事件：商品/买方/卖方/金钱”的汇总。
#import "hug13_kit.typ": *

#fig(744, 775, wcm: 11.0, (u, P) => {
  let brn = rgb("#b06040")
  let grnc = rgb("#00c000")
  // 四个方框
  rect(u, 18, 16, 270, 270, fill: none, color: brn, w: 1.4pt)
  rect(u, 473, 16, 730, 270, fill: none, color: brn, w: 1.4pt)
  rect(u, 18, 425, 270, 682, fill: none, color: brn, w: 1.4pt)
  rect(u, 473, 425, 730, 682, fill: none, color: brn, w: 1.4pt)
  // 分隔横线
  line(u, ((0, 270), (280, 270)), color: brn, w: 1.4pt)
  line(u, ((480, 270), (744, 270)), color: brn, w: 1.4pt)
  line(u, ((0, 422), (280, 422)), color: brn, w: 1.4pt)
  line(u, ((480, 422), (744, 422)), color: brn, w: 1.4pt)

  // 文字辅助：字母 + 中文
  let role(x, y, letter, word, sz: 25pt) = {
    txt(u, x, y, letter, size: sz)
    txt(u, x, y + 32, word, size: sz)
  }
  // 左上（买入）
  role(38, 132, "A", [受试者])
  role(140, 45, "B", [对象])
  role(140, 196, "C", [针对])
  role(220, 115, "D", [自])
  line(u, ((72, 138), (138, 82)), color: grnc, w: 1.8pt)
  txt(u, 160, 308, [买入], size: 9.5pt)
  // 右上（支付）
  role(560, 50, "B", [针对])
  role(490, 128, "A", [受试者])
  role(700, 120, "D", [至])
  role(610, 200, "C", [对象])
  line(u, ((545, 150), (615, 190)), color: grnc, w: 1.8pt)
  txt(u, 610, 308, [支付], size: 9.5pt)
  // 中部
  txt(u, 375, 215, [商业], size: 9.5pt)
  txt(u, 375, 248, [事件], size: 9.5pt)
  role(375, 330, "B", [商品])
  role(315, 372, "A", [买方])
  role(430, 372, "D", [卖家])
  role(375, 432, "C", [金钱])
  txt(u, 160, 452, [卖出], size: 9.5pt)
  txt(u, 610, 452, [费用], size: 9.5pt)
  // 左下
  role(140, 460, "B", [对象])
  role(50, 548, "A", [至])
  role(180, 562, "D", [受试者])
  role(140, 660, "C", [针对])
  line(u, ((120, 478), (190, 545)), color: grnc, w: 1.8pt)
  // 右下
  role(560, 460, "B", [针对])
  role(50, 542, "A", [对象])
  role(680, 552, "D", [受试者])
  role(620, 606, "C", [总和])
  line(u, ((605, 622), (675, 582)), color: grnc, w: 1.8pt)
})
