// ============================================================
//  图 9.2（原 ch09_fig2.png） 肥胖与妊娠期糖尿病的代际传递
//  （改编自 Gillman 2012）：母亲孕期肥胖/妊娠期糖尿病 →
//  胎儿生长与代谢改变 → 儿童肥胖 → 成年肥胖/T2DM/CVD，
//  并通过成年期体重/代谢状态回到下一代的孕前肥胖，形成循环。
//  原图 1281×850；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1281
#let H = 850
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let blue = rgb("#4a86c5")
  let orange = rgb("#d98a3c")
  let green = rgb("#6a9a4c")
  let red = rgb("#b21f2d")

  // ---------- 顶部妊娠期时间阶段标签 ----------
  rect(360, 15, 690, 75, fill: rgb("#e4e4e4"), stroke: st(rgb("#7a7a9c"), 1.2pt), radius: 8pt)
  txt(525, 45, [妊娠期], size: 9.4pt, weight: "bold")
  rect(695, 15, 930, 75, fill: rgb("#f0f0f0"), stroke: st(rgb("#7a7a9c"), 1.2pt), radius: 8pt)
  txt(812, 45, [产后], size: 9.4pt, weight: "bold")
  rect(945, 15, 1272, 75, fill: rgb("#f7f3e8"), stroke: st(rgb("#7a7a9c"), 1.2pt), radius: 8pt)
  txt(1108, 45, [日后], size: 9.4pt, weight: "bold")

  // ---------- 左侧生命阶段标签 ----------
  txt(50, 350, [母亲], size: 12.5pt, weight: "bold")
  txt(50, 550, [胎儿], size: 12.5pt, weight: "bold")
  txt(48, 680, [儿童], size: 12.5pt, weight: "bold")

  // ---------- 母亲期（蓝色圆）----------
  let m-col = rgb("#a9c7e8")
  let m-st = st(blue, 1.0pt)
  ellipse(210, 295, 88, 88, fill: m-col, stroke: m-st)
  mtext(210, 275, ([孕前], [肥胖]), dy: 27, size: 8.6pt, style: "italic")
  txt(310, 295, [+], size: 15pt)
  ellipse(425, 295, 88, 88, fill: m-col, stroke: m-st)
  mtext(425, 264, ([妊娠期], [体重过度], [增加]), dy: 25, size: 8.0pt, style: "italic")
  ellipse(672, 365, 88, 88, fill: m-col, stroke: m-st)
  mtext(672, 343, ([妊娠期], [糖尿病]), dy: 27, size: 8.4pt, style: "italic")
  ellipse(952, 290, 88, 88, fill: m-col, stroke: m-st)
  mtext(952, 266, ([产后体重], [滞留]), dy: 27, size: 8.2pt, style: "italic")
  ellipse(1160, 295, 88, 88, fill: m-col, stroke: m-st)
  mtext(1160, 257, ([2 型糖尿病、], [心血管], [疾病等]), dy: 25, size: 7.4pt)

  // 母亲期蓝色箭头
  arr((518, 278), (858, 268), ink: blue, t: 1.2pt, scale: 0.38)
  arr((515, 322), (585, 352), ink: blue, t: 1.2pt, scale: 0.38)
  arr((745, 390), (925, 355), ink: blue, t: 1.2pt, scale: 0.38)
  arr((1040, 292), (1071, 292), ink: blue, t: 1.2pt, scale: 0.38)

  // ---------- 胎儿期：生长与代谢改变 ----------
  ellipse(520, 552, 130, 65, fill: rgb("#f4c98a"), stroke: st(orange, 1.0pt))
  mtext(520, 530, ([胎儿生长与], [代谢改变]), dy: 28, size: 8.6pt, style: "italic")
  // 母亲期→胎儿的橙色箭头
  arr((305, 382), (395, 490), ink: orange, t: 1.2pt, scale: 0.38)
  arr((472, 385), (480, 488), ink: orange, t: 1.2pt, scale: 0.38)
  arr((608, 425), (540, 490), ink: orange, t: 1.2pt, scale: 0.38)

  // ---------- 儿童期（绿色圆）----------
  let g-col = rgb("#b7d7a8")
  let g-st = st(green, 1.0pt)
  ellipse(700, 655, 88, 88, fill: g-col, stroke: g-st)
  mtext(700, 632, ([身体成分], [改变]), dy: 27, size: 8.4pt, style: "italic")
  ellipse(935, 655, 88, 88, fill: g-col, stroke: g-st)
  mtext(935, 630, ([儿童肥胖],), dy: 27, size: 8.6pt, style: "italic")
  ellipse(1150, 655, 90, 90, fill: g-col, stroke: g-st)
  mtext(1150, 600, ([成年肥胖、], [2 型糖尿病、], [心血管], [疾病等]), dy: 25, size: 7.4pt)

  // 绿色箭头
  arr((562, 620), (620, 655), ink: green, t: 1.2pt, scale: 0.38)
  arr((790, 655), (848, 655), ink: green, t: 1.2pt, scale: 0.38)
  arr((1023, 655), (1060, 655), ink: green, t: 1.2pt, scale: 0.38)

  // ---------- 代际循环（红色弧线）----------
  // 上弧：产后 → 下一次妊娠的孕前
  curve(((925, 220), (760, 120), (470, 95), (300, 174)), stroke: st(red, 2.0pt))
  pl(((272, 212), (302, 168), (330, 198)), fill: red, stroke: none, close: true)
  // 下弧：后代成年 → 下一代孕前
  curve(((1085, 728), (820, 835), (420, 835), (250, 690), (195, 470)), stroke: st(red, 2.0pt))
  pl(((168, 486), (206, 428), (222, 478)), fill: red, stroke: none, close: true)
  // 红色雌性符号（♀）
  circle(845, 750, 14, fill: none, stroke: st(red, 2.4pt))
  ln((845, 764), (845, 800), stroke: st(red, 2.4pt))
  ln((831, 782), (859, 782), stroke: st(red, 2.4pt))
}, length: 1cm))
