// =====================================================================
//  图 ch10_fig10 —— 原位光学显微–光谱实验装置示意：明场照明、UV LED 激发、
//  TiO2 样品与 HAuCl4 溶液、显微物镜、可旋转反射镜、光谱仪与相机
//  原图：figures/ch10_fig10.png（685×539），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 539, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 539 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wc = rgb("#222222")
#let ybeaml = rgb(250, 240, 150, 150)
#let pbeam = rgb(170, 140, 200, 150)
#let rbeam = rgb(240, 200, 200, 160)
#let lensc = rgb("#cfe8e8")

#context canvas({
  draw.rect(P(0, 0), P(W, 539), fill: white, stroke: none)

  // ================= 光源与照明光路 =================
  // 明场灯泡
  circle(350, 15, 18, fill: rgb("#f2d020"), stroke: st(wc, 1.4pt))
  draw.line(P(340, 5), P(360, 25), stroke: st(wc, 2.0pt))
  draw.line(P(360, 5), P(340, 25), stroke: st(wc, 2.0pt))
  txt(108, 14, [明场照明], size: 15pt)

  // 黄色光束（上锥 + 竖直柱 + 下锥）
  pl(((334, 32), (366, 32), (372, 80), (370, 300), (330, 300), (328, 80)), fill: rgb(250, 240, 150, 120), stroke: none, close: true)
  // 透镜 1（横向椭圆）
  ellipse(365, 80, 46, 7, fill: lensc, stroke: st(rgb("#3f8f8f"), 2.0pt))
  draw.line(P(310, 80), P(320, 72), stroke: st(rgb("#3f8f8f"), 1.6pt, dash: "dashed"))
  draw.line(P(410, 76), P(420, 82), stroke: st(rgb("#3f8f8f"), 1.6pt, dash: "dashed"))

  // UV LED 及紫色光锥
  circle(404, 140, 10, fill: rgb("#5a2f9a"), stroke: st(wc, 1.2pt))
  draw.line(P(397, 133), P(411, 147), stroke: st(wc, 1.6pt))
  draw.line(P(411, 133), P(397, 147), stroke: st(wc, 1.6pt))
  pl(((404, 145), (410, 140), (260, 238), (416, 222), (420, 238), (416, 165)), fill: pbeam, stroke: none, close: true)
  ln((510, 78), (414, 134), stroke: st(wc, 0.8pt))
  txt(596, 58, [紫外 LED], size: 14pt, anchor: "west")
  ln((508, 162), (424, 198), stroke: st(wc, 0.8pt))
  txt(480, 158, [HAuCl₄ 溶液], size: 14pt, anchor: "west")

  // ================= 样品台 =================
  // 样品台（灰色横板）
  draw.rect(P(220, 236), P(440, 252), fill: rgb("#a6a6a6"), stroke: st(wc, 0.8pt))
  // HAuCl4 液层（半透明浅黄/紫）
  pl(((240, 236), (250, 196), (416, 200), (420, 236)), fill: rgb(230, 225, 190, 180), stroke: st(rgb("#8a8a8a"), 0.8pt), close: true)
  // TiO2 结构（青色细线与平台）
  ln((272, 192), (272, 236), stroke: st(rgb("#3fa3b8"), 3.0pt))
  ln((276, 218), (420, 218), stroke: st(rgb("#3fa3b8"), 2.4pt))
  ln((276, 226), (420, 226), stroke: st(rgb("#e0b040"), 2.4pt))
  // 标注
  txt(0, 112, [样品带], size: 14pt, anchor: "west")
  txt(0, 136, [TiO₂ 结构], size: 14pt, anchor: "west")
  ln((160, 134), (272, 198), stroke: st(wc, 0.8pt))

  // 坐标轴
  arr((470, 232), (470, 180), col: wc, t: 1.6pt, scale: 0.35)
  txt(482, 190, [z], size: 15pt)
  arr((470, 232), (438, 248), col: wc, t: 1.6pt, scale: 0.35)
  txt(450, 262, [y], size: 15pt)
  arr((470, 232), (530, 232), col: wc, t: 1.6pt, scale: 0.35)
  txt(532, 240, [x], size: 15pt)
  ln((440, 250), (512, 304), stroke: st(wc, 0.8pt))
  txt(480, 308, [平移台], size: 14pt, anchor: "west")

  // ================= 显微物镜 =================
  // 上方圆弧
  draw.arc(P(322, 286), start: 0deg, stop: 180deg, radius: 40 * u, stroke: st(wc, 1.4pt), fill: rgb("#d9d9d9"))
  ln((282, 286), (362, 286), stroke: st(wc, 1.4pt))
  // 物镜本体（上窄下宽的深灰体）
  pl(((282, 290), (362, 290), (368, 332), (376, 344), (270, 344), (278, 332)), fill: rgb("#9a9a9a"), stroke: st(wc, 1.2pt), close: true)
  // 底座（宽灰板，带渐变示意）
  draw.rect(P(248, 344), P(430, 368), fill: rgb("#bfbfbf"), stroke: st(wc, 1.2pt))
  draw.arc(P(316, 344), start: 0deg, stop: 180deg, radius: 28 * u, stroke: st(rgb("#3fa3b8"), 2.0pt))
  ln((0, 232), (250, 270), stroke: st(wc, 0.8pt))
  txt(0, 242, [显微镜光路], size: 14pt, anchor: "west")

  // ================= 下方光路与反射镜 =================
  // 物镜 → 反射镜的粉色光锥
  pl(((314, 370), (336, 370), (398, 440), (368, 456)), fill: rbeam, stroke: none, close: true)
  // 可旋转反射镜（青色斜线）
  draw.line(P(342, 386), P(382, 440), stroke: st(rgb("#3fa3b8"), 4.0pt))
  ln((148, 352), (340, 406), stroke: st(wc, 0.8pt))
  txt(0, 352, [可旋转反射镜], size: 14pt, anchor: "west")
  // 反射到光谱仪的粉色光带
  pl(((360, 392), (380, 420), (450, 418), (450, 398)), fill: rbeam, stroke: none, close: true)
  // 光阑/狭缝（两条黑色竖条）
  draw.line(P(430, 380), P(430, 405), stroke: st(wc, 3.2pt))
  draw.line(P(430, 420), P(430, 448), stroke: st(wc, 3.2pt))
  // 光谱仪
  draw.rect(P(470, 404), P(488, 428), fill: rgb("#9a9a9a"), stroke: st(wc, 1.2pt))
  draw.rect(P(488, 382), P(602, 438), fill: rgb("#bfbfbf"), stroke: st(wc, 1.2pt))
  txt(540, 468, [光谱仪], size: 14pt)

  // ================= 相机 =================
  draw.rect(P(296, 470), P(374, 528), fill: rgb("#dddddd"), stroke: st(wc, 1.6pt))
  draw.rect(P(300, 478), P(364, 520), fill: rgb("#c9c9c9"), stroke: st(wc, 1.0pt))
  draw.rect(P(310, 492), P(352, 516), fill: rgb("#e89aa0"), stroke: st(wc, 0.8pt))
  circle(362, 508, 4, fill: rgb("#9a9a9a"), stroke: st(wc, 0.8pt))
  ln((142, 482), (292, 510), stroke: st(wc, 0.8pt))
  txt(0, 486, [相机], size: 14pt, anchor: "west")
})
