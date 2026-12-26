// 图 12.10  铰链装配体零件明细表（Parts List）
// 原图 1181×1010；按原图边框与单元格位置重排为中文工程图表格。
#import "_kit.typ": *

#fig(1181, 1010, wcm: 14, h => {
  let (P, rect, txt, ln) = (h.P, h.rect, h.txt, h.ln)
  let blk = rgb("#111111")
  let lw = st(blk, 1.2pt)
  let thin = st(blk, 0.8pt)
  let fnt = "Noto Sans SC"
  // 外边框
  rect(60, 52, 1126, 960, fill: white, stroke: lw)

  // ---- 零件明细表：位于图幅中下部 ----
  let cols = (60, 158, 638, 930, 1020, 1126)
  let row-y = (290, 342, 394, 446, 498, 550, 602)
  // 横线
  ln((60, 290), (1126, 290), stroke: lw)
  for y in row-y.slice(1) {
    ln((60, y), (1126, y), stroke: thin)
  }
  ln((60, 602), (1126, 602), stroke: lw)
  // 竖线
  for c in cols.slice(1, 5) {
    ln((c, 290), (c, 602), stroke: thin)
  }
  // 表内数据（自上而下）
  let rows = (
    ("5", "铰链垫片", "不锈钢 304", "7", "1"),
    ("4", "铰链销帽", "不锈钢 304", "6", "1"),
    ("3", "铰链销", "不锈钢 304", "5", "1"),
    ("2", "铰链直臂", "不锈钢 304", "4", "1"),
    ("1", "铰链弯臂", "不锈钢 304", "3", "1"),
    ("序号", "名称", "材料", "图页", "数量"),
  )
  for (ri, r) in rows.enumerate() {
    let cy = row-y.at(ri) + 27
    let is-head = ri == 5
    let wt = if is-head { "bold" } else { "regular" }
    txt(cols.at(0) + 28, cy, r.at(0), size: 10.5pt, anchor: "center", font: fnt, weight: wt)
    txt(cols.at(1) + 20, cy, r.at(1), size: 10.5pt, anchor: "west", font: fnt, weight: wt)
    txt(cols.at(2) + 20, cy, r.at(2), size: 10.5pt, anchor: "west", font: fnt, weight: wt)
    txt((cols.at(3) + cols.at(4)) / 2, cy, r.at(3), size: 10.5pt, anchor: "center", font: fnt, weight: wt)
    txt((cols.at(4) + cols.at(5)) / 2, cy, r.at(4), size: 10.5pt, anchor: "center", font: fnt, weight: wt)
  }

  // ---- 标题栏 ----
  ln((60, 660), (1126, 660), stroke: lw)
  ln((436, 660), (436, 960), stroke: lw)
  ln((436, 770), (1126, 770), stroke: thin)
  ln((436, 880), (1126, 880), stroke: lw)
  // 底部四栏
  ln((640, 880), (640, 960), stroke: thin)
  ln((850, 880), (850, 960), stroke: thin)
  ln((1060, 880), (1060, 960), stroke: thin)

  // 左侧技术说明
  let notes = (
    "除非另有说明：",
    "· 一般公差 ±0.2",
    "· 所有尺寸单位为毫米",
    "· 按 AS1100 标准绘制",
  )
  for (i, s) in notes.enumerate() {
    let fsz = if i == 0 { 10.5pt } else { 10pt }
    txt(78, 706 + i * 42, s, size: fsz, anchor: "west", font: fnt, weight: if i == 0 { "bold" } else { "regular" })
  }

  // 名称 / 标题
  txt(452, 682, "名称", size: 9.5pt, anchor: "west", font: fnt, fill: rgb("#444444"))
  txt(781, 734, "堪培拉大学", size: 15pt, anchor: "center", font: fnt, weight: "bold")
  txt(452, 792, "标题", size: 9.5pt, anchor: "west", font: fnt, fill: rgb("#444444"))
  txt(781, 810, "铰链装配", size: 14pt, anchor: "center", font: fnt, weight: "bold")
  txt(781, 852, "零件清单", size: 14pt, anchor: "center", font: fnt, weight: "bold")

  // 底部信息栏
  txt(452, 894, "日期", size: 9.5pt, anchor: "west", font: fnt, fill: rgb("#444444"))
  txt(538, 934, "25-8-2021", size: 10.5pt, anchor: "center", font: fnt)
  txt(654, 894, "比例", size: 9.5pt, anchor: "west", font: fnt, fill: rgb("#444444"))
  txt(745, 934, "NA", size: 10.5pt, anchor: "center", font: fnt)
  txt(864, 894, "图号", size: 9.5pt, anchor: "west", font: fnt, fill: rgb("#444444"))
  txt(955, 934, "第 2 / 7 页", size: 10.5pt, anchor: "center", font: fnt)
  txt(1093, 934, "A4", size: 10.5pt, anchor: "center", font: fnt, weight: "bold")
})
