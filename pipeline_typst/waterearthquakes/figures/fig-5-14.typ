// =====================================================================
// 图 5.14 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-14.png（532×428）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 428
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 谐波响应相位差随无量纲频率 $log[(K'/b')omega S]$ 的 S 形变化
rect(55,20,510,390, stroke: st(ink,0.6pt))
for i in range(1,9) { ln((55,20+i*41),(510,20+i*41), stroke: st(lgray,0.4pt, dash:(2pt,2pt))) }
let pts = ()
for i in range(41) {
  let z = -5 + i*0.25
  let ph = 90/(1+calc.exp(-1.6*(z - 0.0)))
  pts.push((55 + (z+5)/10*455, 390 - ph/90*360))
}
curve(pts, stroke: st(dblue,1.1pt))
txt(280,12,[相移（度）],size:fs)
txt(280,418,[$log[(K'/b')omega S]$],size:fs)
for i in range(11) { txt(55+i*45.5, 405, str(i - 5), size: (fs - 2pt)) }
for i in range(10) { txt(45, 390 - i*40, str(i*10), size: (fs - 2pt)) }

})
