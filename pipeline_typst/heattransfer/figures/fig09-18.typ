// =====================================================================
// 图 9.18 —— 竖直管内向上两相流：壁温/流体温度、流型与换热区段
// 原图：figures/fig09-18.png（1655×1986）
// 说明：自上而下（H→A）依次为单相蒸汽、液滴流、环状流（夹带）、环状流、
//       弹状流、泡状流与单相液体；右侧给出对应换热区段与干涸点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1655
#let H = 1986
#let wcm = 12.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let hdr(x0, x1, t1, t2) = {
  rect(x0, 45, x1, 135, fill: white, stroke: st(ink, 1.2pt))
  txt((x0 + x1) / 2, 75, t1, size: 5.6pt)
  txt((x0 + x1) / 2, 112, t2, size: 5.6pt)
}

// 带双箭头的竖向区段标注（两端水平短线 + 双向箭头）
#let span(x, y0, y1) = {
  pl(((x - 25, y0), (x + 25, y0)), stroke: st(ink, 0.9pt))
  pl(((x - 25, y1), (x + 25, y1)), stroke: st(ink, 0.9pt))
  arr((x, y0), (x, y1), t: 0.8pt, both: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部标题框 =================
  hdr(340, 725, [壁面与流体], [温度变化])
  hdr(985, 1205, [流动], [流型])
  hdr(1240, 1610, [传热], [区域])

  // ================= 左侧：温度分布 =================
  // 横轴 T（指向左）
  arr((450, 1600), (20, 1600), t: 1.1pt, scale: 0.55)
  txt(15, 1625, [$T$], size: 7pt)
  // 竖轴（向下为管长/干度）
  draw.line(P(430, 280), P(430, 1880), stroke: st(ink, 1.2pt))
  pl(((430, 280), (443, 295), (430, 310)), stroke: st(ink, 1.0pt), close: true, fill: ink)
  txt(435, 1100, rotate(-90deg, reflow: true)[干度 $x$ 或沿管距离 $x$], size: 6.4pt)
  // 竖直参考线与 x=0 / x=1 标记
  pl(((430, 350), (760, 350)), stroke: st(ink, 0.7pt, dash: (8pt, 4pt)))
  pl(((430, 690), (760, 690)), stroke: st(ink, 0.7pt, dash: (8pt, 4pt)))
  txt(390, 470, [$x = 0$], size: 6pt, angle: 90deg)
  pl(((430, 1595), (760, 1595)), stroke: st(ink, 0.7pt, dash: (8pt, 4pt)))
  txt(440, 1680, [$x = 1$], size: 6pt)
  txt(390, 1660, [$x = 0$], size: 6pt, angle: 90deg)

  // 温度曲线（壁温与流体温度，横向为 T）
  curve(((430, 1765), (360, 1720), (300, 1640), (270, 1500), (262, 1300), (260, 1000),
    (258, 840), (256, 800), (170, 800), (168, 700), (170, 560), (190, 430), (230, 330),
    (330, 300)), stroke: st(ink, 1.2pt))
  // 蒸汽核心温度（虚线，管上部）
  curve(((430, 420), (360, 430), (330, 470), (322, 560), (330, 650), (350, 700)), stroke: st(ink, 1.0pt, dash: (8pt, 4pt)))
  // 底部饱和蒸汽/液体温度线（斜虚线到下方）
  curve(((430, 1620), (390, 1690), (350, 1780), (345, 1880)), stroke: st(ink, 1.0pt, dash: (8pt, 4pt)))

  // 温度标注
  txt(240, 610, [$T_"vapor"$], size: 6.4pt, anchor: "west")
  txt(240, 650, [核心], size: 6.4pt, anchor: "west")
  txt(250, 900, [$T_"wall"$], size: 6.4pt)
  txt(240, 1350, [$T_"liquid"$], size: 6.4pt)
  txt(530, 1490, [$T_"liquid"$], size: 6.4pt, anchor: "west")
  txt(530, 1530, [核心], size: 6.4pt, anchor: "west")
  pl(((520, 1485), (400, 1560)), stroke: st(ink, 0.8pt))
  txt(450, 1855, [$T_"sat"$], size: 6.4pt, angle: 90deg)
  txt(600, 1820, [$T_"wall"$], size: 6.4pt)
  pl(((560, 1810), (430, 1765)), stroke: st(ink, 0.8pt))

  // 干度/位置分段字母与双向箭头（H 到 A）
  let seg = ((240, 175, 350), (530, 350, 930), (900, 930, 1180), (1160, 1180, 1370),
    (1370, 1370, 1560), (1510, 1560, 1650), (1630, 1650, 1700), (1740, 1700, 1770))
  let names = ([$H$], [$G$], [$F$], [$E$], [$D$], [$C$], [$B$], [$A$])
  for (i, (cy, y0, y1)) in seg.enumerate() {
    pl(((730, y0), (900, y0)), stroke: st(ink, 0.8pt))
    txt(740, (y0 + y1) / 2, names.at(i), size: 6.4pt, anchor: "west")
  }
  // 字母区的双向箭头
  for (x, y0, y1) in ((800, 180, 350), (800, 360, 930), (800, 950, 1180), (800, 1200, 1370),
    (800, 1240, 1370), (800, 1390, 1550), (800, 1570, 1650), (800, 1660, 1700), (800, 1710, 1760)) {
    arr((x, y0 + 4), (x, y1 - 4), t: 0.7pt, both: true, scale: 0.35)
  }

  // ================= 中间：竖直圆管流型 =================
  let tx0 = 870.0
  let tx1 = 930.0
  rect(tx0, 280, tx1, 1830, fill: white, stroke: st(ink, 1.6pt), radius: 18pt)
  // 管内不同区段的流型示意
  // H：单相蒸汽（极稀疏小点）
  for i in range(0, 6) {
    draw.circle(P(895 + calc.rem(i * 13, 25), 330 + i * 14), radius: 0.7pt, fill: ink, stroke: none)
  }
  // G：液滴流（大量散点，下部渐密）
  for i in range(0, 60) {
    let yy = 380 + i * 9
    let xx = tx0 + 10 + calc.rem(i * 23, 40)
    draw.circle(P(xx, yy), radius: 0.8pt, fill: ink, stroke: none)
  }
  // F/E：环状流（壁面液膜 + 中心汽芯），下部液膜变厚并出现夹带
  pl(((tx0 + 9, 930), (tx0 + 9, 1350)), stroke: st(ink, 1.0pt))
  pl(((tx1 - 9, 930), (tx1 - 9, 1350)), stroke: st(ink, 1.0pt))
  // 夹带液滴
  for i in range(0, 14) {
    draw.circle(P(tx0 + 18 + calc.rem(i * 17, 26), 1000 + i * 22), radius: 0.8pt, fill: ink, stroke: none)
  }
  // 液膜内的波纹
  for i in range(0, 7) {
    let yy = 1000 + i * 55
    pl(((tx0 + 12, yy), (tx0 + 24, yy + 8)), stroke: st(ink, 0.6pt))
  }
  // 过渡段（波动界面）
  let filmL = ()
  let filmR = ()
  for i in range(0, 24) {
    let yy = 1350 + i * 12
    let amp = 8 + i * 0.8
    filmL.push((tx0 + 12 + amp * calc.sin(yy * 0.05), yy))
    filmR.push((tx1 - 12 - amp * calc.sin(yy * 0.05 + 1.0), yy))
  }
  pl(filmL, stroke: st(ink, 0.9pt))
  pl(filmR, stroke: st(ink, 0.9pt))
  // D：弹状流（几个大气泡/液塞）
  for (cy, rx, ry) in ((1550, 22, 45), (1610, 24, 30)) {
    let pts = ()
    for j in range(0, 24) {
      let a = j * 15deg
      pts.push((tx0 + 30 + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    pl(pts, stroke: st(ink, 0.9pt), close: true)
  }
  // C：泡状流（小气泡）
  for i in range(0, 18) {
    let cy = 1630 + calc.rem(i * 11, 50)
    let cx = tx0 + 12 + calc.rem(i * 19, 36)
    draw.circle(P(cx, cy), radius: (3 + calc.rem(i, 3)) * u, stroke: st(ink, 0.7pt))
  }
  // B/A：单相液体（底部，微弯月面）
  pl(((tx0 + 7, 1765), (tx1 - 7, 1765)), stroke: st(ink, 0.8pt))
  pl(((tx0 + 7, 1745), (tx1 - 7, 1745)), stroke: st(ink, 0.6pt, dash: (4pt, 3pt)))

  // ================= 流型标注 =================
  let fp = ((230, 185, 290, [单相], [蒸气]), (500, 460, 600, [液滴], [流动]),
    (800, 760, 910, [环状], [流动，]),
    (1220, 1185, 1320, [环状], [流动]), (1440, 1405, 1500, [弹状], [流动]),
    (1600, 1560, 1700, [泡状], [流动]), (1830, 1785, 1900, [单相], [液体]))
  for (cx, y0, y1, l1, l2) in fp {
    span(1085, y0, y1)
    txt(cx, (y0 + y1) / 2 - 18, l1, size: 5.4pt)
    txt(cx, (y0 + y1) / 2 + 12, l2, size: 5.4pt)
  }
  // Annular flow with entrainment 三行
  txt(1095, 800, [流动，], size: 5.4pt)
  txt(1095, 830, [夹带], size: 5.4pt)
  txt(1095, 760, [环状], size: 5.4pt)

  // ================= 换热区段标注 =================
  let ht = ((120, 170, 300, [对流], [传热], [至蒸气]),
    (430, 380, 650, [液体], [不足], [区域]),
    (870, 790, 1030, [强迫], [对流换热], [穿过……的传递], [液膜]),
    (1360, 1290, 1460, [饱和], [核态], [沸腾]),
    (1600, 1560, 1740, [过冷], [沸腾]),
    (1840, 1790, 1920, [对流], [传热], [至液体]))
  for (cy, y0, y1, l1, l2, l3) in ((120, 170, 300, [对流], [传热], [至蒸气]),
    (430, 380, 650, [液体], [不足], [区域]),
    (870, 790, 1030, [强迫], [对流换热], [穿过……的传递]),
    (1360, 1290, 1460, [饱和], [核态], [沸腾]),
    (1600, 1560, 1740, [过冷], [沸腾], []),
    (1840, 1790, 1920, [对流], [传热], [至液体])) {
    span(1460, y0, y1)
    txt(1410, (y0 + y1) / 2 - 26, l1, size: 5.4pt)
    txt(1410, (y0 + y1) / 2 + 4, l2, size: 5.4pt)
    if l3 != [] { txt(1410, (y0 + y1) / 2 + 34, l3, size: 5.4pt) }
  }
  // 额外两行（Forced convective...）
  txt(1410, 870 - 22, [对流换热], size: 5.4pt)
  txt(1410, 1040, [液膜], size: 5.4pt)

  // 干涸点
  pl(((1130, 780), (1420, 780)), stroke: st(ink, 0.9pt))
  txt(1530, 775, [干涸点], size: 5.6pt, anchor: "west")
  pl(((1235, 760), (1195, 620)), stroke: st(ink, 0.8pt))
  draw.circle(P(1195, 620), radius: 3 * u, fill: ink, stroke: none)
  span(1460, 950, 1010)
})
