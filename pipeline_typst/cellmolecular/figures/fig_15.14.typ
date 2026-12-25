// =====================================================================
// 图 15.14 —— 双脱氧核苷酸（ddNTP）的结构与链终止机制（CeTZ 手工重绘）
// 原图：fig_15.14.png（1080×505 px）
// 注：原图为带全部原子标签的化学结构式（非骨架式），按原图逐键手绘并保留所有标签
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1080
#let H = 505
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = 2.4pt
#let at(x, y, s, sz: 15pt) = draw.content(P(x, y), text(size: sz, weight: "bold", fill: ink, s), anchor: "center")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(540, 40), text(size: 8.27pt, weight: "bold", fill: ink)[二脱氧核苷酸：抗癌药物], anchor: "center")
  // ===== 三磷酸链 =====
  // 第一个磷酸
  at(98, 220, [P], sz: 22pt)
  at(98, 165, [O], sz: 18pt)
  draw.line(P(98, 190), P(98, 205), stroke: st)
  draw.line(P(91, 190), P(91, 205), stroke: st)
  at(98, 278, [OH], sz: 18pt)
  draw.line(P(98, 232), P(98, 258), stroke: st)
  at(48, 220, [HO], sz: 16pt)
  draw.line(P(68, 220), P(84, 220), stroke: st)
  at(148, 220, [O], sz: 18pt)
  draw.line(P(112, 220), P(134, 220), stroke: st)
  // 第二个磷酸
  at(200, 220, [P], sz: 22pt)
  at(200, 165, [O], sz: 18pt)
  draw.line(P(200, 190), P(200, 205), stroke: st)
  draw.line(P(193, 190), P(193, 205), stroke: st)
  at(200, 278, [OH], sz: 18pt)
  draw.line(P(200, 232), P(200, 258), stroke: st)
  draw.line(P(162, 220), P(186, 220), stroke: st)
  at(250, 220, [O], sz: 18pt)
  draw.line(P(214, 220), P(236, 220), stroke: st)
  // 第三个磷酸
  at(302, 220, [P], sz: 22pt)
  at(302, 165, [O], sz: 18pt)
  draw.line(P(302, 190), P(302, 205), stroke: st)
  draw.line(P(295, 190), P(295, 205), stroke: st)
  at(302, 278, [OH], sz: 18pt)
  draw.line(P(302, 232), P(302, 258), stroke: st)
  draw.line(P(264, 220), P(288, 220), stroke: st)
  at(352, 220, [O], sz: 18pt)
  draw.line(P(316, 220), P(338, 220), stroke: st)
  // ===== 5' 碳与脱氧核糖环 =====
  draw.line(P(365, 220), P(420, 265), stroke: st)
  draw.line(P(420, 265), P(420, 310), stroke: st)
  // 五元环：左(420,310)-上(470,270)-O(520,270)-右(560,300)-下(560,345)-左下(470,350)-回左
  draw.line(P(420, 310), P(470, 270), stroke: st)
  draw.line(P(470, 270), P(520, 275), stroke: st)
  draw.line(P(520, 275), P(560, 305), stroke: st)
  draw.line(P(560, 305), P(560, 345), stroke: st)
  draw.line(P(560, 345), P(480, 350), stroke: st)
  draw.line(P(480, 350), P(420, 310), stroke: st)
  at(516, 280, [O], sz: 18pt)
  // 底部加粗（3' 位置无 O）
  draw.line(P(482, 358), P(562, 352), stroke: 7pt)
  draw.line(P(420, 320), P(478, 358), stroke: 5pt)
  // ===== 碱基（腺嘌呤双环） =====
  draw.line(P(560, 305), P(600, 250), stroke: st)
  // 五元环
  let h5 = ((600, 205), (560, 165), (595, 135), (630, 165), (615, 220))
  for i in range(5) {
    let a = h5.at(i)
    let b = h5.at(calc.rem(i + 1, 5))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
  }
  // 六元环
  let h6 = ((600, 205), (615, 220), (660, 230), (690, 190), (672, 145), (628, 140), (600, 160))
  // 六元环重新用 6 个顶点
  let h6b = ((628, 150), (672, 140), (695, 180), (668, 225), (615, 220), (600, 205))
  for i in range(6) {
    let a = h6b.at(i)
    let b = h6b.at(calc.rem(i + 1, 6))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
  }
  // 双键（内部短线）
  draw.line(P(680, 180), P(680, 200), stroke: 1.6pt)
  draw.line(P(645, 190), P(670, 185), stroke: 1.6pt)
  draw.line(P(645, 205), P(670, 200), stroke: 1.6pt)
  at(630, 170, [N], sz: 17pt)
  at(690, 195, [N], sz: 17pt)
  at(645, 250, [N], sz: 17pt)
  at(600, 235, [N], sz: 17pt)
  // base 标签
  at(600, 92, [base], sz: 22pt)
  // ===== 右侧文字 =====
  draw.content(P(900, 150), text(size: 5.29pt, weight: "bold", fill: ink)[二脱氧核苷酸], anchor: "center")
  draw.content(P(900, 200), text(size: 5.29pt, weight: "bold", fill: ink)[将被添加到], anchor: "center")
  draw.content(P(900, 250), text(size: 5.29pt, weight: "bold", fill: ink)[生长中的DNA链], anchor: "center")
  draw.content(P(900, 300), text(size: 5.29pt, weight: "bold", fill: ink)[通过DNA聚合酶。], anchor: "center")
  // ===== 底部说明 =====
  draw.content(P(540, 400), text(size: 5.98pt, weight: "bold", fill: ink)[但如果没有糖上的3’氧，就无法进一步], anchor: "center")
  draw.content(P(540, 440), text(size: 5.98pt, weight: "bold", fill: ink)[可以添加核苷酸，阻断所有细胞中的复制], anchor: "center")
  draw.content(P(540, 480), text(size: 5.98pt, weight: "bold", fill: ink)[（但优先是癌）细胞。], anchor: "center")
})
