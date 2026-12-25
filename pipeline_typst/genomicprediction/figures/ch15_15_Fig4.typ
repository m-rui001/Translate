// 图 15.4：随机森林模型下自助样本与预测变量样本的选择及集成预测示意
#import "../fig_common.typ": *
#let W = 1381
#let H = 1204
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 观测编号底色（五色）
  let obsclr(v) = if v == "1" { rgb("#b3cde3") } else if v == "2" { rgb("#fbb4ae") } else if v == "3" { rgb("#ccebc5") } else if v == "4" { rgb("#ffffcc") } else { rgb("#fccde5") }
  // 绘制表格（首列为观测编号，带彩色底）
  let table(x, y, cws, rows, rh: 42, size: 6pt) = {
    for (ri, row) in rows.enumerate() {
      let cx = x
      for (ci, val) in row.enumerate() {
        let fill = if ci == 0 and ri > 0 { obsclr(val) } else { white }
        draw.rect(P(cx, y + ri * rh), P(cx + cws.at(ci), y + (ri + 1) * rh), fill: fill, stroke: (paint: black, thickness: 0.9pt))
        draw.content(P(cx + cws.at(ci) / 2, y + (ri + 0.5) * rh), text(font: sans-font, size: size, val), anchor: "center", padding: 0pt)
        cx += cws.at(ci)
      }
    }
  }
  // 顶部训练数据集（符号化数值 Xij）
  let top = (
    ("Obs", "X1", "X2", "X3", "X4", "X5", "Y"),
    ("1", "X11", "X21", "X31", "X41", "X51", "0"),
    ("2", "X12", "X22", "X32", "X42", "X52", "1"),
    ("3", "X13", "X23", "X33", "X43", "X53", "0"),
    ("4", "X14", "X24", "X34", "X44", "X54", "0"),
    ("5", "X15", "X25", "X35", "X45", "X55", "1"),
  )
  table(690, 8, (44, 44, 44, 44, 44, 44, 42), top, rh: 41, size: 6pt)
  // 三张自助样本表（列：观测编号 + 选中的预测变量 + Y）
  let t1 = (
    ("Obs", "X1", "X3", "X4", "Y"),
    ("1", "X11", "X31", "X41", "0"),
    ("2", "X12", "X32", "X42", "1"),
    ("5", "X15", "X35", "X45", "1"),
    ("1", "X11", "X31", "X41", "0"),
    ("5", "X15", "X35", "X45", "1"),
  )
  let t2 = (
    ("Obs", "X2", "X3", "X4", "X5", "Y"),
    ("1", "X21", "X31", "X41", "X51", "0"),
    ("3", "X23", "X33", "X43", "X53", "0"),
    ("4", "X24", "X34", "X44", "X54", "0"),
    ("3", "X23", "X33", "X43", "X53", "0"),
    ("2", "X22", "X32", "X42", "X52", "0"),
  )
  let t3 = (
    ("Obs", "X1", "X2", "X5", "Y"),
    ("2", "X12", "X22", "X52", "1"),
    ("3", "X13", "X23", "X53", "0"),
    ("5", "X15", "X25", "X55", "1"),
    ("5", "X15", "X25", "X55", "1"),
    ("3", "X13", "X23", "X53", "0"),
  )
  table(348, 348, (38, 56, 56, 56, 36), t1, rh: 44, size: 6pt)
  table(612, 348, (38, 48, 50, 50, 50, 36), t2, rh: 44, size: 6pt)
  table(1132, 348, (38, 56, 56, 56, 36), t3, rh: 44, size: 6pt)
  draw.content(P(950, 492), text(font: sans-font, size: 18pt, weight: "bold", "...."), anchor: "center", padding: 0pt)
  // 左侧四个阶段标题
  for (yy, s) in ((120, "Training dataset"), (445, "Bootstrap"), (755, "Ensemble of trees"), (1110, "Aggregation")) {
    draw.content(P(150, yy), text(font: sans-font, size: 13pt, weight: "bold", s), anchor: "center", padding: 0pt)
  }
  // 顶部表格到三张自助表的箭头
  arrow(P, 820, 256, 470, 348, w: 1.3pt, size: 6pt)
  arrow(P, 840, 256, 735, 348, w: 1.3pt, size: 6pt)
  arrow(P, 860, 256, 1240, 348, w: 1.3pt, size: 6pt)
  // 自助表到三棵树的箭头
  arrow(P, 470, 572, 470, 645, w: 1.3pt, size: 6pt)
  arrow(P, 745, 572, 745, 645, w: 1.3pt, size: 6pt)
  arrow(P, 1240, 572, 1240, 645, w: 1.3pt, size: 6pt)
  // 树节点与叶节点
  let node(x, y, s) = draw.content(P(x, y), text(font: sans-font, size: 6pt, s), anchor: "center", padding: 0pt)
  let leaf(x, y, digit) = {
    let col = if digit == "0" { rgb("#d6604d") } else { rgb("#5b8fc4") }
    draw.rect(P(x - 14, y - 14), P(x + 14, y + 14), fill: white, stroke: (paint: col, thickness: 1.8pt))
    draw.content(P(x, y), text(font: sans-font, size: 7pt, fill: col, digit), anchor: "center", padding: 0pt)
  }
  let link(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1pt))
  // 树 1：X1 -> X3, X4
  node(470, 662, "X1")
  link(470, 672, 400, 766)
  link(470, 672, 540, 766)
  node(400, 776, "X3")
  node(540, 776, "X4")
  link(400, 786, 360, 866)
  link(400, 786, 440, 866)
  leaf(360, 881, "0")
  leaf(440, 881, "1")
  link(540, 786, 500, 866)
  link(540, 786, 580, 866)
  leaf(500, 881, "0")
  leaf(580, 881, "1")
  // 树 2：X2 -> X3 -> X4
  node(745, 662, "X2")
  link(745, 672, 670, 758)
  link(745, 672, 815, 790)
  leaf(815, 805, "1")
  node(670, 768, "X3")
  link(670, 778, 630, 870)
  link(670, 778, 715, 822)
  leaf(630, 886, "0")
  node(715, 832, "X4")
  link(715, 842, 688, 896)
  link(715, 842, 752, 896)
  leaf(688, 911, "0")
  leaf(752, 911, "1")
  // 树 3：X1 -> X2, X5
  node(1240, 662, "X1")
  link(1240, 672, 1175, 766)
  link(1240, 672, 1310, 766)
  node(1175, 776, "X2")
  node(1310, 776, "X5")
  link(1175, 786, 1142, 866)
  link(1175, 786, 1208, 866)
  leaf(1142, 881, "0")
  leaf(1208, 881, "1")
  link(1310, 786, 1282, 866)
  link(1310, 786, 1340, 866)
  leaf(1282, 881, "1")
  leaf(1340, 881, "1")
  draw.content(P(950, 790), text(font: sans-font, size: 18pt, weight: "bold", "...."), anchor: "center", padding: 0pt)
  // 底部多数投票聚合框
  arrow(P, 470, 930, 800, 1088, w: 1.3pt, size: 6pt)
  arrow(P, 745, 950, 910, 1088, w: 1.3pt, size: 6pt)
  arrow(P, 1240, 930, 1020, 1088, w: 1.3pt, size: 6pt)
  draw.rect(P(750, 1092), P(1075, 1185), fill: rgb("#c6dbef"), stroke: (paint: rgb("#6a8fb5"), thickness: 1.2pt))
  draw.content(P(912, 1138), text(font: sans-font, size: 13pt, "Majority decision"), anchor: "center", padding: 0pt)
})
