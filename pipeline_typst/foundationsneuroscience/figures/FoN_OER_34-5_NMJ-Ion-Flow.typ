// ============================================================
//  图：神经肌肉接头的离子流（FoN_OER_34-5_NMJ-Ion-Flow，1281x~600）
//  ACh 结合烟碱型受体致 Na+ 内流、K+ 外流 → 终板膜去极化 →
//  电压门控钠通道开放 → 动作电位沿肌纤维传导。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 受体（青绿色双柱）
#let receptor(x, y) = {
  draw.rect(P(x - 9, y - 22), P(x - 2, y + 22), fill: rgb("#2a8a8a"), stroke: 1.2pt + black, radius: 0.02)
  draw.rect(P(x + 2, y - 22), P(x + 9, y + 22), fill: rgb("#2a8a8a"), stroke: 1.2pt + black, radius: 0.02)
}
// 电压门控钠通道（蓝紫色）
#let vg-na(x, y) = {
  draw.rect(P(x - 10, y - 26), P(x - 2, y + 26), fill: rgb("#5a5ad0"), stroke: 1.4pt + black, radius: 0.02)
  draw.rect(P(x + 2, y - 26), P(x + 10, y + 26), fill: rgb("#5a5ad0"), stroke: 1.4pt + black, radius: 0.02)
  draw.circle(P(x - 6, y - 8), radius: 0.02, fill: white, stroke: none)
  draw.circle(P(x + 6, y + 8), radius: 0.02, fill: white, stroke: none)
}
// 离子小圆
#let ion(x, y, lab, col) = {
  draw.circle(P(x, y), radius: 0.065, fill: col, stroke: 1pt + black)
  T(P(x, y), lab, size: 6.5pt, fill: white)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  let oc = 2.4pt + black
  let blu = rgb("#2a4a9a")
  let grn = rgb("#3a9a5a")
  let acho = rgb("#3aa0e0")

  // ---------- 标题 ----------
  T(P(420, 40), [神经肌肉接头], size: 16pt)
  draw.line(P(300, 55), P(540, 55), stroke: 1.4pt + black)

  // ---------- 突触后膜褶皱（上中部） ----------
  draw.bezier(P(250, 120), P(330, 120), P(280, 130), P(310, 128), stroke: oc)
  draw.bezier(P(330, 120), P(330, 180), P(335, 145), P(333, 165), stroke: oc)
  draw.bezier(P(330, 180), P(360, 180), P(345, 190), P(355, 185), stroke: oc)
  draw.bezier(P(360, 180), P(360, 120), P(365, 160), P(362, 140), stroke: oc)
  draw.bezier(P(360, 120), P(430, 120), P(390, 130), P(415, 125), stroke: oc)
  draw.bezier(P(430, 120), P(450, 200), P(445, 150), P(450, 180), stroke: oc)
  draw.bezier(P(450, 200), P(480, 200), P(460, 210), P(475, 205), stroke: oc)
  draw.bezier(P(480, 200), P(480, 120), P(485, 170), P(482, 145), stroke: oc)
  draw.bezier(P(480, 120), P(560, 120), P(510, 130), P(540, 125), stroke: oc)
  draw.bezier(P(560, 120), P(580, 200), P(575, 150), P(580, 180), stroke: oc)
  draw.bezier(P(580, 200), P(620, 200), P(595, 210), P(612, 205), stroke: oc)
  draw.bezier(P(620, 200), P(620, 120), P(625, 170), P(622, 145), stroke: oc)
  draw.bezier(P(620, 120), P(720, 120), P(660, 125), P(700, 122), stroke: oc)
  draw.bezier(P(720, 120), P(760, 260), P(750, 170), P(760, 230), stroke: oc)
  // 褶皱处的受体
  receptor(280, 100)
  receptor(470, 100)
  receptor(600, 100)
  // Na+ 内流、K+ 外流
  ion(330, 70, [Na#super[+]], blu)
  ARR(P(330, 85), P(330, 140), stroke: 1.8pt + black, scale: 0.35)
  ion(280, 60, [K#super[+]], grn)
  ARR(P(280, 180), P(275, 100), stroke: 1.8pt + black, scale: 0.35)
  ion(520, 50, [Na#super[+]], blu)
  ion(640, 60, [Na#super[+]], blu)
  // ACh（蓝色小点）
  for (x, y) in ((420, 70), (440, 95), (550, 80), (500, 60)) {
    draw.circle(P(x, y), radius: 0.035, fill: acho, stroke: 1pt + black)
  }
  T(P(340, 235), [烟碱型], size: 13pt)
  T(P(340, 263), [乙酰胆碱], size: 13pt)
  T(P(340, 291), [受体], size: 13pt)
  // 胞外/胞内标记
  T(P(120, 150), [细胞外], size: 13pt, anchor: "end")
  T(P(120, 180), [细胞内], size: 13pt, anchor: "end")
  draw.line(P(125, 140), P(250, 120), stroke: 1.6pt + black)
  T(P(120, 90), [接头后], size: 13pt, anchor: "end")
  T(P(120, 118), [皱褶], size: 13pt, anchor: "end")
  draw.line(P(125, 100), P(270, 100), stroke: 1.6pt + black)

  // ---------- 左侧：电压门控钠通道 ----------
  let vx = 160
  draw.bezier(P(vx, 70), P(vx + 70, 70), P(vx + 30, 80), P(vx + 70, 75), stroke: oc)
  draw.bezier(P(vx + 70, 70), P(vx + 70, 200), P(vx + 75, 130), P(vx + 72, 170), stroke: oc)
  draw.bezier(P(vx + 70, 200), P(vx, 200), P(vx + 40, 210), P(vx + 10, 205), stroke: oc)
  draw.bezier(P(vx, 200), P(vx, 70), P(vx - 5, 130), P(vx - 2, 100), stroke: oc)
  vg-na(vx + 35, 200)
  T(P(vx + 30, 285), [电压门控], size: 13pt)
  T(P(vx + 30, 313), [钠通道], size: 13pt)

  // ---------- 去极化 ----------
  // 橙色闪电
  draw.line(..(P(330, 390), P(360, 320), P(345, 350), P(365, 360), P(335, 430), P(350, 395)), close: true, fill: rgb("#e0602a"), stroke: 1.4pt + black)
  T(P(300, 500), [去极化], size: 13pt)
  // 膜（水平线）与通道
  draw.bezier(P(250, 360), P(420, 360), P(300, 370), P(380, 365), stroke: oc)
  vg-na(330, 360)
  ion(290, 290, [Na#super[+]], blu)
  ion(360, 390, [Na#super[+]], blu)
  ion(300, 420, [Na#super[+]], blu)
  ion(325, 440, [Na#super[+]], blu)
  ion(380, 420, [Na#super[+]], blu)
  ARR(P(330, 310), P(330, 350), stroke: 1.8pt + black, scale: 0.35)
  ARR(P(330, 440), P(330, 520), stroke: 1.8pt + black, scale: 0.35)

  // ---------- 右侧：动作电位传导 ----------
  // 肌纤维（曲线）
  draw.bezier(P(430, 350), P(520, 300), P(460, 320), P(490, 305), stroke: oc)
  draw.bezier(P(520, 300), P(560, 300), P(540, 300), P(550, 300), stroke: oc)
  draw.bezier(P(560, 300), P(640, 350), P(600, 320), P(625, 340), stroke: oc)
  // 电压门控通道（蓝）
  vg-na(640, 350)
  // 绿色电压门控钾通道
  draw.rect(P(680, 320), P(696, 380), fill: rgb("#3a9a5a"), stroke: 1.6pt + black, radius: 0.04)
  vg-na(760, 350)
  // 动作电位箭头（橙色）
  draw.line(..(P(640, 400), P(660, 440), P(672, 405)), close: true, fill: rgb("#e0602a"), stroke: 1.4pt + black)
  T(P(700, 300), [电压门控], size: 13pt, anchor: "start")
  T(P(700, 328), [离子通道], size: 13pt, anchor: "start")
  draw.line(P(700, 340), P(660, 350), stroke: 1.6pt + black)
  ion(700, 380, [Na#super[+]], blu)
  ion(760, 300, [Na#super[+]], blu)
  ion(780, 390, [Na#super[+]], blu)
  ion(660, 420, [Na#super[+]], blu)
  T(P(720, 460), [动作电位], size: 13pt, anchor: "start")
  ARR(P(720, 480), P(900, 480), stroke: 2pt + black, scale: 0.45)
  // 图例
  draw.circle(P(630, 560), radius: 0.05, fill: acho, stroke: 1pt + black)
  T(P(670, 570), [乙酰胆碱], size: 13pt, anchor: "start")
})
