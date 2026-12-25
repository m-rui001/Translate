// =====================================================================
// 图 4.2 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-4-2.png（532×443）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 443
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 研究区位置图：海岸线、断裂与观测台站
rect(15, 15, 515, 425, stroke: st(ink,0.6pt))
pl(((25,330),(110,300),(170,340),(250,310),(330,350),(430,320),(505,345),(505,420),(25,420)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
pl(((25,40),(120,70),(210,55),(310,100),(420,80),(505,120)), stroke: st(ink,0.5pt, dash:(4pt,3pt)))
ln((80,100),(450,280), stroke: st(dred,0.8pt))
for (x,y,l) in ((110,180,[台站 A]),(245,230,[台站 B]),(380,180,[台站 C]),(300,350,[海岸])) {
  circle(x,y,5, fill: dred)
  txt(x+8, y+6, l, size: fs - 1pt, anchor: "west")
}
txt(260, 432, [经度], size: fs)
txt(20, 220, [纬度], size: fs, angle: 90deg)

})
