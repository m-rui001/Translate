// =====================================================================
// 图 5.16 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-16.png（645×971）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 645
#let H = 971
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井水位与气压、潮汐的四联长序列（潮汐分析预处理）
let names = ([原始水位], [气压], [潮汐势], [残差])
for k in range(4) {
  let y0 = 20 + k*238
  rect(55, y0, 630, y0+205, stroke: st(ink,0.5pt))
  txt(342, y0 - 8, names.at(k), size: fs)
  let pts = ()
  for i in range(70) {
    let t = i/69
    let v = 0.5 + 0.28*calc.sin(t*38) + 0.08*calc.sin(t*110) - k*0.08
    pts.push((65 + t*555, y0 + 190 - v*170))
  }
  curve(pts, stroke: st(if k == 3 {dred} else {dblue}, 0.6pt))
}
txt(342, 965, [时间（天）], size: fs)

})
