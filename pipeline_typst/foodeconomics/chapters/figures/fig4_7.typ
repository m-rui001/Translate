// 图 4.7 社会需求曲线与个人支出线的变化：剩余损失与无差异曲线
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 680
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(25, 12, [沿社会需求曲线移动意味着个人消费选择发生变化], size: fs(21), anchor: "north-west")
  txt(35, 64, [经济剩余的变化意味着个人无差异曲线水平的变化], size: fs(22), weight: "bold", anchor: "north-west")

  // ============ 左图：社会需求 ============
  txt(150, 160, [社会市场需求曲线及 \ 价格上升造成的消费者剩余损失], size: fs(20), anchor: "north-west")
  txt(70, 180, [以其他物品计的 \ X 价格 \ (\$/磅)], size: fs(19), anchor: "north-west")
  ln((175, 205), (175, 540), col: ink, t: 3pt)
  ln((175, 540), (535, 540), col: ink, t: 3pt)
  txt(430, 542, [X 的数量 \ （例如吨/年）], size: fs(19), anchor: "north-west")
  ln((235, 300), (480, 480), col: ink, t: 3pt)
  pl(((175, 420), (345, 420), (290, 345), (175, 345)), fill: rgb("#d4d4d4"), stroke: (paint: gray, thickness: 1.2pt), close: true)
  ln((165, 420), (350, 420), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((165, 345), (292, 345), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  dot(290, 345, r: 11, fill: g8)
  dot(345, 420, r: 11, fill: ink)
  txt(135, 336, [$P_x'$], size: fs(21))
  txt(135, 418, [$P_x$], size: fs(21))
  curve(((150, 415), (140, 385), (140, 355), (152, 342)), col: soft, t: 2.6pt)
  arr((146, 362), (154, 344), col: soft, t: 2.6pt, scale: 0.4)
  txt(315, 406, [X 价格上涨，消费下降 \ 且消费者剩余减少], size: fs(19), anchor: "north-west")
  txt(380, 468, [需求=WTP], size: fs(19), anchor: "north-west")

  // ============ 右图：个人支出线 ============
  txt(745, 145, [个人支出线与无差异曲线 \ 因价格上升而移动], size: fs(20), anchor: "north-west")
  txt(610, 185, [所有其他物品 \ 的数量], size: fs(19), anchor: "north-west")
  ln((735, 200), (735, 540), col: ink, t: 3pt)
  ln((735, 540), (1080, 540), col: ink, t: 3pt)
  txt(965, 545, [X 的数量 \ （例如杯/天）], size: fs(19), anchor: "north-west")
  ln((735, 215), (1050, 530), col: ink, t: 3.0pt)
  ln((790, 190), (1010, 470), col: soft, t: 3.0pt, dash: (7pt, 5pt))
  ln((735, 215), (900, 540), col: ink, t: 2.6pt, dash: (2pt, 4pt))
  curve(((770, 150), (790, 290), (835, 360), (900, 395), (1020, 410)), col: ink, t: 3.0pt)
  curve(((760, 235), (790, 330), (820, 400), (880, 460), (955, 485)), col: g8, t: 3.0pt)
  dot(835, 360, r: 12, fill: ink)
  dot(780, 420, r: 11, fill: ink)
  txt(748, 460, [X 价格上涨， \ 支出线和无差异曲线 \ 降低], size: fs(19), anchor: "north-west")
  txt(890, 440, [斜率 \ =$P_x'/P_a$], size: fs(19), anchor: "north-west")
  txt(995, 430, [斜率 \ =$P_x/P_a$], size: fs(19), anchor: "north-west")
  curve(((905, 500), (940, 505), (965, 487), (982, 462)), col: soft, t: 2.8pt)
  arr((986, 470), (978, 452), col: soft, t: 2.8pt, scale: 0.4)
})
