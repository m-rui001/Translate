// =====================================================================
// 图 4.5 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-4-5.png（680×246）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 246
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let fs = 9pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 弹性半空间表面圆形载荷：点 O、N、P 的几何关系与位移
circle(220,110,100, fill: white, stroke: st(ink,0.7pt))
for i in range(0, 360, step: 20) {
  let a = i*calc.pi/180
  let x = 220+100*calc.cos(a); let y = 110+100*calc.sin(a)
  let x2 = 220+118*calc.cos(a); let y2 = 110+118*calc.sin(a)
  arr((x,y),(x2,y2), col: dblue, t:0.5pt, scale:0.3)
}
ln((220,110),(620,110), stroke: st(ink,0.6pt))
circle(620,110,5, fill: ink)
arr((220,110),(620,110), col: ink, t:0.6pt, scale:0.35)
arr((220,110),(270,10), col: dred, t:0.6pt, scale:0.35)
ln((220,110),(330,35), stroke: st(ink,0.6pt))
txt(228,118,[O],size:fs); txt(332,32,[N],size:fs); txt(628,118,[P],size:fs); txt(250,80,[$alpha$],size:fs)
txt(420,90,[$s$],size:fs); txt(250,235,[$a$],size:fs); txt(450,235,[$R$],size:fs)
txt(100,160,[蓝线：径向压力],size:(fs - 1pt), fill:dblue)

})
