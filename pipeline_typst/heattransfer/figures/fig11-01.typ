// =====================================================================
// 图 11.1 —— 自然通风冷却塔的剖面与淋水填料（fill pack）结构
// 原图：figures/fig11-01.png（1670×992）
// 说明：左侧为双曲线型冷却塔外形及主要尺寸；右侧为多层石棉水泥板
//       淋水填料、喷淋装置与冷热水流向的剖视示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1670
#let H = 992
#let wcm = 15.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 15.19cm, height: 9.16cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

// 画一排倾斜的填料板（平行四边形 + 竖向细纹）
#let packrow(x0, y0, x1, y1, thick: 24) = {
  // 上表面
  pl(((x0, y0), (x1, y0 - 18), (x1 + 120, y0 - 48), (x0 + 120, y0 - 30)),
    fill: white, stroke: st(ink, 1.1pt), close: true)
  // 前侧面
  pl(((x0, y0), (x1, y0 - 18), (x1, y0 - 18 + thick), (x0, y0 + thick)),
    fill: rgb("#ededed"), stroke: st(ink, 1.0pt), close: true)
  // 密集竖纹（板片）
  let n = int((x1 - x0) / 9)
  for i in range(0, n) {
    let xx = x0 + i * 9
    let yy = y0 - (i * 9) * 18 / (x1 - x0)
    pl(((xx, yy), (xx, yy + thick)), stroke: st(ink, 0.55pt))
  }
  // 端部支撑小方块
  rect(x0 - 28, y0 - 8, x0 + 4, y0 + 42, fill: white, stroke: st(ink, 1.1pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：冷却塔外形 =================
  // 塔体轮廓（左、右两条双曲线边）
  let left = ()
  let right = ()
  for i in range(0, 30) {
    let t = i / 29
    let yy = 75 + t * 815
    // 双曲线收缩：顶部 115，腰部约 y=330 最窄，底部向外扩张
    let f = calc.pow((yy - 330) / 330, 2)
    let xl = if yy < 330 { 118 + 38 * calc.pow((330 - yy) / 255, 2) } else { 118 + 56 * calc.pow((yy - 330) / 560, 2) - 42 * (yy - 330) / 560 }
    let xr = if yy < 330 { 505 - 38 * calc.pow((330 - yy) / 255, 2) } else { 505 - 56 * calc.pow((yy - 330) / 560, 2) + 42 * (yy - 330) / 560 }
    left.push((xl, yy))
    right.push((xr, yy))
  }
  pl(left, stroke: st(ink, 2.4pt))
  pl(right, stroke: st(ink, 2.4pt))
  // 顶部椭圆口（内壁阴影）
  let topell = ()
  for i in range(0, 36) {
    let a = i * 10deg
    topell.push((312 + 200 * calc.cos(a), 82 + 40 * calc.sin(a)))
  }
  pl(topell, fill: rgb("#e6e6e6"), stroke: st(ink, 2.2pt), close: true)
  for i in range(0, 45) {
    draw.circle(P(160 + calc.rem(i * 37, 300), 70 + calc.rem(i * 19, 42)), radius: 1.4 * u, fill: ink, stroke: none)
  }
  // 底部椭圆口
  let botell = ()
  for i in range(0, 36) {
    let a = i * 10deg
    botell.push((306 + 226 * calc.cos(a), 886 + 24 * calc.sin(a)))
  }
  pl(botell, fill: white, stroke: st(ink, 2.2pt), close: true)
  // 底部支柱（三角形撑架）
  for i in range(0, 12) {
    let xx = 100 + i * 36
    let yy = 898 + 18 * calc.sin(i * 0.6)
    pl(((xx, yy), (xx + 14, yy - 26), (xx + 28, yy + 2)), stroke: st(ink, 1.0pt))
  }

  // ================= 左侧尺寸与标注 =================
  // 顶部 195 ft diameter
  arr((130, 30), (300, 30), t: 1.0pt, scale: 0.5)
  arr((500, 30), (330, 30), t: 1.0pt, scale: 0.5)
  txt(312, 24, [直径 195 ft], size: 7.4pt)
  // Warm air outlet
  arr((498, 48), (552, 48), t: 1.0pt, scale: 0.5)
  txt(560, 28, [暖], size: 7.4pt, anchor: "west")
  txt(560, 60, [空气], size: 7.4pt, anchor: "west")
  txt(560, 92, [出口], size: 7.4pt, anchor: "west")
  // 7 in thick
  txt(20, 255, [厚 7 in], size: 7.2pt)
  arr((145, 270), (100, 270), t: 1.0pt, scale: 0.45)
  arr((160, 270), (120, 270), t: 1.0pt, scale: 0.45)
  pl(((120, 265), (120, 290)), stroke: st(ink, 0.8pt))
  // 170 ft diameter
  arr((155, 290), (305, 290), t: 1.0pt, scale: 0.5)
  arr((475, 290), (330, 290), t: 1.0pt, scale: 0.5)
  txt(315, 270, [170 ft], size: 7.4pt)
  txt(315, 302, [直径], size: 7.4pt)
  // 425 ft high（竖向）
  arr((400, 230), (400, 440), t: 1.0pt, scale: 0.5)
  arr((400, 640), (400, 450), t: 1.0pt, scale: 0.5)
  txt(390, 445, [高 425 ft], size: 7.4pt, angle: -90deg)
  // 26 in thick
  txt(140, 760, [厚 26 in], size: 7.2pt)
  arr((112, 790), (80, 790), t: 1.0pt, scale: 0.45)
  txt(155, 748, [], size: 6pt)
  // 42 ft high
  arr((555, 700), (525, 745), t: 1.0pt, scale: 0.5)
  txt(480, 700, [高 42 ft], size: 7.2pt)
  // 325 ft diameter
  arr((95, 930), (300, 930), t: 1.0pt, scale: 0.5)
  arr((520, 930), (320, 930), t: 1.0pt, scale: 0.5)
  txt(310, 928, [直径 325 ft], size: 7.4pt)
  // Cool air inlet
  txt(20, 935, [冷], size: 7.4pt)
  txt(20, 970, [空气], size: 7.4pt)
  txt(20, 1005, [入口], size: 7.4pt)
  curve(((70, 920), (95, 900), (110, 875)), stroke: st(ink, 1.0pt))
  arr((100, 890), (108, 878), t: 1.0pt, scale: 0.45)

  // ================= 中间：放大指向箭头 =================
  pl(((560, 790), (650, 845), (600, 810), (640, 720), (520, 670), (585, 745)),
    fill: white, stroke: st(ink, 1.6pt), close: true)

  // ================= 右侧：填料层剖视 =================
  // 自下而上 7 排填料
  let rows = ((650, 640), (610, 575), (570, 510), (530, 445), (490, 380), (450, 315), (405, 250))
  for (y0, yy) in rows {
    packrow(545, y0, 960, 0, thick: 28)
  }
  // 竖向进水立管与横管
  rect(520, 440, 545, 760, fill: white, stroke: st(ink, 1.4pt))
  rect(700, 340, 715, 740, fill: white, stroke: st(ink, 1.0pt))
  // 顶部喷淋横管
  draw.line(P(490, 420), P(1000, 520), stroke: st(ink, 3.0pt))
  draw.line(P(540, 390), P(1000, 480), stroke: st(ink, 2.2pt))
  // 喷淋小喷头
  for i in range(0, 8) {
    let xx = 560 + i * 55
    let yy = 430 + i * 10
    draw.line(P(xx, yy), P(xx + 6, yy + 26), stroke: st(ink, 1.0pt))
  }

  // 顶部上升暖空气箭头
  for (xx, yy) in ((630, 130), (670, 180), (720, 120), (770, 150), (800, 100), (840, 170),
    (880, 90), (930, 130), (970, 70), (1020, 110), (1060, 60), (960, 180)) {
    arr((xx, yy + 120), (xx, yy), t: 1.0pt, scale: 0.5)
  }
  txt(650, 125, [暖空气], size: 8.0pt)

  // 底部下落水滴
  for i in range(0, 70) {
    let xx = 560 + calc.rem(i * 31, 440)
    let yy = 630 + calc.rem(i * 17, 120)
    pl(((xx, yy), (xx + 1, yy + 8)), stroke: st(ink, 0.7pt))
  }
  // 底部上升冷却空气小箭头
  for xx in (600, 650, 700, 760, 820, 880, 940, 1000) {
    arr((xx, 770), (xx, 700), t: 0.9pt, scale: 0.45)
  }
  txt(560, 820, [冷却水], size: 8.0pt)
  txt(560, 860, [落入下方水池], size: 8.0pt)

  // ================= 右侧标注 =================
  // Drift eliminator
  curve(((1120, 130), (1090, 140), (1050, 160)), stroke: st(ink, 1.0pt))
  txt(1130, 120, [收水器], size: 7.6pt, anchor: "west")
  txt(1130, 155, [], size: 7.6pt, anchor: "west")
  // Spray nozzle
  curve(((1110, 280), (1070, 290), (1020, 310)), stroke: st(ink, 1.0pt))
  txt(1120, 275, [喷淋喷嘴], size: 7.6pt, anchor: "west")
  // Hot water input
  draw.line(P(1050, 500), P(1110, 500), stroke: st(ink, 1.0pt))
  txt(1120, 465, [热水], size: 7.6pt, anchor: "west")
  txt(1120, 500, [进口], size: 7.6pt, anchor: "west")
  // Asbestos cement boards (fins)
  curve(((1115, 595), (1080, 600), (1040, 610)), stroke: st(ink, 1.0pt))
  txt(1125, 585, [石棉水泥], size: 7.6pt, anchor: "west")
  txt(1125, 620, [板（翅片）], size: 7.6pt, anchor: "west")
})
