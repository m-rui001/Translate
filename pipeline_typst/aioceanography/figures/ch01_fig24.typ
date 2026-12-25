// =====================================================================
// 图 ch01_fig24 —— Faster R-CNN 与 YOLOv3 目标检测网络结构
// 原图 924×481：左 a faster RCNN（conv→RPN→候选区域→RoI 池化→分类器），
// 右 b YOLO v3（Darknet 残差卷积层表 + 尺度1/2/3 多尺度检测头）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 481
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a faster RCNN =================
  let gold = rgb("#e8a020")
  // 底部卷积层立方体
  rect(58, 278, 178, 344, fill: white, stroke: (paint: gold, thickness: 1.4pt))
  rect(178, 262, 216, 328, fill: white, stroke: (paint: gold, thickness: 1.4pt))
  draw.line(P(58, 278), P(96, 262), P(216, 262), stroke: (paint: gold, thickness: 1.4pt))
  txt(118, 312, [卷积层], size: 8pt)
  // 底部原图示意
  draw.line(P(20, 352), P(236, 350), stroke: 0.6pt)
  // 特征图（黑色平面）
  draw.line(P(96, 250), P(246, 214), P(342, 252), P(192, 292), close: true, fill: rgb("#1a1a1a"), stroke: 0.8pt)
  // 黄色特征点与箭头
  circ(132, 244, 4, fill: gold, stroke: none)
  circ(170, 262, 4, fill: gold, stroke: none)
  arr((156, 278), (156, 250), stroke: 2pt, fill: gold, scale: 0.8)
  txt(300, 286, [特征图], size: 9pt, anchor: "west")
  // 特征图 → RPN
  arr((128, 226), (150, 226), stroke: 2pt, fill: gold, scale: 0.8)
  arr((228, 262), (228, 300), stroke: 2pt, fill: gold, scale: 0.8)
  txt(126, 214, [区域建议网络], size: 8.5pt, weight: "bold")
  // 候选区域（白色斜平面 + 框）
  draw.line(P(52, 200), P(204, 162), P(274, 196), P(122, 236), close: true, fill: white, stroke: (paint: rgb("#d05050"), thickness: 0.8pt))
  ln(((86, 200), (150, 184), (160, 208), (96, 224), (86, 200)), stroke: 0.7pt)
  ln(((158, 214), (210, 200), (224, 220), (172, 234), (158, 214)), stroke: 0.7pt)
  arr((162, 206), (216, 152), stroke: 2pt, fill: gold, scale: 0.8)
  txt(20, 206, [候选区域], size: 9pt, anchor: "west")
  // RoI 池化（黑色平面 + 框）
  draw.line(P(112, 124), P(264, 86), P(334, 120), P(182, 160), close: true, fill: rgb("#1a1a1a"), stroke: 0.8pt)
  ln(((160, 126), (222, 110), (230, 132), (168, 148), (160, 126)), stroke: 0.7pt)
  ln(((218, 96), (272, 84), (282, 102), (228, 116), (218, 96)), stroke: 0.7pt)
  txt(328, 108, [RoI 池化], size: 9pt, anchor: "west")
  // 分类器
  arr((196, 90), (196, 46), stroke: 2pt, fill: gold, scale: 0.8)
  txt(210, 40, [分类器], size: 9pt, anchor: "west")
  txt(130, 452, [a  Faster R-CNN], size: 11pt, weight: "bold")

  // ================= b YOLO v3 =================
  // 表头
  let tx = 486
  txt(tx + 42, 12, [类型], size: 7pt, anchor: "west")
  txt(tx + 126, 12, [滤波器], size: 7pt)
  txt(tx + 186, 12, [尺寸], size: 7pt)
  txt(tx + 250, 12, [输出], size: 7pt)
  // 表格行数据：type, filters, size, 输出
  let rows = (
    ("卷积", "32", "3 × 3", "256 × 256"),
    ("卷积", "64", "3 × 3 / 2", "128 × 128"),
    ("卷积", "32", "1 × 1", ""),
    ("卷积", "64", "3 × 3", ""),
    ("残差", "", "", "128 × 128"),
    ("卷积", "128", "3 × 3 / 2", "64 × 64"),
    ("卷积", "64", "1 × 1", ""),
    ("卷积", "128", "3 × 3", ""),
    ("残差", "", "", "64 × 64"),
    ("卷积", "256", "3 × 3 / 2", "32 × 32"),
    ("卷积", "128", "1 × 1", ""),
    ("卷积", "256", "3 × 3", ""),
    ("残差", "", "", "32 × 32"),
    ("卷积", "512", "3 × 3 / 2", "16 × 16"),
    ("卷积", "256", "1 × 1", ""),
    ("卷积", "512", "3 × 3", ""),
    ("残差", "", "", "16 × 16"),
    ("卷积", "1024", "3 × 3 / 2", "8 × 8"),
    ("卷积", "512", "1 × 1", ""),
    ("卷积", "1024", "3 × 3", ""),
    ("残差", "", "", "8 × 8"),
    ("平均池化", "", "Global", ""),
    ("全连接", "", "1000", ""),
    ("Softmax", "", "", ""),
  )
  let rh = 15.2
  let y0 = 22
  for i in range(rows.len()) {
    let r = rows.at(i)
    let y = y0 + i * rh
    // 表头下横线
    if i == 0 { ln(((tx, y - 3), (tx + 294, y - 3)), stroke: 0.6pt) }
    txt(tx + 4, y, r.at(0), size: 6.3pt, anchor: "west")
    txt(tx + 140, y, r.at(1), size: 6.3pt)
    txt(tx + 196, y, r.at(2), size: 6.3pt)
    txt(tx + 256, y, r.at(3), size: 6.3pt)
  }
  // 分组标注（1×, 2×, 8×, 8×, 4×）与分组竖线/框
  let grp = ((0, 5, "1×"), (5, 9, "2×"), (9, 13, "8×"), (13, 17, "8×"), (17, 21, "4×"))
  for g in grp {
    let ya = y0 + g.at(0) * rh - 6
    let yb = y0 + g.at(1) * rh + 2
    txt(tx - 12, (ya + yb) / 2, g.at(2), size: 7pt, anchor: "east")
    ln(((tx, ya), (tx + 294, ya)), stroke: 0.5pt)
    ln(((tx, yb), (tx + 294, yb)), stroke: 0.5pt)
    ln(((tx, ya), (tx, yb)), stroke: 0.5pt)
    ln(((tx + 294, ya), (tx + 294, yb)), stroke: 0.5pt)
  }
  // 右下角 尺度1/2/3 检测头
  let hy = 372
  let heads = ((666, "尺度1"), (740, "尺度2"), (810, "Scale3"))
  for h in heads {
    txt(h.at(0) + 20, 300, h.at(1), size: 6.2pt)
    ln(((h.at(0) + 20, 308), (h.at(0) + 20, 390)), stroke: 0.5pt)
    rect(h.at(0), 392, h.at(0) + 44, 412, fill: white, stroke: 0.6pt)
    txt(h.at(0) + 22, 402, [Convs], size: 6.3pt)
    ln(((h.at(0) + 22, 412), (h.at(0) + 22, 434)), stroke: 0.5pt)
  }
  // 三路 Convs 汇入 detection
  ln(((688, 434), (688, 440), (852, 440), (852, 434)), stroke: 0.5pt)
  rect(648, 440, 892, 472, fill: white, stroke: 0.6pt)
  txt(770, 456, [detection], size: 8pt)
  txt(712, 452, [b  YOLO v3], size: 11pt, weight: "bold")
})
