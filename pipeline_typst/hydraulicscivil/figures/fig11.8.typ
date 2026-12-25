// =====================================================================
// 图 11.8 —— 局部损失系数：弯头、阀门、扩张、收缩
// 原图：figures/fig11.8.png（1087×1049，顶部残留上一图已裁去 95px）
// 四个面板以田字格排布；红点划线为 EGL，绿虚线为 HGL。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1087
#let Y0 = 95
#let H = 954
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#d61a1a")
#let green = rgb("#20a020")
#let dash-pat = (7pt, 4pt)
#let ddot = (8pt, 3pt, 1pt, 3pt)

// 坐标转换（裁去顶部 Y0）
#let Q(x, y) = P(x, y - Y0)

// 圈号
#let circ(cx, cy, n) = {
  draw.circle(Q(cx, cy), radius: 14 * u, stroke: st(ink, 1.2pt), fill: white)
  txt(cx, cy - Y0, str(n), size: 10pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 田字格分隔线
  draw.line(Q(0, 565), Q(1087, 565), stroke: st(ink, 1.8pt))
  draw.line(Q(545, 0), Q(545, 1049), stroke: st(ink, 1.8pt))

  // ---------------- 左上：弯头 ----------------
  txt(280, 175 - Y0, [弯曲损失系数 $K_B$], size: 9.5pt)
  txt(280, 210 - Y0, [弯曲损失 $Δ e_B = K_B v^2 / (2 g)$], size: 10pt)
  draw.line(Q(70, 245), Q(425, 355), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(Q(70, 285), Q(270, 350), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(Q(270, 350), Q(270, 385), stroke: st(green, 1.5pt))
  draw.line(Q(270, 385), Q(425, 405), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(Q(270, 225), Q(270, 495), stroke: st(ink, 1.2pt, dash: dash-pat))
  // 损失括号与标注
  draw.line(Q(252, 292), Q(270, 280), stroke: st(ink, 1.2pt))
  draw.line(Q(252, 322), Q(270, 310), stroke: st(ink, 1.2pt))
  txt(330, 305 - Y0, [$K_B v^2 / (2 g)$], size: 10pt)
  // 管道
  draw.line(Q(70, 365), Q(270, 465), stroke: st(ink, 2.0pt))
  draw.line(Q(270, 475), Q(430, 505), stroke: st(ink, 2.0pt))

  // ---------------- 右上：阀门 ----------------
  txt(815, 175 - Y0, [阀门损失系数$K_V$], size: 9.5pt)
  txt(820, 210 - Y0, [阀门损失 $Δ e_V = K_V v^2 / (2 g)$], size: 10pt)
  draw.line(Q(635, 245), Q(1010, 370), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(Q(635, 290), Q(835, 350), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(Q(835, 350), Q(835, 385), stroke: st(green, 1.5pt))
  draw.line(Q(835, 385), Q(1010, 405), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(Q(835, 270), Q(835, 500), stroke: st(ink, 1.2pt, dash: dash-pat))
  draw.line(Q(817, 292), Q(835, 280), stroke: st(ink, 1.2pt))
  draw.line(Q(817, 322), Q(835, 310), stroke: st(ink, 1.2pt))
  txt(895, 310 - Y0, [$K_V v^2 / (2 g)$], size: 10pt)
  // 管道与阀门
  draw.line(Q(630, 420), Q(835, 470), stroke: st(ink, 2.0pt))
  draw.line(Q(835, 470), Q(1010, 510), stroke: st(ink, 2.0pt))
  draw.circle(Q(800, 468), radius: 20 * u, fill: white, stroke: st(ink, 1.6pt))
  draw.line(Q(786, 456), Q(814, 480), stroke: st(ink, 1.4pt))

  // ---------------- 左下：扩张 ----------------
  txt(280, 623 - Y0, [损失系数], size: 9.5pt)
  txt(280, 655 - Y0, [扩大 $K_"exp"$], size: 9.5pt)
  txt(250, 705 - Y0, [扩大损失 $Δ e_"exp" = K_"exp" v^2 / (2 g)$], size: 10pt)
  draw.line(Q(70, 755), Q(430, 845), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(Q(70, 790), Q(270, 840), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(Q(270, 840), Q(270, 865), stroke: st(green, 1.5pt))
  draw.line(Q(270, 865), Q(430, 870), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(Q(270, 745), Q(270, 950), stroke: st(ink, 1.2pt, dash: dash-pat))
  txt(355, 830 - Y0, [$K_"exp" v^2 / (2 g)$], size: 10pt)
  // 渐扩管（左细右粗）
  draw.line(Q(70, 910), Q(270, 965), stroke: st(ink, 2.2pt))
  draw.line(Q(270, 975), Q(430, 1020), stroke: st(ink, 5.0pt))
  circ(50, 905, 1)
  circ(450, 1015, 2)

  // ---------------- 右下：收缩 ----------------
  txt(820, 623 - Y0, [损失系数], size: 9.5pt)
  txt(820, 655 - Y0, [收缩 $K_"cons"$], size: 9.5pt)
  txt(810, 705 - Y0, [收缩损失 $Δ e_"cons" = K_"cons" v^2 / (2 g)$], size: 10pt)
  draw.line(Q(635, 770), Q(1010, 865), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(Q(635, 775), Q(835, 840), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(Q(835, 840), Q(835, 875), stroke: st(green, 1.5pt))
  draw.line(Q(835, 875), Q(1010, 910), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(Q(835, 750), Q(835, 965), stroke: st(ink, 1.2pt, dash: dash-pat))
  txt(925, 840 - Y0, [$K_"cons" v^2 / (2 g)$], size: 10pt)
  // 渐缩管（左粗右细）
  draw.line(Q(635, 920), Q(835, 965), stroke: st(ink, 5.0pt))
  draw.line(Q(835, 970), Q(1010, 1020), stroke: st(ink, 2.0pt))
  circ(600, 905, 1)
  circ(1015, 1015, 2)
})
