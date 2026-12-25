// ============================================================
//  图 8.4（原 ch08_fig4.png） 妊娠期高血压疾病与母亲心血管疾病（CVD）
//  相对风险：森林图（11 项研究；Irgens 2001 上限以箭头截断）。
//  原图 1303×796；数据逐行取自原图。
// ============================================================
#import "_forest.typ": *

#let rows = (
  (kind: "row", label: "Jonsdottir, 1995", rr: 1.90, lo: 1.02, hi: 3.52, rrtext: "1.90 (1.02, 3.52)", fu: "未知", notes: "a"),
  (kind: "row", label: "Hannaford, 1997", rr: 1.65, lo: 1.26, hi: 2.16, rrtext: "1.65 (1.26, 2.16)", fu: "Up to 26", notes: "b"),
  (kind: "row", label: "Irgens, 2001", rr: 3.61, lo: 0.76, hi: 17.18, rrtext: "3.61 (0.76, 17.18)", fu: "13", notes: "c, e"),
  (kind: "row", label: "Smith, 2001", rr: 2.10, lo: 1.60, hi: 2.60, rrtext: "2.10 (1.60, 2.60)", fu: "15–19", notes: "b"),
  (kind: "row", label: "Kestenbaum, 2003", rr: 2.55, lo: 1.70, hi: 3.83, rrtext: "2.55 (1.70, 3.83)", fu: "8", notes: "c, e"),
  (kind: "row", label: "Wilson, 2003", rr: 1.95, lo: 0.90, hi: 4.22, rrtext: "1.95 (0.90, 4.22)", fu: "未知", notes: "a"),
  (kind: "row", label: "Funai, 2005", rr: 3.01, lo: 2.18, hi: 4.33, rrtext: "3.01 (2.18, 4.33)", fu: "30", notes: "d"),
  (kind: "row", label: "Wikstrom, 2005", rr: 2.21, lo: 1.56, hi: 3.31, rrtext: "2.21 (1.56, 3.31)", fu: "19–28", notes: "b, e"),
  (kind: "row", label: "Lykke, 2009", rr: 1.82, lo: 1.65, hi: 2.00, rrtext: "1.82 (1.65, 2.00)", fu: "15", notes: "b"),
  (kind: "row", label: "Mongraw-Chaffin, 2010", rr: 2.73, lo: 1.78, hi: 4.18, rrtext: "2.73 (1.78, 4.18)", fu: "37", notes: "d"),
  (kind: "row", label: "Skjaerven, 2012", rr: 1.90, lo: 1.60, hi: 2.20, rrtext: "1.90 (1.60, 2.20)", fu: "25", notes: "d"),
)

#forest-page(
  1303, 796, 16, rows,
  header-y: 100, header-small: true, first-y: 152, dy: 50,
  x1: 360, scale: 182.5, ticks: (0.5, 1.0, 2.0, 3.0, 4.0, 4.5),
  ytop: 120, ybot: 730,
  rr-c: 1090, fu-c: 1210, nt-c: 1272,
)
