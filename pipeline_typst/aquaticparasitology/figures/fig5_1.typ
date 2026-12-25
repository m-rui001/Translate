// =====================================================================
// 图 5.1  扁形动物分类与新皮层（neodermis）结构信息图
// 工作坐标 1580 x 1010（对应原图 2329 x 1500 的比例布局）；
// 左上原点，y 向下。左侧系统分类黄色面板，右侧新皮层纵切面与说明框。
// =====================================================================
#set page(width: 22cm, height: 14.063cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 8.4pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1580
#let H = 1010
#let u = 22cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9pt, anchor: "center", bold: false, fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, style: style, fill: fill, body), anchor: anchor)
#let box2(x0, y0, x1, y1, fill, stroke, sw, rad: 8pt) = draw.rect(
  P(x0, y0), P(x1, y1), radius: rad, fill: fill, stroke: if stroke == none { none } else { sw + stroke })
#let poly(pts, fill: none, stroke: none, sw: 1pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: if stroke == none { none } else { sw + stroke })
#let ln(pts, stroke: 1.2pt + rgb("#1e1e1e")) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

#context canvas({
  draw.rect((0pt, 0pt), (22cm, -14.063cm), fill: white, stroke: none)

  // ===================== 左侧：分类面板 =====================
  // 面板阴影 + 黄色大框
  draw.rect(P(14, 182), P(660, 872), radius: 10pt, fill: rgb("#e8d8a8"))
  draw.rect(P(8, 172), P(650, 864), radius: 10pt, fill: rgb("#fbe8b6"), stroke: 2pt + rgb("#e0c888"))
  // 标题
  T(25, 196, [Plathelminthes], size: 12.5pt, bold: true, anchor: "west")
  // 各级分类框
  let boxc = rgb("#f6dc98")
  let strokec = rgb("#e8c878")
  box2(97, 237, 648, 512, boxc, strokec, 2pt)
  T(112, 265, [Turbellaria], size: 11.5pt, anchor: "west")
  box2(185, 300, 647, 350, rgb("#fbe9b6"), strokec, 1.8pt)
  T(212, 325, [Macrostomida], size: 11pt, anchor: "west")
  box2(185, 370, 647, 422, rgb("#fbe9b6"), strokec, 1.8pt)
  T(212, 396, [Polycladida], size: 11pt, anchor: "west")
  box2(185, 442, 647, 494, rgb("#fbe9b6"), strokec, 1.8pt)
  T(212, 468, [Tricladida], size: 11pt, anchor: "west")

  box2(97, 518, 648, 737, boxc, strokec, 2pt)
  T(112, 548, [Trematoda], size: 11.5pt, anchor: "west")
  box2(185, 582, 647, 630, rgb("#fbe9b6"), strokec, 1.8pt)
  T(212, 606, [Aspidogastrea], size: 11pt, anchor: "west")
  box2(185, 652, 647, 704, rgb("#fbe9b6"), strokec, 1.8pt)
  T(212, 678, [Digenea], size: 11pt, anchor: "west")

  box2(97, 740, 648, 791, boxc, strokec, 2pt)
  T(112, 766, [Monogenea], size: 11.5pt, anchor: "west")
  box2(97, 798, 648, 848, boxc, strokec, 2pt)
  T(112, 823, [Cestoda], size: 11.5pt, anchor: "west")

  // 竖直蓝色 Neodermata 圆角条
  draw.rect(P(494, 544), P(560, 860), radius: 16pt, fill: rgb("#d6e2f2"), stroke: 1.5pt + rgb("#b8c8e0"))
  draw.content(P(527, 702), rotate(-90deg, reflow: true, text(size: 12.5pt, weight: "bold", style: "italic", fill: rgb("#1e2e4a"), [Neodermata])), anchor: "center")
  // 指向右侧面板的蓝色楔形
  poly(((560, 655), (652, 606), (652, 676)), fill: rgb("#d6e2f2"), stroke: rgb("#b8c8e0"), sw: 1.5pt)

  // ===================== 右侧：白色圆角卡片 =====================
  draw.rect(P(652, 6), P(1574, 1004), radius: 10pt, fill: rgb("#fdf8ec"), stroke: 2pt + rgb("#e6dcc4"))
  // 顶部正文
  draw.content(P(692, 16), block(width: 850 * px, {
    set text(size: 9.2pt)
    set par(leading: 4.2pt)
    [*Neodermata* 一名概括了吸虫纲（Trematoda）、单殖纲（Monogenea）和绦虫纲（Cestoda）等寄生类群，它们的体壁均称为*新皮层*（neodermis）。各类群的基本结构相同，只是外膜的解剖结构有所差异，例如吸虫具棘，绦虫具微毛。微毛可增大绦虫的吸收表面积，使其得以与宿主肠道竞争营养吸收。]
  }), anchor: "north-west")

  // ===================== 新皮层纵切面（右侧下方） =====================
  let x0 = 1150
  let x1 = 1560
  // 上皮下方浅色背景
  draw.rect(P(x0, 692), P(x1, 960), fill: rgb("#fcf5e2"), stroke: none)
  // 基底膜以下的纵肌层（粉色带 + 横线）
  draw.rect(P(x0, 778), P(x1, 812), fill: rgb("#f2d0c8"), stroke: none)
  for k in range(4) {
    ln(((x0, 784 + k * 8), (1330, 784 + k * 8)), stroke: 2pt + rgb("#e0a898"))
    ln(((1402, 784 + k * 8), (x1, 784 + k * 8)), stroke: 2pt + rgb("#e0a898"))
  }
  // 环肌层：红色圆肌束（上、下各一排示意圆）
  for cp in ((1195, 742, 26), (1250, 742, 26), (1305, 742, 26), (1438, 742, 26), (1494, 742, 26)) {
    draw.circle(P(cp.at(0), cp.at(1)), radius: cp.at(2) * px, fill: rgb("#f0a8a0"), stroke: 2pt + rgb("#c85a50"))
    for k in range(9) {
      let a = k * 40deg
      draw.circle(P(cp.at(0) + calc.cos(a) * cp.at(2) * 0.55, cp.at(1) + calc.sin(a) * cp.at(2) * 0.55), radius: cp.at(2) * 0.2 * px, fill: rgb("#e07870"), stroke: none)
    }
    draw.circle(P(cp.at(0), cp.at(1)), radius: cp.at(2) * 0.26 * px, fill: rgb("#f8d0c8"), stroke: 1pt + rgb("#c85a50"))
  }
  // 合胞体层（灰蓝，带波浪顶缘）+ 向下的胞质延伸与胞核球
  let synf = rgb("#b8c4dc")
  let syns = rgb("#2e2e3e")
  // 顶部波浪缘
  let wave = ()
  for k in range(42) {
    let xx = x0 + k * 10
    wave.push((xx, if calc.rem(k, 2) == 0 { 446 } else { 434 }))
  }
  draw.line(..wave.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt + syns)
  let bodypts = ((x0, 446), (x1, 446), (x1, 690), (1400, 690), (1394, 720), (1390, 760), (1420, 800), (1430, 850), (1420, 900), (1390, 932), (1350, 932), (1320, 900), (1312, 850), (1322, 800), (1352, 760), (1348, 720), (1342, 690), (x0, 690))
  draw.line(..bodypts.map(p => P(p.at(0), p.at(1))), close: true, fill: synf, stroke: 2pt + syns)
  // 合胞体内的白色小囊泡与深色线粒体
  for k in range(38) {
    let xx = x0 + 18 + calc.rem(k * 47, 380)
    let yy = 462 + calc.rem(k * 29, 200)
    draw.circle(P(xx, yy), radius: 4 * px, fill: rgb("#e4e8f4"), stroke: 0.8pt + rgb("#8a94b0"))
  }
  for k in range(22) {
    let xx = x0 + 30 + calc.rem(k * 61, 370)
    let yy = 470 + calc.rem(k * 37, 196)
    let a = (k * 37) * 1deg
    draw.circle(P(xx, yy), radius: (5 * px, 10 * px), fill: rgb("#4e5a6e"), stroke: 0.8pt + rgb("#2e3646"), angle: a)
    draw.line(P(xx - 2, yy), P(xx + 2, yy), stroke: 1pt + rgb("#8a94b0"))
  }
  // 延伸部内的囊泡与线粒体
  for p in ((1362, 770), (1378, 800), (1352, 860), (1392, 890), (1380, 910)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 4 * px, fill: rgb("#e4e8f4"), stroke: 0.8pt + rgb("#8a94b0"))
  }
  for p in ((1370, 838, 30deg), (1386, 866, -20deg)) {
    draw.circle(P(p.at(0), p.at(1)), radius: (5 * px, 9 * px), fill: rgb("#4e5a6e"), stroke: 0.8pt + rgb("#2e3646"), angle: p.at(2))
  }
  // 胞核（大灰球）
  draw.circle(P(1362, 878), radius: 32 * px, fill: rgb("#a8a8a8"), stroke: 2pt + rgb("#6e6e6e"))
  draw.circle(P(1362, 878), radius: 24 * px, fill: rgb("#c4c4c4"), stroke: 1.2pt + rgb("#8a8a8a"))
  draw.circle(P(1362, 878), radius: 11 * px, fill: rgb("#8a8a8a"), stroke: none)
  // 基底膜（深色波浪带）
  let bl = ()
  for k in range(50) {
    let xx = x0 + k * 8.2
    bl.push((xx, 684 + 3.4 * calc.sin(k * 1.3)))
  }
  draw.line(..bl.map(p => P(p.at(0), p.at(1))), stroke: 6pt + rgb("#4e4e50"))
  draw.line(..bl.map(p => P(p.at(0), p.at(1) + 6)), stroke: 2pt + rgb("#4e4e50"))
  // 合胞体层描边（再勾一次顶缘与下缘）
  draw.line(..bodypts.map(p => P(p.at(0), p.at(1))), close: true, fill: none, stroke: 2pt + syns)
  // 微毛（microtriches）：顶缘一排带电子致密尖端的弯钩
  for k in range(14) {
    let bx = x0 + 8 + k * 29
    let by = 438
    let th = if calc.rem(k, 2) == 0 { 0 } else { 4 }
    // 每一枚微毛为折起的外膜嵴，顶端深色
    draw.line(
      P(bx, by + 2), P(bx + 2, by - 8), P(bx + 14, by - 22 - th), P(bx + 18, by - 34 - th), P(bx + 10, by - 30 - th), P(bx + 6, by - 18), P(bx + 6, by + 2),
      close: true, fill: rgb("#c8d2e8"), stroke: 1.6pt + rgb("#1e1e2e"))
    draw.line(P(bx + 14, by - 22 - th), P(bx + 18, by - 34 - th), P(bx + 12, by - 32 - th), close: true, fill: rgb("#1e1e2e"), stroke: none)
  }
  // 微毛标注 → 说明框
  draw.content(P(1330, 978), text(size: 8.8pt, [新皮层（Neodermata）皮层切面]), anchor: "center")

  // ===================== 说明框（米色圆角，带指向尖角） =====================
  let boxfill = rgb("#f6ecd8")
  let boxstroke = rgb("#b8a888")
  let call(x0, y0, x1, y1) = {
    draw.rect(P(x0 + 3, y0 + 4), P(x1 + 3, y1 + 4), radius: 8pt, fill: rgb("#e8dcc0"), stroke: none)
    draw.rect(P(x0, y0), P(x1, y1), radius: 8pt, fill: boxfill, stroke: 1.8pt + boxstroke)
  }
  // 1. 微毛
  call(1024, 238, 1556, 384)
  poly(((1250, 384), (1236, 420), (1304, 384)), fill: boxfill, stroke: boxstroke, sw: 1.8pt)
  draw.rect(P(1252, 378), P(1300, 386), fill: boxfill, stroke: none)
  draw.content(P(1045, 256), block(width: 490 * px, {
    set text(size: 9.4pt)
    set par(leading: 4.4pt)
    [绦虫的新皮层边缘有一圈*微毛*（microtriches），是外膜类似微绒毛的褶皱，顶端呈电子致密。]
  }), anchor: "north-west")
  // 2. 中胚层细胞 / 合胞体
  call(684, 392, 1102, 578)
  poly(((1102, 468), (1160, 482), (1102, 520)), fill: boxfill, stroke: boxstroke, sw: 1.8pt)
  draw.rect(P(1096, 470), P(1104, 518), fill: boxfill, stroke: none)
  draw.content(P(704, 410), block(width: 376 * px, {
    set text(size: 9.4pt)
    set par(leading: 4.4pt)
    [中胚层细胞由体内向外穿透，相互融合形成*合胞体层*，即新皮层。]
  }), anchor: "north-west")
  // 3. 基底膜下方肌肉
  call(678, 642, 1104, 812)
  draw.content(P(698, 658), block(width: 380 * px, {
    set text(size: 9.4pt)
    set par(leading: 4.4pt)
    [基膜下方为环肌和纵肌。]
  }), anchor: "north-west")
  // 4. 细胞核
  call(678, 836, 1216, 946)
  poly(((1216, 872), (1288, 880), (1216, 916)), fill: boxfill, stroke: boxstroke, sw: 1.8pt)
  draw.rect(P(1210, 874), P(1218, 914), fill: boxfill, stroke: none)
  draw.content(P(698, 854), block(width: 492 * px, {
    set text(size: 9.4pt)
    set par(leading: 4.4pt)
    [中胚层细胞的*细胞核*仍留在合胞体层的突起内。]
  }), anchor: "north-west")

  // 结构标注及箭头
  T(978, 610, [基膜], size: 10pt, bold: true)
  ln(((1062, 618), (1142, 682)), stroke: 2.2pt + rgb("#1e1e1e"))
  poly(((1142, 682), (1118, 676), (1136, 664)), fill: rgb("#1e1e1e"))
  T(1010, 738, [环肌], size: 10pt, bold: true)
  ln(((1108, 742), (1150, 742)), stroke: 2.2pt + rgb("#1e1e1e"))
  poly(((1150, 742), (1130, 734), (1130, 750)), fill: rgb("#1e1e1e"))
  T(1030, 782, [纵肌], size: 10pt, bold: true)
  ln(((1110, 784), (1150, 784)), stroke: 2.2pt + rgb("#1e1e1e"))
  poly(((1150, 784), (1130, 776), (1130, 792)), fill: rgb("#1e1e1e"))
})
