// =====================================================================
// 图 12.7  E×B 四极双透镜（QF-QD）终聚焦二阶消色差透镜原理图
// 原图：fig_12_6.png（256×79 px）：OBJET（左）→ 斜板 → QF/QD → IMAGE（右）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 79, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 79, fill: white, stroke: none)
  // 光轴（点划线）
  ln((10, 40), (248, 40), stroke: st(ink, 0.6pt, dash: "dashed"))
  // 物点与像点
  circle(16, 40, 3, fill: rgb("#c02020"), stroke: none)
  circle(238, 40, 3, fill: rgb("#c02020"), stroke: none)
  txt(4, 40, [OBJET], size: 5pt, angle: -90deg)
  txt(248, 40, [像点], size: 5pt, angle: -90deg)
  // 两片斜放的电极板（E×B 透镜）
  for kk in (0, 1) {
    let xa = 70 + kk * 12
    pl(((xa, 16), (xa + 8, 14), (xa + 14, 64), (xa + 6, 66)), fill: white, stroke: st(ink, 0.7pt), close: true)
  }
  // 红色光线：物→板→QF→QD→像
  let ray(up) = {
    let sy = 40 - up * 1
    curve(((16, 40), (50, 40 - up * 8 * 0.2), (70, 40 - up * 7), (83, 40 - up * 9), (100, 40 - up * 12),
           (140, 40 - up * 10), (160, 40 - up * 9)), stroke: st(rgb("#d03020"), 0.7pt))
    curve(((160, 40 - up * 9), (175, 40 - up * 8), (200, 40 - up * 4), (238, 40)), stroke: st(rgb("#d03020"), 0.7pt))
  }
  ray(1)
  ray(-1)
  // QF 与 QD（蓝色矩形）
  rect(158, 6, 180, 72, fill: white, stroke: st(rgb("#2a3fd0"), 1.2pt))
  rect(188, 6, 204, 72, fill: white, stroke: st(rgb("#2a3fd0"), 1.2pt))
  txt(169, 2, [QF], size: 5.5pt)
  txt(196, 2, [QD], size: 5.5pt)
  // 光线在 QD 后收敛（红线交叉）
  ln((238, 27), (238, 53), stroke: st(ink, 0.6pt))
})
