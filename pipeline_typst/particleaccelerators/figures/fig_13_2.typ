// =====================================================================
// 图 13.3  磁谱仪：左为 SPEG 上游分析部分（Birien 与 Saby-Valero 用
//           早期 ZGOUBI 设计），右为 LISE（原子物理与同位素研究）
// 原图：fig_13_2.png（328×79 px，两幅设备布局示意）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(328, 79, wcm: 12)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.2pt, lang: "en")

#context canvas({
  rect(0, 0, 328, 79, fill: white, stroke: none)
  // 左：SPEG 上游分析部分（多个磁铁与束线）
  txt(76, 6, [SPEG], size: 5.5pt)
  // 束线中心
  curve(((6, 44), (40, 44), (70, 38), (110, 26), (150, 24)), stroke: st(ink, 0.6pt))
  // 磁铁块（沿束线）
  for (cx, cy, w, h0) in ((32, 44, 18, 12), (62, 40, 20, 14), (92, 32, 22, 14), (124, 25, 22, 12)) {
    pl(((cx - w / 2, cy - h0 / 2), (cx + w / 2, cy - h0 / 2), (cx + w / 2, cy + h0 / 2), (cx - w / 2, cy + h0 / 2)),
       fill: rgb("#d8d8d8"), stroke: 0.6pt, close: true)
  }
  // 多条轨迹线
  for j in range(0, 3) {
    curve(((6, 41 + j * 3), (40, 41 + j * 3), (70, 35 + j * 3), (110, 22 + j * 2.5), (150, 20 + j * 2.5)),
          stroke: st(rgb("#1f3a8a"), 0.35pt))
  }
  txt(6, 64, [analyseur amont], size: 4pt)
  // 右：LISE 布局（弯曲谱仪 + 探测器）
  txt(240, 6, [LISE], size: 5.5pt)
  curve(((176, 52), (200, 48), (224, 34), (258, 30), (302, 40), (322, 46)), stroke: st(ink, 0.6pt))
  for (cx, cy, w, h0) in ((190, 50, 18, 12), (218, 38, 22, 12), (246, 31, 22, 14), (278, 34, 22, 12), (308, 43, 18, 12)) {
    pl(((cx - w / 2, cy - h0 / 2), (cx + w / 2, cy - h0 / 2), (cx + w / 2, cy + h0 / 2), (cx - w / 2, cy + h0 / 2)),
       fill: rgb("#d8d8d8"), stroke: 0.6pt, close: true)
  }
  for j in range(0, 3) {
    curve(((176, 49 + j * 3), (200, 45 + j * 3), (224, 31 + j * 2.5), (258, 27 + j * 2.5), (302, 37 + j * 2.5), (322, 43 + j * 2.5)),
          stroke: st(rgb("#1f3a8a"), 0.35pt))
  }
  txt(6, 76, [SPEG: LNL-Legnaro], size: 3.6pt)
  txt(176, 76, [LISE: GANIL], size: 3.6pt)
})
