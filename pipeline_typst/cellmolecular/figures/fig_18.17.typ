// 图 18.17 从骨骼肌中纯化肌动蛋白与肌球蛋白
#import "_kit.typ": *

#fig(957, 612, (u, P) => {
  let fs(n) = fpt(n, u) * 0.3490
  txt(P(478, 40), "纯化肌动蛋白和肌球蛋白", size: fs(54), weight: "bold")
  txt(P(478, 105), "骨骼肌", size: fs(52), weight: "bold")
  // 顶部操作说明（斜体）
  txt(P(300, 196), "均质化、提取、", size: fs(40), weight: "bold", style: "italic")
  txt(P(665, 196), "旋转，看...", size: fs(40), weight: "bold", style: "italic")
  // 分支箭头
  seg(P(478, 165), P(478, 245), lw: 4pt, color: black)
  seg(P(230, 245), P(725, 245), lw: 4pt, color: black)
  arrow(P(230, 245), P(230, 310), lw: 4pt, color: black, head: 14)
  arrow(P(725, 245), P(725, 310), lw: 4pt, color: black, head: 14)
  txt(P(478, 310), "……电镜下", size: fs(44), weight: "bold")
  // 左：肌动蛋白细丝（5 条波浪线 + 黑色 Z 线）
  let wavy(y, x0, x1) = {
    let q = ()
    for k in range(16) {
      let t = k / 15
      q.push(P(x0 + (x1 - x0) * t, y + 8 * calc.sin(t * 3 * 3.1416)))
    }
    draw.line(..q, stroke: (paint: black, thickness: 3pt))
  }
  wavy(365, 120, 405)
  wavy(415, 105, 420)
  wavy(465, 110, 410)
  wavy(515, 105, 400)
  wavy(560, 125, 415)
  // Z 线（粗黑斜线）
  seg(P(250, 380), P(230, 560), lw: 6pt, color: black)
  txt(P(265, 600), "Z 线上的肌动蛋白", size: fs(50), weight: "bold")
  // 右：肌球蛋白粗丝（粗弯黑线簇）
  let thick = ((700, 590), (760, 520), (820, 460), (870, 400), (890, 330), (910, 290))
  poly(thick.map(t => P(t.at(0), t.at(1))), lw: 7pt, color: black)
  poly(((720, 520), (800, 500), (870, 480), (940, 470)), lw: 7pt, color: black)
  poly(((660, 470), (760, 480), (850, 505), (930, 520)), lw: 7pt, color: black)
  poly(((690, 380), (780, 420), (870, 450), (950, 470)), lw: 7pt, color: black)
  poly(((850, 400), (890, 470), (940, 520), (975, 540)), lw: 7pt, color: black)
  txt(P(740, 600), "肌球蛋白", size: fs(50), weight: "bold")
})
