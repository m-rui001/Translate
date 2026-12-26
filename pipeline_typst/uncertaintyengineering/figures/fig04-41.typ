// =====================================================================
// 图 4.41 —— 不确定性可视化技术分类与 UDT 表示/展现/可视化框架
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-41.png（984×1090 px）
// (a) 六类可视化技术及其几何属性：分布、直方图、模糊（线性）、一维区间、
//     二维/三维集合、实现；
// (b) UDT 经“表示—展现—可视化”映射到分布图、直方图、模糊图、区间与散点图等。
// 原图中右侧框内部分小字因扫描模糊，按可辨识词义完整重排。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 984
#set page(width: 14cm, height: 1090 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-grid = rgb("#d0d0d0")
#let c-axis = rgb("#2a2a2a")

// 小图坐标轴
#let axes(x0, y0, x1, y1) = {
  draw.line(P(x0 + 14, y1 - 8), P(x0 + 14, y0 + 10), stroke: 1.2pt + c-axis)
  draw.line(P(x0 + 14, y1 - 8), P(x1 - 12, y1 - 8), stroke: 1.2pt + c-axis)
  draw.line(P(x0 + 14, y0 + 16), P(x0 + 14, y0 + 10), P(x0 + 9, y0 + 16), close: true, fill: c-axis, stroke: none)
  draw.line(P(x1 - 12, y1 - 8), P(x1 - 18, y1 - 13), P(x1 - 18, y1 - 3), close: true, fill: c-axis, stroke: none)
}

// 带加号的小方块
#let plus-box(x, y, s: 9) = {
  draw.rect(P(x - s, y - s), P(x + s, y + s), fill: white, stroke: 0.8pt + c-ink)
  draw.line(P(x - 5, y), P(x + 5, y), stroke: 1.2pt + c-ink)
  draw.line(P(x, y - 5), P(x, y + 5), stroke: 1.2pt + c-ink)
}

// 右侧折行框（标题 + 类型行）
#let field-box(x0, y0, x1, y1, title, kind, sub: none) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P((x0 + x1) / 2, y0 + 28), text(size: 11pt)[#title], anchor: "center")
  if sub != none {
    draw.content(P((x0 + x1) / 2, y0 + 52), text(size: 10pt, style: "italic")[#sub], anchor: "center")
  }
  draw.content(P(x0 + 12, y1 - 24), text(size: 8pt)[类型], anchor: "west")
  draw.content(P(x0 + 62, y1 - 24), text(size: 8pt)[#kind], anchor: "west")
}

#canvas({
  draw.rect(P(0, 0), P(984, 1090), fill: white, stroke: none)

  // ===================== (a) 六类可视化技术表 =====================
  let x0 = 15
  let x1 = 395
  let xm = 186
  // 外框
  draw.rect(P(x0, 20), P(x1, 1052), fill: white, stroke: 1.0pt + c-ink)
  // 标题行与表头
  draw.line(P(x0, 84), P(x1, 84), stroke: 0.9pt + c-ink)
  draw.content(P(28, 56), text(size: 12pt)[可视化技术：], anchor: "west")
  draw.line(P(x0, 152), P(x1, 152), stroke: 0.9pt + c-ink)
  draw.line(P(xm, 84), P(xm, 1052), stroke: 0.9pt + c-ink)
  draw.content(P((x0 + xm) / 2, 118), text(size: 11pt)[类型], anchor: "center")
  draw.content(P((xm + x1) / 2, 105), text(size: 11pt)[几何], anchor: "center")
  draw.content(P((xm + x1) / 2, 130), text(size: 11pt)[属性], anchor: "center")

  // 行高
  let rows = (152, 302, 452, 602, 752, 902, 1052)
  for i in range(1, 7) {
    draw.line(P(x0, rows.at(i)), P(x1, rows.at(i)), stroke: 0.9pt + c-ink)
  }
  let row-text = (
    ("分布", ("颜色密度", "梯度（", "三维模型）")),
    ("直方图", ("离散颜色", "密度阶梯", "（三维模型）")),
    ("模糊（线性）", ("颜色密度", "阶梯与", "梯度（", "三维模型）")),
    ("一维区间", ("固定界限：", "上下限", "阈值")),
    ("二维/三维集合", ("组合：", "2 或 3 个", "界限", "描述一个", "体")),
    ("实现", ("二维/三维", "散点图")),
  )
  for (i, (title, det)) in row-text.enumerate() {
    let ry0 = rows.at(i)
    let ry1 = rows.at(i + 1)
    draw.content(P(x0 + 14, ry0 + 28), text(size: if title.len() > 4 { 9.5pt } else { 11pt })[#title], anchor: "west")
    // 行 5 有 5 行小字，行距 24 px、字号 9.5 pt，避免相邻行压字
    let step = if i == 4 { 24 } else { 27 }
    let fs = if i == 4 { 9.5pt } else { 10pt }
    for (j, s) in det.enumerate() {
      draw.content(P(xm + 12, ry0 + 24 + j * step), text(size: fs)[#s], anchor: "west")
    }
    // 左侧示意小图
    let gx0 = x0 + 12
    let gx1 = xm - 10
    let gy0 = ry0 + 62
    let gy1 = ry1 - 14
    draw.rect(P(gx0, gy0), P(gx1, gy1), fill: white, stroke: 0.8pt + c-ink)
    axes(gx0, gy0, gx1, gy1)
    if i == 0 {
      // 钟形曲线
      let pts = range(41).map(k => {
        let t = -1 + 2 * k / 40
        (gx0 + (gx1 - gx0) * 0.5 + t * (gx1 - gx0) * 0.32, gy1 - 18 - 46 * calc.exp(-2.6 * t * t))
      })
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-ink)
    } else if i == 1 {
      // 直方图柱
      let hs = (28, 46, 34, 52, 40, 58, 44, 30)
      for (k, h) in hs.enumerate() {
        let bx = gx0 + 28 + k * 15
        draw.rect(P(bx, gy1 - 10 - h), P(bx + 10, gy1 - 10), fill: white, stroke: 0.9pt + c-ink)
      }
    } else if i == 2 {
      // 梯形（线性模糊）
      let pts = ((gx0 + 30, gy1 - 10), (gx0 + 55, gy1 - 10), (gx0 + 78, gy1 - 52), (gx0 + 108, gy1 - 52), (gx0 + 130, gy1 - 10), (gx0 + 150, gy1 - 10))
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-ink)
    } else if i == 3 {
      // 一维区间：两条水平界限线
      draw.line(P(gx0 + 32, gy1 - 42), P(gx1 - 26, gy1 - 42), stroke: 1.0pt + c-ink)
      draw.line(P(gx0 + 32, gy1 - 22), P(gx1 - 26, gy1 - 22), stroke: 1.0pt + c-ink)
      draw.line(P(gx0 + 62, gy1 - 42), P(gx0 + 62, gy1 - 22), stroke: 1.0pt + c-ink)
      draw.line(P(gx0 + 112, gy1 - 42), P(gx0 + 112, gy1 - 22), stroke: 1.0pt + c-ink)
    } else if i == 4 {
      // 二维集合：椭圆
      for k in range(24) {
        let t = 360deg * k / 24
        // 画折线椭圆
      }
      let ep = range(33).map(k => {
        let t = 360deg * k / 32
        (gx0 + 84 + 42 * calc.cos(t), gy1 - 32 + 18 * calc.sin(t))
      })
      draw.line(..ep.map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.1pt + c-ink)
    } else {
      // 散点
      let sp = ((gx0 + 40, gy1 - 22), (gx0 + 62, gy1 - 38), (gx0 + 78, gy1 - 28), (gx0 + 96, gy1 - 46), (gx0 + 114, gy1 - 34), (gx0 + 132, gy1 - 52), (gx0 + 142, gy1 - 24), (gx0 + 56, gy1 - 50))
      for p in sp {
        draw.circle(P(p.at(0), p.at(1)), radius: 2.6 * u, fill: c-ink, stroke: none)
      }
    }
  }
  draw.content(P(196, 1076), text(size: 9pt)[(a)], anchor: "center")

  // ===================== (b) UDT 树形框架 =====================
  // 主括线
  draw.line(P(527, 66), P(527, 936), stroke: 1.0pt + c-ink)
  draw.line(P(527, 66), P(540, 66), stroke: 1.0pt + c-ink)
  draw.line(P(527, 516), P(540, 516), stroke: 1.0pt + c-ink)
  draw.line(P(527, 912), P(540, 912), stroke: 1.0pt + c-ink)
  // 三个主框
  draw.rect(P(540, 52), P(706, 96), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(623, 74), text(size: 12pt)[表示], anchor: "center")
  plus-box(712, 74)
  draw.rect(P(540, 502), P(706, 546), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(623, 524), text(size: 12pt)[展现], anchor: "center")
  draw.rect(P(540, 898), P(706, 942), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(623, 920), text(size: 12pt)[可视化], anchor: "center")
  // UDT 框与“现”字（原图状态保留）
  draw.rect(P(427, 504), P(495, 550), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(461, 524), text(size: 10pt)[UDT], anchor: "center")
  draw.content(P(512, 524), text(size: 11pt)[现], anchor: "center")

  // 右列六个框（x=752..962）
  let bx0 = 752
  let bx1 = 962
  let boxes = (
    (82, 248, "分布图", "分布函数类型", none),
    (258, 410, "直方图", "直方图类型", none),
    (420, 532, "模糊图", "模糊类型", none),
    (545, 660, "一维区间", "区间类型", none),
    (672, 806, "二维/三维集合", "区间类型", "interval"),
    (816, 950, "实现", "实现类型", none),
  )
  // 右列连接竖线
  draw.line(P(742, 100), P(742, 930), stroke: 1.0pt + c-ink)
  for (y0, y1, title, kind, sub) in boxes {
    field-box(bx0, y0, bx1, y1, title, kind, sub: sub)
    plus-box(966, (y0 + y1) / 2, s: 8)
    draw.line(P(742, (y0 + y1) / 2), P(bx0, (y0 + y1) / 2), stroke: 0.9pt + c-ink)
    // 左侧连接点与细竖线
    draw.line(P(742, (y0 + y1) / 2), P(730, (y0 + y1) / 2), stroke: 0.9pt + c-ink)
  }

  draw.content(P(760, 1076), text(size: 9pt)[(b)], anchor: "center")
})
