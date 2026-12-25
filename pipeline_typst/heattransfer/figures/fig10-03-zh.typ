// =====================================================================
// 图 10.3 —— 镜面反射、真实表面反射与漫辐射
// 原图：figures/fig10-03-zh.png（1745×773）
// 说明：三幅示意分别对应理想镜面反射、介于漫反射与镜面反射之间的
//       真实表面、以及与入射角 θ 无关的漫辐射。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1745
#let H = 773
#let wcm = 15.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

// 地表、法线与法线标记
#let ground(x0, x1, y) = {
  pl(((x0, y), (x1, y)), stroke: st(ink, 1.6pt))
  for x in range(x0 + 2, x1, step: 10) {
    pl(((x, y), (x - 8, y + 12)), stroke: st(ink, 0.7pt))
  }
}
#let normal(x, y0, y1) = {
  pl(((x, y0), (x, y1)), stroke: st(ink, 1.2pt, dash: (8pt, 5pt)))
  txt(x + 22, y0 + 10, [$ell$], size: 8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：镜面反射 =================
  ground(10, 420, 470)
  normal(205, 160, 590)
  // 入射射线（左上 → 表面）
  arr((75, 105), (205, 470), t: 2.0pt, scale: 0.8)
  txt(220, 55, [入射热射线], size: 8pt, anchor: "west")
  pl(((210, 65), (120, 95)), stroke: st(ink, 0.9pt))
  // 反射射线（与法线对称）
  arr((205, 470), (345, 225), t: 2.0pt, scale: 0.8)
  // 入射角与反射角标记 θ
  pl(((110, 420), (160, 470)), stroke: st(ink, 0.9pt))
  txt(200, 305, [$theta$], size: 8pt)
  txt(300, 300, [$theta$], size: 8pt)
  // 角度小弧
  for (x, y, d) in ((150, 295, 1), (245, 295, -1)) {
    pl(((x, y + 25), (x + 14 * d, y + 8), (x + 10 * d, y - 8)), stroke: st(ink, 0.7pt))
  }
  txt(205, 655, [入射射线的镜面反射], size: 9pt)

  // ================= 中：真实表面（介于漫反射与镜面反射之间） =================
  ground(470, 850, 470)
  normal(630, 180, 590)
  arr((490, 110), (630, 470), t: 2.0pt, scale: 0.8)
  // 入射角 θ
  txt(555, 180, [$theta$], size: 8pt)
  // 反射方向扇形（偏向镜面方向但有一定展宽）
  for (dx, dy) in ((95, -235), (65, -265), (90, -290), (110, -310), (135, -270), (55, -235)) {
    arr((630, 470), (630 + dx, 470 + dy), t: 1.3pt, scale: 0.55)
  }
  txt(630, 655, [介于漫反射与镜面反射之间], size: 8.6pt)
  txt(630, 705, [的反射（真实表面）], size: 8.6pt)

  // ================= 右：漫辐射 =================
  ground(990, 1320, 470)
  normal(1240, 170, 590)
  // 入射射线
  arr((1080, 100), (1240, 470), t: 2.0pt, scale: 0.8)
  txt(1330, 75, [$theta$], size: 8pt)
  pl(((1170, 75), (1240, 75)), stroke: st(ink, 0.9pt))
  // 各方向出射射线（与入射角无关）
  for (dx, dy) in ((-150, -90), (-130, -230), (-80, -300), (-20, -350), (35, -330),
    (85, -290), (130, -260), (175, -200), (160, -120), (120, -60), (30, -170)) {
    arr((1240, 470), (1240 + dx, 470 + dy), t: 1.3pt, scale: 0.55)
  }
  txt(1240, 655, [漫辐射：出射方向与], size: 8.6pt)
  txt(1240, 705, [入射射线角度 $theta$ 无关], size: 8.6pt)
})
