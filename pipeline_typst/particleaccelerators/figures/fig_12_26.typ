// =====================================================================
// 图 12.27  MCOBJET 输入数据（等宽文本，80 个粒子、高斯密度、3 个随机种子）
// 原图：fig_12_26.png（1336×328 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1336, 328, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1336, 328, fill: white, stroke: none)
  // 左栏文本与右侧注释列
  let left = (
    "'MCOBJET'", "1000.", "3", "80", "2 2 2 2 2 2", "0. 0. 0. 0. 0. 1.",
    "-1.435 3.00933    .05E-6  3", "-6.129 44.3186    1.E-6   3",
    "0.     1.          1.E-96 3", "323456 134567 545679",
  )
  let right = (
    "", "! 参考刚度.", "", "! 80 粒子 defined here.",
    "! All six 坐标 are sorted 在 随机 内 a Gaussian 密度.",
    "! 参考坐标, 在 开始 的  structure, including D=1.",
    "! α_Y; β_Y; ε_Y/π; 截止.",
    "! α_Z; β_Z; ε_Z/π; 截止.",
    "! α_l; β_l; ε_l/π; 截止.",
    "! Three seeds used 由  随机 数目 generator.",
  )
  for i in range(0, left.len()) {
    mono(4, 6 + i * 31, (left.at(i),), size: 10pt, lh: 31)
    if right.at(i) != "" { mono(720, 6 + i * 31, (right.at(i),), size: 10pt, lh: 31) }
  }
})
