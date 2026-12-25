// 图 5.9：多孔介质毛细压力曲线与孔道网络中的压力/流量分布
// 左：毛细压力 p_cap 随饱和度 s 的变化（p_t 为阈值压力，三个空心圆为数据点）；
// 右：催化层—扩散层截面，浅蓝块为入口，三层孔道网络（深蓝/中蓝/浅蓝）及局部速度 u_1、l_∥、最大孔半径 2r_max。
// 原图 1792 × 628 px
#set page(width: 16cm, height: 16 * 628 / 1792 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1792
#let H = 628
#let CW = 16
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-dark = rgb("#1b5d8e")
#let c-mid = rgb("#6ea6ce")
#let c-light = rgb("#bcd6ed")
#let c-gray = rgb("#eaeaea")

// 像素点列 → CeTZ 点列
#let pts(list) = list.map(((x, y)) => P(x, y))

// Catmull-Rom 平滑：把折线点列转为多段三次贝塞尔（经过所有给定点）
#let smooth(list, stroke) = {
  let n = list.len()
  if n < 2 { return }
  for i in range(n - 1) {
    let p0 = list.at(calc.max(0, i - 1))
    let p1 = list.at(i)
    let p2 = list.at(i + 1)
    let p3 = list.at(calc.min(n - 1, i + 2))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    draw.bezier(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)),
      P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: stroke)
  }
}

// 实心箭头
#let _arrow(a, b, thickness: 1.5pt, scale: 1.3) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#let s-dark = (paint: c-dark, thickness: 3.0pt)
#let s-mid = (paint: c-mid, thickness: 2.6pt)
#let s-light = (paint: c-light, thickness: 1.4pt)
#let s-dash = (paint: c-ink, thickness: 0.9pt, dash: (5pt, 4pt))

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======================= 左图：p_cap–s 曲线 =======================
  // 坐标轴（带箭头）
  _arrow(P(108, 543), P(108, 232), thickness: 1.4pt, scale: 1.25)
  _arrow(P(108, 543), P(603, 543), thickness: 1.4pt, scale: 1.25)

  // p_t 阈值压力的水平/竖直虚线
  draw.line(P(108, 460), P(600, 460), stroke: s-dash)
  draw.line(P(600, 460), P(600, 543), stroke: s-dash)

  // 浅蓝色毛细压力曲线（随 s 增大而升高）
  draw.line(..pts(((108, 460), (180, 422), (255, 379), (320, 349), (387, 326), (416, 314))),
    stroke: (paint: c-light, thickness: 2.2pt))

  // 三个空心数据圆点
  for (cx, cy) in ((108, 460), (255, 379), (387, 326)) {
    draw.circle(P(cx, cy), radius: 8.5 * u, fill: white, stroke: 1.2pt + c-ink)
  }

  // 左图文字
  draw.content(P(114, 205), text(size: 13pt)[$p_"cap"$], anchor: "center")
  draw.content(P(68, 448), text(size: 13pt)[$p_"t"$], anchor: "center")
  draw.content(P(85, 579), text(size: 12pt)[0], anchor: "center")
  draw.content(P(370, 582), text(size: 12pt)[$s$], anchor: "center")
  draw.content(P(600, 573), text(size: 12pt)[1], anchor: "center")

  // ======================= 右图：孔道网络 =======================
  // 入口浅蓝块（左侧）
  draw.rect(P(812, 112), P(897, 590), fill: c-light, stroke: none)

  // 扩散层灰色基底（上下边界缓慢起伏）
  let gray = (
    (899, 113), (950, 132), (1000, 143), (1050, 150), (1100, 152), (1150, 150),
    (1200, 146), (1250, 141), (1300, 135), (1350, 128), (1400, 122), (1450, 117),
    (1500, 115), (1550, 114), (1574, 114),
    (1574, 589), (1550, 585), (1500, 577), (1450, 571), (1400, 568), (1350, 566),
    (1300, 566), (1250, 568), (1200, 571), (1150, 574), (1100, 579), (1050, 583),
    (1000, 585), (950, 588), (899, 590),
  )
  draw.line(..pts(gray), close: true, fill: c-gray, stroke: 0.9pt + c-ink)

  // ---- 深蓝主孔道（3 条）----
  // D1：左上方斜向下穿，再抬升至右侧
  smooth(((895, 128), (935, 145), (980, 164), (1025, 187), (1050, 228), (1072, 258),
    (1092, 280), (1115, 287), (1160, 275), (1205, 263), (1250, 253), (1295, 248),
    (1340, 251), (1385, 258), (1430, 270), (1450, 277), (1475, 284), (1500, 286),
    (1525, 285), (1550, 280), (1574, 272)), s-dark)
  // D2：中部孔道（带 u1/l∥ 标注与局部小波动）
  smooth(((895, 383), (935, 375), (960, 360), (1008, 366), (1040, 384), (1088, 382),
    (1140, 376), (1200, 364), (1220, 364), (1232, 380), (1242, 398), (1252, 394),
    (1260, 380), (1280, 378), (1304, 384), (1320, 392), (1340, 400), (1368, 414),
    (1400, 406), (1440, 390), (1450, 385), (1475, 378), (1500, 372), (1525, 368),
    (1550, 365), (1574, 362)), s-dark)
  // D3：底部孔道
  smooth(((895, 442), (925, 432), (950, 427), (975, 441), (1000, 452), (1022, 460),
    (1040, 483), (1058, 522), (1078, 543), (1100, 551), (1130, 552), (1160, 542),
    (1200, 527), (1250, 512), (1295, 502), (1340, 500), (1385, 511), (1430, 527), (1450, 532),
    (1475, 536), (1500, 539), (1525, 540), (1550, 540), (1574, 539)), s-dark)

  // ---- 中蓝孔道（3 条）----
  // M1：顶部波浪形孔道
  smooth(((895, 208), (935, 207), (980, 205), (1025, 193), (1060, 170), (1090, 166),
    (1115, 168), (1160, 173), (1205, 182), (1250, 192), (1295, 196), (1320, 193),
    (1340, 190), (1365, 175), (1395, 166), (1420, 169), (1450, 181), (1475, 199),
    (1500, 181), (1525, 162), (1550, 159), (1574, 163)), s-mid)
  // M2：中部先小幅起伏、再形成大拱并在右侧回落
  smooth(((895, 286), (935, 296), (960, 291), (980, 282), (992, 286), (1004, 314),
    (1018, 338), (1035, 343), (1052, 330), (1070, 315), (1090, 295), (1115, 274),
    (1140, 246), (1160, 235), (1185, 220), (1205, 216), (1218, 213), (1230, 240),
    (1242, 288), (1252, 306), (1264, 314), (1295, 323), (1340, 327), (1385, 335),
    (1430, 334), (1450, 332), (1475, 328), (1500, 324), (1525, 320), (1550, 316),
    (1574, 313)), s-mid)
  // M3：下方斜向孔道（右端汇入 D3）
  smooth(((895, 468), (940, 437), (980, 428), (1025, 426), (1070, 435), (1115, 444),
    (1160, 454), (1205, 464), (1250, 475), (1295, 486), (1340, 495), (1400, 510),
    (1430, 520), (1455, 530)), s-mid)

  // ---- 浅蓝细孔道（3 条）----
  // L1：左上细孔道，向上越过 D1 后并入 M1
  smooth(((895, 240), (935, 247), (970, 240), (1000, 228), (1030, 205), (1055, 190),
    (1085, 186), (1110, 195), (1150, 203), (1205, 205), (1250, 201), (1285, 195)), s-light)
  // L2：中部细孔道（穿过 u1 下方），右端并入 M2
  smooth(((895, 340), (935, 350), (980, 338), (1025, 339), (1070, 355), (1115, 350),
    (1160, 332), (1205, 325), (1250, 322), (1290, 325)), s-light)
  // L3：下方拱形细孔道，右端并入 M3
  smooth(((895, 522), (923, 490), (957, 443), (980, 413), (998, 404), (1015, 430),
    (1032, 454), (1048, 464), (1065, 468), (1085, 465), (1110, 457), (1140, 448)), s-light)

  // u1 处沿 D2 的黑色双向小箭头
  draw.line(P(899, 371), P(940, 371), P(990, 378), P(1030, 385), P(1061, 390),
    stroke: 1.2pt + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: 1.0),
           end: (symbol: "stealth", fill: c-ink, scale: 1.0)))

  // 2r_max：D2 上的最大孔圆、两条发散虚线及竖直双向箭头
  draw.circle(P(1522, 365), radius: 9 * u, fill: white, stroke: 1.3pt + c-ink)
  draw.line(P(1531, 370), P(1575, 391), stroke: s-dash)
  draw.line(P(1531, 375), P(1608, 412), stroke: s-dash)
  draw.line(P(1608, 392), P(1608, 437), stroke: 1.0pt + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: 0.9),
           end: (symbol: "stealth", fill: c-ink, scale: 0.9)))
  draw.content(P(1693, 415), text(size: 13pt)[$2 r_"max"$], anchor: "center")

  // 右图文字
  draw.content(P(910, 68), text(size: 12pt)[0], anchor: "center")
  draw.content(P(1220, 56), text(size: 13pt)[$x$], anchor: "center")
  _arrow(P(1151, 92), P(1291, 92), thickness: 1.3pt, scale: 1.15)
  draw.content(P(1567, 60), text(size: 13pt)[$L$], anchor: "center")
  draw.content(P(691, 267), text(size: 13pt)[$p_0 + p_"cap"$], anchor: "center")
  draw.content(P(1652, 267), text(size: 13pt)[$p_0$], anchor: "center")
  draw.content(P(931, 336), text(size: 13pt)[$u_1$], anchor: "center")
  draw.content(P(1090, 398), text(size: 13pt)[$l_(parallel)$], anchor: "center")
})
