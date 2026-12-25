// =====================================================================
// 图 2.11 —— 流体微元在速度梯度 du/dx ≠ 0 下的拉伸变形
// 原图：figures/fig2.11.png（507×1055，上部残留前图与正文，裁去 y<715）
// 实线为初始单元 ABCD，虚线为被拉伸后的单元 A'B'C'D'。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 507
#let Y0 = 715
#let H = 1055 - Y0
#let k = kit(W, 1055, wcm: 10.5)
#let (P, ln, txt, u) = (k.P, k.ln, k.txt, k.u)
#let Q(x, y) = P(x, y - Y0)

#set page(width: 10.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 15pt, lang: "zh", region: "cn")

#let dash-pat = (3pt, 3pt)

#context canvas({
  draw.rect(Q(0, Y0), Q(W, 1055), fill: white, stroke: none)

  // 坐标轴
  draw.line(Q(70, 1037), Q(70, 782), stroke: st(ink, 1.3pt),
    mark: (end: "stealth", scale: 1.15, fill: ink))
  draw.line(Q(70, 1037), Q(447, 1037), stroke: st(ink, 1.3pt),
    mark: (end: "stealth", scale: 1.15, fill: ink))
  txt(28, 805 - Y0, [y,v], size: 15pt)
  txt(472, 1032 - Y0, [x,u], size: 15pt)

  // 初始单元 ABCD（实线）
  draw.rect(Q(117, 777), Q(300, 965), stroke: st(ink, 1.0pt))
  // 被拉伸到更宽的单元（虚线，右边从 x=300 拉伸至 x=350）
  draw.line(Q(167, 777), Q(167, 965), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(Q(350, 777), Q(350, 965), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(Q(300, 777), Q(350, 777), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(Q(300, 965), Q(350, 965), stroke: st(ink, 1.0pt, dash: dash-pat))

  // 顶点标注
  txt(158, 758 - Y0, [D → D], size: 15pt)
  txt(320, 758 - Y0, [C → C], size: 15pt)
  txt(140, 985 - Y0, [A → A], size: 15pt)
  txt(338, 985 - Y0, [B → B], size: 15pt)
})
