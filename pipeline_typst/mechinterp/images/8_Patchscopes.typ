// =====================================================================
// 图 8 —— Patchscopes：提取隐表示并修补、继续生成
// 原图：images/8_Patchscopes.png（2036×1229）
// 结构：左侧 SOURCE PROMPT（UNITED KINGDOM）与右侧 INSPECTION PROMPT
//       （THE LARGEST CITY IN X）两列 Transformer 堆叠，中间为
//       F(●,●)= 算子与跨层修补箭头、图例及两段说明。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mk.typ": *

#let W = 2036
#let H = 1229
#let wcm = 18.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial",), size: 5pt, lang: "zh", region: "cn")

#let c-purp = rgb("#c9b8f2")
#let c-purp2 = rgb("#b79cf0")
#let c-green = rgb("#c8f4cf")
#let c-green2 = rgb("#a9e8b4")
#let c-red = rgb("#f8c3b0")
#let c-red2 = rgb("#f4a48c")
#let c-yel = rgb("#ffe6a0")

// 一列完整堆叠：顶部 UNEMBED（可虚线）、7 个中间层（MLP/ATT 交替）、底部 EMBED
// 各层垂直等距分布，并在每两个相邻层之间绘制相加节点。
#let stack(P, cx, ytop, ybot, solid: true, top_solid: true) = {
  // 残差流竖线
  draw.line(P(cx, ytop + 60), P(cx, ybot - 60), stroke: (paint: ink, thickness: 1.4pt))
  // 顶部 UNEMBED
  let tf = if top_solid { c-purp2 } else { white }
  let ts = if top_solid { rgb("#6a4fa8") } else { rgb("#6a6a6a") }
  trap(P, cx, ytop + 35, 165, 110, 62, tf, scol: ts, sw: 1.3pt)
  if not top_solid {
    draw.line(P(cx - 82, ytop + 10), P(cx + 82, ytop + 10), stroke: (paint: rgb("#6a6a6a"), thickness: 1.3pt, dash: (5pt, 4pt)))
  }
  // 底部 EMBED（始终实心紫色）
  trap(P, cx, ybot - 35, 110, 165, 62, c-purp2, scol: rgb("#6a4fa8"), sw: 1.3pt)
  // 7 个中间层中心位置
  let y0 = ytop + 105
  let y1 = ybot - 105
  let step = (y1 - y0) / 6
  let centers = ()
  for i in range(7) { centers.push(y0 + i * step) }
  // 层间相加节点（共 8 个：顶部-第1层、…、第7层-底部）
  let juncs = (ytop + 70,)
  for i in range(6) { juncs.push((centers.at(i) + centers.at(i + 1)) / 2) }
  juncs.push(ybot - 70)
  for jy in juncs { plusnode(P, u: u, cx, jy, 14, w: 1.1pt) }
  // 中间层：第 0 层为 MLP 菱形，依次交替
  for (i, cy) in centers.enumerate() {
    if calc.rem(i, 2) == 0 {
      diamond(P, cx, cy, 165, 68, if solid { c-green } else { white }, scol: if solid { rgb("#4aa860") } else { rgb("#6a6a6a") }, sw: 1.3pt)
      if not solid {
        draw.line(P(cx - 60, cy), P(cx + 60, cy), stroke: (paint: rgb("#6a6a6a"), thickness: 1.1pt, dash: (4pt, 4pt)))
      }
    } else {
      rrect(P, u: u, cx - 88, cy - 29, 176, 58, fill: if solid { c-red } else { white }, stroke: (paint: if solid { rgb("#c0563a") } else { rgb("#6a6a6a") }, thickness: 1.3pt), r: 2)
      if not solid {
        draw.line(P(cx - 70, cy), P(cx + 70, cy), stroke: (paint: rgb("#6a6a6a"), thickness: 1.1pt, dash: (4pt, 4pt)))
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左侧 SOURCE PROMPT：UNITED, KINGDOM ============
  stack(P, 130, 80, 1030, solid: true, top_solid: false)
  stack(P, 350, 80, 1030, solid: true, top_solid: false)
  txt(P, 130, 1088, [UNITED], size: 7pt)
  txt(P, 350, 1088, [KINGDOM], size: 7pt)
  draw.line(P(20, 1150), P(570, 1150), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(135, 1152), P(135, 1198), P(465, 1198), P(465, 1152), stroke: (paint: ink, thickness: 1.2pt))
  txt(P, 300, 1176, [源提示词], size: 6.5pt)

  // ============ 右侧 INSPECTION PROMPT：THE LARGEST CITY IN X ============
  let cxs = (750, 960, 1170, 1380, 1590)
  for (i, cx) in cxs.enumerate() { stack(P, cx, 80, 1030, solid: true, top_solid: i == cxs.len() - 1) }
  for (cx, lab) in ((cxs.at(0), "THE"), (cxs.at(1), "LARGEST"), (cxs.at(2), "CITY"), (cxs.at(3), "IN"), (cxs.at(4), "X")) {
    txt(P, cx, 1088, lab, size: 7pt)
  }
  // LONDON 输出
  txt(P, 1590, 22, [LONDON], size: 7.5pt)
  draw.line(P(1590, 45), P(1590, 62), stroke: (paint: ink, thickness: 1.4pt))
  // 顶部输出箭头（LONDON）
  draw.line(P(1590, 100), P(1590, 80), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(620, 1150), P(1960, 1150), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(880, 1152), P(880, 1198), P(1500, 1198), P(1500, 1152), stroke: (paint: ink, thickness: 1.2pt))
  txt(P, 1190, 1176, [检查提示词], size: 6.5pt)

  // ============ 中间说明 (1) 与公式 ============
  rrect(P, u: u, 420, 185, 290, 178, fill: rgb("#ededed"), stroke: (paint: ink, thickness: 1.6pt), r: 8)
  txt(P, 435, 212, [(1)], size: 6.5pt, anchor: "west")
  txt(P, 435, 246, [提取隐藏], size: 6pt, anchor: "west", weight: "bold")
  txt(P, 435, 272, [表示], size: 6pt, anchor: "west", weight: "bold")
  txt(P, 435, 298, [并变换], size: 6pt, anchor: "west", weight: "bold")
  // 放大镜
  draw.circle(P(452, 430), radius: 24 * u, fill: white, stroke: (paint: ink, thickness: 4pt))
  draw.line(P(468, 448), P(492, 474), stroke: (paint: ink, thickness: 5pt))
  // F(●, ●) =
  arrow(P, 500, 452, 600, 452, w: 3pt, head: 9)
  txt(P, 610, 452, [$F($], size: 14pt, anchor: "west")
  draw.circle(P(690, 452), radius: 14 * u, fill: rgb("#ffcf4d"), stroke: (paint: ink, thickness: 1.4pt))
  txt(P, 718, 452, [,], size: 14pt)
  draw.circle(P(755, 452), radius: 14 * u, fill: rgb("#ffcf4d"), stroke: (paint: ink, thickness: 1.4pt))
  txt(P, 780, 452, [$) =$], size: 14pt, anchor: "west")

  // 橙色修补箭头：从 (1) 到第五列底部相加节点
  draw.catmull(P(535, 500), P(900, 560), P(1330, 690), P(1610, 760), stroke: (paint: rgb("#f0a040"), thickness: 3pt), mark: (end: "stealth", scale: 0.7, fill: rgb("#f0a040"), stroke: none))
  plusnode(P, u: u, 1590, 760, 18, w: 1.4pt)

  // ============ 图例 ============
  rrect(P, u: u, 1740, 80, 285, 300, fill: rgb("#fff2cc"), stroke: (paint: rgb("#e8c878"), thickness: 1.8pt), r: 10)
  trap(P, 1800, 130, 55, 38, 26, c-purp2, scol: rgb("#6a4fa8"), sw: 1.2pt)
  txt(P, 1850, 130, [嵌入], size: 6.5pt, anchor: "west")
  trap(P, 1800, 195, 38, 55, 26, c-purp2, scol: rgb("#6a4fa8"), sw: 1.2pt)
  txt(P, 1850, 195, [反嵌入], size: 6.5pt, anchor: "west")
  rrect(P, u: u, 1765, 238, 70, 34, fill: c-red, stroke: (paint: rgb("#c0563a"), thickness: 1.3pt), r: 2)
  txt(P, 1850, 255, [注意力层], size: 6.5pt, anchor: "west")
  diamond(P, 1800, 310, 74, 40, c-green, scol: rgb("#4aa860"), sw: 1.3pt)
  txt(P, 1850, 310, [MLP], size: 6.5pt, anchor: "west")
  draw.circle(P(1800, 345), radius: 16 * u, fill: white, stroke: (paint: ink, thickness: 1.5pt))
  txt(P, 1850, 345, [激活值], size: 6.5pt, anchor: "west")

  // ============ 说明 (2) ============
  rrect(P, u: u, 1740, 500, 285, 215, fill: rgb("#ededed"), stroke: (paint: ink, thickness: 1.6pt), r: 10)
  txt(P, 1758, 540, [(2)], size: 6.5pt, anchor: "west")
  txt(P, 1758, 580, [修补并继续], size: 6.2pt, anchor: "west", weight: "bold")
  txt(P, 1758, 610, [使用……生成], size: 6.2pt, anchor: "west", weight: "bold")
  txt(P, 1758, 640, [捕获的信息来自], size: 6.2pt, anchor: "west", weight: "bold")
  txt(P, 1758, 670, [该表示], size: 6.2pt, anchor: "west", weight: "bold")
})
