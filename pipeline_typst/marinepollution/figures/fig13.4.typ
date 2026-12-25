// =====================================================================
// 图 13.4 —— PFAS（全氟和多氟烷基物质）家族分类树
// 原图：figures/fig13.4.jpg（794×584 px，书内中文版）
// 左侧 PFASs (CnF2n+1-R) 分出四条支线：全氟烷基酸（PFAA，含羧酸、
// 磺酸、膦酸、PFPiAs、PFECAs/PFESAs）、基于 PASF 物质、全氟乙酸前体
// （基于含氟调聚物）、含氟聚合物与全氟聚醚。连线用贝塞尔曲线。
// 全部用 CeTZ 手绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let px-w = 794
#let px-h = 584
#let u = W / px-w
#let P(x, y) = ((x * u) * 1cm, -(y * u) * 1cm)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let c-ink = rgb("#222222")

#let t(x, y, body, sz: 7.2pt, weight: "regular") = draw.content(P(x, y), anchor: "center",
  text(size: sz, fill: c-ink, weight: weight, body))
// 平滑贝塞尔连接线
#let curve(x1, y1, x2, y2) = draw.bezier(P(x1, y1),
  (rel: (18, 0)), (rel: (0, (y2 - y1) * 0.5)), P(x2, y2),
  stroke: (paint: c-ink, thickness: 0.7pt))

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // 根节点
  t(55, 405, [PFASs], sz: 9pt, weight: "bold")
  t(55, 420, [(C#sub[n]F#sub[2n+1]-R)], sz: 8pt)

  // 一级分支
  t(175, 286, [全氟烷基酸(PFAA)], sz: 8pt)
  t(175, 302, [(C#sub[n]F#sub[2n+1]-R)], sz: 7.5pt)
  curve(95, 390, 120, 290)
  curve(120, 290, 220, 300)

  t(265, 512, [基于PASF物质], sz: 8pt)
  t(265, 527, [(C#sub[n]F#sub[2n+1]-SO#sub[2]-R)], sz: 7.5pt)
  curve(95, 425, 150, 500)
  curve(150, 500, 215, 520)

  t(250, 560, [全氟乙酸前体], sz: 8pt)
  curve(95, 445, 170, 555)

  // ---- PFAA 子类 ----
  t(330, 145, [全氟羧酸], sz: 8pt)
  t(330, 160, [(C#sub[n]F#sub[2n+1]-COOH)], sz: 7pt)
  t(430, 70, [PFBA(n=4), PFPeA(n=5), 全氟己酸(n=6)], sz: 6.8pt)
  t(430, 86, [PFHpA(n=7), 全氟辛酸(n=8), PFNA(n=9)], sz: 6.8pt)
  t(430, 102, [PFDA(n=10), PFUnA(n=11), PFDoA(n=12)], sz: 6.8pt)
  t(430, 118, [PFTrA(n=13), PFTeA(n=14)], sz: 6.8pt)
  curve(235, 292, 300, 165)
  curve(300, 165, 355, 152)

  t(310, 248, [全氟磺酸], sz: 8pt)
  t(310, 263, [(C#sub[n]F#sub[2n+1]-SO#sub[3]H)], sz: 7pt)
  t(420, 230, [PFBS(n=4), 全氟己烷磺酸(n=6)], sz: 6.8pt)
  t(420, 246, [全氟辛烷磺酸(n=8), PFDS(n=10)], sz: 6.8pt)
  curve(220, 300, 275, 255)

  t(310, 330, [全氟膦酸], sz: 8pt)
  t(310, 345, [(C#sub[n]F#sub[2n+1]-PO#sub[3]H#sub[2])], sz: 7pt)
  t(430, 320, [PFBPA(n=4), 全氟己烷膦酸(n=6)], sz: 6.8pt)
  t(430, 336, [PFOPA(n=8), PFDPA(n=10)], sz: 6.8pt)
  curve(235, 320, 275, 335)

  t(330, 400, [PFPiAs], sz: 8pt)
  t(330, 415, [(C#sub[n]F#sub[2n+1]-PO#sub[2]H-C#sub[m]F#sub[2m+1])], sz: 7pt)
  t(470, 392, [C4/C4 PFPiA (n,m=4)], sz: 6.8pt)
  t(470, 408, [C6/C6 (n,m=6)], sz: 6.8pt)
  t(470, 424, [C8/C8 (n,m=8)], sz: 6.8pt)
  curve(235, 340, 300, 405)

  t(330, 470, [PFECAs 和 PFESAs], sz: 8pt)
  t(330, 485, [(C#sub[n]F#sub[2n+1]-O-C#sub[m]F#sub[2m+1]-R)], sz: 7pt)
  t(480, 462, [ADONA, GenX, EEA, F-53B], sz: 6.8pt)
  curve(235, 365, 300, 475)

  // 二级连接
  curve(175, 295, 175, 145)
  curve(175, 295, 175, 248)
  curve(175, 295, 175, 330)
  curve(175, 295, 220, 400)
  curve(175, 295, 230, 470)

  // ---- 基于 PASF 物质子类 ----
  t(465, 530, [MeFBSA, MeFOSA, EtFBSA, EtFOSA], sz: 6.8pt)
  t(465, 546, [MeFBSE, MeFOSE, EtFBSE, EtFOSE], sz: 6.8pt)
  t(465, 562, [8:2 diPAP], sz: 6.8pt)
  curve(330, 512, 380, 538)

  // ---- 含氟调聚物子类 ----
  t(265, 600, [基于含氟调聚物物质], sz: 8pt)
  t(265, 615, [(C#sub[n]F#sub[2n+1]-C#sub[2]H#sub[4]-R)], sz: 7pt)
  curve(240, 560, 250, 592)
  t(480, 585, [4:2 FTOH, 6:2 FTOH, 8:2 FTOH], sz: 6.8pt)
  t(480, 601, [10:2 FTOH, 12:2 FTOH], sz: 6.8pt)
  t(480, 617, [6:2 diPAP, 8:2 diPAP, 10:2 diPAP], sz: 6.8pt)
  curve(330, 605, 380, 596)

  // ---- 底部：含氟聚合物 ----
  t(445, 650, [含氟聚合物], sz: 8pt)
  curve(280, 620, 380, 655)
  t(585, 642, [PTFE, PVDF, FEP, PFA], sz: 6.8pt)
  curve(500, 652, 535, 648)

  t(680, 570, [全氟聚醚(PFPE)], sz: 8pt)
  curve(360, 500, 660, 566)
})
