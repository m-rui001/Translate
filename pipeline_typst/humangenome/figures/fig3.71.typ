// 图 3.71 —— 非洲与欧亚人群的分化/混合时间骨架（Ancestral/Stem1/Stem2，Nama/Mende/Gumuz/Amhara/Oromo/British）
// 原图 800×538
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 800
#let H = 538
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.2pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f2f0ec"), stroke: none)
  let o = rgb("#222222")
  let gy = rgb("#c8c8c8")
  // 年代横线与标签
  for (y, lab) in ((45, "1,000,000 years"), (125, "100,000"), (230, "10,000"), (320, "1,000"), (420, "100")) {
    ln((20, y), (780, y), stroke: st(gy, 0.8pt))
    txt(35, y - 8, lab, size: 7pt, fill: rgb("#333333"), style: "italic")
  }
  // 渐变竖支（用多段颜色模拟）：centers x, top, bottom, colortop, colorbottom
  let grad(x, ytop, ybot, cols) = {
    let n = cols.len()
    for i in range(n) {
      let y1 = ytop + (ybot - ytop) * i / n
      let y2 = ytop + (ybot - ytop) * (i + 1) / n
      ln((x, y1), (x, y2), stroke: st(cols.at(i), 30pt))
    }
  }
  // Nama: x=125 从 125 到 420 蓝->红
  grad(125, 125, 420, (rgb("#1a2a6a"), rgb("#2a4a8a"), rgb("#5a5aa8"), rgb("#b05a7a"), rgb("#e0705a")))
  ln((125, 125), (125, 420), stroke: st(rgb("#2a4a8a"), 30pt))
  txt(125, 500, "Nama", size: 7.8pt)
  txt(70, 530, "South Africa", size: 10.9pt, fill: rgb("#1a4a9a"), weight: "bold")
  // Stem2 / Mende: x=235 橙→黄
  grad(235, 50, 280, (rgb("#7a3a20"), rgb("#b86a2a"), rgb("#e8a020"), rgb("#f0c040")))
  ln((235, 100), (235, 280), stroke: st(rgb("#f0a830"), 24pt))
  txt(160, 100, "Stem 2", size: 7.8pt)
  txt(300, 490, "Mende", size: 7.8pt)
  txt(255, 530, "West Africa", size: 10.9pt, fill: rgb("#1a4a9a"), weight: "bold")
  // 顶部 Ancestral 棕色短干
  ln((320, 0), (320, 55), stroke: st(rgb("#8a4a20"), 10pt))
  ln((235, 55), (425, 55), stroke: st(rgb("#8a4a20"), 10pt))
  txt(340, 20, "Ancestral", size: 7.8pt)
  txt(350, 50, "", size: 1pt)
  // Stem1 主干 x=425
  grad(425, 55, 320, (rgb("#3a2a6a"), rgb("#3a3a8a"), rgb("#2a6a9a"), rgb("#2a9ab0"), rgb("#4ab8c8")))
  ln((425, 55), (425, 320), stroke: st(rgb("#2a6a9a"), 12pt))
  txt(470, 80, "Stem 1", size: 7.8pt)
  // 深蓝横支（South Africa，100k）
  ln((125, 125), (425, 125), stroke: st(rgb("#2a2a7a"), 10pt))
  // (420k? 橙色分支) 橙到 x=425 在 100k
  ln((235, 125), (425, 125), stroke: st(rgb("#e8a020"), 0.1pt))
  // Neanderthal 黄支 x=620 from 80k to 130k
  ln((425, 80), (620, 80), stroke: st(rgb("#e8c020"), 8pt))
  ln((620, 80), (620, 130), stroke: st(rgb("#e8c020"), 10pt))
  txt(650, 110, "Neanderthal", size: 7.8pt)
  ln((620, 130), (720, 130), stroke: st(rgb("#e8d840"), 6pt, dash: "dashed"))
  ln((720, 130), (720, 180), stroke: st(rgb("#e8d840"), 8pt))
  txt(735, 185, "Vindija", size: 7.8pt)
  // Mende 青绿支（从 200k 向下到底）
  ln((425, 200), (330, 200), stroke: st(rgb("#2a9ab0"), 8pt))
  ln((330, 200), (330, 320), stroke: st(rgb("#2a9ab0"), 10pt))
  ln((330, 320), (330, 490), stroke: st(rgb("#2a9ab0"), 26pt))
  txt(300, 440, "", size: 1pt)
  // Gumuz x=430 浅绿
  ln((425, 230), (430, 230), stroke: st(rgb("#4ab8c8"), 8pt))
  ln((430, 230), (430, 490), stroke: st(rgb("#4ab8c8"), 12pt))
  txt(410, 495, "Gumuz", size: 7.8pt)
  // East Africa 两支：Amhara/Oromo x=535 蓝
  ln((430, 230), (535, 230), stroke: st(rgb("#2a9ab0"), 8pt))
  ln((535, 230), (535, 490), stroke: st(rgb("#1a8ab8"), 14pt))
  ln((430, 320), (585, 320), stroke: st(rgb("#1a8ab8"), 6pt))
  ln((585, 320), (585, 490), stroke: st(rgb("#1a6ab8"), 16pt))
  txt(520, 495, "Amhara/Oromo", size: 7.8pt)
  txt(470, 530, "East Africa", size: 10.9pt, fill: rgb("#1a4a9a"), weight: "bold")
  // Europe British x=610 from 20k down
  ln((585, 230), (610, 230), stroke: st(rgb("#2a6ab8"), 6pt))
  ln((610, 230), (610, 490), stroke: st(rgb("#1a4a9a"), 16pt))
  txt(610, 500, "British", size: 7.8pt)
  txt(590, 530, "Europe", size: 10.9pt, fill: rgb("#1a4a9a"), weight: "bold")
  // 蓝色基因流横线（1000 年）
  ln((70, 292), (330, 292), stroke: st(rgb("#1a5ab8"), 5pt), mark: (end: "triangle", scale: 0.9, fill: rgb("#1a5ab8")))
  ln((435, 300), (585, 300), stroke: st(rgb("#1a5ab8"), 5pt))
  // 底部蓝色横线（~200 年）
  ln((125, 410), (330, 410), stroke: st(rgb("#1a4a9a"), 5pt), mark: (end: "triangle", scale: 0.9, fill: rgb("#1a4a9a")))
  ln((435, 395), (585, 395), stroke: st(rgb("#1a4a9a"), 5pt))
  // 双向箭头与字母
  let biarrow = (x1, y1, x2, y2, lab) => {
    ln((x1, y1), (x2, y2), stroke: st(o, 1pt), mark: (start: "triangle", end: "triangle", scale: 0.6, fill: o))
    txt((x1 + x2) / 2, y1 - 8, lab, size: 7pt)
  }
  biarrow(300, 90, 400, 90, "a")
  biarrow(150, 160, 185, 160, "b")
  biarrow(320, 170, 420, 170, "c")
  biarrow(260, 205, 300, 205, "d")
  biarrow(370, 225, 400, 225, "d")
  biarrow(140, 245, 150, 245, "e")
  biarrow(180, 260, 190, 260, "e")
  biarrow(400, 270, 410, 270, "d")
  biarrow(140, 300, 290, 300, "f")
  biarrow(355, 310, 385, 310, "g")
  biarrow(375, 330, 390, 330, "g")
  biarrow(405, 280, 420, 280, "e")
  biarrow(490, 280, 505, 280, "e")
  biarrow(445, 350, 505, 350, "g")
  biarrow(495, 370, 510, 370, "i")
  biarrow(600, 330, 650, 330, "h")
  biarrow(630, 250, 680, 250, "h")
})
