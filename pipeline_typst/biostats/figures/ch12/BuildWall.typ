#import "../_vec_common.typ": *
// 正在砌墙的示意：绿色背景、橙红砖块、双手与抹刀（矢量示意近似）
#fig(2620, 2636, 11 / 2620, P => {
  draw.rect(P(0, 0), P(2620, 2636), fill: rgb("#4a6741"), stroke: none)
  let brick = rgb("#e85020")
  let edge = (paint: rgb("#1a1a1a"), thickness: 10pt)
  // 已砌好的砖墙（底部四层，错缝）
  for row in range(4) {
    let y = 1620 + row * 230
    let off = if calc.rem(row, 2) == 0 { 0 } else { -210 }
    for col in range(6) {
      if row == 0 and col == 5 { continue }
      let x = 220 + off + col * 430
      let jx = 8 * calc.sin(row * 3 + col)
      draw.rect(P(x + jx, y), P(x + 370 + jx, y + 185), fill: brick, stroke: edge, radius: 8pt)
    }
  }
  // 灰浆线
  draw.line(P(100, 1580), P(2560, 1620), stroke: (paint: rgb("#c8c8c8"), thickness: 38pt))
  // 正在放置的最上层砖（左上方）
  draw.rect(P(160, 1120), P(490, 1310), fill: brick, stroke: edge, radius: 8pt)
  // 抹刀与灰浆
  draw.line(P(700, 1320), P(1280, 1180), stroke: (paint: rgb("#9a9a9a"), thickness: 46pt))
  draw.line(P(640, 1360), P(660, 1230), stroke: (paint: rgb("#6a6a6a"), thickness: 26pt))
  draw.line(P(650, 1340), P(980, 1360), stroke: (paint: rgb("#d0d0d0"), thickness: 40pt))
  // 手臂与绿色手套（简化路径）
  draw.line(P(1200, 1100), P(760, 820), stroke: (paint: rgb("#d0c0a0"), thickness: 130pt))
  draw.line(P(2350, 820), P(1750, 1060), stroke: (paint: rgb("#d0c0a0"), thickness: 130pt))
  // 手套
  draw.line(P(700, 950), P(980, 760), stroke: (paint: rgb("#8ac83a"), thickness: 160pt))
  draw.line(P(1750, 1060), P(1500, 880), stroke: (paint: rgb("#8ac83a"), thickness: 160pt))
  // 手套细节指缝
  draw.line(P(760, 860), P(860, 980), stroke: (paint: rgb("#4a8a1a"), thickness: 16pt))
  draw.line(P(1560, 900), P(1640, 1050), stroke: (paint: rgb("#4a8a1a"), thickness: 16pt))
})
