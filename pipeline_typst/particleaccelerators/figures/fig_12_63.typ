// =====================================================================
// 图 12.64  zgoubi.res 自旋输出片段（初始/当前坐标与旋转角）
// 原图：fig_12_63.png（352×128 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(352, 128, wcm: 12)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 352, 128, fill: white, stroke: none)
  mono(0, 4, (
    "                 INITIAL COORDINATES          CURRENT COORDINATES      ROTATION",
    "                                                                          ANGLE",
    "254: o 1  1.000 0.000 0.000 1.000   0.866025 -0.5000 -0.000 1.000  1.6849 30.000 90.000 90.000 1",
    "342: o 1  1.000 0.000 0.000 1.000   0.866025 -0.5000 -0.000 1.000  1.6849 30.000 90.000 90.000 1",
    "424: o 1  1.000 0.000 0.000 1.000   0.866025 -0.5000 -0.000 1.000  1.6849 30.000 90.000 90.000 1",
    "506: o 1  1.000 0.000 0.000 1.000   0.866025 -0.5000 -0.000 1.000  1.6849 30.000 90.000 90.000 1",
  ), size: 5.40pt, lh: 19.0)
})
