// 图 18.12 纤毛摆动与鞭毛旋转运动
#import "_kit.typ": *

#fig(1164, 832, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5958
  let red = rgb(240, 60, 20)
  txt(P(582, 48), "纤毛和鞭毛的运动", size: fs(52), weight: "bold")
  // 红色虚线椭圆（螺旋桨运动轨迹）
  let dashed_oval(cx, cy, rx, ry) = {
    for k in range(0, 60, step: 3) {
      let a0 = k * 6
      let a1 = a0 + 4.5
      arc(P(cx, cy), rx, ry, a0, a1, lw: 2.5pt, color: red)
    }
  }
  dashed_oval(340, 125, 135, 22)
  arrow(P(260, 132), P(245, 140), lw: 2.5pt, color: red, head: 12)
  arrow(P(430, 125), P(445, 118), lw: 2.5pt, color: red, head: 12)
  txt(P(720, 118), "螺旋桨般的运动", size: fs(42), weight: "bold")
  // 左：鞭毛（下方粉色细胞基部 + 黄色膜）
  // 细胞基部
  rect(P(128, 688), P(525, 760), fill: rgb(250, 200, 200), color: black, lw: 1.5pt)
  oval(P(326, 820), 198, 60, fill: rgb(250, 200, 200), color: black, lw: 1.5pt)
  rect(P(128, 760), P(525, 820), fill: rgb(250, 200, 200), color: rgb(250, 200, 200), lw: 0.1pt)
  seg(P(128, 760), P(128, 760), lw: 1.5pt, color: black)
  // 黄色膜带
  rect(P(128, 688), P(535, 706), fill: rgb(235, 220, 20), color: black, lw: 1.5pt)
  // 基体（灰色胶囊）
  rect(P(328, 706), P(372, 760), fill: rgb(130, 130, 130), color: black, lw: 1.5pt, r: 8)
  // 鞭毛形态：实线
  let flag = ((335, 600), (320, 540), (280, 470), (310, 420), (380, 400), (420, 350), (390, 290), (320, 270), (260, 300), (245, 235), (300, 200), (390, 185), (435, 150))
  poly(flag.map(t => P(t.at(0), t.at(1))), lw: 6pt, color: black)
  // 虚线（另两个相位）
  let phase1 = ((335, 600), (350, 545), (395, 490), (370, 435), (300, 410), (245, 360), (255, 300), (320, 275), (390, 260), (420, 205), (370, 165), (290, 165), (260, 130))
  let phase2 = ((335, 600), (300, 540), (270, 480), (290, 430), (355, 400), (400, 350), (375, 290), (310, 255), (250, 280), (280, 220), (350, 200), (430, 180))
  for line in (phase1, phase2) {
    for k in range(0, 22) {
      let t0 = k / 22
      let t1 = (k + 0.55) / 22
      let i = int(t0 * (line.len() - 1))
      let j = int(t1 * (line.len() - 1))
      let a = line.at(calc.min(i, line.len() - 2))
      let b = line.at(calc.min(j, line.len() - 1))
      seg(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), lw: 6pt, color: black)
    }
  }
  // 鞭毛基部竖直段
  seg(P(343, 688), P(343, 600), lw: 6pt, color: black)
  // 被动段括号
  poly((P(303, 580), P(289, 580), P(289, 686), P(303, 686)), lw: 2.5pt, color: black)
  txtl(P(140, 705), ("被动部分", "在运动中"), size: fs(42), lh: 1.05, weight: "bold", anchor: "left")
  txt(P(326, 790), "鞭毛", size: fs(46), weight: "bold")
  txtl(P(560, 760), ("基体", "小体"), size: fs(44), lh: 1.0, weight: "bold")
  arrow(P(455, 750), P(375, 730), lw: 2.5pt, color: black, head: 14)
  // 右侧纤毛基部
  rect(P(640, 688), P(1005, 760), fill: rgb(250, 200, 200), color: black, lw: 1.5pt)
  oval(P(822, 820), 182, 60, fill: rgb(250, 200, 200), color: black, lw: 1.5pt)
  rect(P(640, 760), P(1005, 820), fill: rgb(250, 200, 200), color: rgb(250, 200, 200), lw: 0.1pt)
  rect(P(628, 688), P(1008, 706), fill: rgb(235, 220, 20), color: black, lw: 1.5pt)
  rect(P(795, 706), P(845, 760), fill: rgb(130, 130, 130), color: black, lw: 1.5pt, r: 8)
  // 纤毛实线（弯曲）
  let cil = ((822, 610), (790, 540), (765, 480), (750, 440), (720, 420), (700, 400), (690, 420), (710, 460), (730, 510), (760, 560), (790, 600))
  poly(cil.map(t => P(t.at(0), t.at(1))), lw: 6pt, color: black)
  // 虚线相位（两侧摆动）
  let phA = ((820, 600), (780, 520), (740, 480), (690, 460), (640, 480), (590, 470), (540, 460))
  let phB = ((820, 600), (850, 520), (890, 460), (940, 440), (990, 460), (1030, 450), (1070, 440))
  for line in (phA, phB) {
    for k in range(0, 14) {
      let t0 = k / 14
      let t1 = (k + 0.55) / 14
      let i = int(t0 * (line.len() - 1))
      let j = int(t1 * (line.len() - 1))
      let a = line.at(calc.min(i, line.len() - 2))
      let b = line.at(calc.min(j, line.len() - 1))
      seg(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), lw: 6pt, color: black)
    }
  }
  txt(P(822, 790), "纤毛", size: fs(46), weight: "bold")
  // 前后摆动说明 + 红色虚线轨迹
  txtl(P(900, 250), ("来回", "摆动"), size: fs(42), lh: 1.05, weight: "bold")
  let q = ()
  for k in range(50) {
    let t = k / 49
    let x = 600 + 420 * t
    let y = 360 + 50 * calc.sin(t * 2 * 3.1416) - 60 * t
    if calc.rem(k, 2) == 0 { q.push(P(x, y)) }
  }
  // 用短弧段画虚线轨迹
  for k in range(0, 30, step: 2) {
    let t0 = k / 30
    let t1 = (k + 0.9) / 30
    let x0 = 580 + 440 * t0; let y0 = 340 + 45 * calc.sin(t0 * 6.283) - 55 * t0
    let x1 = 580 + 440 * t1; let y1 = 340 + 45 * calc.sin(t1 * 6.283) - 55 * t1
    seg(P(x0, y0), P(x1, y1), lw: 2.5pt, color: red)
  }
  arrow(P(1000, 290), P(1020, 315), lw: 2.5pt, color: red, head: 12)
  for k in range(0, 20, step: 2) {
    let t0 = k / 20
    let t1 = (k + 0.9) / 20
    let x0 = 580 + 410 * t0; let y0 = 420 + 25 * calc.sin(t0 * 6.283)
    let x1 = 580 + 410 * t1; let y1 = 420 + 25 * calc.sin(t1 * 6.283)
    seg(P(x0, y0), P(x1, y1), lw: 2.5pt, color: red)
  }
  arrow(P(990, 445), P(1010, 455), lw: 2.5pt, color: red, head: 12)
})
