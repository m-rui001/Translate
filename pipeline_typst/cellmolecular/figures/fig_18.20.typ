// 图 18.20 肌球蛋白单体头部与尾部的分离（蛋白酶解）
#import "_kit.typ": *

#fig(985, 911, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5705
  let blue = rgb(90, 140, 210)
  let dblue = rgb(40, 80, 140)
  let red = rgb(230, 30, 30)
  txtl(P(492, 20), (
    "分离肌球蛋白单体",
    "Heads and Tails",
  ), size: fs(62), lh: 1.05, weight: "bold")
  // 顶部：单体（两个头 + 红色轻链 + 卷曲尾）
  rect(P(195, 175), P(545, 275), fill: none, color: rgb(180, 180, 180), lw: 1pt)
  oval(P(230, 200), 28, 34, fill: blue, color: dblue, lw: 1.5pt)
  oval(P(235, 250), 28, 34, fill: blue, color: dblue, lw: 1.5pt)
  seg(P(255, 200), P(285, 210), lw: 4pt, color: red)
  seg(P(258, 245), P(285, 235), lw: 4pt, color: red)
  // 尾部卷曲
  let coil(y) = {
    for k in range(55) {
      let t = k / 54
      let x = 285 + t * 255
      let yy = y + 10 * calc.sin(t * 8 * 3.1416)
      circ(P(x, yy), 7, fill: none, stroke: (paint: blue, thickness: 3pt))
    }
  }
  coil(218)
  // 标注
  txt(P(520, 170), "肌球蛋白", size: fs(36), weight: "bold")
  txt(P(620, 170), "轻链", size: fs(36), weight: "bold", fill: red, style: "italic")
  seg(P(390, 185), P(370, 205), lw: 2pt, color: black)
  seg(P(390, 195), P(370, 230), lw: 2pt, color: black)
  txtl(P(560, 225), ("重肌球蛋白", "链"), size: fs(36), lh: 1.05, weight: "bold", fill: rgb(20, 100, 170), style: "italic")
  // 负染图
  rect(P(195, 280), P(545, 415), fill: rgb(250, 250, 250), color: rgb(70, 70, 70), lw: 1.5pt)
  for k in range(420) {
    let x = 200 + calc.rem(k * 37.3, 340.0)
    let y = 285 + calc.rem(k * 23.7, 125.0)
    circ(P(x, y), 1.5 + calc.rem(k * 2.9, 1.8), fill: rgb(60, 60, 60))
  }
  // 黑色哑铃状轮廓
  oval(P(340, 350), 90, 30, fill: none, color: black, lw: 2pt, dash: (4pt, 3pt))
  // 分叉线
  seg(P(370, 420), P(370, 540), lw: 4pt, color: black)
  seg(P(370, 540), P(235, 585), lw: 4pt, color: black)
  seg(P(370, 540), P(520, 600), lw: 4pt, color: black)
  txtl(P(455, 410), ("特定的蛋白水解酶，", "级分的大小分离"), size: fs(38), lh: 1.08, weight: "bold", anchor: "left")
  // 左下：头部片段
  rect(P(135, 600), P(270, 690), fill: none, color: rgb(180, 180, 180), lw: 1pt)
  oval(P(165, 622), 24, 28, fill: blue, color: dblue, lw: 1.5pt)
  oval(P(170, 665), 24, 28, fill: blue, color: dblue, lw: 1.5pt)
  seg(P(188, 622), P(215, 632), lw: 4pt, color: red)
  seg(P(190, 660), P(215, 648), lw: 4pt, color: red)
  // 小尾残段
  seg(P(215, 640), P(250, 645), lw: 3pt, color: blue)
  seg(P(215, 632), P(250, 625), lw: 3pt, color: blue)
  // 下方负染图
  rect(P(135, 715), P(270, 825), fill: rgb(250, 250, 250), color: rgb(70, 70, 70), lw: 1.5pt)
  for k in range(160) {
    let x = 140 + calc.rem(k * 29.3, 125.0)
    let y = 720 + calc.rem(k * 17.7, 100.0)
    circ(P(x, y), 1.8 + calc.rem(k * 2.1, 1.5), fill: rgb(60, 60, 60))
  }
  txt(P(200, 870), "S1（头部）组分", size: fs(42), weight: "bold")
  // 右下：尾部片段（卷曲尾） + 负染图
  rect(P(390, 610), P(675, 700), fill: none, color: rgb(180, 180, 180), lw: 1pt)
  for k in range(40) {
    let t = k / 39
    let x = 405 + t * 250
    let y1 = 655 + 12 * calc.sin(t * 8 * 3.1416)
    let y2 = 655 - 12 * calc.sin(t * 8 * 3.1416)
    circ(P(x, y1), 7, fill: none, stroke: (paint: blue, thickness: 3pt))
    circ(P(x, y2), 7, fill: none, stroke: (paint: blue, thickness: 3pt))
  }
  rect(P(390, 715), P(675, 820), fill: rgb(250, 250, 250), color: rgb(70, 70, 70), lw: 1.5pt)
  for k in range(380) {
    let x = 395 + calc.rem(k * 43.3, 275.0)
    let y = 720 + calc.rem(k * 21.7, 95.0)
    circ(P(x, y), 1.5 + calc.rem(k * 2.3, 1.8), fill: rgb(60, 60, 60))
  }
  txt(P(610, 865), "尾部组分", size: fs(42), weight: "bold")
})
