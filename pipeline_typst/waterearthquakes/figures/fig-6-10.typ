// =====================================================================
// 图 6.10 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-10.png（417×900）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 417
#let H = 900
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 全球、中国、台湾地震引起的井水位变化与震中距关系统计
let titles = ([(a) 全球与中国], [(b) 台湾，1999 集集地震], [(c) 台湾，2006 宜兰地震])
for k in range(3) {
  let y0 = 20 + k*295
  rect(55, y0, 410, y0+260, stroke: st(ink,0.5pt))
  ln((55, y0+130),(410, y0+130), stroke: st(lgray,0.5pt))
  txt(232, y0 - 8, titles.at(k), size: fs - 1pt)
  for i in range(45) {
    let x = 70 + calc.rem(i*53, 330)
    let y = y0 + 130 - (if k == 0 { 70*calc.sin(i*0.4) } else { 90*calc.exp(-calc.rem(i*53,330)/120)*calc.sin(i*0.9) })
    let yy = if calc.rem(i,3)==0 { y } else { y0 + 130 + 12*calc.sin(i) }
    circle(x, yy, 2, fill: if calc.rem(i,2)==0 {dred} else {dblue})
  }
}
txt(232, 898, [震中距（km）], size: fs)

})
