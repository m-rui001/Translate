// =====================================================================
// 图 12.20  低能（~150 keV）束流线：光电枪 → VW → HW → 螺线管 → CEBAF
// 原图：fig_12_19.png（1358×410 px）束线示意
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1358, 410, wcm: 16.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#context canvas({
  rect(0, 0, 1358, 410, fill: white, stroke: none)
  // 束流路径：从（100,300）斜上到（700,160）再水平到（1330,160）
  let path = ((60, 300), (220, 280), (420, 220), (600, 165), (760, 150), (1320, 150))
  // 管道（灰色双线）
  pl(path, stroke: st(rgb("#777777"), 16pt))
  pl(path, stroke: st(rgb("#e8e8e8"), 12pt))
  // 中心束线（绿色）
  pl(path, stroke: st(rgb("#1a8a3a"), 1.4pt))

  // 光电枪
  rect(40, 270, 120, 330, fill: rgb("#c05050"), stroke: st(ink, 0.8pt))
  txt(80, 352, [光阴极电子枪], size: 10pt)
  txt(80, 372, [(~150 keV)], size: 9pt)

  // VW（竖直维恩滤光片）
  rect(300, 230, 360, 290, fill: rgb("#b0c8e8"), stroke: st(ink, 0.8pt))
  txt(330, 312, [VW], size: 11pt)
  txt(330, 332, [(垂直)], size: 8pt)

  // HW（水平维恩滤光片）
  rect(470, 195, 530, 255, fill: rgb("#b0c8e8"), stroke: st(ink, 0.8pt))
  txt(500, 275, [HW], size: 11pt)
  txt(500, 295, [(水平)], size: 8pt)

  // 螺线管 SS（多个）
  for i in range(0, 4) {
    let xa = 590 + i * 55
    rect(xa, 130, xa + 34, 200, fill: rgb("#d0c090"), stroke: st(ink, 0.8pt))
    txt(xa + 17, 228 + (if calc.even(i) { 0 } else { 22 }), [SS], size: 9pt)
  }
  // 弯转磁铁/诊断
  for i in range(0, 3) {
    let xa = 830 + i * 80
    rect(xa, 120, xa + 50, 180, fill: rgb("#b8b8b8"), stroke: st(ink, 0.8pt))
  }
  // CEBAF 标注
  rect(1120, 100, 1280, 200, fill: rgb("#d8e8d8"), stroke: st(ink, 1pt))
  txt(1200, 150, [CEBAF], size: 16pt, weight: "bold")
  txt(1200, 230, [注入器], size: 10pt)
  // 标题
  txt(680, 32, [低能 (~150 keV) 束流线], size: 14pt)
})
