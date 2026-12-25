// =====================================================================
// 图 12.6  磁-静电组合四极透镜原理图（电极尖与磁极尖相差 45°）
// 原图：fig_12_5.png（170×162 px）：四极极尖、双曲极面、E 与 B 场线。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(170, 162, wcm: 7)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.2pt, lang: "en")

#context canvas({
  rect(0, 0, 170, 162, fill: white, stroke: none)
  let cx = 85
  let cy = 81
  // 虚线坐标轴（水平、竖直）与对角线
  ln((4, cy), (166, cy), stroke: st(ink, 0.7pt, dash: "dashed"))
  ln((cx, 4), (cx, 158), stroke: st(ink, 0.7pt, dash: "dashed"))
  ln((4, 4), (166, 158), stroke: st(ink, 0.6pt, dash: "dashed"))
  ln((166, 4), (4, 158), stroke: st(ink, 0.6pt, dash: "dashed"))

  // 四个极尖（圆）与极面（弯曲虚线）
  for (px, py) in ((cx, 14), (152, cy), (cx, 148), (18, cy)) {
    circle(px, py, 7, fill: rgb("#d0d0d0"), stroke: st(ink, 1pt))
    ln((px, py), (px + (if px == cx { 0 } else if px > cx { -1 } else { 1 }) * 14, py + (if py == cy { 0 } else if py > cy { -14 } else { 14 })), stroke: 1pt)
  }
  // 双曲极面曲线（四支）
  curve(((40, 22), (52, 42), (62, 56), (66, 65)), stroke: st(ink, 1pt, dash: "densely-dotted"))
  curve(((130, 22), (118, 42), (108, 56), (104, 65)), stroke: st(ink, 1pt, dash: "densely-dotted"))
  curve(((40, 140), (52, 120), (62, 106), (66, 97)), stroke: st(ink, 1pt, dash: "densely-dotted"))
  curve(((130, 140), (118, 120), (108, 106), (104, 97)), stroke: st(ink, 1pt, dash: "densely-dotted"))
  // 极面内侧对称双曲线（磁场/电场等势面）
  curve(((22, 34), (44, 44), (56, 62), (60, 76)), stroke: st(ink, 0.6pt, dash: "dashed"))
  curve(((148, 34), (126, 44), (114, 62), (110, 76)), stroke: st(ink, 0.6pt, dash: "dashed"))
  curve(((22, 128), (44, 118), (56, 100), (60, 86)), stroke: st(ink, 0.6pt, dash: "dashed"))
  curve(((148, 128), (126, 118), (114, 100), (110, 86)), stroke: st(ink, 0.6pt, dash: "dashed"))

  // 标签 N/S 与场符号 B/E
  txt(48, 26, [N], size: 12pt)
  txt(126, 26, [S], size: 12pt)
  txt(48, 140, [S], size: 12pt)  
  txt(126, 140, [N], size: 12pt)
  txt(66, 66, [B], size: 12pt)
  txt(84, 108, [E], size: 12pt)
})
