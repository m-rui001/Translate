// 图 2.61 —— 实际值与估计值随“绘制的环”变化的概率（上下两幅阶梯图）
// 原图：figures/2.61.png（755×1200）
// 说明：红色阶梯为实际值，青色阶梯为估计值；纵轴为概率 0—1，横轴为绘制的环。
#import "hug13_kit.typ": *

#fig(755, 1200, wcm: 10.5, (u, P) => {
  let cyanc = rgb("#00e5e5")
  // 把阶跃序列绘制成阶梯折线
  let step-line(steps, X, Y, col, w: 1.8pt) = {
    let pts = ()
    for i in range(steps.len()) {
      let a = steps.at(i)
      pts.push((X(a.at(0)), Y(a.at(1))))
      if i < steps.len() - 1 {
        pts.push((X(steps.at(i + 1).at(0)), Y(a.at(1))))
      }
    }
    line(u, pts, color: col, w: w)
  }
  // 顶部面板
  let YT(v) = 550 - v * 530
  let X(v) = 120 + v * 0.61
  line(u, ((120, 20), (120, 550)), color: ink, w: 1.5pt)
  line(u, ((120, 550), (740, 550)), color: ink, w: 1.5pt)
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    line(u, ((120, YT(v)), (128, YT(v))), color: ink, w: 1.2pt)
    txt(u, 108, YT(v), str(v), size: 8.5pt, anchor: "east")
  }
  for v in (200, 400, 600, 800) {
    line(u, ((X(v), 550), (X(v), 542)), color: ink, w: 1.2pt)
    txt(u, X(v), 580, str(v), size: 9.12pt)
  }
  txt(u, 50, 300, [概率], size: 10.38pt, rot: -90deg)
  txt(u, 430, 612, [绘制的环], size: 11pt)
  let actual1 = ((0, 0.38), (255, 0.38), (255, 0.25), (310, 0.25), (310, 0.94), (760, 0.94), (760, 0.38), (1000, 0.38))
  step-line(actual1, X, YT, red, w: 2.0pt)
  // 顶部估计阶梯
  let est1 = ()
  for i in range(36) {
    let x0 = i * 28
    let x1 = (i + 1) * 28
    let base = if i < 8 { 0.42 } else if i < 10 { 0.25 } else if i < 26 { 0.93 } else { 0.48 }
    let amp = if i < 8 { 0.10 } else if i < 10 { 0.04 } else if i < 26 { 0.09 } else { 0.10 }
    let val = base + amp * calc.sin(i * 2.3)
    let val2 = if i == 9 { 0.45 } else if i == 10 { 0.20 } else if i == 11 { 0.80 } else if i == 12 { 0.94 } else { val }
    est1.push((x0, if x0 == 0 { 0.50 } else { val }))
    if i == 9 { est1.push((x0 + 12, 0.45)) }
  }
  est1.push((1000, 0.45))
  step-line(est1, X, YT, cyanc, w: 1.7pt)
  // 顶部图例
  swatch(u, 360, 445, 22, fill: red, color: ink, w: 1.8pt)
  txt(u, 450, 462, [实际值], size: 9.75pt, anchor: "west")
  swatch(u, 360, 478, 22, fill: cyanc, color: ink, w: 1.8pt)
  txt(u, 450, 495, [估计值], size: 9.75pt, anchor: "west")

  // 底部面板
  let YB(v) = 1140 - v * 515
  line(u, ((120, 625), (120, 1140)), color: ink, w: 1.5pt)
  line(u, ((120, 1140), (740, 1140)), color: ink, w: 1.5pt)
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    line(u, ((120, YB(v)), (128, YB(v))), color: ink, w: 1.2pt)
    txt(u, 108, YB(v), str(v), size: 8.5pt, anchor: "east")
  }
  for v in (200, 400, 600, 800) {
    line(u, ((X(v), 1140), (X(v), 1132)), color: ink, w: 1.2pt)
    txt(u, X(v), 1170, str(v), size: 9.12pt)
  }
  txt(u, 50, 880, [概率], size: 10.38pt, rot: -90deg)
  txt(u, 430, 1198, [绘制的环], size: 11pt)
  let actual2 = ((0, 0.90), (80, 0.90), (80, 0.48), (290, 0.48), (290, 0.19), (770, 0.19), (770, 0.63), (1000, 0.63))
  step-line(actual2, X, YB, red, w: 2.0pt)
  let est2 = ()
  for i in range(48) {
    let x0 = i * 21
    let base = if i < 4 { 0.80 } else if i < 15 { 0.50 } else if i < 38 { 0.32 } else { 0.62 }
    let amp = if i < 4 { 0.05 } else if i < 15 { 0.16 } else if i < 38 { 0.12 } else { 0.10 }
    let val = base + amp * calc.sin(i * 2.7 + 0.6) + 0.05 * calc.cos(i * 1.3)
    est2.push((x0, if x0 == 0 { 0.85 } else { val }))
  }
  est2.push((1000, 0.62))
  step-line(est2, X, YB, cyanc, w: 1.7pt)
  // 底部图例
  swatch(u, 360, 1035, 22, fill: red, color: ink, w: 1.8pt)
  txt(u, 450, 1052, [实际值], size: 9.75pt, anchor: "west")
  swatch(u, 360, 1068, 22, fill: cyanc, color: ink, w: 1.8pt)
  txt(u, 450, 1085, [估计值], size: 9.75pt, anchor: "west")
})
