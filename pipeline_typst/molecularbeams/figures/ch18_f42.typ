// 图 18.42　He 双激发态的共振激发、ICD 能量转移与光电子谱
// 左：天线原子（Antenna）受共振激发，通过 ICD 把能量传给接收原子（Receiver）并电离；
// 右：光子能量 23.02–23.11 eV 下的光电子谱（He(1s3p) 标线），实验点为黑点带误差棒，
//     红线为总拟合，彩线为各末态分量（1s3dσ/π、1s3pπ）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1370
#let H = 546
#let w-cm = 15
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// 双曲形势阱外壁：从阱口外展 66.5 px 渐近收窄到 7.5 px 的竖直通道
#let arm-x(cx, y, ytop, dir) = {
  let dy = calc.max(0, y - ytop)
  let dx = calc.max(7.5, 66.5 / calc.pow(1 + dy / 12, 0.9))
  cx + dir * dx
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let red = rgb("#cc1f1f")

  // ══════════════ 左侧示意图 ══════════════

  // ── 光子场：高斯包络的红色波包 + 箭头 ──
  draw.content(P(14, 77), text(size: 7.8pt, fill: red)[光子场], anchor: "west")
  let ph = ()
  for i in range(0, 121) {
    let x = 4 + i
    let env = 46 * calc.exp(-calc.pow((x - 62) / 20, 2))
    let y = 158 - env * calc.cos(2 * calc.pi * (x - 62) / 13)
    if x < 20 { y = 158 - 2 * calc.cos(2 * calc.pi * (x - 62) / 13) }
    ph.push((x, y))
  }
  draw.line(..ph.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + red)
  draw.line(P(112, 158), P(131, 158), stroke: 1.3pt + red)
  draw.line(P(131, 158), P(122, 152), stroke: 1.3pt + red)
  draw.line(P(131, 158), P(122, 164), stroke: 1.3pt + red)

  // ── 势阱绘制 helper ──
  // (cx, ytop, ylevel, ybot, lw, bottom-bar?, arrow 方式)
  let well(cx, ytop, ylevel, ybot, levelw, arrow: "none", botbar: false, ibot: 0) = {
    // 左右外壁
    for dir in (-1, 1) {
      let pts = ()
      for yy in range(0, 131) {
        let y = ytop + yy
        pts.push((arm-x(cx, y, ytop, dir), y))
      }
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + ink)
    }
    // 束缚能级横线
    draw.line(P(cx - levelw, ylevel), P(cx + levelw, ylevel), stroke: 0.8pt + ink)
    // 底部短横线
    if botbar {
      draw.line(P(cx - 7.5, ibot), P(cx + 7.5, ibot), stroke: 0.8pt + ink)
    }
    // 竖直箭头
    if arrow == "double" {
      draw.line(P(cx, ylevel + 5), P(cx, ibot - 5), stroke: 0.8pt + ink)
      // 上下箭头翼
      draw.line(P(cx, ylevel + 5), P(cx - 3.5, ylevel + 13), stroke: 0.8pt + ink)
      draw.line(P(cx, ylevel + 5), P(cx + 3.5, ylevel + 13), stroke: 0.8pt + ink)
      draw.line(P(cx, ibot - 5), P(cx - 3.5, ibot - 13), stroke: 0.8pt + ink)
      draw.line(P(cx, ibot - 5), P(cx + 3.5, ibot - 13), stroke: 0.8pt + ink)
    } else if arrow == "down" {
      draw.line(P(cx, ylevel + 6), P(cx, ibot - 4), stroke: 0.8pt + ink)
      draw.line(P(cx, ibot - 4), P(cx - 3.5, ibot - 14), stroke: 0.8pt + ink)
      draw.line(P(cx, ibot - 4), P(cx + 3.5, ibot - 14), stroke: 0.8pt + ink)
    }
  }
  // 左上：天线原子（共振激发）
  well(183.5, 38, 71, 162, 20.5, arrow: "double", botbar: true, ibot: 147)
  // 左下：天线原子（ICD 能量转移后）
  well(183.5, 350, 382, 478, 20.5, arrow: "down", botbar: true, ibot: 457)
  // 右上：接收原子
  well(522.5, 54, 107, 176, 14.5)
  // 右下：接收原子（被电离）
  well(522.5, 350, 402, 477, 14.5)
  // 电离箭头（自右下阱能级向上穿出）
  draw.line(P(539.5, 402), P(539.5, 312), stroke: 0.9pt + ink)
  draw.line(P(539.5, 312), P(535, 323), stroke: 0.9pt + ink)
  draw.line(P(539.5, 312), P(544, 323), stroke: 0.9pt + ink)

  // ── 红色 ICD 波（沿曲线振荡，连接两天线原子）──
  let icd = ()
  for i in range(0, 300) {
    let x = 206 + i
    // 基线：左端 390 上升到中部 ~325，右端再下降到 405
    let yc = if x < 240 { 390 - (x - 206) / 34 * 62 } else if x < 460 { 328 } else { 328 + calc.pow((x - 460) / 42, 2) * 77 }
    let env = if x < 226 { (x - 206) / 20 } else if x > 482 { calc.max(0, (506 - x) / 24) } else { 1.0 }
    let y = yc - env * 24 * calc.sin(2 * calc.pi * (x - 232) / 48 - 0.9)
    icd.push((x, y))
  }
  draw.line(..icd.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + red)

  // ── 文字标注 ──
  draw.content(P(263, 95), text(size: 8.5pt)[共振])
  draw.content(P(262, 130), text(size: 8.5pt)[激发])
  draw.content(P(184, 207), text(size: 7.8pt)[天线原子])
  draw.content(P(683, 207), text(size: 7.8pt)[接收原子])
  draw.content(P(184, 518), text(size: 7.8pt)[天线原子])
  draw.content(P(683, 518), text(size: 7.8pt)[接收原子])
  draw.content(P(556, 308), text(size: 7.8pt)[电离], anchor: "west")
  draw.content(P(376, 380), text(size: 8pt, fill: red)[能量转移])
  draw.content(P(375, 412), text(size: 8pt, fill: red)[经由 ICD])

  // ══════════════ 右侧光电子谱 ══════════════
  let pL = 749.5
  let pB = 472.5
  let pR = 1355
  let pT = 42
  // 横轴：23.04 eV 在 x=834，7500 px/eV
  let EX(E) = 834 + (E - 23.04) * 7500
  // 纵轴：0 在 472.5，200 计数 = 123 px
  let EY(c) = 472.5 - c * 0.615

  draw.line(P(pL, pT), P(pL, pB), stroke: 0.9pt + ink)
  draw.line(P(pL, pB), P(pR, pB), stroke: 0.9pt + ink)

  // 横轴刻度（每 0.005 eV，0.02 标数字）
  for k in range(0, 16) {
    let E = 23.03 + k * 0.005
    let x = EX(E)
    let len = if calc.rem(k, 4) == 0 { 9 } else { 5 }
    draw.line(P(x, pB), P(x, pB + len), stroke: 0.8pt + ink)
  }
  for E in (23.04, 23.06, 23.08, 23.10) {
    // 用两位小数标签
    let s = if E == 23.04 { "23.04" } else if E == 23.06 { "23.06" } else if E == 23.08 { "23.08" } else { "23.10" }
    draw.content(P(EX(E), 497), text(size: 6.6pt)[#s])
  }
  // 纵轴刻度（每 50 计数，200 标数字）
  for k in range(0, 15) {
    let c = k * 50
    let y = EY(c)
    let len = if calc.rem(k, 4) == 0 { 10 } else { 5 }
    draw.line(P(pL, y), P(pL - len, y), stroke: 0.8pt + ink)
    if calc.rem(k, 4) == 0 {
      draw.content(P(737, y), text(size: 6.6pt)[#c], anchor: "east")
    }
  }
  draw.content(P(1056, 527), text(size: 8pt)[光子能量（eV）])
  draw.content(P(682, 340), text(size: 8pt, rotate(-90deg, reflow: true)[计数]))

  // ── 分量峰（高斯）与总拟合（红线）──
  let gauss(x, c, h, s) = h * calc.exp(-calc.pow((x - c) / s, 2) / 2)
  let comps = (
    (880, 85, 11, rgb("#2c8c2c")),
    (990, 200, 9, rgb("#1f6b3a")),
    (1052, 290, 9, rgb("#2646a8")),
    (1092, 435, 12, rgb("#7fb0cc")),
    (1136, 590, 14, rgb("#d6278f")),
    (1172, 165, 10, rgb("#e07b1f")),
    (1166, 35, 8, rgb("#e6c020")),
  )
  for (c, h, s, col) in comps {
    let pts = ()
    for i in range(0, 1001) {
      let x = 824 + i * 0.5
      let v = 8 + gauss(x, c, h, s)
      pts.push((x, EY(v)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.7pt + col)
  }
  // 总拟合（粗红线）
  let tot = ()
  for i in range(0, 1001) {
    let x = 824 + i * 0.5
    let v = 8.0
    for (c, h, s, col) in comps {
      v += gauss(x, c, h, s)
    }
    tot.push((x, EY(v)))
  }
  draw.line(..tot.map(p => P(p.at(0), p.at(1))), stroke: 1.05pt + red)

  // ── He(1s3p) 蓝色标线 ──
  let blue = rgb("#2b3fa0")
  draw.line(P(1187.5, 90), P(1187.5, pB), stroke: 1.0pt + blue)
  draw.rect(P(1183, 80), P(1192, 89), fill: blue, stroke: none)
  draw.content(P(1196, 82), text(size: 6.4pt, fill: blue)[He(1s3p)], anchor: "west")

  // ── 实验数据点（黑点 + 垂直误差棒）──
  let dots = (
    (763,466), (770,466), (777,467), (784,467), (796,465), (803,465), (808,460),
    (813,465), (820,464), (826,459), (836,460), (847,455), (860,443), (867,442),
    (872,425), (879,421), (892,431), (902,450), (905,443), (911,448), (918,453),
    (925,452), (932,450), (939,450), (946,449), (952,445), (958,439), (963,433),
    (968,427), (975,411), (985,388), (992,353), (997,361), (1006,373), (1010,380),
    (1014,399), (1018,415), (1031,397), (1056,302), (1058,309), (1068,307),
    (1074,299), (1078,241), (1081,284), (1086,242), (1094,200), (1100,213),
    (1103,222), (1109,235), (1111,244), (1118,269), (1125,245), (1140,88),
    (1145,107), (1163,356), (1171,337), (1174,345), (1184,415), (1190,440),
    (1204,461), (1216,465), (1223,466), (1230,465), (1240,466), (1256,467),
    (1263,466), (1278,466), (1292,466), (1299,467), (1306,462), (1312,466),
    (1321,467), (1328,466), (1336,466), (1351,467),
  )
  for (x, y) in dots {
    let err = 6
    if y < 460 { err = 10 }
    draw.line(P(x, y - err), P(x, y + err), stroke: 0.8pt + ink)
    draw.circle(P(x, y), radius: 2.9 * u, fill: ink, stroke: none)
  }

  // ── 峰标注（1–6，末态与振动量子数）──
  let lab(cx, y, s, size: 6.3pt) = draw.content(P(cx, y), text(size: size)[#s])
  // 峰 1
  lab(866, 352, "1")
  lab(866, 374, "1s3dπ")
  lab(866, 396, "v=0")
  // 峰 2
  lab(990, 284, "2")
  lab(990, 306, "1s3dσ")
  lab(990, 327, "v=0")
  // 峰 3
  lab(1040, 214, "3")
  lab(1040, 236, "1s3dπ")
  lab(1040, 258, "v=1")
  // 峰 4 与 5 的叠排标注列
  lab(1086, 35, "4")
  lab(1090, 81, "v=0")
  lab(1087, 101, "1s3dσ")
  lab(1090, 123, "v=1")
  lab(1087, 144, "1s3pπ")
  lab(1090, 166, "v=1")
  lab(1087, 58, "1s3pπ")
  // 峰 5
  lab(1147, 9, "5")
  lab(1146, 38, "1s3pπ")
  lab(1148, 58, "v=2")
  // 峰 6
  lab(1216, 314, "6")
  lab(1213, 338, "1s3pπ")
  lab(1217, 360, "v=3")
})
