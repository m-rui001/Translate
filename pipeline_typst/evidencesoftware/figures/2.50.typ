// 图 2.50 —— 四张橙红色卡片（A、K、4、7）
// 原图：figures/2.50.png（743×233）
// 说明：四个等大的圆角感矩形卡片，分别印有字母/数字，黑色细边框。
#import "hug13_kit.typ": *

#fig(743, 233, wcm: 10.5, (u, P) => {
  let cards = ((14, 172, "A"), (210, 370, "K"), (405, 565, "4"), (600, 742, "7"))
  for c in cards {
    rect(u, c.at(0), 14, c.at(1), 214, fill: rgb("#d06a4a"), color: ink, w: 1.8pt)
    txt(u, (c.at(0) + c.at(1)) / 2, 114, c.at(2), size: 9.5pt, color: ink)
  }
})
