// 图 5.9 需求弹性越大，垄断加价幅度与福利损失越小
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 560
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(30, 10, [A monopolist’s potential markup and the resulting welfare losses depend not only on \ preventing entry of competing suppliers for the same item, but also on consumers’ \ price elasticity of demand and willingness or ability to switch to other things.], size: fs(24), fill: soft, anchor: "north-west")

  // ============ 左：缺乏弹性需求 ============
  txt(55, 146, [非弹性需求下的垄断定价], size: fs(21), weight: "bold", anchor: "north-west")
  txt(55, 172, [（顾客忠诚度较高，较不愿选择其他商品和服务）], size: fs(20), fill: soft, anchor: "north-west")
  txt(25, 196, [P], size: fs(21))
  ln((85, 210), (85, 500), col: ink, t: 2.8pt)
  ln((85, 500), (410, 500), col: ink, t: 2.8pt)
  ln((85, 495), (290, 335), col: ink, t: 4.0pt)
  ln((85, 210), (340, 435), col: gray, t: 3.0pt)
  ln((85, 210), (215, 490), col: g8, t: 3.2pt, dash: (10pt, 7pt))
  ln((78, 320), (180, 320), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((78, 420), (180, 420), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((180, 320), (180, 500), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  circle(180, 320, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  circle(180, 420, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  txt(22, 305, [P#sub[m]], size: fs(21))
  txt(12, 412, [MC#sub[m]], size: fs(21))
  txt(160, 512, [Q#sub[m]], size: fs(21))
  txt(265, 330, [S = MC], size: fs(21), fill: soft, anchor: "north-west")
  txt(270, 425, [D = WTP], size: fs(21), fill: soft, anchor: "north-west")
  txt(210, 476, [MR], size: fs(21), fill: soft, anchor: "north-west")

  // ============ 右：富有弹性需求 ============
  txt(580, 146, [弹性需求下的垄断定价], size: fs(21), weight: "bold", anchor: "north-west")
  txt(580, 172, [（顾客忠诚度较低，更愿意选择其他商品和服务）], size: fs(20), fill: soft, anchor: "north-west")
  txt(540, 196, [P], size: fs(21))
  ln((570, 210), (570, 500), col: ink, t: 2.8pt)
  ln((570, 500), (885, 500), col: ink, t: 2.8pt)
  ln((570, 495), (770, 340), col: ink, t: 4.0pt)
  ln((570, 330), (870, 500), col: gray, t: 3.0pt)
  ln((570, 335), (820, 510), col: g8, t: 3.2pt, dash: (10pt, 7pt))
  ln((565, 360), (660, 360), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((565, 420), (660, 420), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((660, 360), (660, 500), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  circle(660, 360, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  circle(660, 420, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  txt(530, 350, [P’#sub[m]], size: fs(21))
  txt(518, 412, [MC’#sub[m]], size: fs(21))
  txt(645, 512, [Q#sub[m]], size: fs(21))
  txt(735, 330, [S = MC], size: fs(21), fill: soft, anchor: "north-west")
  txt(760, 380, [D’ = WTP’], size: fs(21), fill: soft, anchor: "north-west")
  txt(760, 490, [MR’], size: fs(21), fill: soft, anchor: "north-west")
})
