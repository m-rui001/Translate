// 图 2.58 两种下拉网络：单 NMOS 与带使能的三态反相器
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 241 / 753, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(753, 241, wcm: 14)
  bg()
  // 画 NMOS 符号（竖直沟道 + 栅极）
  let nmos(x, y, lab: "PD") = {
    ln(x, y - 22, x, y + 22, lw: 1.1)
    ln(x - 10, y - 16, x - 10, y + 16, lw: 1.0)
    ln(x - 10, y, x - 30, y, lw: 0.9)
    ln(x, y - 22, x + 22, y - 22, lw: 0.9)
    ln(x, y + 22, x + 22, y + 22, lw: 0.9)
    txt(x + 38, y + 16, lab, px: 19)
  }
  // —— 左：单 NMOS ——
  txt(28, 40, [VDD], px: 20, style: "italic")
  ln(70, 32, 250, 32, lw: 0.9)
  txt(28, 176, [Ground], px: 20, style: "italic")
  ln(70, 170, 250, 170, lw: 0.9)
  ln(190, 32, 190, 108, lw: 0.9)
  nmos(190, 130, lab: "PD")
  ln(190, 152, 190, 170, lw: 0.9)
  ln(212, 108, 250, 108, lw: 0.9)
  txt(256, 108, [A], px: 20)
  txt(95, 130, [Input], px: 20)
  // 输入连线到栅极
  arr(0, 130, 160, 130, lw: 0.9, scale: 0.3)
  // —— 右：带使能的两级 AND + NMOS ——
  txt(430, 40, [VDD], px: 20, style: "italic")
  ln(472, 32, 700, 32, lw: 0.9)
  txt(430, 176, [Ground], px: 20, style: "italic")
  ln(472, 170, 700, 170, lw: 0.9)
  // 两个 AND 方框
  rect(530, 48, 596, 88, fill: white, stroke: ink, lw: 0.9)
  txt(563, 68, [&], px: 24)
  rect(530, 104, 596, 144, fill: white, stroke: ink, lw: 0.9)
  txt(563, 124, [&], px: 24)
  // 输入 f / enable / f-bar
  txt(500, 62, $f$, px: 20, style: "italic")
  arr(506, 68, 528, 68, lw: 0.8, scale: 0.3)
  txt(478, 96, [enable], px: 18)
  ln(522, 96, 522, 68, lw: 0.8)
  ln(522, 96, 522, 124, lw: 0.8)
  arr(522, 68, 528, 68, lw: 0.8, scale: 0.3)
  arr(522, 124, 528, 124, lw: 0.8, scale: 0.3)
  txt(492, 138, $overline(f)$, px: 20)
  arr(506, 124, 528, 124, lw: 0.8, scale: 0.3)
  // 两个 NMOS 串联
  nmos(640, 78, lab: "")
  nmos(640, 138, lab: "PD")
  ln(640, 32, 640, 56, lw: 0.9)
  ln(640, 100, 640, 116, lw: 0.9)
  ln(640, 160, 640, 170, lw: 0.9)
  arr(596, 68, 610, 68, lw: 0.8, scale: 0.3)
  ln(610, 68, 610, 78, lw: 0.8)
  ln(610, 78, 618, 78, lw: 0.8)
  arr(596, 124, 610, 124, lw: 0.8, scale: 0.3)
  ln(610, 124, 610, 138, lw: 0.8)
  ln(610, 138, 618, 138, lw: 0.8)
  ln(662, 78, 720, 78, lw: 0.9)
  txt(726, 78, [A], px: 20)
  // 底部说明
  txt(30, 216, [Input='0' → A disconnected], px: 20, anchor: "west")
  txt(430, 216, [enable='0' → A disconnected], px: 19, anchor: "west")
})
