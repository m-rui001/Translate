// 视觉系统生物层级：V1→V2→V3/V4→MT/MST/FST，顶叶/颞叶区域与脑轮廓
#set page(width: 14cm, height: 12.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(780, 672, wcm: 14.0)
#let (P, txt, rect, ln, arr, curve, circle, dash) = (K.P, K.txt, K.rect, K.ln, K.arr, K.curve, K.circle, K.dash)
#let box(x, y, w, lbl) = {
  rect(x, y, x + w, y + 34, fill: white, stroke: st(ink, 1.2pt))
  txt(x + w / 2, y + 17, lbl, size: 8pt)
}
#context canvas({
  draw.rect(P(0,0), P(780,672), fill: white, stroke: none)
  // 背侧/腹侧虚线分区框
  dash((60, 30), (480, 30), d: (4pt, 3pt)); dash((480, 30), (480, 620), d: (4pt, 3pt)); dash((480, 620), (60, 620), d: (4pt, 3pt)); dash((60, 620), (60, 30), d: (4pt, 3pt))
  dash((80, 50), (250, 50), d: (4pt, 3pt)); dash((250, 50), (250, 260), d: (4pt, 3pt))
  // 方框
  box(60, 300, 60, [V1]); box(160, 280, 60, [V2]); box(180, 380, 60, [V3]); box(300, 360, 60, [V4])
  box(360, 240, 60, [MT]); box(430, 70, 60, [MST]); box(430, 150, 60, [FST]); box(430, 30, 60, [VIP]); box(510, 30, 60, [PG])
  box(340, 110, 60, [PO]); box(340, 160, 60, [V3A]); box(490, 90, 60, [FST])
  box(510, 470, 60, [TEO]); box(600, 540, 50, [TE]); box(510, 560, 60, [TF])
  // 连接箭头
  let edges = (((90, 300), (180, 290)), ((190, 300), (310, 360)), ((210, 380), (300, 370)), ((210, 280), (200, 380)),
               ((330, 360), (360, 260)), ((360, 260), (340, 130)), ((420, 100), (430, 80)), ((420, 120), (430, 160)),
               ((360, 250), (400, 240)), ((360, 380), (510, 480)), ((540, 504), (600, 550)), ((540, 504), (520, 560)),
               ((420, 110), (430, 40)), ((480, 40), (510, 40)))
  for (a, b) in edges { arr(a, b, t: 1.0pt, scale: 0.35) }
  // 右侧脑轮廓与区域投影
  curve(((520, 250), (530, 180), (590, 150), (650, 160), (700, 200), (720, 270), (700, 340), (650, 380), (590, 390), (540, 370)), stroke: st(ink, 1.4pt), close: true)
  txt(560, 320, [V1], size: 7pt); txt(620, 200, [PG], size: 7pt); txt(650, 310, [TE], size: 7pt)
  // 阴影区域
  circle(610, 240, 16, fill: rgb("#d0d0d0"), stroke: st(ink, 0.8pt))
  dash((60, 40), (480, 40), d: (4pt, 3pt)); dash((480, 40), (480, 600), d: (4pt, 3pt))
})
