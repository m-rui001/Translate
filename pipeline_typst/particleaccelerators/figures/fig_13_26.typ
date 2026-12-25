// =====================================================================
// 图 13.26  ZGOUBI 输出：MCOBJET 随机抽样参数
// 原图：fig_13_26.png（1264×632 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1264, 632, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1264, 632, fill: white, stroke: none)
  mono(0, 4, (
    "'MCOBJET'  2335.",
    "! Reference rigidity. 2",
    "!   Distribution on a grid. 10000",
    "!   Numger  of  particles. 1   1   1   1   1   1",
    "!   Uniform distributions, 0.   0.   0.   0.   0.   1.",
    "!   Central  values  of  bins. 1   1   1   1   1   5",
    "!   Number  of  bins  in  momentum. 0.   0.   0.   0.   0.   .001",
    "!   Relative spacing (Brho/BORO) between  momentum  bins. 0.   50.e-3",
    "0.  50.e-3 0.  0.",
    "!   Width  of  bins. 1.   1.   1.   1.   1.   1.",
    "!   Sorting cut-offs (unused). 9   9.   9.   9.   9.",
    "!   For p(D) (unused). 186387  548728 472874",
    "!   Seeds.",
  ), size: 10.02pt, lh: 43.0)
})
