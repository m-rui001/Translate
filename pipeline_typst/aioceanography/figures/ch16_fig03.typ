// =====================================================================
// 图 ch16_fig03 —— Faster R-CNN 海洋生物检测框架（骨干网络/RPN/RoI 对齐/双头）
// 原图 924×531：输入图像 → 骨干网络 → 特征图 → RPN（3×3 Conv、1×1 Conv
// 分类/回归、softmax、边框回归）→ Proposals → RoI 对齐 → 两个分支 →
// 坐标 / 类别
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 531
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let bg = rgb("#dce8f2")
#let blue = rgb("#a8d4e8")
#let pink = rgb("#f0c8e0")
#let orange = rgb("#f8d8b8")
#let purple = rgb("#e0d4ec")
#let gold = rgb("#f8e8a8")
#let beige = rgb("#e8e4d4")
#let cream = rgb("#fbf3dc")

// 简单 3D 薄板：正面 (x0,y0)-(x1,y1)，右上偏移 d
#let plate(x0, y0, x1, y1, fillc, d: 8) = {
  poly(((x0, y0), (x0 + d, y0 - d), (x1 + d, y0 - d), (x1, y0)), fill: fillc, stroke: rgb("#444444"))
  poly(((x1, y0), (x1 + d, y0 - d), (x1 + d, y1 - d), (x1, y1)), fill: fillc, stroke: rgb("#444444"))
  rect(x0, y0, x1, y1, fill: fillc, stroke: rgb("#444444"))
}

#let rbox(x0, y0, x1, y1, fillc, body, size: 9pt) = {
  rect(x0, y0, x1, y1, fill: fillc, stroke: rgb("#444444"), radius: 6pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2, body, size: size)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 背景
  rect(8, 8, 916, 523, fill: bg, stroke: rgb("#8a9aa8"), radius: 4pt)

  // ================= 输入与 骨干网络 =================
  rbox(18, 352, 100, 428, blue, [输入图像], size: 9pt)
  txt(59, 462, [骨干网络], size: 9pt, weight: "bold")
  // 骨干网络 多层特征板（米色）
  for i in range(5) {
    plate(138 + i * 8, 300 - i * 6, 200 + i * 8, 470 - i * 6, beige, d: 8)
  }
  arr((100, 390), (136, 390), stroke: 1.2pt, scale: 0.55)
  // 骨干网络 → 特征图
  arr((220, 380), (280, 380), stroke: 1.2pt, scale: 0.55)
  rbox(284, 348, 398, 424, purple, [特征图], size: 9pt)
  txt(341, 386, [特征图], size: 9pt)

  // 特征图 → RoI 对齐
  arr((398, 386), (562, 386), stroke: 1.2pt, scale: 0.55)
  // RoI 对齐 金黄色板
  plate(572, 342, 630, 432, rgb("#f0c040"), d: 7)
  txt(584, 474, [RoI 对齐], size: 9pt, weight: "bold")

  // ================= RPN 虚线框 =================
  draw.line(P(292, 92), P(520, 92), P(520, 288), P(292, 288), close: true, fill: none, stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  txt(304, 106, [RPN], size: 8.5pt)
  // 3×3 Conv（紫板）
  plate(316, 158, 366, 262, pink, d: 8)
  txt(346, 142, [$3 times 3$ Conv], size: 8pt)
  // 1×1 Conv 两块（上、下）
  plate(410, 96, 444, 180, pink, d: 7)
  txt(452, 84, [$1 times 1$ Conv], size: 8pt)
  plate(410, 206, 444, 282, pink, d: 7)
  txt(452, 300, [$1 times 1$ Conv], size: 8pt)
  // 箭头：3×3 → 1×1 两块
  arr((372, 196), (408, 140), stroke: 0.9pt, scale: 0.5)
  arr((372, 220), (408, 248), stroke: 0.9pt, scale: 0.5)
  // softmax
  txt(474, 128, [softmax], size: 8pt, anchor: "west")
  arr((446, 150), (474, 170), stroke: 0.9pt, scale: 0.5)
  // 边框回归
  txt(452, 264, [边框回归], size: 8pt)
  arr((446, 244), (474, 244), stroke: 0.9pt, scale: 0.5)
  // RPN 输出 → Proposals
  arr((490, 170), (528, 178), stroke: 1.0pt, scale: 0.5)
  arr((490, 244), (528, 214), stroke: 1.0pt, scale: 0.5)
  // 特征图 向上进入 RPN
  arr((330, 348), (330, 290), stroke: 1.0pt, scale: 0.5)

  // Proposals 橙色框
  rbox(536, 142, 652, 218, orange, [Proposals], size: 9pt)
  // Proposals → RoI 对齐
  arr((594, 218), (594, 340), stroke: 1.2pt, scale: 0.55)

  // ================= RoI 对齐 → 两个并行卷积分支 =================
  // 中间小特征板（米色）
  plate(644, 336, 674, 406, beige, d: 7)
  plate(662, 346, 692, 416, beige, d: 7)
  arr((630, 386), (660, 386), stroke: 1.2pt, scale: 0.55)
  // 上分支
  plate(712, 268, 744, 330, beige, d: 7)
  plate(730, 278, 762, 340, beige, d: 7)
  arr((684, 366), (748, 330), stroke: 1.0pt, scale: 0.55)
  // 下分支
  plate(712, 356, 744, 420, beige, d: 7)
  plate(730, 366, 762, 430, beige, d: 7)
  arr((684, 400), (748, 410), stroke: 1.0pt, scale: 0.55)
  // 坐标 / 类别 输出
  rbox(816, 268, 918, 338, cream, [坐标], size: 9pt)
  arr((770, 300), (814, 300), stroke: 1.2pt, scale: 0.55)
  rbox(816, 380, 918, 450, cream, [类别], size: 9pt)
  arr((770, 408), (814, 408), stroke: 1.2pt, scale: 0.55)
})
