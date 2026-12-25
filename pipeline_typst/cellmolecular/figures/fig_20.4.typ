// =====================================================================
// 图 20.4 —— Miller–Urey 实验（The Miller-Urey Experiment）
// 原图：figures/fig_20.4.png（1189×904）
// 装置：左侧圆底烧瓶（海水 + 电炉加热）、上方循环导管、火花放电室（电极）、
// 冷凝管（冷水流向）、U 形接收管（含品红色冷凝液），右侧四组产物说明。
// 全部用 CeTZ 矢量线条/文字重绘，标注与化学式与原图逐项对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1189
#let H = 904
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let glass = st(rgb("#333333"), 1.8pt)
#let liquid = rgb("#d81b8c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(840, 52, [米勒-尤里实验], size: 15pt, weight: "bold")

  // ================= 左侧圆底烧瓶与加热 =================
  // 烧瓶球形底部
  circle(194, 704, 86, fill: rgb("#f4f4f4"), stroke: glass)
  // 烧瓶内的“原始海洋”（水）
  let sea = ()
  for t in range(25) {
    let a = (2 + t * 7.4) * 1deg
    sea.push((194 + 79 * calc.cos(a), 704 + 79 * calc.sin(a)))
  }
  poly(sea, close: true, fill: rgb("#cfe2ee"), stroke: none)
  // 水面
  ln((114, 676), (274, 676), stroke: st(rgb("#6a9ab8"), 1.4pt))
  // 烧瓶内标注：海洋与 H2O 蒸气
  txt(142, 628, [H#sub[2]O], size: 9pt, weight: "bold")
  txt(142, 646, [蒸气], size: 9pt, weight: "bold")
  txt(150, 716, [海洋], size: 9pt, weight: "bold")
  // 烧瓶颈
  rect(176, 560, 214, 632, fill: rgb("#f4f4f4"), stroke: glass)
  // 电炉线圈
  poly(((120, 812), (150, 792), (238, 792), (268, 812)), stroke: st(rgb("#333333"), 2pt))
  for i in range(7) {
    ln((133 + i * 18, 812), (143 + i * 18, 792), stroke: st(rgb("#333333"), 1.5pt))
  }
  // 火焰（淡黄色）
  poly(((180, 842), (194, 790), (208, 842), (194, 852)), close: true, fill: rgb("#f4e07a"), stroke: st(rgb("#d6b21a"), 1pt))

  // ================= 循环导管：烧瓶 → 火花室 =================
  // 从烧瓶颈向上，再横向右侧，向下接入火花球左侧
  poly(((195, 560), (195, 86), (330, 44), (470, 46), (562, 96), (562, 220)), stroke: glass)
  // H2, CH4, NH3... 标注（原始大气，位于左侧竖管左边）
  txt(112, 148, [H#sub[2], CH#sub[4],], size: 11pt, weight: "bold")
  txt(112, 176, [NH#sub[3]...], size: 11pt, weight: "bold")
  curve(((150, 190), (170, 210), (190, 198), (198, 180)), stroke: st(rgb("#d81b8c"), 1.6pt))

  // ================= 火花放电室 =================
  circle(577, 294, 64, fill: rgb("#fafafa"), stroke: glass)
  // 左侧两个电极
  ln((452, 250), (548, 280), stroke: st(rgb("#333333"), 2.4pt))
  ln((452, 336), (548, 306), stroke: st(rgb("#333333"), 2.4pt))
  // 火花（折线）
  let spark = ((548, 280), (558, 290), (552, 296), (562, 303), (556, 310), (564, 318), (554, 325))
  poly(spark, stroke: st(rgb("#e02020"), 1.8pt))
  txt(655, 240, [电极], size: 8.5pt, weight: "bold", anchor: "west")
  txt(655, 264, [排放], size: 8.5pt, weight: "bold", anchor: "west")
  txt(655, 288, [电离], size: 8.5pt, weight: "bold", anchor: "west")
  txt(655, 312, [火花], size: 8.5pt, weight: "bold", anchor: "west")

  // ================= 冷凝管 =================
  // 外夹套
  rect(540, 420, 614, 620, fill: rgb("#f4f4f4"), stroke: glass)
  // 内管
  ln((577, 358), (577, 640), stroke: glass)
  // 夹套内冷却水（浅蓝）
  rect(545, 426, 609, 614, fill: rgb("#dceef8"), stroke: none)
  ln((577, 358), (577, 640), stroke: glass)
  // 冷凝液滴（品红）
  for i in range(9) {
    circle(577, 440 + i * 20, 4, fill: liquid)
  }
  // 冷水入口/出口支管
  ln((614, 452), (660, 440), stroke: glass)
  ln((614, 590), (660, 602), stroke: glass)
  txt(700, 330, [冷水出水], size: 9pt, weight: "bold", anchor: "west")
  arr((692, 342), (632, 440), col: ink, t: 1.4pt, scale: 0.4)
  // 冷水入口箭头（从下支管注入）
  arr((688, 570), (630, 570), col: ink, t: 1.4pt, scale: 0.4)
  txt(524, 520, [冷凝器], size: 9pt, weight: "bold", anchor: "east")
  txt(700, 550, [冷水进水], size: 9pt, weight: "bold", anchor: "west")

  // ================= U 形接收管 =================
  // 从冷凝管下端向下、向左 U 形弯，再回烧瓶
  poly(((577, 640), (577, 790), (540, 814), (380, 814), (344, 790), (344, 700), (260, 676)), stroke: glass)
  // U 形底部与管内的品红冷凝液（粗线表示充满管腔的液体）
  poly(((577, 650), (577, 784), (540, 808), (380, 808), (344, 784), (344, 700)),
    stroke: st(liquid, 8pt))
  poly(((577, 640), (577, 790), (540, 814), (380, 814), (344, 790), (344, 700), (260, 676)),
    stroke: glass)
  // 品红液滴从内管滴入
  for i in range(4) {
    circle(577, 660 + i * 26, 3.4, fill: liquid)
  }
  // 取样活塞（左侧支管）
  ln((344, 720), (312, 720), stroke: glass)
  circle(310, 720, 8, fill: rgb("#f4f4f4"), stroke: glass)
  // 接收管外框
  rect(330, 650, 604, 826, stroke: st(rgb("#555555"), 1.1pt))

  // ================= 右侧产物说明 =================
  txt(880, 636, [Sample #text(fill: liquid)[冷凝物]], size: 9.5pt, weight: "bold")
  txt(880, 664, [包含：], size: 9.5pt, weight: "bold")
  // 四个方框与文字
  rect(604, 688, 1162, 736, stroke: st(ink, 1pt))
  txt(884, 712, [C≡N（腈）化合物，例如HCN], size: 9pt, weight: "bold")
  // 醛：-R-C(=O)H 结构式
  rect(604, 736, 1006, 792, stroke: st(ink, 1pt))
  txt(622, 772, [–R–C], size: 9.5pt, weight: "bold", anchor: "west")
  txt(692, 752, [H], size: 8.5pt, weight: "bold")
  ln((696, 760), (696, 774), stroke: st(ink, 1.1pt))
  ln((712, 762), (726, 762), stroke: st(ink, 1.1pt))
  ln((712, 768), (726, 768), stroke: st(ink, 1.1pt))
  txt(736, 770, [O], size: 9pt, weight: "bold")
  txt(792, 772, [（醛）], size: 9pt, weight: "bold", anchor: "west")
  rect(604, 792, 1162, 840, stroke: st(ink, 1pt))
  txt(884, 816, [D和L氨基酸，例如丙氨酸、天冬氨酸……], size: 9pt, weight: "bold")
  rect(604, 840, 1162, 888, stroke: st(ink, 1pt))
  txt(884, 864, [尿素、乳酸盐、乙酸盐], size: 9pt, weight: "bold")
})
