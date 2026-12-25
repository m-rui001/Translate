// =====================================================================
// 图 9.15 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-9-15.png（444×847）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 444
#let H = 847
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 泉流量衰减与降水/水位的多面板对比
for k in range(3) {
  let y0 = 20 + k*270
  rect(50, y0, 425, y0+230, stroke: st(ink,0.5pt))
  if k == 2 {
    for i in range(18) {
      let h = 20 + 50*(calc.rem(i*7 + 1, 11))/11
      rect(60+i*20, y0 + 210 - h, 74+i*20, y0+210, fill: mblue, stroke: none)
    }
  } else {
    curve(((60,y0+140),(90,y0+120),(120,y0+60),(150,y0+50),(180,y0+100),(220,y0+160),(280,y0+190),(360,y0+205),(420,y0+210)), stroke: st(dblue,0.8pt))
  }
}
txt(235,12,[泉流量与补给],size:fs)

})
