// 图 2.47 —— 重组的家系研究：亲本染色体在四个孩子中的交叉
// 原图 1616×2259，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1616
#let H = 2259
#let wcm = 9.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b4fd8")
  let rd = rgb("#b03020")
  let gr = rgb("#3a9a2a")
  let pur = rgb("#a02a9a")
  let o = rgb("#222222")
  // 顶部亲本
  ln((320, 40), (320, 350), stroke: st(bl, 12pt))
  ln((420, 40), (420, 350), stroke: st(rd, 12pt))
  ln((680, 40), (680, 350), stroke: st(gr, 12pt))
  ln((780, 40), (780, 350), stroke: st(pur, 12pt))
  txt(250, 180, "♀", size: 8.6pt)
  txt(820, 200, "♂", size: 8.6pt)
  ln((440, 170), (680, 170), stroke: st(o, 5pt))
  ln((560, 170), (560, 470), stroke: st(o, 5pt), mark: (end: "stealth", scale: 0.9, fill: o))
  // 交叉染色单体
  ln((520, 460), (520, 680), stroke: st(bl, 12pt))
  ln((520, 680), (520, 900), stroke: st(rd, 12pt))
  ln((620, 460), (620, 900), stroke: st(gr, 12pt))
  txt(50, 640, "交叉", size: 6pt)
  arr((360, 640), (500, 650), col: o, t: 4pt, scale: 0.8)
  // 下方亲本
  ln((700, 1000), (700, 1310), stroke: st(bl, 12pt))
  ln((790, 1000), (790, 1310), stroke: st(rd, 12pt))
  ln((1000, 1000), (1000, 1310), stroke: st(gr, 12pt))
  ln((1090, 1000), (1090, 1310), stroke: st(pur, 12pt))
  txt(620, 1140, "♀", size: 8.6pt)
  txt(1130, 1160, "♂", size: 8.6pt)
  ln((810, 1140), (990, 1140), stroke: st(o, 5pt))
  ln((900, 1140), (900, 1360), stroke: st(o, 5pt))
  ln((300, 1360), (1500, 1360), stroke: st(o, 5pt))
  for x in (360, 660, 980, 1300) {
    arr((x, 1360), (x, 1420), col: o, t: 4pt, scale: 0.7)
  }
  // 四个孩子：两条染色体
  let kids = (
    ((360, ((0, bl, 170), (170, rd, 290))), (430, ((0, pur, 290),))),
    ((660, ((0, bl, 190), (190, gr, 290))), (730, ((0, pur, 220), (220, rd, 290)))),
    ((980, ((0, rd, 200), (200, bl, 290))), (1050, ((0, gr, 170), (170, pur, 290)))),
    ((1300, ((0, rd, 290),)), (1370, ((0, gr, 160), (160, pur, 290)))),
  )
  for ((x1, segs1), (x2, segs2)) in kids {
    for (y0, col, y1) in segs1 { ln((x1, 1420 + y0), (x1, 1420 + y1), stroke: st(col, 12pt)) }
    for (y0, col, y1) in segs2 { ln((x2, 1420 + y0), (x2, 1420 + y1), stroke: st(col, 12pt)) }
  }
  txt(40, 1720, "交叉", size: 6pt)
  arr((350, 1720), (490, 1720), col: o, t: 4pt, scale: 0.8)
})
