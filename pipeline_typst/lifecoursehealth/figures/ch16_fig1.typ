// ============================================================
//  图 16.1（原 ch16_fig1.png） 慢性肾脏病生命历程 OMICS 图谱：
//  左侧为环境/营养/药物/感染暴露，中央为组学缎带与天平，
//  右侧按生命阶段（母胎期→老年期）排列。
//  原图 1298×992；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1298
#let H = 992
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let teal = rgb("#0f9e9e")
  let teal2 = rgb("#19a6a6")
  let orange = rgb("#e08a1a")
  let blue = rgb("#1b6f8a")
  let grey-txt = rgb("#222222")

  // ---------- 顶部标题条 ----------
  rect(245, 8, 1115, 72, fill: teal, stroke: none, radius: 12pt)
  txt(680, 40, text(style: "italic", weight: "bold")[图 1 · 慢性肾脏病生命历程 OMICS 图谱], size: 15.0pt, fill: white)

  // ---------- 左侧暴露清单 ----------
  let head(x, y, t) = txt(x, y, t, size: 12.0pt, fill: blue, weight: "bold", anchor: "west")
  let bullet(x, y, t) = txt(x, y, t, size: 10.2pt, fill: grey-txt, anchor: "west")
  head(8, 112, [环境暴露])
  bullet(22, 138, [– 毒素、应激])
  bullet(22, 158, [– 不良童年经历])
  bullet(22, 178, [– 社会经济])
  bullet(22, 198, [– 教育])
  head(8, 248, [营养暴露])
  bullet(22, 272, [– 过多])
  bullet(22, 292, [– 过少])
  bullet(22, 312, [– 价值])
  bullet(22, 332, [– 类型])
  head(8, 382, [药物暴露])
  bullet(22, 406, [– 抗生素])
  bullet(22, 426, [– 肾毒素])
  bullet(22, 446, [– 非法药物])
  head(8, 500, [感染暴露])
  bullet(22, 524, [– 细菌])
  bullet(22, 544, [– 病毒])
  bullet(22, 564, [– 真菌])
  bullet(22, 584, [– 寄生虫])

  // ---------- 右侧生命阶段标签与虚线 ----------
  let stages = (
    (115, [母胎期]), (190, [新生儿期]), (268, [婴儿期]), (333, [儿童期]),
    (406, [青春期]), (482, [成年期]), (555, [老年期]),
  )
  for (yy, lab) in stages {
    txt(1165, yy, lab, size: 12.0pt, fill: blue, weight: "bold", anchor: "west")
  }
  ln((740, 112), (1105, 112), stroke: st(teal, 1.4pt, dash: "dotted"))
  ln((740, 558), (1105, 558), stroke: st(teal, 1.4pt, dash: "dotted"))

  // ---------- 组学缎带（分段模拟蓝绿→橙的渐变）----------
  // 上带
  pl(((455, 135), (570, 145), (570, 228), (455, 215)), fill: rgb("#19a6a6"), stroke: none, close: true)
  pl(((570, 145), (720, 190), (720, 275), (570, 228)), fill: rgb("#3aa89a"), stroke: none, close: true)
  pl(((720, 190), (860, 260), (860, 340), (720, 275)), fill: rgb("#8a9a52"), stroke: none, close: true)
  pl(((860, 260), (935, 310), (935, 385), (860, 340)), fill: rgb("#e08a1a"), stroke: none, close: true)
  // 右侧转折
  pl(((895, 380), (935, 340), (935, 470), (895, 480)), fill: rgb("#e08a1a"), stroke: none, close: true)
  // 下带（右→左）
  pl(((895, 390), (895, 480), (780, 500), (780, 400)), fill: rgb("#e08a1a"), stroke: none, close: true)
  pl(((780, 400), (780, 500), (640, 505), (640, 420)), fill: rgb("#b08a2d"), stroke: none, close: true)
  pl(((640, 420), (640, 505), (540, 510), (540, 430)), fill: rgb("#5a9a7a"), stroke: none, close: true)
  pl(((540, 430), (540, 515), (460, 520), (460, 430)), fill: rgb("#19a6a6"), stroke: none, close: true)
  // 左端箭头
  pl(((460, 375), (370, 465), (460, 555)), fill: rgb("#19a6a6"), stroke: none, close: true)

  // 组学标签
  let olabel(x, y, t) = txt(x, y, t, size: 8.6pt, fill: white)
  olabel(505, 170, [基因组])
  olabel(650, 212, [表观基因组])
  olabel(780, 267, [转录组])
  olabel(865, 322, [蛋白质组])
  olabel(820, 446, [代谢组])
  olabel(600, 462, [免疫组])
  olabel(455, 492, [微生物组#text(size: 6pt)[**]])

  // ---------- 中央竖箭头 ----------
  rect(672, 95, 732, 540, fill: teal, stroke: none)
  pl(((663, 535), (741, 535), (702, 594)), fill: teal, stroke: none, close: true)

  // ---------- 底部天平 ----------
  // 中柱与底座
  rect(708, 590, 732, 925, fill: teal, stroke: none)
  pl(((620, 925), (825, 925), (855, 975), (590, 975)), fill: teal, stroke: none, close: true)
  mtext(720, 938, ([表型], [平衡]), dy: 26, size: 10.0pt, fill: white)
  // 横梁与支点
  ln((575, 655), (865, 655), stroke: st(teal, 6pt))
  circle(720, 600, 12, fill: white, stroke: st(teal, 2.0pt))
  // 左盘（肾脏健康，青色）
  pl(((575, 655), (520, 790), (630, 790)), stroke: st(teal, 6pt), fill: none, close: true)
  circle(575, 800, 62, fill: teal, stroke: none)
  mtext(575, 812, ([肾脏], [健康]), dy: 24, size: 9.6pt, fill: white)
  // 右盘（肾脏疾病，橙色）
  let org = rgb("#d9822b")
  pl(((865, 655), (810, 790), (920, 790)), stroke: st(org, 6pt), fill: none, close: true)
  circle(865, 800, 62, fill: org, stroke: none)
  mtext(865, 812, ([肾脏], [疾病]), dy: 24, size: 9.6pt, fill: white)
}, length: 1cm))
