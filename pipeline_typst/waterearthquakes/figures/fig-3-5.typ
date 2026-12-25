// =====================================================================
// 图 3.5 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-5.png（679×162）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 162
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 三种颗粒排列模式（密实、随机、松散）示意
let boxes = (
  (8, 12, 218, 150, 6, 4, 15, [(20,90),(60,20),(70,140),(130,50),(170,105),(110,150)]),
  (242, 12, 452, 150, 5, 4, 18, [(20,50),(60,140),(110,60),(150,125),(200,40),(230,140)]),
  (476, 12, 672, 150, 5, 5, 17, [(25,50),(70,140),(118,60),(165,145),(212,55),(255,140),(300,75)]),
)
for (x0,y0,x1,y1,nx,ny,r,pts) in boxes {
  rect(x0,y0,x1,y1, stroke: st(ink,0.7pt))
  for i in range(nx) {
    for j in range(ny) {
      let cx = x0 + (i+0.5)*(x1 - x0)/nx
      let cy = y0 + (j+0.5)*(y1 - y0) / ny
      circle(cx, cy, r, fill: white, stroke: st(ink,0.8pt))
    }
  }
}
txt(100,8,[(a)],size:fs); txt(335,8,[(b)],size:fs); txt(565,8,[(c)],size:fs)

})
