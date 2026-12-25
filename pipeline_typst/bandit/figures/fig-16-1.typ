// =====================================================================
// 图 16.1 —— 实例最优与极小极大最优的权衡示意
// 原图：figures/fig-16-1.png（598×477，R 风格绘图）
// 横轴 log(n)，纵轴遗憾（0..1 尺度）：橙线 n（线性遗憾）、绿线 √n、
// 蓝线为极小极大最优线（斜率 1/2）、红线为实例最优的起伏曲线，
// 灰色阴影带表示“过度专精”策略必须承受的超额遗憾区域。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 598
#let H = 477
#let WCM = 12.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let corange = rgb("#e5ad38")
#let cred = rgb("#fc4e30")
#let cblue = rgb("#30a1d9")
#let cgreen = rgb("#6c904e")

// 橙线 n：两端为 1，在 x≈0.73 处显著下凹
#let npts = (
  (45, 38), (240, 38), (300, 38), (335, 40), (355, 52), (370, 78),
  (390, 180), (405, 330), (423, 410), (438, 300), (455, 150), (475, 65),
  (495, 42), (520, 38), (580, 38),
)
// 红线：实例最优的周期性起伏
#let rpts = (
  (45, 270), (63, 304), (81, 372), (99, 418), (117, 402), (135, 340),
  (153, 281), (171, 272), (189, 313), (207, 366), (225, 384), (243, 354),
  (261, 302), (279, 268), (297, 272), (315, 300), (333, 322), (351, 317),
  (369, 292), (387, 268), (405, 259), (423, 260), (441, 259), (459, 248),
  (477, 238), (495, 237), (513, 247), (531, 250), (549, 232), (567, 196),
  (581, 162),
)
// 蓝线：极小极大最优（线性下降）
#let bpts = ((44, 458), (581, 258))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 灰色阴影带（y = 137..286）
  rect(44, 137, 581, 286, fill: rgb("#cccccc"), stroke: none)

  // 四条曲线
  draw.line(..bpts.map(p => P(p.at(0), p.at(1))), stroke: st(cblue, 2.2pt))
  draw.line(P(44, 238), P(581, 238), stroke: st(cgreen, 2.2pt))
  draw.catmull(..rpts.map(p => P(p.at(0), p.at(1))), stroke: st(cred, 2.2pt))
  draw.catmull(..npts.map(p => P(p.at(0), p.at(1))), stroke: st(corange, 2.4pt))

  // 坐标框及刻度
  rect(44, 16, 581, 460, fill: none, stroke: st(ink, 1.1pt))
  for (x, lab) in ((44, ""), (178, ""), (312, ""), (447, ""), (581, "")) {
    ln((x, 16), (x, 26), stroke: st(ink, 1pt))
    ln((x, 460), (x, 450), stroke: st(ink, 1pt))
  }
  // 左侧 y 轴刻度标签与坐标轴名称
  txt(14, 38, [$n$], size: 12pt, anchor: "east")
  txt(14, 238, [$sqrt(n)$], size: 12pt, anchor: "east")
  txt(312, 474, [$log(n)$], size: 12pt)
  // 灰度极值标签（左侧裁切于原图边缘，保留可见的 0/1）
  txt(10, 450, [$0$], size: 11pt, anchor: "east")
})
