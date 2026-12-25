// =====================================================================
// 图 7.1 —— 常用聚合物材料在“无定形/半结晶”与“性能等级”三角形中的分布
// 原图：figures/fig7.1.jpg（778×613）
// 结构：三角形按纵轴分 high 性能 / engineering / commodity 三层，
//       按纵轴中线分左侧无定形（灰）与右侧半结晶（青）；小标签颜色表示
//       商业化可用 / 文献报道 / ME-AM 不可用。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 613
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, ln, pl, txt, u) = (kit.P, kit.rect, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let c-orange = rgb("#f08c1e")
#let c-purple = rgb("#9b8ec4")
#let c-grey = rgb("#bcbcbc")
#let c-cyan = rgb("#8fd4e2")
#let c-line = rgb("#333333")

// 圆角标签（材料缩写）
#let pill(cx, cy, w, label, kind) = {
  let fill = if kind == "orange" { c-orange } else if kind == "purple" { c-purple } else { white }
  let tc = if kind == "white" { rgb("#222222") } else { white }
  let stroke = if kind == "white" { 0.5pt + luma(110) } else { none }
  draw.rect(P(cx - w / 2, cy - 11), P(cx + w / 2, cy + 11), fill: fill, stroke: stroke, radius: 3pt)
  txt(cx, cy, text(size: 6.2pt, fill: tc, weight: "bold", label))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三角形底板：左灰右青
  let top = (388, 8)
  let bl = (5, 578)
  let br = (772, 578)
  let mid = (388, 578)
  pl((top, bl, mid), close: true, stroke: none, fill: c-grey)
  pl((top, mid, br), close: true, stroke: none, fill: c-cyan)
  // 两条层间分隔线（白色）
  let y1 = 182
  let y2 = 383
  // 左半斜边 x 随 y 变化：x = 388 - (y-8)*383/570
  let xl(y) = 388 - (y - 8) * 383 / 570
  let xr(y) = 388 + (y - 8) * 384 / 570
  pl(((xl(y1), y1), (mid.at(0), y1)), stroke: 2.2pt + white)
  pl(((mid.at(0), y1), (xr(y1), y1)), stroke: 2.2pt + white)
  pl(((xl(y2), y2), (mid.at(0), y2)), stroke: 2.2pt + white)
  pl(((mid.at(0), y2), (xr(y2), y2)), stroke: 2.2pt + white)
  // 三角形外框
  pl((top, bl, br), close: true, stroke: 1.1pt + c-line)

  // ---- 第一层：high 性能 ----
  pill(370, 82, 26, [PI], "white")
  pill(357, 122, 34, [PAI], "orange")
  pill(327, 156, 34, [PEI], "orange")
  pill(363, 156, 34, [PES], "purple")
  pill(432, 93, 42, [PAEK], "orange")
  pill(432, 120, 40, [PEEK], "orange")
  pill(420, 143, 42, [PTFE], "white")
  pill(417, 170, 32, [PPS], "purple")
  pill(455, 170, 44, [PVDF], "orange")

  // ---- 第二层：engineering（左无定形）----
  pill(287, 230, 38, [PSU], "orange")
  pill(361, 230, 44, [PPSU], "orange")
  pill(291, 280, 60, [PC/ABS], "orange")
  pill(361, 280, 32, [PC], "orange")
  pill(213, 332, 36, [PVA], "orange")
  pill(284, 332, 38, [ASA], "orange")
  pill(357, 332, 56, [PMMA], "orange")
  // ---- 第二层：engineering（右半结晶）----
  pill(425, 218, 34, [PPA], "white")
  pill(497, 218, 42, [PA46], "white")
  pill(425, 250, 36, [PA12], "orange")
  pill(493, 250, 40, [PARA], "white")
  pill(425, 286, 32, [PLA], "orange")
  pill(493, 286, 34, [TPE], "white")
  pill(556, 286, 40, [PA11], "white")
  pill(425, 325, 34, [PET], "orange")
  pill(493, 325, 34, [PBT], "purple")
  pill(550, 325, 34, [TPU], "orange")
  pill(588, 325, 40, [PA66], "orange")
  pill(425, 357, 46, [POM-C], "white")
  pill(493, 357, 46, [POM-H], "white")
  pill(540, 357, 32, [PCL], "purple")
  pill(594, 357, 34, [PA6], "orange")

  // ---- 第三层：commodity ----
  pill(159, 444, 34, [SAN], "orange")
  pill(281, 444, 34, [ABS], "orange")
  pill(212, 487, 40, [HIPS], "orange")
  pill(159, 531, 34, [PVC], "purple")
  pill(291, 531, 28, [PS], "purple")
  pill(465, 445, 60, [UHMWPE], "white")
  pill(620, 445, 28, [PP], "orange")
  pill(530, 487, 42, [HDPE], "purple")
  pill(465, 531, 42, [LLDPE], "white")
  pill(620, 531, 40, [LDPE], "white")

  // ---- 右侧图例 ----
  draw.rect(P(605, 30), P(770, 54), fill: c-orange, stroke: none, radius: 3pt)
  txt(687, 42, [Commercially available], size: 7pt, fill: white)
  draw.rect(P(605, 62), P(770, 86), fill: c-purple, stroke: none, radius: 3pt)
  txt(687, 74, [Scientific literature], size: 7pt, fill: white)
  draw.rect(P(605, 94), P(770, 118), fill: white, stroke: 0.5pt + luma(120), radius: 3pt)
  txt(687, 106, [Not available for ME-AM], size: 6.6pt, fill: black)

  // ---- 轴标 ----
  // 三段斜排中文（英文原图）：沿左斜边方向旋转
  // 用像素坐标手动定位并旋转
  for (cy, s, deg) in (
    (82, "high 性能", -56),
    (288, "engineering", -56),
    (520, "commodity", -56),
  ) {
    let x = xl(cy) - 20
    draw.content(P(x, cy), anchor: "center", rotate(deg * 1deg, reflow: true, text(size: 7.2pt, fill: rgb("#222222"), s)))
  }
  txt(240, 598, [amorphous], size: 8.4pt)
  txt(580, 598, [semi-crystalline], size: 8.4pt)
})
