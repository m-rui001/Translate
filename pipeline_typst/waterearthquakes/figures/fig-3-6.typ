// =====================================================================
// 图 3.6 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-6.png（444×351）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 444
#let H = 351
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 一维固结/扩散：归一化孔压随归一化深度分布，不同时间因子
rect(55,20,425,310, stroke: st(ink,0.6pt))
for i in range(1,6) { ln((55,20+i * 48),(425,20+i * 48), stroke: st(lgray,0.4pt, dash:(2pt,2pt))) }
let ts = (0.05,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9)
for k in ts {
  let pts = ()
  for i in range(11) {
    let z = i/10
    let p = 0.98 * (1 - z) * (0.25 + 0.75*(1 - k))
    pts.push((55 + z*365, 310 - p*280))
  }
  curve(pts, stroke: st(dblue,0.5pt))
}
txt(235, 12, [$P/P_0$], size: fs)
txt(240, 342, [$z/L$], size: fs)
for i in range(6) { txt(55+i*73, 335, str(i*0.5), size: (fs - 1pt)) }

})
