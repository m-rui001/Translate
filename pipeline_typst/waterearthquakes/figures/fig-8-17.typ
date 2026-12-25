// =====================================================================
// 图 8.17 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-8-17.png（355×548）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 355
#let H = 548
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井水温随深度的多时刻剖面（0、5、10、15 min）
rect(50, 20, 340, 510, stroke: st(ink,0.6pt))
for k in range(4) {
  let pts = ()
  for i in range(15) {
    let d = i/14
    let t = 0.15 + 0.62*d + k*0.025*d*d
    pts.push((50 + t*280, 30 + d*470))
  }
  curve(pts, stroke: st(ink, 0.8pt, dash: if k == 1 {(4pt,2pt)} else if k == 2 {(2pt,2pt)} else {none}))
}
txt(195, 12, [温度（°C）], size: fs)
txt(195, 535, [温度], size: fs)
txt(18, 270, [水面以下深度（m）], size: fs - 1pt, angle: 90deg)
for (x,y,lab) in ((250,420,[0 min]),(280,450,[5 min]),(300,480,[10 min]),(320,505,[15 min])) {
  txt(x, y, lab, size: fs - 1pt)
}

})
