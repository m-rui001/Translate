// 图 1.15 —— Ensembl 基因组浏览器视图：IL2RA 周围基因密集区域
// 原图 1004×375（截图重绘为矢量示意）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1004
#let H = 375
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.2pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let orange = rgb("#e08a1e")
  let purple = rgb("#7a3fa0")
  let grey = rgb("#7a7a7a")
  let lightgreen = rgb("#d9f2c8")
  // 顶部标题
  txt(6, 9, "B. Expanded view of 580 kb region. Protein coding genes in orange:", size: 4.6pt, anchor: "west", weight: "bold")
  // 坐标框
  rect(4, 22, 1000, 150, stroke: st(grey, 0.5pt))
  rect(6, 26, 998, 144, stroke: st(rgb("#c0392b"), 0.4pt))
  // 坐标轴标签
  let pos = (("5.7Mb", 12), ("5.8Mb", 112), ("5.9Mb", 212), ("6.0Mb", 312), ("6.1Mb", 412), ("6.2Mb", 512))
  for (t, x) in pos {
    txt(x, 36, t, size: 4pt, anchor: "west", fill: rgb("#333333"))
    txt(x, 142, t, size: 4pt, anchor: "west", fill: rgb("#333333"))
  }
  txt(450, 30, "580.00 kb", size: 4pt)
  txt(900, 30, "Forward strand  ▸", size: 4pt, anchor: "west")
  txt(900, 146, "◂  Reverse strand", size: 4pt, anchor: "west")
  txt(450, 146, "580.00 kb", size: 4pt)
  // 基因轨道：名称与色块
  let genes = (
    ("TAS2R2  ▸", 18, 88, orange, 0),
    ("NRBF2P5  ▸", 96, 150, grey, 0),
    ("◂ ENSG00000226647", 70, 140, grey, 1),
    ("◂ GDI2", 92, 160, orange, 2),
    ("◂ RPL12P28", 155, 200, grey, 2),
    ("◂ ANKRD16", 215, 255, orange, 0),
    ("◂ FBH1", 250, 290, orange, 1),
    ("◂ IL15RA", 218, 258, orange, 2),
    ("◂ ENSG00000232807", 300, 345, purple, 0),
    ("IL2RA", 355, 385, orange, 1),
    ("▸ RPL32P23", 400, 455, grey, 1),
    ("◂ ENSG00000251922", 385, 440, grey, 2),
    ("ENSG00000229664  ▸", 420, 480, grey, 2),
    ("RBM17  ▸", 440, 480, orange, 3),
    ("PFKFB3  ▸", 505, 560, orange, 0),
    ("RN7SKP78  ▸", 505, 565, grey, 1),
    ("MIR3155A  ▸", 520, 580, grey, 2),
    ("◂ MIR3155B", 540, 600, grey, 3),
    ("◂ ENSG00000213...", 545, 610, grey, 4),
  )
  for (name, x0, x1, col, row) in genes {
    let y = 48 + row * 15
    txt(x0, y, name, size: 4pt, anchor: "west", fill: if col == orange { rgb("#b5651d") } else if col == purple { purple } else { grey })
    // 外显子小方块
    let n = calc.max(3, int((x1 - x0) / 8))
    for i in range(n) {
      let xx = x0 + (x1 - x0) * i / (n - 1)
      rect(xx, y + 6, xx + 4, y + 10, fill: col, stroke: none)
    }
    ln((x0, y + 8), (x1, y + 8), stroke: st(col, 0.6pt))
  }
  // IL2RA 高亮浅绿
  rect(352, 62, 400, 110, fill: lightgreen.transparentize(30%), stroke: none)
  // 下方图例
  txt(6, 178, "Protein Coding", size: 4.4pt, anchor: "west", weight: "bold")
  rect(6, 184, 22, 191, fill: orange, stroke: none)
  txt(26, 188, "merged Ensembl/Havana", size: 4pt, anchor: "west")
  txt(6, 200, "Non-Protein Coding", size: 4.4pt, anchor: "west", weight: "bold")
  rect(6, 206, 22, 213, fill: purple, stroke: none)
  txt(26, 210, "RNA gene", size: 4pt, anchor: "west")
  rect(6, 218, 22, 225, fill: rgb("#555555"), stroke: none)
  txt(26, 222, "pseudogene", size: 4pt, anchor: "west")
  // 面板 C：IL2RA 可变转录本
  txt(370, 178, "C. Alternative transcripts at IL2RA", size: 4.6pt, anchor: "west", weight: "bold")
  let lx = 370
  for (yy, lab) in ((190, "IL2RA-203"), (220, "IL2RA-202")) {
    // 黄色转录本模型
    rect(lx, yy, lx + 130, yy + 6, fill: rgb("#f6e3a1"), stroke: st(rgb("#a58b2a"), 0.5pt))
    for i in range(8) {
      let xx = lx + 10 + i * 15
      rect(xx, yy + 3, xx + 5, yy + 10, fill: rgb("#c9a51e"), stroke: none)
    }
    ln((lx + 130, yy + 4), (lx + 610, yy + 4), stroke: st(rgb("#a58b2a"), 0.6pt))
    rect(lx + 610, yy, lx + 618, yy + 9, fill: rgb("#c9a51e"), stroke: none)
    txt(lx, yy + 15, "◂ " + lab, size: 4pt, anchor: "west")
    txt(lx, yy + 21, "protein coding", size: 4pt, anchor: "west", fill: grey)
  }
})
