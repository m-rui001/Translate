// 图 3.33 —— xkcd 风格手绘折线图：作图耗时 vs 理解图所需时间（原图 800×800）
// 手写体风格坐标轴与粗黑曲线；曲线在 x≈20 之后贴底，x>40 重新抬升；图中央有一个火柴人。
#import "/figures/_vec_common.typ": *
#let W = 800
#let H = 800
#let u = 11 / W

#fig(W, H, u, P => {
  // 坐标轴
  seg(P, 95, 748, 600, 748, paint: black, sw: 2.4pt)
  seg(P, 95, 748, 95, 40, paint: black, sw: 2.4pt)
  // y 轴刻度
  for (v, lab) in ((0, "0"), (250, "250"), (500, "500"), (750, "750"), (1000, "1000")) {
    let yy = 748 - v / 1150 * 660
    seg(P, 95, yy, 82, yy, paint: black, sw: 2.2pt)
    t(P, 70, yy, lab, size: 12pt, anchor: "end")
  }
  // x 轴刻度
  for (v, lab) in ((0, "0"), (10, "10"), (20, "20"), (30, "30"), (40, "40"), (50, "50")) {
    let xx = 140 + v * 9.4
    seg(P, xx, 748, xx, 762, paint: black, sw: 2.2pt)
    t(P, xx, 782, lab, size: 12pt, anchor: "center")
  }
  // 粗黑曲线：x=5 处从图外落入，x=18 附近贴底，x>40 上升
  let pts = ((145, 40), (152, 180), (165, 360), (180, 520), (200, 650), (225, 715), (255, 738), (290, 744), (320, 746), (360, 746), (400, 745), (440, 742), (480, 735), (510, 720), (535, 690), (555, 640), (570, 570), (580, 480), (590, 380), (598, 300))
  ln(P, pts, paint: black, sw: 7pt)
  // 火柴人（位于 x≈33，y≈340）
  let hx = 380
  let hy = 400
  // 头
  let head = ()
  for k in range(0, 25) {
    let a = k * 2 * calc.pi / 24
    head.push((hx + 30 * calc.cos(a), hy - 30 + 22 * calc.sin(a)))
  }
  ln(P, head, closed: true, paint: black, sw: 2pt)
  // 身体
  seg(P, hx, hy - 8, hx, hy + 52, paint: black, sw: 2pt)
  // 手臂（略张开）
  seg(P, hx - 48, hy + 12, hx, hy + 2, paint: black, sw: 2pt)
  seg(P, hx, hy + 2, hx + 52, hy + 8, paint: black, sw: 2pt)
  // 双腿
  seg(P, hx, hy + 52, hx - 28, hy + 100, paint: black, sw: 2pt)
  seg(P, hx, hy + 52, hx + 28, hy + 100, paint: black, sw: 2pt)
  // 轴标签
  t(P, 34, 390, "TIME TO UNDERSTAND PLOT IN MINUTES", size: 12.5pt, anchor: "center", rot: -90deg)
  t(P, 380, 790, "TIME TO MAKE PLOT IN MINUTES", size: 12pt, anchor: "center")
}, size: 8pt, font: ("Comic Sans MS", "Noto Sans SC"))
