// =====================================================================
// p126_0 —— 反刍动物氮代谢与蛋白质供应流程图（瘤胃、肝脏、可代谢蛋白）
// 原图：p126_0.jpg（960×604）
// 内容：上部 FEED PROTEINS / Non Protein-N / Saliva-N 与肝脏（LIVER）尿素循环；
//       中部 RUMEN 框内：soluble/insoluble proteins、peptides、NH3、microbe recycling、
//       Fermentable ME*、microbial crude protein；
//       下部 Microbial Crude Protein、Undegraded Dietary Protein、0.64 X MCP、
//       0-0.9 X UDP 与 METABOLISABLE PROTEIN 汇总。
// 说明：框线、文字与箭头位置按原图像素量取；箭头方向按原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 960
#let H = 604
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

#let lc = rgb("#1a8ac8")        // 流程线蓝色
#let fc = rgb("#4aa8c8")        // 粗箭头填充色
#let box-col = rgb("#111111")

// 细蓝色流程线
#let bline(pts) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(lc, 1.5pt))
}
// 蓝色细箭头
#let barr(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(lc, 1.5pt), mark: (end: "stealth", scale: 0.65, fill: lc))
}
// 竖直粗箭头（向下）：x 中心、y0 顶、y1 底、宽 w
#let vblock(x, y0, y1, w: 9) = {
  draw.line(P(x, y0), P(x, y1 - 10), stroke: st(fc, 3.4pt))
  draw.line(P(x - w * 1.1, y1 - 13), P(x, y1 + 2), P(x + w * 1.1, y1 - 13), close: true, fill: fc, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 大框：LIVER 与 RUMEN ----------------
  rect(75, 141, 217, 253, fill: none, stroke: st(box-col, 0.9pt), radius: 14pt)
  rect(288, 75, 915, 468, fill: none, stroke: st(box-col, 1.4pt), radius: 38pt)

  // ---------------- 上部：Saliva-N / Non Protein-N / Feed proteins ----------------
  // 肝脏尿素 → 顶部 → Non Protein-N
  bline(((148, 141), (148, 27), (462, 27)))
  barr((458, 27), (480, 27))
  // 右侧分支竖直向下至肝顶部附近
  bline(((222, 27), (222, 141)))
  txt(255, 42, [唾液氮], size: 8pt, weight: "bold")
  txt(535, 15, [非蛋白氮], size: 8pt, weight: "bold")
  txt(752, 18, [饲料蛋白], size: 8pt, weight: "bold")
  // FEED PROTEINS 下行两支
  bline(((690, 38), (690, 65), (485, 65)))
  barr((485, 65), (485, 150))
  barr((710, 38), (710, 150))
  // Non Protein-N 下行
  barr((490, 38), (490, 150))
  // 说明小字
  let notes = ("结构", "可及性", "与饲料组分的相互作用", "热处理")
  for i in range(0, 4) {
    txt(700, 84 + i * 17, notes.at(i), size: 5.6pt, anchor: "west")
  }

  // ---------------- 肝脏内部 ----------------
  txt(86, 197, [肝脏], size: 7.6pt, weight: "bold", angle: -90deg)
  txt(148, 160, [尿素], size: 8pt, weight: "bold")
  txt(148, 238, [NH3], size: 8pt, weight: "bold")
  barr((148, 224), (148, 178))
  // 肝内 NH3 → 瘤胃 NH3
  bline(((148, 253), (148, 272), (450, 272)))
  barr((448, 272), (462, 272))

  // ---------------- RUMEN 内部 ----------------
  txt(508, 178, [可溶蛋白], size: 7.6pt, weight: "bold")
  txt(742, 178, [不溶蛋白], size: 7.6pt, weight: "bold")
  txt(862, 292, [瘤胃], size: 8pt, weight: "bold")
  txt(470, 288, [NH3], size: 12pt, weight: "bold")
  txt(560, 272, [肽], size: 7.6pt, weight: "bold")

  // soluble proteins 分支 → NH3 / peptides
  bline(((500, 192), (500, 207), (560, 207)))
  bline(((500, 207), (455, 207)))
  barr((455, 207), (455, 248))
  barr((560, 207), (560, 248))

  // NH3 与 peptides 汇合 → 粗箭头 → microbial crude protein
  bline(((455, 318), (455, 330), (560, 330), (560, 302)))
  bline(((495, 330), (495, 350)))
  vblock(495, 350, 397)
  txt(500, 432, [微生物粗蛋白], size: 7.6pt, weight: "bold")

  // microbe recycling 弧形箭头（微生物蛋白 → NH3）
  let arc-pts = ((462, 425), (440, 408), (426, 386), (421, 362), (423, 338), (432, 317), (446, 302))
  bline(arc-pts)
  draw.line(P(444, 306), P(460, 295), P(450, 314), close: true, fill: lc, stroke: none)
  txt(370, 340, [微生物], size: 7.2pt, weight: "bold")
  txt(370, 364, [循环], size: 7.2pt, weight: "bold")

  // Fermentable ME*：粗折箭头指向下降的粗箭头
  txt(625, 355, [可发酵 ME\*], size: 7.4pt, weight: "bold")
  draw.line(P(562, 362), P(522, 362), stroke: st(fc, 5pt))
  draw.line(P(534, 353), P(504, 362), P(534, 371), close: true, fill: fc, stroke: none)

  // 微生物 crude protein 出瘤胃（穿过下边框）
  vblock(495, 442, 498)
  txt(500, 508, [微生物粗蛋白], size: 7.6pt, weight: "bold")
  vblock(495, 515, 542)
  txt(470, 560, [0.64 × MCP], size: 7.6pt, weight: "bold")

  // insoluble proteins 纵向向下 → Undegraded Dietary Protein
  draw.line(P(752, 192), P(752, 494), stroke: st(lc, 1.5pt), mark: (end: "stealth", scale: 0.65, fill: lc))
  txt(790, 510, [未降解饲粮蛋白], size: 7.6pt, weight: "bold")
  txt(700, 558, [0–0.9 × UDP], size: 7.6pt, weight: "bold")

  // ---------------- 底部汇总：METABOLISABLE PROTEIN ----------------
  txt(115, 545, [可代谢蛋白], size: 8.2pt, weight: "bold")
  // 由 MCP 与 UDP 汇入底部横线
  bline(((425, 575), (680, 575)))
  bline(((425, 575), (425, 548)))
  bline(((680, 575), (680, 562)))
  barr((400, 548), (238, 548))
  draw.line(P(130, 575), P(130, 555), stroke: st(lc, 1.5pt), mark: (end: "stealth", scale: 0.65, fill: lc))
})
