// =====================================================================
// 图 5.6 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-6.png（677×949）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 677
#let H = 949
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 气压—水位响应：原始、校正与互谱（三个纵向面板）
let names = ([压力与水位], [校正后水位], [传递函数])
for k in range(3) {
  let y0 = 20 + k*300
  rect(55, y0, 655, y0+260, stroke: st(ink,0.5pt))
  txt(355, y0 - 8, names.at(k), size: fs)
  if k == 2 {
    curve(((65,y0+220),(130,y0+180),(200,y0+210),(280,y0+100),(340,y0+60),(400,y0+80),(470,y0+150),(560,y0+200),(640,y0+215)), stroke: st(dblue,0.7pt))
  } else {
    curve(((65,y0+130),(120,y0+125),(180,y0+140),(240,y0+90),(290,y0+50),(340,y0+85),(400,y0+120),(500,y0+130),(640,y0+134)), stroke: st(if k == 0 {dblue} else {dred}, 0.7pt))
  }
}
txt(355, 945, [时间/频率], size: fs)

})
