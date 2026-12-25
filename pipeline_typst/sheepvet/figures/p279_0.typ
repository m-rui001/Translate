// =====================================================================
// p279_0 —— 线虫（Phylum Nematoda）分类系统树（Order / Family）
// 原图：p279_0.jpg（798×969）
// 内容：蓝色方框与深蓝连接线构成的分类树：
//       Phylum NEMATODA → Order STRONGYLIDA [CLADE V]、Order RHABDITIDA [CLADE IV]、
//       Order TRICHOCEPHALIDA [CLADE I]；各目下列出相应科与属。
// 说明：方框位置与连接线按原图像素量取；框体为圆角蓝色填充、白字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 798
#let H = 969
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#let box-blue = rgb("#3f7fe0")
#let line-blue = rgb("#1f4fa0")

// 圆角蓝框 + 白字（lines = ((y, text, size), ...)，文字居中于框内 x 中心）
#let bluebox(x0, y0, x1, y1, lines) = {
  rect(x0, y0, x1, y1, fill: box-blue, stroke: none, radius: 12pt)
  for l in lines {
    txt((x0 + x1) / 2, l.at(0), l.at(1), size: l.at(2), fill: white, weight: "bold")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 连接线（深蓝） ----------------
  // Phylum → 三个目
  draw.line(P(225, 620), P(240, 620), stroke: st(line-blue, 2pt))
  draw.line(P(240, 356), P(240, 903), stroke: st(line-blue, 2pt))
  draw.line(P(240, 356), P(265, 356), stroke: st(line-blue, 2pt))
  draw.line(P(240, 755), P(272, 755), stroke: st(line-blue, 2pt))
  draw.line(P(240, 903), P(272, 903), stroke: st(line-blue, 2pt))
  // Order STRONGYLIDA → 各科
  draw.line(P(455, 356), P(475, 356), stroke: st(line-blue, 2pt))
  draw.line(P(475, 115), P(475, 655), stroke: st(line-blue, 2pt))
  for yy in (115, 270, 372, 468, 565, 655) {
    draw.line(P(475, yy), P(498, yy), stroke: st(line-blue, 2pt))
  }
  // Order RHABDITIDA → Rhabditidae
  draw.line(P(460, 765), P(498, 765), stroke: st(line-blue, 2pt))
  // Order TRICHOCEPHALIDA → Trichuridae
  draw.line(P(460, 890), P(498, 890), stroke: st(line-blue, 2pt))

  // ---------------- 左侧与中间：门/目方框 ----------------
  bluebox(35, 588, 225, 650, ((607, [门], 9pt), (630, [线虫门], 9pt)))
  bluebox(265, 300, 455, 412, ((318, [目], 8.5pt), (350, [圆线虫目], 8pt), (388, [[演化支 V]], 8pt)))
  bluebox(272, 700, 460, 808, ((718, [目], 8.5pt), (748, [杆形目], 8pt), (786, [[演化支 IV]], 8pt)))
  bluebox(272, 842, 460, 948, ((858, [目], 8.5pt), (888, [毛首目], 7.6pt), (925, [[演化支 I]], 8pt)))

  // ---------------- 右侧：科/属方框 ----------------
  // Trichostrongylidae（含 5 属）
  rect(498, 25, 752, 210, fill: box-blue, stroke: none, radius: 12pt)
  txt(625, 42, [（毛圆线虫科）], size: 7.4pt, fill: white, weight: "bold")
  let tsp = ("- Teladorsagia", "- Haemonchus", "- Trichostrongylus", "- Cooperia", "- Nematodirus")
  for i in range(0, 5) { txt(515, 72 + i * 24.5, tsp.at(i), size: 7.2pt, fill: white, weight: "bold", anchor: "west") }
  // Chabertiidae
  rect(498, 242, 752, 318, fill: box-blue, stroke: none, radius: 12pt)
  txt(625, 258, [（夏伯特线虫科）], size: 7.4pt, fill: white, weight: "bold")
  txt(515, 288, [- Chabertia], size: 7.2pt, fill: white, weight: "bold", anchor: "west")
  // Strongyloidae
  rect(498, 342, 752, 415, fill: box-blue, stroke: none, radius: 12pt)
  txt(625, 358, [（类圆线虫科）], size: 7.4pt, fill: white, weight: "bold")
  txt(515, 388, [- Oesophagostomum], size: 7.2pt, fill: white, weight: "bold", anchor: "west")
  // Ancylostomatidae
  rect(498, 438, 752, 510, fill: box-blue, stroke: none, radius: 12pt)
  txt(625, 455, [（钩口线虫科）], size: 7.4pt, fill: white, weight: "bold")
  txt(515, 485, [- Bunostomum], size: 7.2pt, fill: white, weight: "bold", anchor: "west")
  // Dictyocaulidae
  rect(498, 532, 752, 608, fill: box-blue, stroke: none, radius: 12pt)
  txt(625, 550, [（网尾线虫科）], size: 7.4pt, fill: white, weight: "bold")
  txt(515, 578, [- Dictyocaulus], size: 7.2pt, fill: white, weight: "bold", anchor: "west")
  // Protostrongylidae
  rect(498, 630, 752, 706, fill: box-blue, stroke: none, radius: 12pt)
  txt(625, 645, [（原圆线虫科）], size: 7.4pt, fill: white, weight: "bold")
  txt(515, 670, [- Muellerius], size: 7.2pt, fill: white, weight: "bold", anchor: "west")
  txt(515, 692, [- Protostrongylus], size: 7.2pt, fill: white, weight: "bold", anchor: "west")
  // Rhabditidae
  rect(498, 725, 752, 802, fill: box-blue, stroke: none, radius: 12pt)
  txt(625, 742, [（小杆线虫科）], size: 7.4pt, fill: white, weight: "bold")
  txt(515, 770, [- Strongyloides], size: 7.2pt, fill: white, weight: "bold", anchor: "west")
  // Trichuridae
  rect(498, 845, 752, 918, fill: box-blue, stroke: none, radius: 12pt)
  txt(625, 860, [（毛首线虫科）], size: 7.4pt, fill: white, weight: "bold")
  txt(515, 890, [- Trichuris], size: 7.2pt, fill: white, weight: "bold", anchor: "west")
})
