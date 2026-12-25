// 图 3.13 流水线/多级 A/D 转换（Stage 1..k 与对齐合并）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 313 / 709, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(709, 313, wcm: 14)
  bg()
  // 三个流水级方框
  box(60, 20, 205, 112, [Stage 1\n$B_1$ Bits], px: 21)
  box(290, 20, 440, 112, [Stage 2\n$B_2$ Bits], px: 21)
  box(520, 20, 680, 112, [Stage k\n$B_k$ Bits], px: 21)
  // 输入与级间残差
  txt(20, 62, $V_"in"$, px: 23)
  arr(32, 64, 58, 64, lw: 0.9, scale: 0.35)
  txt(235, 58, $V_"res1"$, px: 22)
  arr(205, 64, 288, 64, lw: 0.9, scale: 0.35)
  txt(460, 58, $V_"res2"$, px: 22)
  arr(440, 64, 518, 64, lw: 0.9, scale: 0.35)
  // 虚线省略
  ln(682, 64, 700, 64, lw: 0.8, dash: (4pt, 2pt))
  // 数字输出位标注
  txt(110, 138, [MSB ...], px: 20)
  txt(600, 138, [... LSB], px: 20)
  // Align and Combine Data 方框
  box(90, 168, 620, 214, [Align and Combine Data], px: 22)
  // 从各 Stage 落下的位线
  for x in (130, 360, 600) {
    arr(x, 112, x, 166, lw: 0.8, scale: 0.3)
  }
  // 底部输出
  txt(350, 258, [Digital Output $(B_1 + B_2 + ... + B_k)$ Bits], px: 21)
})
