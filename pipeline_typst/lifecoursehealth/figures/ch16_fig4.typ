// ============================================================
//  图 16.4（原 ch16_fig4.png） 宫内与宫外环境→早产→未成熟肾脏/
//  肾发生受损→肾单位数量减少→肾小球/肾小管损伤→成年 CKD 易感。
//  原图 983×984；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 983
#let H = 984
#let wcm = 15
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let cyan = rgb("#9fd0cf")
  let purp = rgb("#6b6fb2")
  let dark = rgb("#222222")

  // ---------- 宫内（In utero）----------
  rect(0, 0, 983, 268, fill: cyan, stroke: none, radius: 22pt)
  txt(35, 42, underline[#emph[在子宫内]], size: 15.0pt, weight: "bold", anchor: "west")
  mtext(420, 58, ([宫内生长受限],), dy: 30, size: 11.4pt, weight: "bold")
  mtext(360, 96, ([母体与胎盘问题],), dy: 30, size: 11.4pt, weight: "bold")
  mtext(660, 92, ([遗传/CAKUT],), dy: 30, size: 11.4pt, weight: "bold")
  txt(150, 176, [产前糖皮质激素], size: 11.2pt)
  txt(850, 150, [产前药物], size: 11.2pt)

  // 指向“肾发生受损”的箭头
  arr((355, 195), (400, 225), ink: dark, t: 1.4pt, scale: 0.42)
  arr((440, 132), (440, 196), ink: dark, t: 1.4pt, scale: 0.42)
  arr((635, 135), (635, 200), ink: dark, t: 1.4pt, scale: 0.42)
  arr((715, 185), (672, 225), ink: dark, t: 1.4pt, scale: 0.42)
  arr((292, 205), (398, 225), ink: dark, t: 1.4pt, scale: 0.42)
  txt(490, 236, [肾发生受损], size: 12.2pt, weight: "bold")

  // ---------- 早产 ----------
  rect(110, 298, 930, 382, fill: purp, stroke: none, radius: 10pt)
  txt(520, 340, [早产], size: 17.0pt, weight: "bold")
  pl(((483, 386), (507, 386), (507, 412), (522, 412), (495, 436), (468, 412), (483, 412)), fill: dark, stroke: none, close: true)

  // ---------- 宫外（Ex utero）----------
  rect(0, 435, 983, 820, fill: cyan, stroke: none, radius: 22pt)
  txt(35, 478, underline[#emph[体外]], size: 15.0pt, weight: "bold", anchor: "west")
  txt(150, 480, [高氧], size: 11.4pt)
  txt(800, 475, [宫外生长受限], size: 11.2pt)
  mtext(440, 500, ([未成熟肾脏/], [肾发生受损], [和肾小球发生]), dy: 30, size: 11.6pt, weight: "bold")
  txt(180, 570, [低氧], size: 11.4pt)
  mtext(160, 642, ([产后药物],), dy: 28, size: 11.4pt)
  txt(790, 585, [营养改变], size: 11.2pt)
  txt(740, 675, [激素、血流改变], size: 11.2pt)

  // 两侧汇聚箭头
  arr((270, 490), (342, 520), ink: dark, t: 1.4pt, scale: 0.42)
  arr((255, 570), (330, 575), ink: dark, t: 1.4pt, scale: 0.42)
  arr((285, 650), (358, 586), ink: dark, t: 1.4pt, scale: 0.42)
  arr((600, 492), (555, 520), ink: dark, t: 1.4pt, scale: 0.42)
  arr((650, 580), (560, 573), ink: dark, t: 1.4pt, scale: 0.42)
  arr((610, 665), (545, 590), ink: dark, t: 1.4pt, scale: 0.42)

  // 中央下行：肾单位数量、肾小球/肾小管损伤
  arr((490, 590), (490, 645), ink: dark, t: 2.2pt, scale: 0.45)
  arr((415, 690), (415, 735), ink: dark, t: 1.4pt, scale: 0.42)
  txt(520, 686, [肾单位数量], size: 12.0pt, weight: "bold")
  txt(490, 760, [肾小球/肾小管损伤], size: 12.0pt)

  // 向下粗箭头
  pl(((483, 822), (507, 822), (507, 848), (522, 848), (495, 874), (468, 848), (483, 848)), fill: dark, stroke: none, close: true)

  // ---------- 成年 ----------
  rect(0, 883, 983, 964, fill: purp, stroke: none, radius: 10pt)
  txt(35, 918, underline[#emph[成年]], size: 15.0pt, weight: "bold", anchor: "west")
  txt(600, 926, [肾损伤/损害的易感性：CKD], size: 16.0pt, weight: "bold")
}, length: 1cm))
