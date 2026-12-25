// =====================================================================
// 图 7.20 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-7-20.png（680×234）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 234
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// (a) Salinas 河与 Lopez 溪流量衰减；(b) 河流—断裂带—热储概念模型
rect(45, 20, 330, 215, stroke: st(ink,0.5pt))
curve(((55,50),(75,120),(100,170),(140,190),(200,200),(300,205)), stroke: st(ink,0.8pt))
for i in range(9) {
  let x = 65 + i*28
  let y = 195 - 150*calc.exp(-x/40)
  circle(x, y, 3, fill: ink)
}
txt(190, 12, [(a) 归一化河流流量], size: fs - 1pt)
txt(190, 230, [时间（s）], size: fs)
rect(355, 20, 670, 215, stroke: st(ink,0.5pt))
ln((370,110),(660,110), stroke: st(ink,0.6pt))
pl(((430,110),(520,30),(560,50),(500,120)), stroke: st(ink,0.6pt), fill: white, close: true)
arr((480,125),(480,160), col: dblue, t:0.8pt, scale:0.4)
txt(520, 15, [萨利纳斯河], size: fs - 1pt)
txt(520, 170, [断裂带], size: fs - 1pt)
txt(610, 60, [地表], size: fs - 1pt)
txt(580, 130, [~100 m], size: fs - 1pt)
txt(510, 212, [(b)], size: fs - 1pt)

})
