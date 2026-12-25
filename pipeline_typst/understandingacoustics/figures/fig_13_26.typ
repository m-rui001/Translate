// 图 13.26：频率可检测性表（M_middle / M_center）与圆柱管各测点位置示意
#set page(width: 14cm, height: 8.93cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 714
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 上部数据表 =====
  let x1 = 50
  let x2 = 408
  let x3 = 852
  let x4 = 1116
  let top = 4
  let bot = 296
  // 横线
  draw.line(P(x1, top), P(x4, top), stroke: 2.4pt + luma(60))
  draw.line(P(x1, 36), P(x4, 36), stroke: 2.4pt + luma(60))
  let ys = (64, 92, 120, 148, 176, 204, 232, 260, 288)
  for y in ys {
    draw.line(P(x1, y), P(x4, y), stroke: 1pt + luma(110))
  }
  // 竖线
  draw.line(P(x1, top), P(x1, bot), stroke: 1.2pt + ink)
  draw.line(P(x2, top), P(x2, bot), stroke: 1.2pt + ink)
  draw.line(P(x3, top), P(x3, bot), stroke: 1.2pt + ink)
  draw.line(P(x4, top), P(x4, bot), stroke: 1.2pt + ink)
  // 表头
  draw.content(P(x1 + 10, 20), anchor: "west", text(size: 13pt, fill: ink)[频率（Hz）])
  draw.content(P((x2 + x3) / 2, 20), anchor: "center", text(size: 13pt, fill: ink)[可被 $M_("middle")$ 检测？])
  draw.content(P((x3 + x4) / 2, 20), anchor: "center", text(size: 13pt, fill: ink)[可被 $M_("center")$ 检测？])
  // 数据行
  let freqs = ("430", "860", "1290", "1720", "2010", "2056", "2150")
  for (i, f) in freqs.enumerate() {
    let y = 50 + i * 28
    draw.content(P(x1 + 10, y), anchor: "west", text(size: 12pt, fill: ink)[#f])
  }
  draw.content(P((x2 + x3) / 2, 50), anchor: "center", text(size: 12pt, fill: ink)[否])
  draw.content(P((x3 + x4) / 2, 50), anchor: "center", text(size: 12pt, fill: ink)[是])

  // ===== 下部管道示意 =====
  // 左端小腔体与两根细管
  draw.rect(P(68, 350), P(166, 410), stroke: 1.8pt + ink)
  draw.line(P(86, 385), P(86, 425), stroke: 1.4pt + ink)
  draw.line(P(126, 385), P(126, 425), stroke: 1.4pt + ink)
  for i in range(0, 6) {
    draw.line(P(86 + i * 8, 410), P(120 + i * 8, 410), stroke: 1pt + ink)
  }
  // 主流管（外壁 + 左端）
  draw.line(P(68, 430), P(1020, 430), stroke: 1.8pt + ink)
  draw.line(P(68, 430), P(68, 655), P(1020, 655), stroke: 1.8pt + ink)
  // 端部与测点小口
  draw.line(P(1020, 430), P(1020, 655), stroke: 1.8pt + ink)
  // M_middle 测口
  draw.rect(P(536, 430), P(556, 462), stroke: 1.8pt + ink)
  draw.content(P(520, 396), anchor: "center", text(size: 14pt, fill: ink)[$M_("middle")$])
  // M_end 测口
  draw.rect(P(1002, 430), P(1022, 462), stroke: 1.8pt + ink)
  draw.content(P(1010, 396), anchor: "center", text(size: 14pt, fill: ink)[$M_("end")$])
  // M_center 测口（右侧中部）
  draw.line(P(1020, 508), P(1062, 508), P(1062, 528), P(1020, 528), stroke: 1.8pt + ink)
  draw.content(P(1092, 518), anchor: "center", text(size: 14pt, fill: ink, rotate(-90deg, reflow: true)[$M_("center")$]))
  // 尺寸 2a（左）
  draw.line(P(42, 432), P(42, 653), stroke: 1.6pt + ink)
  draw.line(P(42, 432), P(34, 450), stroke: 1.6pt + ink)
  draw.line(P(42, 432), P(50, 450), stroke: 1.6pt + ink)
  draw.line(P(42, 653), P(34, 635), stroke: 1.6pt + ink)
  draw.line(P(42, 653), P(50, 635), stroke: 1.6pt + ink)
  draw.content(P(26, 540), anchor: "center", text(size: 16pt, fill: ink)[2a])
  // 尺寸 L（底）
  draw.line(P(75, 685), P(1015, 685), stroke: 1.6pt + ink)
  draw.line(P(75, 685), P(93, 677), stroke: 1.6pt + ink)
  draw.line(P(75, 685), P(93, 693), stroke: 1.6pt + ink)
  draw.line(P(1015, 685), P(997, 677), stroke: 1.6pt + ink)
  draw.line(P(1015, 685), P(997, 693), stroke: 1.6pt + ink)
  draw.content(P(545, 686), anchor: "center", text(size: 16pt, fill: ink)[L])
  // 尺寸 L/2（上）
  draw.line(P(545, 362), P(1010, 362), stroke: 1.6pt + ink)
  draw.line(P(545, 362), P(563, 354), stroke: 1.6pt + ink)
  draw.line(P(545, 362), P(563, 370), stroke: 1.6pt + ink)
  draw.line(P(1010, 362), P(992, 354), stroke: 1.6pt + ink)
  draw.line(P(1010, 362), P(992, 370), stroke: 1.6pt + ink)
  draw.content(P(778, 360), anchor: "center", text(size: 16pt, fill: ink)[L/2])
})
