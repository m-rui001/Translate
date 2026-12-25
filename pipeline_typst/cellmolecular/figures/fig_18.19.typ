// 图 18.19 肌球蛋白粗丝与单体结构
#import "_kit.typ": *

#fig(987, 991, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7491
  let blue = rgb(90, 140, 210)
  let dblue = rgb(40, 80, 140)
  let teal = rgb(70, 130, 160)
  txtl(P(493, 18), (
    "骨骼肌厚（肌球蛋白）",
    "长丝和单体结构",
  ), size: fs(52), lh: 1.08, weight: "bold")
  // 左上小图：肌动蛋白丝 + Z 线
  let wavy(y, x0, x1) = {
    let q = ()
    for k in range(8) {
      let t = k / 7
      q.push(P(x0 + (x1 - x0) * t, y + 4 * calc.sin(t * 3 * 3.1416)))
    }
    draw.line(..q, stroke: (paint: black, thickness: 2pt))
  }
  wavy(155, 205, 300)
  wavy(175, 200, 305)
  wavy(195, 210, 305)
  wavy(215, 200, 300)
  seg(P(272, 140), P(280, 225), lw: 4pt, color: black)
  txtl(P(30, 205), ("分离", "肌肉", "匀浆液"), size: fs(34), lh: 1.05, weight: "bold", anchor: "left")
  // 分支箭头
  arrow(P(190, 250), P(255, 310), lw: 3pt, color: black, head: 12)
  arrow(P(280, 230), P(300, 300), lw: 3pt, color: black, head: 12)
  // 下方粗丝粗黑线簇
  poly(((225, 330), (280, 345), (340, 320)), lw: 5pt, color: black)
  poly(((235, 370), (300, 360), (360, 380)), lw: 5pt, color: black)
  poly(((230, 390), (250, 370), (280, 365), (300, 395)), lw: 5pt, color: black)
  poly(((250, 415), (290, 400), (330, 410)), lw: 5pt, color: black)
  // 向上箭头到 EM
  arrow(P(345, 350), P(385, 290), lw: 3pt, color: black, head: 12)
  // 顶部右侧说明
  txtl(P(360, 135), (
    "高倍率/高分辨率电镜",
    "单个、隔离的“双极”粗丝",
  ), size: fs(32), lh: 1.1, weight: "bold", style: "italic")
  // 高分辨电镜图（灰色纹理矩形）
  rect(P(360, 185), P(910, 340), fill: rgb(180, 180, 180), color: rgb(120, 120, 120), lw: 1pt)
  for k in range(900) {
    let x = 365 + calc.rem(k * 57.3, 540.0)
    let y = 190 + calc.rem(k * 31.7, 145.0)
    let r = 1.5 + calc.rem(k * 2.3, 2.2)
    let br = 100 + int(calc.rem(k * 13.7, 110.0))
    circ(P(x, y), r, fill: rgb(br, br, br))
  }
  // 粗丝在 EM 中的暗带区域
  oval(P(635, 262), 230, 38, fill: rgb(120, 120, 120), color: rgb(100, 100, 100), lw: 1pt)
  // 虚线放大线（从 EM 到下方粗丝）
  let dl(x0, y0, x1, y1) = {
    for k in range(0, 20, step: 1) {
      let t0 = k / 20; let t1 = (k + 0.55) / 20
      seg(P(x0 + (x1 - x0) * t0, y0 + (y1 - y0) * t0), P(x0 + (x1 - x0) * t1, y0 + (y1 - y0) * t1), lw: 3pt, color: black)
    }
  }
  dl(880, 340, 40, 520)
  dl(405, 315, 40, 520)
  // myosin 'heads' 说明
  txt(P(460, 450), "肌球蛋白‘头’", size: fs(36), weight: "bold", fill: rgb(20, 90, 160))
  // 下方粗丝结构：蓝色杆 + 多对头
  let rod(y) = {
    // 杆（两端细中间粗的蓝色条带）
    poly((P(45, y), P(180, y - 5), P(420, y), P(660, y + 5), P(880, y + 2), P(880, y + 22), P(660, y + 18), P(420, y + 25), P(180, y + 15), P(45, y + 22)), close: true, fill: blue, color: dblue, lw: 0.8pt)
  }
  rod(560)
  // 两侧头部（小椭圆）
  for k in range(10) {
    let x = 95 + k * 36
    let dy = 22 * calc.abs(k - 5) / 5
    for s in (-1, 1) {
      let hx = x
      let hy = 560 + 12 + s * (38 + dy)
      seg(P(x, 578), P(hx, hy), lw: 3pt, color: blue)
      oval(P(hx, hy + s * 8), 9, 14, fill: blue, color: dblue, lw: 0.8pt)
    }
  }
  // myosin rod 说明
  txt(P(610, 630), "肌球蛋白棒，", size: fs(34), weight: "bold", fill: rgb(20, 90, 160))
  txt(P(610, 662), "聚合物", size: fs(34), weight: "bold")
  txt(P(610, 694), "肌球蛋白单体", size: fs(34), weight: "bold")
  // 从粗丝到头部的引线
  seg(P(360, 720), P(430, 505), lw: 2pt, color: black)
  seg(P(340, 720), P(500, 500), lw: 2pt, color: black)
  // 单体：两个头 + 红色颈部 + 卷曲尾
  oval(P(290, 690), 30, 38, fill: blue, color: dblue, lw: 1.5pt)
  oval(P(300, 740), 30, 38, fill: blue, color: dblue, lw: 1.5pt)
  seg(P(320, 690), P(355, 700), lw: 4pt, color: rgb(220, 30, 30))
  seg(P(330, 735), P(360, 725), lw: 4pt, color: rgb(220, 30, 30))
  // 尾部卷曲（两股蓝线互相缠绕）
  let coil = ()
  for k in range(40) {
    let t = k / 39
    let x = 365 + t * 250
    let y = 710 + 12 * calc.sin(t * 8 * 3.1416)
    coil.push(P(x, y))
  }
  poly(coil, lw: 4pt, color: blue)
  let coil2 = ()
  for k in range(40) {
    let t = k / 39
    let x = 365 + t * 250
    let y = 710 - 12 * calc.sin(t * 8 * 3.1416)
    coil2.push(P(x, y))
  }
  poly(coil2, lw: 4pt, color: blue)
  txt(P(520, 660), "肌球蛋白尾", size: fs(36), weight: "bold", fill: rgb(20, 90, 160))
  txtl(P(130, 760), ("肌球蛋白", "头"), size: fs(34), lh: 1.0, weight: "bold")
  seg(P(230, 780), P(270, 720), lw: 2pt, color: black)
  seg(P(240, 800), P(285, 755), lw: 2pt, color: black)
  // 底部负染电镜图
  rect(P(250, 830), P(590, 975), fill: rgb(250, 250, 250), color: rgb(80, 80, 80), lw: 1.5pt)
  for k in range(500) {
    let x = 255 + calc.rem(k * 41.3, 330.0)
    let y = 835 + calc.rem(k * 23.7, 135.0)
    let r = 1.5 + calc.rem(k * 3.1, 2.3)
    circ(P(x, y), r, fill: rgb(90, 90, 90))
  }
  // 单个肌球蛋白分子（Y 形）
  seg(P(400, 910), P(330, 880), lw: 3pt, color: black)
  seg(P(400, 910), P(345, 925), lw: 3pt, color: black)
  oval(P(325, 878), 12, 8, fill: rgb(90, 90, 90), color: rgb(60, 60, 60), lw: 1pt)
  oval(P(340, 925), 12, 8, fill: rgb(90, 90, 90), color: rgb(60, 60, 60), lw: 1pt)
  seg(P(400, 910), P(560, 890), lw: 2pt, color: black)
  txtl(P(610, 855), ("负染色", "肌球蛋白单体"), size: fs(34), lh: 1.1, weight: "bold", anchor: "left")
})
