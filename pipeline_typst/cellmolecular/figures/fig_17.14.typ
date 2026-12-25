// 图 17.14 网格蛋白包被小泡形成（电镜照片示意近似）
#import "_kit.typ": *

// 面板内灰色颗粒纹理
#let speckle(P, x0, y0, x1, y1, n, seed) = {
  for k in range(n) {
    let x = x0 + 4 + calc.rem(k * (seed * 17.3 + 37.1), x1 - x0 - 8)
    let y = y0 + 4 + calc.rem(k * (seed * 23.7 + 53.9), y1 - y0 - 8)
    let r = 1.2 + calc.rem(k * 3.7, 2.0)
    circ(P(x, y), r, fill: rgb(150, 150, 150))
  }
}

#fig(1089, 720, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7659
  txt(P(544, 34), "网格蛋白包被小泡的形成……", size: fs(42), weight: "bold")
  // 四个面板边框
  let px = ((18, 235), (242, 492), (504, 742), (754, 990))
  for (x0, x1) in px {
    rect(P(x0, 75), P(x1, 505), fill: rgb(248, 248, 248), color: rgb(150, 150, 150), lw: 1pt)
  }
  // 面板 1：质膜内陷（一条下降曲线，双线）
  speckle(P, 20, 78, 232, 502, 70, 1)
  let m1 = ((105, 80), (112, 140), (122, 190), (110, 250), (135, 300), (116, 360), (128, 430), (112, 502))
  poly(m1.map(t => P(t.at(0), t.at(1))), lw: 3pt, color: rgb(90, 90, 90))
  poly(m1.map(t => P(t.at(0) + 12, t.at(1))), lw: 2.5pt, color: rgb(110, 110, 110))
  // 膜外侧绒毛/网格蛋白外衣
  for k in range(18) {
    let t = k / 18
    let y = 90 + t * 390
    seg(P(105 + 8, y), P(92, y + 6), lw: 2pt, color: rgb(100, 100, 100))
  }
  txtl(P(42, 170), ("质", "膜"), size: fs(24), lh: 1.05, weight: "bold", style: "italic", rot: 90deg)
  txtl(P(35, 320), ("受体", "-结合", "货物"), size: fs(26), lh: 1.02, weight: "bold", style: "italic", anchor: "left")
  seg(P(95, 330), P(122, 310), lw: 1.5pt, color: black)
  txt(P(160, 405), "网格蛋白", size: fs(26), weight: "bold", style: "italic", rot: 72deg)
  // 面板 2：正在内陷的包被小窝
  speckle(P, 244, 78, 490, 502, 70, 2)
  // 膜呈大的 Ω 形（上方开口）
  let m2 = ()
  for k in range(25) {
    let t = k / 24
    let x = 420 - t * 110
    let y = 95 + t * 40
    m2.push(P(x, y))
  }
  // 用两条圆弧表示内陷口袋
  arc(P(330, 235), 100, 105, 200, 355, lw: 4pt, color: rgb(90, 90, 90))
  arc(P(330, 235), 100, 105, 5, 170, lw: 4pt, color: rgb(90, 90, 90))
  arc(P(330, 235), 113, 118, 195, 350, lw: 2.5pt, color: rgb(120, 120, 120))
  arc(P(330, 235), 113, 118, 10, 165, lw: 2.5pt, color: rgb(120, 120, 120))
  // 颈部向上延伸的膜
  poly((P(408, 150), P(405, 105), P(398, 78)), lw: 3pt, color: rgb(90, 90, 90))
  poly((P(390, 160), P(388, 110), P(380, 78)), lw: 3pt, color: rgb(90, 90, 90))
  // 网格蛋白刺（沿膜外）
  for k in range(30) {
    let a = (k * 12) * 1deg
    let x = 330 + 120 * calc.cos(a)
    let y = 235 + 125 * calc.sin(a)
    seg(P(x, y), P(x + 10 * calc.cos(a), y + 10 * calc.sin(a)), lw: 1.5pt, color: rgb(110, 110, 110))
  }
  // 受体结合货物（内陷腔内的小点）
  for (x, y) in ((310, 210), (335, 190), (350, 235), (320, 255), (370, 210), (365, 250)) {
    circ(P(x, y), 3, fill: rgb(60, 60, 60))
  }
  txtl(P(272, 165), ("质", "膜"), size: fs(24), lh: 1.05, weight: "bold", style: "italic", rot: 78deg)
  txtl(P(255, 260), ("受体-", "结合的", "货物"), size: fs(26), lh: 1.02, weight: "bold", style: "italic", anchor: "left")
  seg(P(320, 280), P(345, 250), lw: 1.5pt, color: black)
  txt(P(380, 440), "网格蛋白", size: fs(26), weight: "bold", style: "italic")
  seg(P(400, 405), P(360, 350), lw: 1.5pt, color: black)
  // 面板 3：包被小泡即将脱离（膜上圆形小泡）
  speckle(P, 506, 78, 740, 502, 70, 3)
  // 左侧质膜
  seg(P(560, 80), P(556, 500), lw: 4pt, color: rgb(90, 90, 90))
  seg(P(573, 80), P(570, 500), lw: 2.5pt, color: rgb(120, 120, 120))
  // 圆形小泡
  oval(P(635, 300), 82, 92, fill: white, color: rgb(80, 80, 80), lw: 4pt)
  oval(P(635, 300), 96, 106, fill: none, color: rgb(120, 120, 120), lw: 2pt)
  for k in range(28) {
    let a = (k * 13) * 1deg
    let x = 635 + 100 * calc.cos(a)
    let y = 300 + 110 * calc.sin(a)
    seg(P(x, y), P(x + 8 * calc.cos(a), y + 8 * calc.sin(a)), lw: 1.5pt, color: rgb(110, 110, 110))
  }
  txtl(P(620, 285), ("内化的", "货物"), size: fs(28), lh: 1.1, weight: "bold", style: "italic")
  txtl(P(514, 150), ("质", "膜"), size: fs(24), lh: 1.05, weight: "bold", style: "italic", rot: 90deg)
  // 面板 4：游离的包被小泡
  speckle(P, 756, 78, 988, 502, 70, 4)
  oval(P(870, 300), 85, 95, fill: white, color: rgb(80, 80, 80), lw: 4pt)
  oval(P(870, 300), 99, 109, fill: none, color: rgb(120, 120, 120), lw: 2pt)
  for k in range(30) {
    let a = (k * 12) * 1deg
    let x = 870 + 103 * calc.cos(a)
    let y = 300 + 113 * calc.sin(a)
    seg(P(x, y), P(x + 8 * calc.cos(a), y + 8 * calc.sin(a)), lw: 1.5pt, color: rgb(110, 110, 110))
  }
  // 面板下方标签
  let labs = (
    ("网格蛋白-", "包被的", "“凹陷”"),
    ("内陷的", "网格蛋白-", "包被的“凹陷”"),
    ("网格蛋白-", "包被的", "囊泡"),
    ("网格蛋白-", "包被的", "囊泡"),
  )
  for i in range(4) {
    let cx = (126, 367, 623, 872).at(i)
    txtl(P(cx, 520), labs.at(i), size: fs(28), lh: 1.08, weight: "bold", style: "italic")
  }
  // 底部文字
  txtl(P(544, 640), (
    "始于受体对网格蛋白包被小窝中",
    "网格蛋白包被小窝中的特定货物（最左侧）。",
  ), size: fs(40), lh: 1.1, weight: "bold")
})
