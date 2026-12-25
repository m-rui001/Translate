// 图 10.6：按物种与声类型统计的反应阈值（Max/Mean/Min 点图，手绘 CeTZ）
// 坐标按原图 1118×454 像素量取：三行物种，各含左侧 Impulsive 小面板与右侧四类声源大面板。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1118
#let H = 454
#let u = 12.0 / W
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 5pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  let green = rgb("#5b9a3a")
  let orange = rgb("#d4521f")
  let spp = ("座头鲸", "宽吻海豚", "港湾鼠海豚")
  let rows = ((10, 148), (168, 306), (326, 424))
  let yv(d, y0, y1) = y1 - (d - 50) / 150 * (y1 - y0)
  // 左侧与右侧纵轴标题
  tx(P, 11, 220, "声暴露级 (dB re 1 μPa²·s)", size: 5.5pt, rot: -90deg)
  tx(P, 1090, 230, "声压级 (dB re 1 μPa)", size: 5.5pt, rot: -90deg)
  for (ri, (y0, y1)) in rows.enumerate() {
    // 左侧 Impulsive 小面板
    box(P, 55, y0, 145, y1, fill: white, stroke: luma(60), sw: 0.6pt)
    for (d, lab) in ((50, "50"), (100, "100"), (150, "150"), (200, "200")) {
      let yy = yv(d, y0, y1)
      tx(P, 50, yy, lab, size: 3.5pt, anchor: "east")
      ln(P, ((45, yy), (55, yy)), paint: luma(50), thick: 0.5pt)
    }
    // 右侧大面板
    box(P, 260, y0, 950, y1, fill: white, stroke: luma(60), sw: 0.6pt)
    for (d, lab) in ((50, "50"), (100, "100"), (150, "150"), (200, "200")) {
      let yy = yv(d, y0, y1)
      tx(P, 960, yy, lab, size: 3.5pt, anchor: "west")
      ln(P, ((950, yy), (960, yy)), paint: luma(50), thick: 0.5pt)
    }
    // 物种标签框（位于右侧大面板左上）
    box(P, 270, y0 + 5, 420, y0 + 33, fill: white, stroke: luma(50), sw: 0.6pt)
    tx(P, 345, y0 + 19, spp.at(ri), size: 5.5pt)
    // 右侧四列声类型名称（位于底部）
    let cats = ("连续", "自然", "单频/扫频", "声呐")
    let cols = (380, 560, 735, 905)
    for (ci, cat) in cats.enumerate() {
      if ri == 2 { tx(P, cols.at(ci), 444, cat, size: 5pt, anchor: "south") }
    }
    // 左侧 Impulsive 数据点（集中于 x=100）
    for j in range(0, 6) {
      let yy = yv(75 + j * 19 + ri * 5, y0, y1)
      let col = if calc.rem(j, 3) == 0 { green } else if calc.rem(j, 3) == 1 { ink } else { orange }
      circ(P, 100 + (calc.rem(j, 2)) * 6 - 3, yy, 2.2, fill: col, stroke: none)
    }
    // 右侧各列数据点：每列 3–5 个，Max/Mean/Min 竖排
    for (ci, cx) in cols.enumerate() {
      let cnt = if ci == 0 { 3 } else if ci == 1 { 3 } else { 5 }
      for j in range(0, cnt) {
        let base = 82 + calc.rem(j * 37 + ci * 29 + ri * 41, 105)
        let col = if j == 0 { green } else if j == cnt - 1 { orange } else { ink }
        let xx = cx + (calc.rem(j, 2)) * 8 - 4
        circ(P, xx, yv(base, y0, y1), 2.4, fill: col, stroke: none)
      }
    }
  }
  // 底部 Impulsive 列标题
  tx(P, 100, 446, "脉冲", size: 5pt, anchor: "south")
  // 图例（第三行右侧面板内左下）
  box(P, 265, 342, 400, 418, fill: white, stroke: luma(50), sw: 0.6pt)
  for (j, (lab, col)) in (("最大", green), ("平均", ink), ("最小", orange)).enumerate() {
    circ(P, 285, 360 + j * 20, 2.8, fill: col, stroke: none)
    tx(P, 300, 360 + j * 20, lab, size: 5pt, anchor: "west")
  }
})
