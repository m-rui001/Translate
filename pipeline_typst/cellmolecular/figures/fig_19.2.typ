// 图 19.2 细胞周期：间期与有丝分裂各阶段
#import "_kit.typ": *

// 环形扇区（圆环带）
#let sector(P, cx, cy, r0, r1, a0, a1, col) = {
  let pts = ()
  let n = 8
  for k in range(n + 1) {
    let a = (a0 + (a1 - a0) * k / n) * 1deg
    pts.push(P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)))
  }
  for k in range(n + 1) {
    let a = (a1 + (a0 - a1) * k / n) * 1deg
    pts.push(P(cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)))
  }
  poly(pts, close: true, fill: col, color: black, lw: 1.5pt)
}

#fig(1157, 787, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4747
  let blue = rgb(30, 90, 140)
  txtl(P(578, 18), (
    "有丝分裂的阶段和",
    "相间的“安静时间”",
  ), size: fs(52), lh: 1.08, weight: "bold")
  // 粗圆环（双线圆环）
  let cx = 345; let cy = 460; let r1 = 290; let r0 = 248
  circ(P(cx, cy), r1, fill: none, stroke: (paint: blue, thickness: 2.5pt))
  circ(P(cx, cy), r0, fill: none, stroke: (paint: blue, thickness: 2.5pt))
  // 右侧有丝分裂扇区（4 段彩色）
  let ang0 = -22; let ang1 = 20
  sector(P, cx, cy, r0, r1, -23, -11, rgb(140, 20, 20))
  sector(P, cx, cy, r0, r1, -11, 0, rgb(255, 240, 0))
  sector(P, cx, cy, r0, r1, 0, 11, rgb(235, 20, 20))
  sector(P, cx, cy, r0, r1, 11, 23, rgb(20, 150, 60))
  // 左侧弧形文字 interphase
  txt(P(92, 395), "间期", size: fs(48), weight: "bold", rot: -68deg)
  // mitosis 标签与引线
  txt(P(355, 440), "有丝分裂", size: fs(48), weight: "bold")
  seg(P(475, 440), P(530, 420), lw: 3pt, color: black)
  seg(P(475, 452), P(530, 500), lw: 3pt, color: black)
  // 右侧各阶段标签与引线
  txt(P(720, 270), "前期", size: fs(48), weight: "bold", anchor: "left")
  seg(P(665, 275), P(560, 355), lw: 3pt, color: black)
  txt(P(710, 365), "中期", size: fs(48), weight: "bold", anchor: "left")
  seg(P(655, 370), P(575, 425), lw: 3pt, color: black)
  txt(P(700, 450), "后期", size: fs(48), weight: "bold", anchor: "left")
  seg(P(645, 458), P(580, 475), lw: 3pt, color: black)
  txt(P(680, 535), "末期/细胞分裂", size: fs(46), weight: "bold", anchor: "left")
  seg(P(625, 520), P(575, 480), lw: 3pt, color: black)
})
