// 图 2.1：一维 L = 16 渗流系统的一个实现
// 上排为占据状态，中排为团簇编号，下排标出尺寸 4 团簇的端格点与相邻空位。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 7.62cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let W = 1405
#let H = 739
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

// 16 个格点的占据状态（1 = 灰色占据，0 = 白色空位）
#let occ = (1,0,0,1,0,1,1,1,1,0,1,1,0,0,1,0)
// 各占据格点所属团簇编号；0 表示空位
#let clu = (1,0,0,2,0,3,3,3,3,0,4,4,0,0,5,0)

// 画一条带两端箭头的水平线
#let harrow(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: (thickness: 0.8pt, paint: black),
    mark: (start: "stealth", end: "stealth"))
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 12
  let cw = 86.25
  let ch = 87

  // ---- 上排：占据状态 ----
  let y1 = 12
  for i in range(16) {
    let fill = if occ.at(i) == 1 { luma(174) } else { white }
    draw.rect(P(x0 + i * cw, y1), P(x0 + (i + 1) * cw, y1 + ch),
      fill: fill, stroke: (paint: black, thickness: 0.8pt))
  }
  // 系统长度 L 的标注箭头
  harrow(15, 1390, 142)
  draw.content(P(707, 112), text(size: 16pt)[$L$])

  // ---- 中排：团簇编号 ----
  let y2 = 271
  for i in range(16) {
    let fill = if occ.at(i) == 1 { luma(174) } else { white }
    draw.rect(P(x0 + i * cw, y2), P(x0 + (i + 1) * cw, y2 + ch),
      fill: fill, stroke: (paint: black, thickness: 0.8pt))
    if clu.at(i) != 0 {
      draw.content(P(x0 + (i + 0.5) * cw, y2 + ch / 2),
        text(size: 10pt, style: "italic")[#clu.at(i)])
    }
  }

  // ---- 下排：标出空位与尺寸 4 团簇的最左格点 ----
  let y3 = 530
  for i in range(16) {
    let fill = if occ.at(i) == 1 { luma(174) } else { white }
    draw.rect(P(x0 + i * cw, y3), P(x0 + (i + 1) * cw, y3 + ch),
      fill: fill, stroke: (paint: black, thickness: 0.8pt))
  }
  // 尺寸 4 团簇的最左格点（第 6 格）用深灰色突出
  draw.rect(P(x0 + 5 * cw, y3), P(x0 + 6 * cw, y3 + ch),
    fill: luma(129), stroke: (paint: black, thickness: 0.8pt))
  // 第 5 格与第 10 格为相邻空位，画交叉线标记
  for i in (4, 9) {
    draw.line(P(x0 + i * cw, y3), P(x0 + (i + 1) * cw, y3 + ch), stroke: (thickness: 0.8pt, paint: black))
    draw.line(P(x0 + i * cw, y3 + ch), P(x0 + (i + 1) * cw, y3), stroke: (thickness: 0.8pt, paint: black))
  }
  // 指向最左格点的文字与向下箭头
  draw.content(P(485, 403), text(size: 12.5pt)[4 点团簇中最左侧的格点])
  draw.line(P(487, 432), P(487, 502), stroke: (thickness: 0.8pt, paint: black), mark: (end: "stealth"))
  // 空位标注：两侧向上箭头 + 水平连线
  draw.line(P(401, 660), P(401, 628), stroke: (thickness: 0.8pt, paint: black), mark: (end: "stealth"))
  draw.line(P(831, 660), P(831, 628), stroke: (thickness: 0.8pt, paint: black), mark: (end: "stealth"))
  draw.line(P(401, 660), P(831, 660), stroke: (thickness: 0.8pt, paint: black))
  draw.content(P(590, 704), text(size: 12.5pt)[空位点])
})
