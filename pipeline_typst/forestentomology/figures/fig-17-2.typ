// 图 17.2 主要森林害虫的性信息素与聚集信息素化学结构（表格）
// 原图 1377×1635 px；有机结构使用 typed-smiles 生成骨架式
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let PW = 1377
#let PH = 1635
#let W = 14cm
#let u = W / PW
#let H = PH * u
// 键长设定：1 个键长单元 = 30 px（与原图结构尺度接近）
#let bondPx = 30
#let L = bondPx * u
// 画布坐标（1 单位 = 1 键长）：将像素坐标除以 30
#let P(x, y) = (x / bondPx, -y / bondPx)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 结构：SMILES、单元格中心坐标、旋转/镜像参数
#let structs = (
  // 第一行：鳞翅目性信息素
  ("CC(C)CCCCCC[C@H]1O[C@@H]1CCCCCCCCC", (300, 220), 0deg, none),
  ("O=CCCCCCCCCC/C=C/CC", (725, 220), 0deg, none),
  ("C=CC=CCC=CC/C=C\\CCCCCCCCC", (1140, 220), 0deg, none),
  // 第二行：小蠹聚集信息素
  ("CC(C)(O)C=C", (300, 640), 0deg, none),
  ("CC1=CC2CC1C2(C)O", (725, 640), 0deg, none),
  ("CC1CCC2(O1)CCCC2(C)C", (1140, 640), 0deg, none),
  // 第三行：天牛性信息素
  ("CCCC(O)C(C)=O", (300, 1030), 0deg, none),
  ("CC(C)=CCCC(C)=CC/C=C/C(C)O", (725, 1030), 0deg, none),
  ("OCCOCCCCCCCCCCCCC", (1140, 1030), 0deg, none),
  // 第四行：寄主植物挥发物
  ("CCO", (300, 1380), 0deg, none),
  ("CC1=CCC2CC1C2(C)C", (725, 1380), 30deg, none),
  ("CC1(C)CCC2CC1C2=C", (1140, 1380), 0deg, none),
)

#context canvas(length: L, {
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x0 = 80
  let x1 = 1335
  let cw = (x1 - x0) / 3
  let colX(i) = x0 + cw * (i + 0.5)

  // 蓝色标题栏与浅蓝列名栏
  let blue = rgb("#4A6E9E")
  let light = rgb("#DCE6F1")

  // ---- 第 1 组 ----
  draw.rect(P(x0, 12), P(x1, 58), fill: blue, stroke: none)
  draw.content(P((x0 + x1) / 2, 35), anchor: "center", text(fill: white, size: 12pt)[鳞翅目性信息素])
  draw.rect(P(x0, 58), P(x1, 104), fill: light, stroke: none)
  let names1 = ("Lymantria dispar", "Choristoneura fumiferana", "Operophtera brumata")
  for (i, nm) in names1.enumerate() {
    draw.content(P(colX(i), 81), anchor: "center", text(size: 11pt, style: "italic")[#nm])
  }
  draw.line(P(x0, 58), P(x1, 58), stroke: 0.7pt + rgb("#666666"))
  draw.line(P(x0, 104), P(x1, 104), stroke: 0.7pt + rgb("#666666"))
  for i in (1, 2) { draw.line(P(x0 + cw * i, 104), P(x0 + cw * i, 420), stroke: 0.5pt + rgb("#888888")) }
  draw.line(P(x0, 420), P(x1, 420), stroke: 0.7pt + rgb("#666666"))
  draw.content(P(colX(0), 360), anchor: "center", text(size: 11pt)[disparlure])
  draw.content(P(colX(1), 360), anchor: "center", text(size: 8pt)[(E)-11-十四碳烯醛])
  draw.content(P(colX(2), 350), anchor: "center", text(size: 11pt)[(Z,Z,Z)-1,3,6,9-])
  draw.content(P(colX(2), 402), anchor: "center", text(size: 11pt)[Nonadecatetraene])

  // ---- 第 2 组 ----
  draw.rect(P(x0, 420), P(x1, 466), fill: blue, stroke: none)
  draw.content(P((x0 + x1) / 2, 443), anchor: "center", text(fill: white, size: 12pt)[鞘翅目：象甲科：小蠹亚科聚集信息素])
  draw.rect(P(x0, 466), P(x1, 512), fill: light, stroke: none)
  let names2 = ("Ips typographus", "Dendroctonus ponderosae", "Dendroctonus frontalis")
  for (i, nm) in names2.enumerate() {
    draw.content(P(colX(i), 489), anchor: "center", text(size: 11pt, style: "italic")[#nm])
  }
  draw.line(P(x0, 466), P(x1, 466), stroke: 0.7pt + rgb("#666666"))
  draw.line(P(x0, 512), P(x1, 512), stroke: 0.7pt + rgb("#666666"))
  for i in (1, 2) { draw.line(P(x0 + cw * i, 512), P(x0 + cw * i, 800), stroke: 0.5pt + rgb("#888888")) }
  draw.line(P(x0, 800), P(x1, 800), stroke: 0.7pt + rgb("#666666"))
  draw.content(P(colX(0), 770), anchor: "center", text(size: 8pt)[2-甲基-3-丁烯-2-醇])
  draw.content(P(colX(1), 770), anchor: "center", text(size: 11pt)[反式马鞭烯醇])
  draw.content(P(colX(2), 770), anchor: "center", text(size: 11pt)[额小蠹素])

  // ---- 第 3 组 ----
  draw.rect(P(x0, 800), P(x1, 846), fill: blue, stroke: none)
  draw.content(P((x0 + x1) / 2, 823), anchor: "center", text(fill: white, size: 12pt)[鞘翅目：天牛科性聚集信息素])
  draw.line(P(x0, 846), P(x1, 846), stroke: 0.7pt + rgb("#666666"))
  for i in (1, 2) { draw.line(P(x0 + cw * i, 846), P(x0 + cw * i, 1180), stroke: 0.5pt + rgb("#888888")) }
  draw.line(P(x0, 1180), P(x1, 1180), stroke: 0.7pt + rgb("#666666"))
  draw.content(P(colX(0), 1148), anchor: "center", text(size: 11pt)[3-羟基-2-己酮])
  draw.content(P(colX(1), 1148), anchor: "center", text(size: 9pt)[S,E-褐藻醇])
  draw.content(P(colX(2), 1148), anchor: "center", text(size: 11pt)[monochamol])

  // ---- 第 4 组 ----
  draw.rect(P(x0, 1180), P(x1, 1226), fill: blue, stroke: none)
  draw.content(P((x0 + x1) / 2, 1203), anchor: "center", text(fill: white, size: 12pt)[寄主植物挥发物（通用引诱剂）])
  draw.line(P(x0, 1226), P(x1, 1226), stroke: 0.7pt + rgb("#666666"))
  for i in (1, 2) { draw.line(P(x0 + cw * i, 1226), P(x0 + cw * i, 1630), stroke: 0.5pt + rgb("#888888")) }
  draw.content(P(colX(0), 1560), anchor: "center", text(size: 14pt)[乙醇])
  draw.content(P(colX(1), 1560), anchor: "center", text(size: 14pt)[α-蒎烯])
  draw.content(P(colX(2), 1560), anchor: "center", text(size: 10pt)[(1S)-β-蒎烯])

  // 外框与列分隔
  draw.rect(P(x0, 12), P(x1, 1630), stroke: 0.9pt + rgb("#44556B"))
  draw.line(P(x0, 12), P(x1, 1630), stroke: none)
  // 表格内三列竖线
  draw.line(P(x0 + cw, 104), P(x0 + cw, 420), stroke: 0.5pt + rgb("#888888"))
  draw.line(P(x0 + 2 * cw, 104), P(x0 + 2 * cw, 420), stroke: 0.5pt + rgb("#888888"))
  draw.line(P(x0 + cw, 512), P(x0 + cw, 800), stroke: 0.5pt + rgb("#888888"))
  draw.line(P(x0 + 2 * cw, 512), P(x0 + 2 * cw, 800), stroke: 0.5pt + rgb("#888888"))
  draw.line(P(x0 + cw, 846), P(x0 + cw, 1180), stroke: 0.5pt + rgb("#888888"))
  draw.line(P(x0 + 2 * cw, 846), P(x0 + 2 * cw, 1180), stroke: 0.5pt + rgb("#888888"))
  draw.line(P(x0 + cw, 1226), P(x0 + cw, 1630), stroke: 0.5pt + rgb("#888888"))
  draw.line(P(x0 + 2 * cw, 1226), P(x0 + 2 * cw, 1630), stroke: 0.5pt + rgb("#888888"))

  // 化学结构
  for (smi, pos, rot, mir) in structs {
    let o = P(pos.at(0), pos.at(1))
    if mir == none {
      smiles-cetz(smi, origin: o, color: false, font-size: 7pt, bond-stroke: 0.8pt, rotation: rot)
    } else {
      smiles-cetz(smi, origin: o, color: false, font-size: 7pt, bond-stroke: 0.8pt, rotation: rot, mirror: mir)
    }
  }
})
