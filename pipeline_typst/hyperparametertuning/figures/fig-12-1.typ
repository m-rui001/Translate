// 图 12.1：4 种模型（rpart / cvglmnet / ranger / xgboost）下 tuner（RS/SPOT/default）的 mce 箱线图
#set page(width: 14cm, height: 14cm * 595 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 595
#let u = 14cm / W
#let dcol = rgb("#4D4D4D")
#let gridc = rgb("#EBEBEB")

// 单个箱线图：cy 行中心；box 左右边界；med 中位数；wl/wr 须端点
#let hbox(cy, bl, med, br, wl, wr) = {
  let bh = 17.5
  seg(u, wl, cy, bl, cy, color: dcol, thick: 1.2pt)
  seg(u, br, cy, wr, cy, color: dcol, thick: 1.2pt)
  rect(u, bl, cy - bh, br, cy + bh, fill: white, color: dcol, thick: 1.3pt)
  seg(u, med, cy - bh, med, cy + bh, color: dcol, thick: 3.2pt)
}

#let strip(x0, x1, y0, y1, title) = {
  rect(u, x0, y0, x1, y1, fill: rgb("#E3E3E3"), color: rgb("#333333"), thick: 1.0pt)
  lbl(u, (x0 + x1) / 2, (y0 + y1) / 2 + 1, title, size: 9.5pt)
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // ---------- 四个面板的网格与边框 ----------
  let panels = (
    (176, 716, 83, 224, (258, 313, 367.5, 422, 477, 531.5, 586, 641, 696), (107.5, 152.5, 197)),
    (840, 1380, 83, 224, (922, 985.5, 1049, 1112.5, 1176, 1239.5, 1303), (107.5, 152.5, 197)),
    (176, 716, 342, 483, (223, 312.5, 402, 491.5, 581), (367, 411.5, 456.5)),
    (840, 1380, 342, 483, (867, 959.5, 1052.5, 1145.5, 1238), (367, 411.5, 456.5)),
  )
  for (x0, x1, y0, y1, xs, ys) in panels {
    for x in xs { seg(u, x, y0, x, y1, color: gridc, thick: 0.6pt) }
    for y in ys { seg(u, x0, y, x1, y, color: gridc, thick: 0.6pt) }
    rect(u, x0, y0, x1, y1, fill: none, color: rgb("#333333"), thick: 1.0pt)
  }

  // ---------- 分面条 ----------
  strip(176, 716, 28, 78, [模型：rpart])
  strip(840, 1380, 28, 78, [模型：cvglmnet])
  strip(176, 716, 287, 337, [模型：ranger])
  strip(840, 1380, 287, 337, [模型：xgboost])

  // ---------- 箱线图 ----------
  // rpart
  hbox(107.5, 217, 228, 258, 207, 262)
  hbox(152.5, 207, 220, 259, 199, 267)
  hbox(197.5, 584, 655, 685, 577, 693)
  // cvglmnet
  hbox(107.5, 923, 950, 993, 908, 1000)
  hbox(152.5, 872, 888, 906, 863, 908)
  hbox(197.5, 1245, 1315, 1350, 1242, 1357)
  // ranger
  hbox(367, 312, 332, 351, 276, 353)
  hbox(411.5, 212, 239, 271, 199, 286)
  hbox(456.5, 590, 652, 670, 573, 693)
  // xgboost
  hbox(367, 911, 935, 943, 903, 961)
  hbox(411.5, 887, 897, 912, 863, 925)
  hbox(456.5, 1297, 1338, 1352, 1286, 1357)

  // ---------- 行标签与轴标题 ----------
  for (yy, s) in ((107.5, [RS]), (152.5, [SPOT]), (197.5, [默认])) {
    lbl(u, 167, yy + 1, s, size: 9pt, anchor: "east")
    lbl(u, 831, yy + 1, s, size: 9pt, anchor: "east")
  }
  for (yy, s) in ((367, [RS]), (411.5, [SPOT]), (456.5, [默认])) {
    lbl(u, 167, yy + 1, s, size: 9pt, anchor: "east")
    lbl(u, 831, yy + 1, s, size: 9pt, anchor: "east")
  }
  lbl(u, 40, 255, [调优器], size: 12pt, rot: -90deg)
  lbl(u, 687, 548, [mce], size: 14pt)

  // ---------- x 轴刻度 ----------
  for (x, s) in ((258, "−0.005"), (367.5, "0.000"), (477, "0.005"), (586, "0.010"), (696, "0.015")) {
    lbl(u, x, 258, s, size: 9pt)
  }
  for (x, s) in ((922, "−5e−04"), (1049, "0e+00"), (1176, "5e−04"), (1303, "1e−03")) {
    lbl(u, x, 258, s, size: 9pt)
  }
  for (x, s) in ((223, "−0.002"), (402, "0.000"), (581, "0.002")) {
    lbl(u, x, 517, s, size: 9pt)
  }
  for (x, s) in ((867, "−0.01"), (1052.5, "0.00"), (1238, "0.01")) {
    lbl(u, x, 517, s, size: 9pt)
  }
})
