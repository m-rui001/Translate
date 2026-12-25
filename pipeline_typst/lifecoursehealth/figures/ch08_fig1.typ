// ============================================================
//  图 8.1（原 ch08_fig1.png） 子代出生体重或胎儿生长与母亲
//  心血管疾病（CVD）相对风险：森林图（出生体重 / 胎儿生长）。
//  原图 1249×857；数据逐行取自原图。
// ============================================================
#import "_forest.typ": *

#let rows = (
  (kind: "group", label: "出生体重"),
  (kind: "row", label: "Davey Smith, 1997", rr: 1.23, lo: 0.97, hi: 1.57, rrtext: "1.23 (0.97, 1.57)", fu: "15", notes: "a, h"),
  (kind: "row", label: "Davey Smith, 2000", rr: 1.49, lo: 1.21, hi: 1.84, rrtext: "1.49 (1.21, 1.84)", fu: "10", notes: "a, h"),
  (kind: "row", label: "Davey Smith, 2000", rr: 1.30, lo: 1.12, hi: 1.51, rrtext: "1.30 (1.12, 1.51)", fu: "34", notes: "a, h"),
  (kind: "row", label: "Smith, 2001", rr: 2.20, lo: 1.80, hi: 2.80, rrtext: "2.20 (1.80, 2.80)", fu: "17", notes: "b, i"),
  (kind: "row", label: "Davey Smith, 2007", rr: 1.25, lo: 1.14, hi: 1.37, rrtext: "1.25 (1.14, 1.37)", fu: "45", notes: "a, j"),
  (kind: "row", label: "Friedlander, 2007", rr: 2.11, lo: 1.38, hi: 3.21, rrtext: "2.11 (1.38, 3.21)", fu: "34", notes: "c, j"),
  (kind: "group", label: "胎儿生长"),
  (kind: "row", label: "Davey Smith, 2005", rr: 1.39, lo: 1.23, hi: 1.57, rrtext: "1.39 (1.23, 1.57)", fu: "20", notes: "d, h"),
  (kind: "row", label: "Wikstrom, 2005", rr: 1.80, lo: 1.60, hi: 2.30, rrtext: "1.80 (1.60, 2.30)", fu: "19–28", notes: "e, i"),
  (kind: "row", label: "Lykke, 2010", rr: 2.56, lo: 2.19, hi: 3.00, rrtext: "2.56 (2.19, 3.00)", fu: "15", notes: "e, h"),
  (kind: "row", label: "Mongraw-Chaffin, 2010", rr: 1.44, lo: 1.03, hi: 2.03, rrtext: "1.44 (1.03, 2.03)", fu: "37", notes: "f, h"),
  (kind: "row", label: "Bonamy, 2011", rr: 2.13, lo: 1.87, hi: 2.44, rrtext: "2.13 (1.87, 2.44)", fu: "12", notes: "g, k"),
)

#forest-page(
  1249, 857, 16, rows,
  header-y: 75, first-y: 128, dy: 46,
  x1: 360, scale: 182.5, ticks: (0.5, 1.0, 2.0, 3.0, 4.0),
  ytop: 95, ybot: 782,
  rr-c: 950, fu-c: 1130, nt-c: 1210,
)
