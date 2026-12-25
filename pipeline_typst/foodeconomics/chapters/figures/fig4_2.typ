// 图 4.2 完全竞争市场的均衡：需求与供给阶梯及出清价格
// 原图 1173×647；按像素坐标绘制阶梯图与右侧表格。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1173
#let H = 647
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let shade = rgb("#d4d4d4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(22, 14, [分析图提供了一个进行思想实验的简易实验室], size: fs(24), anchor: "north-west")
  txt(58, 70, [我们关注每种情形下互动的预测均衡结果], size: fs(23), weight: "bold", anchor: "north-west")
  txt(105, 106, [The equilibrium we expect to see follows from each person doing the best they can \ with what they have, interacting with each other in a given market structure. \ A perfectly competitive market is a situation where each person can see the quality of each item, \ and buys or sells the quantity they want at the prevailing price, as in an idealized village fish market.], size: fs(23), fill: soft, anchor: "north-west")
  // “perfectly competitive” 斜体强调（覆盖行中文字，保持与原图一致）
  // 用同一行文本的局部斜体在 Typst 中直接写为整段：
  // （上面整段仍保持灰色说明样式）

  // ============ 左图 ============
  txt(25, 232, [每条鱼 \ 价格], size: fs(20), anchor: "north-west")
  ln((130, 250), (130, 555), col: ink, t: 3.0pt)
  ln((130, 555), (500, 555), col: ink, t: 3.0pt)
  for (y, t) in ((258, "9"), (310, "7"), (370, "5"), (420, "3"), (475, "1")) { txt(115, y, t, size: fs(21)) }
  for (x, t) in ((180, "1"), (250, "2"), (320, "3"), (387, "4"), (452, "5")) { txt(x, 570, t, size: fs(21)) }
  txt(330, 588, [食用鱼数量], size: fs(22))
  // 需求阶梯（黑）
  pl(((150, 260), (180, 260), (180, 310), (250, 310), (250, 370), (320, 370), (320, 420), (387, 420), (387, 475), (452, 475), (452, 555)), stroke: (paint: ink, thickness: 4.0pt))
  for (x, y) in ((180, 260), (250, 310), (320, 370), (387, 420), (452, 475)) { dot(x, y, r: 11, fill: ink) }
  txt(150, 256, [安娜], size: fs(20), weight: "bold", style: "italic")
  txt(200, 302, [……+鲍勃], size: fs(20), weight: "bold", style: "italic")
  txt(270, 362, [……+凯特], size: fs(20), weight: "bold", style: "italic")
  txt(340, 414, [……+黛布], size: fs(20), weight: "bold", style: "italic")
  txt(395, 466, [...+Ed], size: fs(20), weight: "bold", style: "italic")
  // 供给阶梯（灰）
  pl(((130, 490), (200, 490), (200, 385), (335, 385), (335, 330), (480, 330), (480, 555)), stroke: (paint: rgb("#8f8f8f"), thickness: 4.0pt))
  dot(200, 490, r: 10, fill: rgb("#8f8f8f"))
  dot(200, 385, r: 10, fill: rgb("#8f8f8f"))
  dot(335, 330, r: 10, fill: rgb("#8f8f8f"))
  dot(480, 330, r: 11, fill: rgb("#8f8f8f"))
  txt(190, 470, [菲奥], size: fs(20), weight: "bold", style: "italic", fill: rgb("#8f8f8f"))
  txt(230, 410, [……+希奥], size: fs(20), weight: "bold", style: "italic", fill: rgb("#8f8f8f"))
  txt(390, 350, [……+希霍], size: fs(20), weight: "bold", style: "italic", fill: rgb("#8f8f8f"))
  // 图例
  ln((270, 272), (302, 272), col: ink, t: 4.0pt)
  dot(285, 272, r: 11, fill: ink)
  txt(312, 262, [需求], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")
  ln((270, 322), (302, 322), col: rgb("#8f8f8f"), t: 4.0pt)
  dot(285, 322, r: 11, fill: rgb("#8f8f8f"))
  txt(312, 312, [供给], size: fs(20), weight: "bold", style: "italic", fill: rgb("#8f8f8f"), anchor: "north-west")

  // ============ 右侧表格 ============
  txt(652, 245, [今日消费鱼的 \ 支付意愿 \ = 需求], size: fs(21), anchor: "north-west")
  txt(887, 245, [今日捕鱼的 \ 边际成本 \ = 供给], size: fs(21), anchor: "north-west")
  txt(722, 316, [价格], size: fs(20), fill: soft)
  txt(775, 316, [数量], size: fs(20), fill: soft)
  txt(940, 316, [价格], size: fs(20), fill: soft)
  txt(984, 316, [数量], size: fs(20), fill: soft)

  // 左侧需求表
  for (y, a, b, c) in ((352, "A", "9", "1"), (378, "A+B", "7", "2"), (404, "A+B+C", "5", "3"), (430, "A+B+C+D", "3", "4"), (456, "A+B+C+D+E", "1", "5")) {
    txt(562, y, a, size: fs(20), fill: soft)
    txt(722, y, b, size: fs(20), fill: soft)
    txt(762, y, c, size: fs(20), fill: soft)
  }
  // 左侧高亮行
  rect(712, 413, 850, 438, fill: shade)
  txt(562, 430, [A+B+C+D], size: fs(20), fill: ink)
  txt(722, 430, [3], size: fs(20), fill: ink)
  txt(775, 430, [4], size: fs(20), fill: ink)
  // 右侧供给表
  for (y, a, b, c) in ((348, "F", "1", "2"), (395, "F+G", "2", "4"), (444, "F+G+H", "4", "6")) {
    txt(838, y, a, size: fs(20), fill: soft)
    txt(940, y, b, size: fs(20), fill: soft)
    txt(986, y, c, size: fs(20), fill: soft)
  }
  rect(925, 384, 1060, 412, fill: shade)
  txt(838, 395, [F+G], size: fs(20), fill: ink)
  txt(940, 395, [2], size: fs(20), fill: ink)
  txt(986, 395, [4], size: fs(20), fill: ink)

  // ---- 底部结论 ----
  txt(535, 512, [均衡数量为 4 条鱼/天 \ 均衡价格在 2 与 3 之间，可能在 2.5 附近波动 \ 边际销售从希奥到黛布，埃德和希霍被排除在市场外], size: fs(20), anchor: "north-west")
})
