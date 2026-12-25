// 图 7.8 洛伦兹曲线与基尼系数：市场收入与税后收入
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 925
#let H = 911
#let wcm = 12.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#555555")
#let lb = rgb("#4a80bd")
#let db = rgb("#1f4e79")
#let X(p) = 140 + p * 7.4
#let Y(p) = 850 - p * 8.0

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for p in (0, 20, 40, 60, 80, 100) {
    ln((X(p), 50), (X(p), 850), col: gridc, t: 1.2pt)
    ln((130, Y(p)), (880, Y(p)), col: gridc, t: 1.2pt)
    txt(130, Y(p), str(p) + "%", size: fs(19), anchor: "east")
    txt(X(p), 866, str(p) + "%", size: fs(19))
  }
  ln((140, 50), (140, 850), col: gray, t: 2.2pt)
  ln((130, 850), (880, 850), col: gray, t: 2.2pt)
  txt(55, 450, [收入累计份额], size: fs(20), angle: -90deg, anchor: "center")
  txt(510, 884, [按家庭规模调整的人口累计份额], size: fs(20), anchor: "north-west")
  // 均等线
  ln((140, 850), (880, 50), col: ink, t: 2.0pt, dash: (2pt, 5pt))
  // 市场收入（深蓝方框）
  let mkt = ((0,0),(20,3.6),(40,12.5),(60,27.5),(80,50),(92,77),(100,100))
  let tax = ((0,0),(20,5.2),(40,16.2),(60,32.5),(80,54.5),(93,80),(100,100))
  pl(mkt.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: (paint: db, thickness: 3.0pt))
  for p in mkt { rect(X(p.at(0)) - 9, Y(p.at(1)) - 9, X(p.at(0)) + 9, Y(p.at(1)) + 9, fill: white, stroke: (paint: db, thickness: 2.6pt)) }
  pl(tax.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: (paint: lb, thickness: 3.0pt))
  for p in tax { circle(X(p.at(0)), Y(p.at(1)), 11, fill: white, stroke: (paint: lb, thickness: 2.6pt)) }
  // 公式与区域标注
  txt(190, 70, [*基尼系数 = A /(A+B)*], size: fs(27), anchor: "north-west")
  txt(250, 128, [= 0.467（市场收入） \ = 0.417（税后）], size: fs(27), fill: lb, style: "italic", anchor: "north-west")
  txt(490, 430, [区域 A], size: fs(28), style: "italic")
  txt(640, 655, [区域 B], size: fs(28), style: "italic")
  txt(430, 755, [洛伦兹曲线], size: fs(27), fill: db, style: "italic")
  // 图例
  ln((185, 836), (225, 836), col: ink, t: 2.0pt, dash: (2pt, 5pt))
  txt(240, 826, [平等], size: fs(19), anchor: "north-west")
  ln((385, 836), (435, 836), col: lb, t: 3.0pt)
  circle(410, 836, 10, fill: white, stroke: (paint: lb, thickness: 2.6pt))
  txt(448, 826, [税后], size: fs(19), anchor: "north-west")
  ln((635, 836), (685, 836), col: db, t: 3.0pt)
  rect(650, 824, 670, 848, fill: white, stroke: (paint: db, thickness: 2.6pt))
  txt(700, 826, [市场收入], size: fs(19), anchor: "north-west")
})
