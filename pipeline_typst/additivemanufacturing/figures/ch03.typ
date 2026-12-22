// ============================================================
//  第 3 章插图
// ============================================================
#import "common.typ": *

// ---------- 图 3.1 标准化机构体系 ----------
#let fig-3-1() = canvas(length: 0.78cm, {
  let panel(x0, x1, title) = {
    draw.rect((x0, 0.3), (x1, 6.1), fill: rgb("#e9e9e9"), stroke: none, radius: 0.25)
    lbl((x0 + x1) / 2, 5.6, title, size: 8.6pt)
  }
  let box(x0, y0, x1, y1, body, fill: white, size: 6.8pt) = {
    draw.rect((x0, y0), (x1, y1), fill: fill, stroke: 0.55pt + luma(90), radius: 0.03)
    draw.content(((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: ink, body), anchor: "center")
  }
  panel(0.15, 3.55, [国家层面])
  panel(3.85, 7.45, [区域层面])
  panel(7.75, 11.85, [国际层面])
  // 国家层面
  box(0.55, 1.95, 3.15, 3.25, [国家标准化机构（NSB）/\ 国家电工委员会（NC）], size: 7pt)
  // 区域层面
  box(4.1, 4.05, 7.2, 4.65, [欧洲标准化组织（ESOs）], fill: rgb("#efefef"), size: 7.4pt)
  box(4.1, 2.65, 7.2, 3.85, [欧洲标准化委员会（CEN）/欧洲电工标准化委员会（CENELEC）], size: 7pt)
  box(4.1, 1.25, 7.2, 2.45, [欧洲电信标准协会（ETSI）], size: 7pt)
  // 国际层面
  box(8.05, 3.9, 11.55, 4.75, [国际标准化组织（ISO）], size: 7.2pt)
  box(8.05, 2.65, 11.55, 3.5, [国际电工委员会（IEC）], size: 7.2pt)
  box(8.05, 1.25, 11.55, 2.4, [国际电信联盟（ITU）], size: 7.2pt)
  // 连线
  let st = 0.55pt + luma(80)
  lin((3.15, 2.75), (4.1, 3.3), stroke: st)
  lin((3.15, 2.55), (4.1, 1.85), stroke: st)
  lin((7.2, 3.25), (8.05, 4.3), stroke: st)
  lin((7.2, 3.1), (8.05, 3.05), stroke: st)
  lin((7.2, 1.85), (8.05, 2.9), stroke: st)
  lin((7.2, 1.75), (8.05, 1.82), stroke: st)
})

// ---------- 图 3.2 ESO 的主要业务领域 ----------
#let fig-3-2() = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.68em)
  #set text(size: 8.1pt)
  #align(center)[#text(font: sans, weight: "bold", size: 8.8pt)[欧洲标准化组织（ESOs）的主要业务领域]]
  #v(0.3em)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 8pt,
    row-gutter: 0pt,
    ..(
      ([*CEN*], [*CENELEC*], [*ETSI*]),
      (
        [1. 化学品\ 2. 建筑\ 3. 消费品\ 4. 国防与安全\ 5. 数字社会\ 6. 能源与公用事业\ 7. 食品与农业\ 8. 职业健康与安全\ 9. 家用电器与供暖、通风及空调（HVAC）\ 10. 机械与机床\ 11. 采矿与金属\ 12. 服务\ 13. 运输与包装\ 14. 欧洲标签],
        [1. 蓄电池、原电池与一次电池\ 2. 电动机与变压器\ 3. 电气设备与装置\ 4. 电子、机电与电气用品\ 5. 电工技术总论\ 6. 绝缘电线与电缆\ 7. 照明设备与电灯\ 8. 低压电气设备与装置],
        [1. 家居与办公\ 2. 借助 ICT 改善生活\ 3. 内容交付\ 4. 网络\ 5. 无线系统\ 6. 运输\ 7. 万物互联\ 8. 互操作性\ 9. 公共安全\ 10. 安保],
      ),
    ).flatten(),
  )
  #v(0.1em)
  #line(length: 100%, stroke: 0.5pt + luma(120))
]

// ---------- 图 3.3 AM 标准的结构 ----------
#let fig-3-3() = canvas(length: 0.72cm, {
  let blue = rgb("#4a6eb5")
  let lblue = rgb("#c9d6ee")
  let box(x0, y0, x1, y1, body, fill: white, size: 7pt, stroke: 0.55pt + luma(110)) = {
    draw.rect((x0, y0), (x1, y1), fill: fill, stroke: stroke, radius: 0.03)
    draw.content(((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: ink, body), anchor: "center")
  }
  // 第一层：通用 AM 标准
  draw.rect((0.2, 6.65), (11.3, 9.15), fill: blue, stroke: 0.5pt + ink)
  draw.content((5.75, 8.75), text(size: 8.6pt, fill: white, weight: "bold")[通用 AM 标准], anchor: "center")
  let g1 = (
    [试验方法], [数据格式], [设计指南], [术语], [测试制件],
    [合格鉴定指南], [安全], [系统性能与\ 可靠性], [比对试验\ 规程], [检验方法],
  )
  for (i, t) in g1.enumerate() {
    let col = calc.rem(i, 5)
    let row = calc.floor(i / 5)
    let x0 = 0.35 + col * 2.17
    let y0 = if row == 0 { 7.7 } else { 6.8 }
    box(x0, y0, x0 + 2.05, y0 + 0.78, t, fill: rgb("#f2f5fb"), size: 6.6pt, stroke: 0.45pt + luma(160))
  }
  // 向下箭头
  draw.line((5.75, 6.65), (5.75, 6.35), stroke: 1.0pt + ink, mark: (end: "stealth", scale: 0.42))
  // 第二层：类别 AM 标准
  draw.rect((0.2, 4.4), (11.3, 5.95), fill: blue, stroke: 0.5pt + ink)
  draw.content((5.75, 5.62), text(size: 8.4pt, fill: white, weight: "bold")[类别 AM 标准], anchor: "center")
  draw.content((5.75, 5.1), text(size: 7.4pt, fill: white)[材料与工艺特定], anchor: "center")
  box(0.35, 3.35, 3.85, 4.35, [进料材料\ \ #text(size: 6.6pt)[材料类别特定]], fill: white, size: 7.2pt, stroke: 0.9pt + blue)
  box(4.15, 3.35, 7.35, 4.35, [工艺/设备\ \ #text(size: 6.6pt)[工艺类别特定]], fill: white, size: 7.2pt, stroke: 0.9pt + blue)
  box(7.65, 3.35, 11.15, 4.35, [成品\ \ #text(size: 6.6pt)[所有成品]], fill: white, size: 7.2pt, stroke: 0.9pt + blue)
  draw.line((5.75, 3.35), (5.75, 3.05), stroke: 1.0pt + ink, mark: (end: "stealth", scale: 0.42))
  // 第三层：专用 AM 标准
  draw.rect((0.2, 1.2), (11.3, 2.75), fill: blue, stroke: 0.5pt + ink)
  draw.content((5.75, 2.42), text(size: 8.4pt, fill: white, weight: "bold")[专用 AM 标准], anchor: "center")
  draw.content((5.75, 1.9), text(size: 7.4pt, fill: white)[材料-工艺-应用特定], anchor: "center")
  box(0.35, 0.15, 3.85, 1.15, [进料材料\ \ #text(size: 6.6pt)[材料特定]\ \ #text(size: 6.6pt)[应用材料特定]], fill: white, size: 7.2pt, stroke: 0.9pt + blue)
  box(4.15, 0.15, 7.35, 1.15, [工艺/设备\ \ #text(size: 6.6pt)[工艺材料特定]\ \ #text(size: 6.6pt)[应用工艺材料特定]], fill: white, size: 7.2pt, stroke: 0.9pt + blue)
  box(7.65, 0.15, 11.15, 1.15, [成品\ \ #text(size: 6.6pt)[材料特定]\ \ #text(size: 6.6pt)[应用材料特定]], fill: white, size: 7.2pt, stroke: 0.9pt + blue)
})

// ---------- 图 3.4 标准制定的阶段 ----------
#let fig-3-4() = canvas(length: 0.72cm, {
  let grey = rgb("#b9b9b9")
  let box(x0, y0, x1, y1, body, fill) = {
    draw.rect((x0, y0), (x1, y1), fill: fill, stroke: 0.55pt + luma(90))
    draw.content(((x0 + x1) / 2, (y0 + y1) / 2), text(size: 6.9pt, fill: ink, body), anchor: "center")
  }
  let stages = (
    ([提案阶段\ （10）], grey), ([准备阶段\ （20）], grey), ([委员会阶段\ （30）], white),
    ([征询阶段\ （40）], grey), ([批准阶段\ （50）], white), ([出版阶段\ （60）], grey),
  )
  for (i, (t, fill)) in stages.enumerate() {
    let x0 = 0.15 + i * 1.95
    box(x0, 2.35, x0 + 1.75, 3.35, t, fill)
  }
  box(0.15, 0.85, 1.85, 1.55, [强制性], grey)
  draw.line((2.0, 1.2), (9.9, 1.2), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.4))
  box(10.1, 0.85, 11.75, 1.55, [可选], white)
})
