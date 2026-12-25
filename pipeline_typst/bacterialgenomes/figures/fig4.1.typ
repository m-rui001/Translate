// =====================================================================
// 图 4.1 —— 展示正在经历基因组缩减的细菌的系统发育树（iTOL 截取）
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.1.png（1546×775）
// (A) E. coli–Buchnera；(B) Rhizobium/Bradyrhizobium–Rickettsia；
// (C) Bacteroidetes/Porphyromonas–Chlamydia。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17
#let u = W / 1546
#set page(width: W * 1cm, height: 775 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let lav = rgb("#dcd7ea")

// 旋转文字（沿弧线排列的标签，用旋转实现）
#let rot-label(x, y, ang, txt) = {
  draw.content(P(x, y), text(size: 7.6pt, rotate(ang * 1deg, reflow: true)[#txt]), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(1546, 775), fill: white, stroke: none)

  // ================= (A) =================
  draw.content(P(42, 16), text(size: 14pt)[(A)], anchor: "north-west")
  // 淡紫色标签扇区（凸多边形）
  draw.line(P(8, 232), P(70, 112), P(118, 98), P(225, 172), P(240, 600), P(150, 755), P(8, 755), close: true,
    fill: lav, stroke: none)
  // 扇区标签（自上而下）
  let labs-a = (
    "Escherichia coli O6", "Escherichia coli K12", "Shigella flexneri 2a 2457T", "Shigella flexneri 2a 301",
    "Escherichia coli EDL933", "Escherichia coli O157:H7", "Salmonella enterica", "Salmonella typhi",
    "Salmonella typhimurium", "Yersinia pestis KIM", "Yersinia pestis CO92", "Yersinia pestis Medievalis",
    "Photorhabdus luminescens", "Buchnera aphidicola APS", "Buchnera aphidicola Sg", "Buchnera aphidicola Bp",
    "Blochmannia floridanus", "Wigglesworthia brevipalpis", "Haemophilus influenzae",
  )
  for i in range(labs-a.len()) {
    let yy = 170 + i * 29 + i * i * 0.15
    let xx = 132 + i * 1.2
    draw.content(P(xx, yy), text(size: 7.8pt)[#(labs-a.at(i))], anchor: "west")
  }
  // 树主弧（同心圆弧近似）与分支
  for (k, r) in ((0, 96), (1, 104), (2, 88)) {
    let prev = none
    for i in range(0, 81) {
      let a = (150 + k * 2 + i * 0.45) * 1deg
      let xx = 472 + (96 - k * 3) * calc.cos(a)
      let yy = 382 + (96 - k * 3) * calc.sin(a)
      if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 0.6pt) }
      prev = (xx, yy)
    }
  }
  // 若干放射状短分支
  for (x, y, x2, y2) in ((420, 400, 500, 372), (430, 470, 505, 452), (410, 520, 505, 512),
    (430, 590, 515, 610), (400, 640, 500, 672), (445, 320, 512, 300), (450, 250, 505, 232)) {
    draw.line(P(x, y), P(x2, y2), stroke: 0.6pt)
  }
  // 右侧被截断的叶标签弧线
  for k in range(9) {
    let yy = 42 + k * 24
    draw.line(P(495 + k * 4, yy), P(478 + k * 4, yy + 14), stroke: 0.5pt + rgb("#555555"))
  }
  // 底部截断文字
  draw.content(P(140, 748), text(size: 7.8pt)[...], anchor: "west")

  // ================= (B) =================
  draw.content(P(662, 16), text(size: 14pt)[(B)], anchor: "north-west")
  // 淡紫色扇形（标签旋转排列）
  draw.line(P(662, 462), P(1000, 430), P(1045, 745), P(662, 760), close: true, fill: lav, stroke: none)
  let labs-b = (
    "Brucella melitensis", "Brucella suis", "Rhizobium loti", "Agrobacterium tumefaciens WashU",
    "Agrobacterium tumefaciens C58", "Rhizobium meliloti", "Rhodopseudomonas palustris", "Bradyrhizobium japonicum",
    "Caulobacter crescentus", "Rickettsia conorii", "Rickettsia prowazekii", "Wolbachia sp. wMel",
    "Helicobacter pylori 26695", "Helicobacter pylori J99",
  )
  for i in range(labs-b.len()) {
    let xx = 690 + i * 24.5
    let yy = 735 - calc.abs(i - 9) * 1.2
    rot-label(xx, yy, -68, labs-b.at(i))
  }
  // 树：自上方分叉向下排列的水平/垂直枝
  let draw-tree-b() = {
    draw.line(P(668, 100), P(760, 100), stroke: 0.6pt)
    draw.line(P(760, 100), P(760, 140), stroke: 0.6pt)
    draw.line(P(760, 100), P(875, 140), stroke: 0.6pt)
    for (y, x0, x1, dy) in (
      (150, 700, 800, 20), (170, 730, 820, 30), (210, 740, 860, 25), (240, 760, 850, 22),
      (270, 690, 830, 28), (300, 720, 880, 25), (340, 740, 860, 20), (370, 760, 880, 24),
      (400, 780, 900, 20), (430, 800, 930, 22), (470, 820, 950, 15),
    ) {
      draw.line(P(x0, y), P(x1, y), stroke: 0.6pt)
      draw.line(P(x1, y), P(x1, y + dy), stroke: 0.6pt)
      draw.line(P(x0, y), P(x0, y - 18), stroke: 0.6pt)
    }
    draw.line(P(950, 430), P(1015, 430), stroke: 0.6pt)
  }
  draw-tree-b()
  // 右侧被截断标签
  for k in range(6) {
    draw.line(P(1005 + k * 4, 130 + k * 14), P(1020 + k * 4, 142 + k * 14), stroke: 0.5pt + rgb("#555555"))
  }

  // ================= (C) =================
  draw.content(P(1164, 16), text(size: 14pt)[(C)], anchor: "north-west")
  draw.line(P(1178, 468), P(1520, 440), P(1546, 745), P(1178, 760), close: true, fill: lav, stroke: none)
  let labs-c = (
    "Rhod...", "Gemmata obscuriglobus", "Chlamydia pneumoniae AR39", "Chlamydia pneumoniae CWL029",
    "Chlamydia pneumoniae J138", "Chlamydia pneumoniae TW183", "Chlamydophila caviae", "Chlamydia trachomatis",
    "Chlamydia muridarum", "Bacteroides thetaiotaomicron", "Porphyromonas gingivalis", "Chlorobium tepidum",
    "Fibrobacter succinogenes",
  )
  for i in range(labs-c.len()) {
    let xx = 1200 + i * 27
    let yy = 735 - calc.abs(i - 8) * 0.8
    rot-label(xx, yy, -68, labs-c.at(i))
  }
  // 树（弧线 + 分支）
  for k in range(3) {
    let prev = none
    for i in range(0, 110) {
      let a = (196 + k * 2 + i * 0.28) * 1deg
      let xx = 1400 + (185 - k * 6) * calc.cos(a)
      let yy = 35 + (185 - k * 6) * calc.sin(a)
      if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 0.6pt) }
      prev = (xx, yy)
    }
  }
  for (x, y, x2, y2) in ((1270, 130, 1340, 100), (1300, 190, 1390, 160), (1310, 240, 1410, 220),
    (1320, 300, 1430, 285), (1330, 360, 1445, 350), (1340, 410, 1440, 400),
    (1355, 460, 1450, 450), (1370, 500, 1470, 495), (1300, 430, 1360, 440)) {
    draw.line(P(x, y), P(x2, y2), stroke: 0.6pt)
  }
  for k in range(7) {
    draw.line(P(1510 + k * 3, 150 + k * 30), P(1525 + k * 3, 165 + k * 30), stroke: 0.5pt + rgb("#555555"))
  }
})
