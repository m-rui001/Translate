// =====================================================================
// 图 6.21 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-21.png（680×564）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 564
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 胡安·德富卡海岭侧翼：地震活动、压力记录与时间序列
rect(20, 20, 430, 270, stroke: st(ink,0.5pt))
pl(((30,250),(90,90),(130,50),(170,70),(210,130),(260,180),(330,210),(420,240)), stroke: st(ink,0.6pt))
for i in range(7) {
  let x = 80 + i*45
  circle(x, 240 - 45*calc.sin(i*0.5), 3, fill: dblue)
}
txt(225, 8, [(a) 胡安·德富卡洋脊], size: fs - 1pt)
rect(20, 295, 430, 540, stroke: st(ink,0.5pt))
for i in range(30) {
  let h = 10 + calc.rem(i*13, 50)
  rect(35 + i*12, 520 - h, 43 + i*12, 520, fill: rockc, stroke: st(ink,0.4pt))
}
txt(225, 288, [(b) 地震活动性], size: fs - 1pt)
rect(450, 20, 670, 190, stroke: st(ink,0.5pt))
curve(((460,100),(490,150),(520,60),(550,140),(580,70),(610,145),(640,80),(660,120)), stroke: st(dblue,0.7pt))
txt(560, 12, [(c) 压力], size: fs - 1pt)
rect(450, 210, 670, 380, stroke: st(ink,0.5pt))
curve(((460,280),(480,250),(500,320),(520,260),(540,300),(560,270),(580,310),(600,260),(620,300),(660,290)), stroke: st(dred,0.7pt))
txt(560, 200, [(d) 压力], size: fs - 1pt)
rect(450, 400, 670, 550, stroke: st(ink,0.5pt))
for i in range(25) {
  let h = 5 + calc.rem(i*17, 70)
  rect(460 + i*8, 540 - h, 466 + i*8, 540, fill: ink, stroke: none)
}
txt(560, 392, [(e) 每小时事件数], size: fs - 1pt)
txt(560, 562, [时间（天）], size: fs - 1pt)

})
