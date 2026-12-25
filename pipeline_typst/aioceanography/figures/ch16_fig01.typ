// =====================================================================
// 图 ch16_fig01 —— 基于 SS + CNN + SVM 的海洋生物（虾/蟹/贝）检测流程
// 原图 924×402：输入图像 →(SS)→ 1~2K 区域建议 →(277*277 CNN)→
// 特征图 →(SVM 分类)→ 虾？/蟹？/贝类？ 三类判别
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 402
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let bg = rgb("#dce8f2")
#let gray = rgb("#d0d0d0")
#let green = rgb("#d8e8c0")
#let yellow = rgb("#f8efc0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 浅蓝大背景框
  rect(10, 10, 914, 392, fill: bg, stroke: rgb("#8a9aa8"), radius: 4pt)

  // ================= 三个主步骤框 =================
  // 输入图像
  rect(24, 184, 112, 262, fill: gray, stroke: rgb("#666666"), radius: 8pt)
  txt(68, 223, [输入图像], size: 10.5pt)
  // 1~2K 区域建议
  rect(242, 180, 340, 266, fill: green, stroke: rgb("#666666"), radius: 8pt)
  txt(291, 204, [$1 ~ 2K$], size: 13pt)
  txt(291, 224, [Region], size: 11pt)
  txt(291, 242, [Proposal], size: 11pt)
  // 特征图
  rect(490, 184, 598, 262, fill: gray, stroke: rgb("#666666"), radius: 8pt)
  txt(544, 223, [特征图], size: 10.5pt)

  // ================= 右侧三个类别框 =================
  let cats = (
    (64, "虾？", "是"),
    (184, "蟹？", "是"),
    (303, "贝类？", "是"),
  )
  for c in cats {
    rect(800, c.at(0), 904, c.at(0) + 52, fill: yellow, stroke: rgb("#666666"), radius: 2pt)
    txt(852, c.at(0) + 16, c.at(1), size: 10pt, weight: "bold")
    txt(852, c.at(0) + 36, c.at(2), size: 10pt)
  }
  // 三个框之间竖向省略号
  for yy in (146, 158, 170, 268, 280, 292) {
    circ(852, yy, 3.2, fill: black, stroke: none)
  }

  // ================= 箭头与文字 =================
  // 输入 → 区域建议（SS）
  arr((122, 223), (236, 223), stroke: 1.2pt, scale: 0.55)
  txt(140, 208, [SS], size: 10pt, weight: "bold")

  // 区域建议 → 特征图（CNN）
  arr((346, 223), (484, 223), stroke: 1.2pt, scale: 0.55)
  txt(390, 198, [$277 * 277$], size: 10pt)
  txt(408, 250, [CNN], size: 10pt)

  // 特征图 → 分支
  ln(((598, 223), (758, 223)), stroke: 1.0pt)
  txt(640, 208, [SVM 分类], size: 10pt, weight: "bold")
  // 向上分支到 Shrimp
  ln(((704, 223), (704, 90), (796, 90)), stroke: 1.0pt)
  arr((790, 90), (800, 90), stroke: 1.0pt, scale: 0.55)
  // 直行分支到 Crab
  arr((756, 223), (800, 223), stroke: 1.0pt, scale: 0.55)
  // 向下分支到 Shellfish
  ln(((704, 223), (704, 332), (796, 332)), stroke: 1.0pt)
  arr((790, 332), (800, 332), stroke: 1.0pt, scale: 0.55)
})
