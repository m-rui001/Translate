// =====================================================================
// 图 7.6 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-7-6.png（680×571）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 571
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 两种断层滑动模式（正断层/逆断层）与地表变形示意
for k in range(2) {
  let y0 = 30 + k*280
  rect(25, y0, 655, y0+240, stroke: st(ink,0.5pt))
  pl(((25,y0+120),(280,y0+120),(360,y0+180),(655,y0+180),(655,y0+240),(25,y0+240)), stroke: st(ink,0.6pt), fill: rockc, close: true)
  ln((280,y0+120),(360,y0+180), stroke: st(dred,0.9pt))
  arr((310,y0+95),(310,y0+150), col: dblue, t:0.8pt, scale:0.4)
  if k == 0 { txt(180, y0+50, [(a) 正断层], size: fs) }
  if k == 1 { txt(180, y0+50, [(b) 逆断层], size: fs) }
  txt(480, y0+60, [下盘], size: fs - 1pt)
  txt(120, y0+210, [上盘], size: fs - 1pt)
}

})
