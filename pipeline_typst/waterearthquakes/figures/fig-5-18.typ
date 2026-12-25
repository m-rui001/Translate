// =====================================================================
// 图 5.18 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-18.png（680×580）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 580
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 承压含水层—弱透水层—井孔系统的潮汐响应物理模型
rect(15, 20, 665, 555, stroke: st(ink,0.6pt))
rect(15, 90, 665, 170, fill: sand, stroke: st(ink,0.5pt))
rect(15, 170, 665, 370, fill: waterc, stroke: st(ink,0.5pt))
rect(15, 370, 665, 530, fill: rockc, stroke: st(ink,0.5pt))
rect(320, 45, 345, 520, fill: white, stroke: st(ink,0.8pt))
arr((250, 230),(320, 230), col: dblue, t:0.8pt, scale:0.4)
arr((420, 230),(350, 230), col: dblue, t:0.8pt, scale:0.4)
txt(160, 60, [隔水层], size: fs)
txt(160, 270, [承压含水层], size: fs)
txt(160, 450, [不透水基底], size: fs)
txt(370, 45, [井], size: fs)
txt(350, 50, [海潮/大气负荷], size: fs)
txt(540, 230, [Δh], size: fs)

})
