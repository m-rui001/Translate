// SummarizedExperiment 对象结构： assays（多张矩阵）、colData、rowRanges/rowData 与 metadata。原图 1299×944（黑底）。
#set page(width: 14cm, height: 10.174cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1299
#let P(x, y) = (x * u, -y * u)

// 3D 斜放小矩阵（黄色/白色格子）
#let mat3d(x0, y0, w, h, rows, cols, fill, skew) = {
  // 正面
  let cw = w / cols
  let ch = h / rows
  for r in range(rows) {
    for c in range(cols) {
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch), fill: fill, stroke: rgb("#333333"))
    }
  }
  // 顶面与右侧面（斜投影）
  let dx = skew
  let dy = -skew * 0.55
  draw.line(P(x0, y0), P(x0 + dx, y0 + dy), P(x0 + w + dx, y0 + dy), P(x0 + w, y0), stroke: 1.4pt + rgb("#333333"))
  draw.line(P(x0 + w, y0), P(x0 + w + dx, y0 + dy), P(x0 + w + dx, y0 + h + dy), P(x0 + w, y0 + h), stroke: 1.4pt + rgb("#333333"))
  // 侧面填充
  draw.line(P(x0 + w, y0), P(x0 + w + dx, y0 + dy), P(x0 + w + dx, y0 + h + dy), P(x0 + w, y0 + h), close: true, fill: rgb("#d8c070"), stroke: 1.2pt + rgb("#333333"))
  // 顶面填充
  draw.line(P(x0, y0), P(x0 + dx, y0 + dy), P(x0 + w + dx, y0 + dy), P(x0 + w, y0), close: true, fill: rgb("#eee0a0"), stroke: 1.2pt + rgb("#333333"))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1299, 944), fill: rgb("#050505"), stroke: none)

  // 左上：colData(se)（黄色）
  draw.content(P(70, 60), text(size: 7.3pt, fill: rgb("#e8e8e8"))[colData(se)], anchor: "west")
  mat3d(80, 90, 190, 130, 3, 5, rgb("#f4d878"), 46)
  // 左侧竖排文字
  draw.content(P(44, 330), text(size: 6.1pt, fill: rgb("#d0d0d0"), rot(-90deg, reflow: true)[colData 标签]), anchor: "center")
  // 中上：assays(se) 三张堆叠矩阵
  draw.content(P(470, 46), text(size: 7.9pt, fill: rgb("#e8e8e8"))[assays(se)], anchor: "west")
  let cols3 = (rgb("#f4d878"), rgb("#f4e8c8"), rgb("#f8f0d8"))
  for k in range(3) {
    let off = k * 26
    mat3d(480, 150 - k * 8, 190, 140, 4, 5, cols3.at(k), 48)
  }
  // 矩阵行/列标签
  draw.content(P(470, 350), text(size: 5.5pt, fill: rgb("#cfcfcf"))[特征], anchor: "east")
  draw.content(P(720, 150), text(size: 5.5pt, fill: rgb("#cfcfcf"), rot(-90deg, reflow: true)[样本]), anchor: "center")
  draw.content(P(700, 360), text(size: 5.5pt, fill: rgb("#cfcfcf"))[检测 1、2、3], anchor: "west")

  // 中间：rowRanges / rowData / subsetByOverlaps 说明
  draw.content(P(470, 430), text(size: 6.4pt, fill: rgb("#e0e0e0"))[rowRanges(se)], anchor: "west")
  draw.content(P(470, 462), text(size: 6.4pt, fill: rgb("#e0e0e0"))[rowData(se)], anchor: "west")
  draw.content(P(470, 500), text(size: 6.1pt, fill: rgb("#e0e0e0"))[subsetByOverlaps(se, gr)], anchor: "west")
  // 区间示意：染色体线 + 几个方块
  draw.line(P(470, 566), P(760, 566), stroke: 3pt + rgb("#b0b0b0"))
  for (xa, xb, col) in ((490, 560, rgb("#f0c040")), (590, 640, rgb("#e08060")), (670, 730, rgb("#60c0a0"))) {
    draw.rect(P(xa, 544), P(xb, 588), fill: col.transparentize(20%), stroke: col)
  }
  // 右侧：metadata(se) 三张小表
  draw.content(P(900, 50), text(size: 7.3pt, fill: rgb("#e8e8e8"))[metadata(se)], anchor: "west")
  mat3d(940, 120, 210, 90, 2, 4, rgb("#f4d878"), 40)
  mat3d(850, 330, 150, 100, 3, 3, rgb("#f4e0a8"), 36)
  mat3d(1040, 360, 150, 100, 3, 3, rgb("#f4e8c8"), 36)
  // 箭头（蓝色）连接
  draw.line(P(280, 180), P(430, 180), stroke: 3pt + rgb("#3a80e0"), mark: (end: "stealth", size: 3.1pt))
  draw.line(P(720, 160), P(820, 160), stroke: 3pt + rgb("#3a80e0"), mark: (end: "stealth", size: 3.1pt))
  draw.line(P(560, 300), P(560, 410), stroke: 3pt + rgb("#3a80e0"), mark: (end: "stealth", size: 3.1pt))
  // 底部文字说明
  draw.content(P(70, 680), text(size: 6.7pt, fill: rgb("#cfcfcf"))[SummarizedExperiment 将表达矩阵、样本注释、基因组区间与元数据统一组织在一起], anchor: "west")
  draw.content(P(70, 724), text(size: 6.1pt, fill: rgb("#a0a0a0"))[assays: 多个特征×样本矩阵;  colData: 样本表;  rowRanges: 特征基因组区间], anchor: "west")
})
