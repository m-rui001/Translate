// =====================================================================
// 图 3.4 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-4.png（679×162）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 162
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 三块面板：体应变与有效压力的散点关系（空心=干燥，实心=饱和）
let panels = (
  (55, 15, 230, 145, [$overline(p) = p_c$], ((0.15,0.14,10),(0.18,0.22,22),(0.24,0.30,15),(0.28,0.25,28),(0.33,0.34,32),(0.36,0.25,38),(0.42,0.40,33),(0.46,0.55,48),(0.52,0.60,38),(0.58,0.72,65),(0.65,0.66,45),(0.70,0.86,73),(0.78,0.72,38),(0.85,0.78,55),(0.95,0.90,66),(1.05,1.02,66),(1.22,1.12,73),(1.45,1.18,72),(1.55,1.05,63))),
  (290, 15, 465, 145, [$overline(p) = p_c - p_p$], ((0.15,0.12,10),(0.18,0.22,22),(0.23,0.34,14),(0.27,0.30,30),(0.32,0.40,33),(0.36,0.35,38),(0.42,0.50,48),(0.47,0.70,38),(0.52,0.68,66),(0.58,0.82,45),(0.64,0.75,45),(0.70,0.95,70),(0.78,0.80,50),(0.86,0.86,66),(0.95,0.95,68),(1.08,1.00,73),(1.25,1.18,65))),
  (525, 15, 700, 145, [$overline(p) = p_c - (1 - overline(K)/K_s)\,p_p$], ((0.16,0.12,10),(0.18,0.22,22),(0.24,0.34,14),(0.28,0.30,30),(0.33,0.40,33),(0.37,0.35,38),(0.43,0.50,48),(0.47,0.68,38),(0.52,0.65,66),(0.58,0.80,45),(0.63,0.78,45),(0.68,0.95,70),(0.75,0.85,50),(0.83,0.92,66),(0.92,1.00,68),(1.03,1.06,73),(1.18,1.16,66))),
)
for idx in range(3) {
  let panel = panels.at(idx)
  let x0 = panel.at(0); let y0 = panel.at(1); let x1 = panel.at(2); let y1 = panel.at(3)
  let lab = panel.at(4); let pts = panel.at(5)
  rect(x0,y0,x1,y1, stroke: st(ink,0.5pt))
  txt((x0+x1)/2, 8, lab, size: fs)
  for pt in pts {
    let px = pt.at(0); let py = pt.at(1); let sat = pt.at(2)
    circle(x0+8+px*(x1 - x0 - 18), y1 - 8 - py * (y1 - y0 - 20), 2.3, fill: if sat==10 {white} else {ink}, stroke: st(ink,0.4pt))
  }
  for i in range(4) { txt(x0+8+i*(x1 - x0 - 20)/3, y1+10, str(i*0.5), size: (fs - 1pt)) }
}
txt(350, 155, [压力 $overline(p)$，kb], size: fs)
txt(15, 80, [体应变 $times 10^{-4}$], size: fs, angle: 90deg)
txt(600, 132, [干燥、饱和], size: (fs - 1pt))

})
