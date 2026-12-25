// ============================================================
//  图 8.2（原 ch08_fig2.png） 早产与母亲心血管疾病（CVD）
//  相对风险：森林图（10 项研究；Irgens 2001 上限以箭头截断）。
//  原图 1297×821；数据逐行取自原图。
// ============================================================
#import "_forest.typ": *

#let rows = (
  (kind: "row", label: "Davey Smith, 2000", rr: 2.06, lo: 1.22, hi: 3.47, rrtext: "2.06 (1.22, 3.47)", fu: "30", notes: "a, b"),
  (kind: "row", label: "Irgens, 2001", rr: 2.95, lo: 2.12, hi: 4.81, rrtext: "2.95 (2.12, 4.81)", fu: "13", notes: "c, d"),
  (kind: "row", label: "Smith, 2001", rr: 2.10, lo: 1.50, hi: 3.00, rrtext: "2.10 (1.50, 3.00)", fu: "15–19", notes: "a, e"),
  (kind: "row", label: "Davey Smith, 2005", rr: 2.45, lo: 2.06, hi: 2.91, rrtext: "2.45 (2.06, 2.91)", fu: "20", notes: "a, b"),
  (kind: "row", label: "Wikstrom, 2005", rr: 1.30, lo: 1.10, hi: 1.50, rrtext: "1.30 (1.10, 1.50)", fu: "19–28", notes: "a, e"),
  (kind: "row", label: "Nardi, 2006", rr: 2.12, lo: 1.19, hi: 3.78, rrtext: "2.12 (1.19, 3.78)", fu: "未知", notes: "a, f"),
  (kind: "row", label: "Catov, 2010", rr: 1.36, lo: 1.31, hi: 1.41, rrtext: "1.36 (1.31, 1.41)", fu: "28", notes: "a, g"),
  (kind: "row", label: "Lykke, 2010", rr: 1.49, lo: 1.36, hi: 1.64, rrtext: "1.49 (1.36, 1.64)", fu: "14", notes: "h, e"),
  (kind: "row", label: "Bonamy, 2011", rr: 1.68, lo: 1.50, hi: 1.88, rrtext: "1.68 (1.50, 1.88)", fu: "12", notes: "h, g"),
  (kind: "row", label: "Hastie, 2011", rr: 1.58, lo: 1.47, hi: 1.71, rrtext: "1.58 (1.47, 1.71)", fu: "22", notes: "a, e"),
)

#forest-page(
  1297, 821, 16, rows,
  header-y: 72, first-y: 137, dy: 60,
  x1: 360, scale: 182.5, ticks: (0.5, 1.0, 2.0, 3.0, 4.0),
  ytop: 92, ybot: 745,
  rr-c: 1005, fu-c: 1145, nt-c: 1228,
)
