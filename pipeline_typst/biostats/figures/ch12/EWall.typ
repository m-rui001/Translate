#import "../_vec_common.typ": *
// 完工的砖墙与锤子（绿色背景、橙红砖块、矢量示意近似）
#fig(2854, 2039, 11 / 2854, P => {
  draw.rect(P(0, 0), P(2854, 2039), fill: rgb("#4a6741"), stroke: none)
  let brick = rgb("#e85020")
  let edge = (paint: rgb("#1a1a1a"), thickness: 10pt)
  // 七层错缝砖墙
  for row in range(7) {
    let y = 180 + row * 250
    let off = if calc.rem(row, 2) == 0 { 0 } else { -170 }
    for col in range(8) {
      if (row == 0 and col >= 4) or (row == 1 and col >= 6) or (row == 6 and col >= 7) { continue }
      let x = 420 + off + col * 330
      let jy = 8 * calc.sin(row * 2 + col)
      draw.rect(P(x, y + jy), P(x + 285, y + 205 + jy), fill: brick, stroke: edge, radius: 6pt)
    }
  }
  // 灰浆
  draw.line(P(420, 120), P(2400, 200), stroke: (paint: rgb("#c8c8c8"), thickness: 30pt))
  // 左侧手掌与手臂
  draw.line(P(0, 360), P(320, 520), stroke: (paint: rgb("#8ac83a"), thickness: 170pt, cap: "round"))
  draw.line(P(320, 520), P(500, 440), stroke: (paint: rgb("#8ac83a"), thickness: 140pt, cap: "round"))
  draw.line(P(360, 500), P(390, 640), stroke: (paint: rgb("#4a8a1a"), thickness: 16pt))
  // 垂下的小锤/铅锤
  draw.line(P(330, 560), P(330, 900), stroke: (paint: rgb("#1a1a1a"), thickness: 10pt))
  draw.rect(P(290, 900), P(380, 980), fill: rgb("#9a9a9a"), stroke: edge, radius: 6pt)
  // 墙右侧的小裂缝
  draw.line(P(2380, 760), P(2420, 810), P(2390, 850), stroke: (paint: rgb("#1a1a1a"), thickness: 6pt))
})
