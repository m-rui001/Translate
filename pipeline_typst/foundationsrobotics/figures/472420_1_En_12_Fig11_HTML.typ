// 图 12.11  铰链装配体零件明细表（Parts List）
// 原图 1181×1010
#import "_kit.typ": *
#fig(1181, 1010, wcm: 14, h => {
  let (P, rect, txt, ln, pl) = (h.P, h.rect, h.txt, h.ln, h.pl)
  let blk = rgb("#111111")
  let lw = st(blk, 1.6pt)
  let fnt = "Consolas"
  // 内边框
  rect(60, 52, 1126, 960, fill: white, stroke: lw)
  // 零件表列边界与行边界
  let cols = (60, 158, 638, 962, 1040, 1126)
  let row-y = (290, 342, 394, 446, 498, 550, 602)
  for (i, y) in row-y.enumerate() {
    ln((60, y), (1126, y), stroke: lw)
  }
  // 表头上方空白区与表格下方空白区的分隔横线
  ln((60, 290), (1126, 290), stroke: lw)
  ln((60, 602), (1126, 602), stroke: lw)
  // 竖线
  ln((158, 290), (158, 602), stroke: lw)
  ln((638, 290), (638, 602), stroke: lw)
  ln((962, 290), (962, 602), stroke: lw)
  ln((1040, 290), (1040, 602), stroke: lw)
  ln((1126, 290), (1126, 602), stroke: lw)
  // 表内数据（自上而下）
  let rows = (
    ("5", "HINGE_SPACER", "STAINLESS STEEL 304", "7", "1"),
    ("4", "HINGE_PIN_CAP", "STAINLESS STEEL 304", "6", "1"),
    ("3", "HINGE_PIN", "STAINLESS STEEL 304", "5", "1"),
    ("2", "HINGE_ARM_STRAIGHT", "STAINLESS STEEL 304", "4", "1"),
    ("1", "HINGE_ARM_BENT", "STAINLESS STEEL 304", "3", "1"),
    ("ITEM", "DESCRIPTION", "MATERIAL", "SHT", "QTY"),
  )
  for (ri, r) in rows.enumerate() {
    let cy = row-y.at(ri) + 26
    txt(cols.at(0) + 16, cy, r.at(0), size: 19pt, anchor: "west", font: fnt)
    txt(cols.at(1) + 14, cy, r.at(1), size: 19pt, anchor: "west", font: fnt)
    txt(cols.at(2) + 22, cy, r.at(2), size: 19pt, anchor: "west", font: fnt)
    txt((cols.at(3) + cols.at(4)) / 2, cy, r.at(3), size: 19pt, anchor: "center", font: fnt)
    txt((cols.at(4) + cols.at(5)) / 2, cy, r.at(4), size: 19pt, anchor: "center", font: fnt)
  }
  // 标题栏
  ln((60, 660), (1126, 660), stroke: lw)
  ln((436, 660), (436, 960), stroke: lw)
  ln((650, 660), (1126, 660), stroke: lw)
  ln((886, 660), (886, 798), stroke: lw)
  ln((650, 880), (1126, 880), stroke: lw)
  ln((800, 880), (800, 960), stroke: lw)
  ln((960, 880), (960, 960), stroke: lw)
  ln((1070, 880), (1070, 960), stroke: lw)
  // 通用说明
  let notes = (
    "UNLESS OTHERWISE STATED:",
    "-  GENERAL TOLERANCES TO",
    "   BE ±0.2",
    "-  ALL DIMENSIONS IN",
    "   MILLIMETERS",
    "-  DRAWN TO AS1100",
  )
  for (i, s) in notes.enumerate() {
    txt(78, 700 + i * 29, s, size: 15.5pt, anchor: "west", font: fnt)
  }
  // NAME / TITLE 栏
  txt(452, 676, "名称", size: 14pt, anchor: "west", font: fnt)
  txt(742, 720, "堪培拉大学", size: 25pt, anchor: "center", font: fnt)
  txt(452, 790, "标题", size: 14pt, anchor: "west", font: fnt)
  txt(884, 742, "铰链装配", size: 26pt, anchor: "center", font: fnt)
  txt(884, 790, "零件清单", size: 26pt, anchor: "center", font: fnt)
  // 底部信息栏
  txt(452, 860, "日期", size: 14pt, anchor: "west", font: fnt)
  txt(550, 905, "25-8-2021", size: 19pt, anchor: "center", font: fnt)
  txt(654, 860, "比例", size: 14pt, anchor: "west", font: fnt)
  txt(725, 905, "NA", size: 19pt, anchor: "center", font: fnt)
  txt(804, 860, "图号", size: 14pt, anchor: "west", font: fnt)
  txt(880, 905, "第 2 页，共 7 页", size: 19pt, anchor: "center", font: fnt)
  txt(1060, 905, "A4", size: 24pt, anchor: "center", font: fnt)
})
