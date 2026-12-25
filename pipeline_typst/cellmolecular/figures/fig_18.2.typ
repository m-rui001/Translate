// 图 18.2 细胞骨架成分的结构、极性与组装
#import "_kit.typ": *

#fig(1343, 1247, (u, P) => {
  let fs(n) = fpt(n, u) * 0.8694
  let red = rgb(220, 20, 20)
  let org = rgb(240, 160, 30)
  let blue = rgb(80, 130, 210)
  let dblue = rgb(30, 70, 130)
  txtl(P(672, 20), (
    "结构、极性和组装",
    "细胞骨架元件的",
  ), size: fs(60), lh: 1.08, weight: "bold")
  // ============ Microtubules ============
  txt(P(555, 210), "微管", size: fs(44), weight: "bold", style: "italic")
  // 图例框
  rect(P(100, 275), P(452, 432), fill: white, color: black, lw: 1.5pt)
  circ(P(140, 305), 14, fill: white, stroke: (paint: black, thickness: 1.5pt))
  txt(P(165, 305), "一种微管蛋白", size: fs(32), weight: "bold", anchor: "left")
  circ(P(140, 355), 14, fill: red)
  txt(P(165, 355), "GTP结合微管蛋白", size: fs(32), weight: "bold", anchor: "left")
  circ(P(140, 405), 14, fill: org)
  txt(P(165, 405), "GDP结合的微管蛋白", size: fs(32), weight: "bold", anchor: "left")
  // 异二聚体
  circ(P(510, 360), 22, fill: red)
  txt(P(545, 355), "+", size: fs(40), weight: "bold")
  circ(P(590, 355), 24, fill: white, stroke: (paint: black, thickness: 1.5pt))
  arrow(P(620, 350), P(770, 350), lw: 4pt, color: black, head: 14)
  circ(P(790, 340), 28, fill: white, stroke: (paint: black, thickness: 1.5pt))
  circ(P(782, 378), 26, fill: red)
  txt(P(795, 440), "异源二聚体", size: fs(36), weight: "bold")
  arrow(P(840, 345), P(945, 345), lw: 4pt, color: black, head: 14)
  // 微管段（两列圆球 + 顶端加号）
  txt(P(975, 255), "+", size: fs(42), weight: "bold")
  seg(P(945, 270), P(1005, 270), lw: 3pt, color: black)
  seg(P(975, 240), P(975, 300), lw: 3pt, color: black)
  // 小圆球向上加入（左右各一）
  circ(P(955, 290), 7, fill: red); circ(P(985, 288), 8, fill: white, stroke: (paint: black, thickness: 1.5pt))
  arrow(P(958, 310), P(978, 350), lw: 3pt, color: black, head: 12)
  arrow(P(990, 310), P(982, 350), lw: 3pt, color: black, head: 12)
  // 微管柱（球列）
  for row in range(14) {
    let y = 360 + row * 15
    for col in range(2) {
      let x = 955 + col * 25
      let c = if row < 4 { red } else if row < 8 { org } else if row < 11 { org } else { org }
      if row < 4 {
        circ(P(x, y), 10, fill: (if col == 0 { red } else { white }), stroke: (if col == 0 { none } else { (paint: black, thickness: 1pt) }))
      } else if row < 12 {
        circ(P(x, y), 10, fill: (if col == 0 { org } else { white }), stroke: (if col == 0 { none } else { (paint: black, thickness: 1pt) }))
      } else {
        circ(P(x, y), 10, fill: (if col == 0 { red } else { white }), stroke: (if col == 0 { none } else { (paint: black, thickness: 1pt) }))
      }
    }
  }
  // 解离小圆球（下方）
  circ(P(960, 580), 8, fill: red); circ(P(990, 575), 8, fill: white, stroke: (paint: black, thickness: 1.5pt))
  circ(P(1040, 585), 8, fill: red); circ(P(1070, 580), 8, fill: white, stroke: (paint: black, thickness: 1.5pt))
  arrow(P(985, 545), P(965, 568), lw: 3pt, color: black, head: 12)
  arrow(P(1020, 545), P(1055, 570), lw: 3pt, color: black, head: 12)
  txt(P(1095, 415), "GTP", size: fs(42), weight: "bold")
  txt(P(1095, 465), "水解", size: fs(42), weight: "bold")
  // EM 小图
  rect(P(1240, 300), P(1330, 470), fill: rgb(170, 170, 170), color: black, lw: 1pt)
  for k in range(80) {
    let x = 1245 + calc.rem(k * 37.3, 80.0)
    let y = 305 + calc.rem(k * 29.7, 160.0)
    circ(P(x, y), 2.5, fill: rgb(100, 100, 100))
  }
  // 截面小圆
  oval(P(1285, 480), 30, 30, fill: white, color: black, lw: 1.5pt)
  for k in range(10) {
    let a = (k * 36) * 1deg
    circ(P(1285 + 18 * calc.cos(a), 480 + 18 * calc.sin(a)), 4, fill: white, stroke: (paint: black, thickness: 1pt))
  }
  seg(P(1230, 505), P(1245, 515), lw: 2pt, color: black)
  seg(P(1340, 505), P(1325, 515), lw: 2pt, color: black)
  seg(P(1245, 515), P(1325, 515), lw: 2pt, color: black)
  txt(P(1285, 545), "25 nm", size: fs(36), weight: "bold")
  // ============ Microfilaments ============
  txt(P(165, 535), "微丝", size: fs(44), weight: "bold", style: "italic")
  // G-actin 单体
  for (x, y) in ((130, 665), (200, 675), (170, 730)) {
    circ(P(x, y), 24, fill: rgb(128, 128, 128), stroke: (paint: black, thickness: 1.5pt))
  }
  txtl(P(150, 800), ("G-肌动蛋白", "单体", "标记..."), size: fs(30), lh: 1.08, weight: "bold", style: "italic")
  // 组装箭头
  arrow(P(245, 715), P(360, 700), lw: 4pt, color: black, head: 14)
  arrow(P(230, 760), P(360, 730), lw: 4pt, color: black, head: 14)
  txtl(P(280, 570), ("组装", "(+)端"), size: fs(34), lh: 1.05, weight: "bold")
  // F-actin 双股螺旋（两排灰色球）
  let n = 34
  for i in range(n) {
    let t = i / (n - 1)
    let x = 390 + t * 560
    let y = 700 + 22 * calc.sin(t * 5 * 3.1416)
    let br = 130 + int(50 * t)
    circ(P(x, y + 7), 19, fill: rgb(br, br, br), stroke: (paint: black, thickness: 1pt))
    circ(P(x, y - 7), 19, fill: rgb(br - 10, br - 10, br - 10), stroke: (paint: black, thickness: 1pt))
  }
  txtl(P(690, 805), ("F-肌动蛋白", "（丝状）"), size: fs(32), lh: 1.08, weight: "bold", style: "italic")
  // 解聚箭头
  arrow(P(935, 695), P(1050, 665), lw: 4pt, color: black, head: 14)
  arrow(P(935, 735), P(1050, 750), lw: 4pt, color: black, head: 14)
  txtl(P(950, 575), ("拆卸", "(-) 端"), size: fs(34), lh: 1.05, weight: "bold")
  for (x, y) in ((1120, 635), (1185, 690), (1130, 750)) {
    circ(P(x, y), 24, fill: rgb(128, 128, 128), stroke: (paint: black, thickness: 1.5pt))
  }
  // 微丝 EM 图
  rect(P(1240, 650), P(1335, 765), fill: rgb(20, 80, 20), color: black, lw: 1pt)
  for k in range(8) {
    let y = 660 + k * 13
    seg(P(1242, y), P(1332, y + 4), lw: 2pt, color: rgb(80, 190, 80))
  }
  seg(P(1210, 700), P(1238, 700), lw: 2pt, color: black)
  seg(P(1210, 720), P(1238, 720), lw: 2pt, color: black)
  seg(P(1210, 695), P(1210, 725), lw: 2pt, color: black)
  txt(P(1218, 755), "7 nm", size: fs(34), weight: "bold")
  // ============ Intermediate Filaments ============
  txt(P(290, 925), "中间丝（IFs）", size: fs(44), weight: "bold", style: "italic")
  // 单体（波浪线 + 端部）
  let wavy(x0, y0, x1, y1) = {
    let q = ()
    for k in range(11) {
      let t = k / 10
      let x = x0 + (x1 - x0) * t
      let y = y0 + (y1 - y0) * t + 6 * calc.sin(t * 5 * 3.1416)
      q.push(P(x, y))
    }
    draw.line(..q, stroke: (paint: black, thickness: 2.5pt))
  }
  wavy(60, 948, 235, 955)
  wavy(60, 1030, 235, 1022)
  txt(P(38, 925), "NH₂", size: fs(26), weight: "bold")
  txt(P(220, 925), "COOH", size: fs(26), weight: "bold")
  txt(P(30, 1055), "COOH", size: fs(26), weight: "bold")
  txt(P(220, 1055), "NH₂", size: fs(26), weight: "bold")
  txt(P(160, 1100), "单体", size: fs(36), weight: "bold")
  // 二聚体
  wavy(330, 940, 520, 940)
  wavy(330, 1003, 520, 1003)
  txt(P(330, 920), "COOH", size: fs(26), weight: "bold")
  txt(P(520, 920), "NH₂", size: fs(26), weight: "bold")
  // 二聚体端部棒
  poly((P(325, 935), P(345, 932), P(345, 948), P(325, 952)), close: true, fill: white, color: black, lw: 1.5pt)
  poly((P(510, 935), P(530, 932), P(530, 948), P(510, 952)), close: true, fill: white, color: black, lw: 1.5pt)
  txt(P(430, 1060), "二聚体", size: fs(36), weight: "bold")
  // 四聚体（两条二聚体交错）
  wavy(590, 975, 800, 975)
  for s in (-1, 1) {
    let y = 975 + s * 18
    wavy(590, y, 800, y)
  }
  poly((P(580, 970), P(600, 966), P(600, 982), P(580, 986)), close: true, fill: white, color: black, lw: 1.5pt)
  poly((P(790, 970), P(810, 966), P(810, 982), P(790, 986)), close: true, fill: white, color: black, lw: 1.5pt)
  txt(P(680, 1025), "四聚体", size: fs(36), weight: "bold")
  txtl(P(1030, 915), ("坚韧的绳索-", "像束状"), size: fs(34), lh: 1.05, weight: "bold")
  // 粗绳状束（网格 + 中央黑线）
  let bundle(x0, y0, x1, y1, h) = {
    // 网格
    for k in range(6) {
      let yy = y0 + k * h / 5
      seg(P(x0, yy), P(x1, yy), lw: 1.5pt, color: black)
    }
    for k in range(20) {
      let x = x0 + k * (x1 - x0) / 19
      seg(P(x, y0), P(x + 8, y1), lw: 1pt, color: black)
    }
    // 中央两条粗线
    seg(P(x0, (y0 + y1) / 2 - 4), P(x1, (y0 + y1) / 2 - 4), lw: 4pt, color: black)
    seg(P(x0, (y0 + y1) / 2 + 4), P(x1, (y0 + y1) / 2 + 4), lw: 4pt, color: black)
  }
  bundle(840, 975, 1175, 1005, 70)
  txt(P(1000, 1070), "IF", size: fs(38), weight: "bold")
  // EM 图（黄褐色棒状）
  rect(P(1260, 960), P(1340, 1025), fill: rgb(230, 220, 140), color: black, lw: 1pt)
  for k in range(30) {
    let x = 1265 + calc.rem(k * 23.3, 70.0)
    let y = 964 + calc.rem(k * 17.7, 55.0)
    let br = 120 + int(calc.rem(k * 9.3, 100.0))
    circ(P(x, y), 3, fill: rgb(br, br - 30, 40))
  }
  seg(P(1175, 995), P(1260, 990), lw: 2pt, color: black)
  seg(P(1175, 1035), P(1260, 1010), lw: 2pt, color: black)
  txt(P(1300, 1055), "10nm", size: fs(34), weight: "bold")
})
