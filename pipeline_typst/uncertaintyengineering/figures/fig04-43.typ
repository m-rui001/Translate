// =====================================================================
// 图 4.43 —— 基于本体的零件几何/拓扑与装配约束信息模型
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-43.png（958×456 px）
// 左/右为两个单个零件（几何 + 拓扑：体/边/面属性），中央虚线框为
// 基于本体的信息模型（装配约束 → 约束逻辑），箭头表示约束信息的双向映射。
// 零件立体图以灰阶矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 958
#set page(width: 14cm, height: 456 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-m = rgb("#a0a0a0")
#let c-m2 = rgb("#c8c8c8")
#let c-m3 = rgb("#808080")

// 细实线箭头（水平/竖直/折线，最后一段带箭头）
#let arrow-line(pts, dir) = {
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 1.2pt + c-ink)
  let last = pts.at(pts.len() - 1)
  let prev = pts.at(pts.len() - 2)
  let dx = last.at(0) - prev.at(0)
  let dy = last.at(1) - prev.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let hx = last.at(0) - ux * 11
  let hy = last.at(1) - uy * 11
  draw.line(P(last.at(0), last.at(1)), P(hx - uy * 6, hy + ux * 6), P(hx + uy * 6, hy - ux * 6), close: true, fill: c-ink, stroke: none)
}

// 虚线圆角大框
#let dash-box(x0, y0, x1, y1, r: 28) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: none, stroke: (paint: c-ink, thickness: 0.9pt, dash: (6pt, 4pt)))
}

// 拓扑框（标题 + 三行属性）
#let topo-box(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 14 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P((x0 + x1) / 2, y0 + 24), text(size: 11pt)[拓扑], anchor: "center")
  let rows = ("体属性", "边属性", "面属性")
  for (i, lab) in rows.enumerate() {
    let ry0 = y0 + 44 + i * 40
    draw.rect(P(x0 + 14, ry0), P(x1 - 14, ry0 + 30), radius: 5 * u, fill: white, stroke: 0.9pt + c-ink)
    draw.content(P((x0 + x1) / 2, ry0 + 15), text(size: 9.5pt)[#lab], anchor: "center")
  }
}

// 灰阶阶梯轴（左零件）
#let ell-pts(cx, cy, rx, ry, a0: 0deg, a1: 360deg, n: 36) = {
  range(n + 1).map(k => {
    let t = a0 + (a1 - a0) * k / n
    (cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
}
#let stepped-part(cx, cy) = {
  // 下大圆柱
  draw.line(..ell-pts(cx, cy + 40, 31, 9, a0: 0deg, a1: 180deg).map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + c-m3)
  draw.rect(P(cx - 31, cy + 5), P(cx + 31, cy + 40), fill: c-m, stroke: none)
  draw.line(P(cx - 31, cy + 5), P(cx - 31, cy + 40), stroke: 1.0pt + c-m3)
  draw.line(P(cx + 31, cy + 5), P(cx + 31, cy + 40), stroke: 1.0pt + c-m3)
  draw.line(..ell-pts(cx, cy + 5, 31, 9).map(p => P(p.at(0), p.at(1))), close: true, fill: c-m2, stroke: 1.0pt + c-m3)
  // 上小圆柱
  draw.rect(P(cx - 19, cy - 36), P(cx + 19, cy + 5), fill: c-m2, stroke: none)
  draw.line(P(cx - 19, cy - 36), P(cx - 19, cy + 5), stroke: 1.0pt + c-m3)
  draw.line(P(cx + 19, cy - 36), P(cx + 19, cy + 5), stroke: 1.0pt + c-m3)
  draw.line(..ell-pts(cx, cy - 36, 19, 6).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e2e2e2"), stroke: 1.0pt + c-m3)
  draw.line(..ell-pts(cx, cy - 36, 9, 3).map(p => P(p.at(0), p.at(1))), close: true, fill: c-m3, stroke: 0.8pt + c-m3)
  // 高光
  draw.line(P(cx - 13, cy - 32), P(cx - 13, cy + 2), stroke: 3pt + rgb("#e6e6e6"))
  draw.line(P(cx - 23, cy + 9), P(cx - 23, cy + 38), stroke: 3pt + rgb("#e6e6e6"))
}

// 灰阶六楞柱（右零件，带中心孔）
#let hex-part(cx, cy) = {
  let h = 55
  let yt = cy - 22
  // 三个可见侧面
  draw.line(..((cx - 32, yt), (cx - 16, yt + 12), (cx - 16, yt + 12 + h), (cx - 32, yt + h)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b8b8b8"), stroke: 1.0pt + c-m3)
  draw.line(..((cx - 16, yt + 12), (cx + 16, yt + 12), (cx + 16, yt + 12 + h), (cx - 16, yt + 12 + h)).map(p => P(p.at(0), p.at(1))), close: true, fill: c-m2, stroke: 1.0pt + c-m3)
  draw.line(..((cx + 16, yt + 12), (cx + 32, yt), (cx + 32, yt + h), (cx + 16, yt + 12 + h)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#9e9e9e"), stroke: 1.0pt + c-m3)
  // 顶面（六边形）
  let top-face = ((cx - 32, yt), (cx - 16, yt - 12), (cx + 16, yt - 12), (cx + 32, yt), (cx + 16, yt + 12), (cx - 16, yt + 12))
  draw.line(..top-face.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d8d8d8"), stroke: 1.0pt + c-m3)
  // 中心孔
  draw.line(..ell-pts(cx, yt, 14, 6).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#6a6a6a"), stroke: 0.9pt + c-m3)
  draw.line(..ell-pts(cx, yt, 10, 4).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#4a4a4a"), stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(958, 456), fill: white, stroke: none)

  // ===================== 三个虚线区域 =====================
  dash-box(10, 7, 258, 450)
  dash-box(303, 7, 622, 386)
  dash-box(670, 7, 942, 450)

  // ===================== 左侧单个零件 =====================
  draw.content(P(138, 34), text(size: 11.5pt)[单个零件], anchor: "center")
  draw.rect(P(30, 55), P(230, 255), radius: 20 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(126, 86), text(size: 12pt)[几何], anchor: "center")
  stepped-part(126, 172)
  topo-box(30, 270, 230, 430)
  // 拓扑 → 几何 向上箭头
  arrow-line(((126, 270), (126, 262)), "u")

  // ===================== 右侧单个零件 =====================
  draw.content(P(808, 34), text(size: 11.5pt)[单个零件], anchor: "center")
  draw.rect(P(690, 55), P(925, 255), radius: 20 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(806, 86), text(size: 12pt)[几何], anchor: "center")
  hex-part(806, 168)
  topo-box(690, 270, 925, 430)
  arrow-line(((806, 270), (806, 262)), "u")

  // ===================== 中央信息模型 =====================
  draw.content(P(462, 32), text(size: 11.5pt)[基于本体的], anchor: "center")
  draw.content(P(462, 58), text(size: 11.5pt)[信息模型], anchor: "center")
  draw.rect(P(336, 128), P(600, 215), radius: 10 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(468, 156), text(size: 14pt)[装配], anchor: "center")
  draw.content(P(402, 194), text(size: 9.5pt)[约束], anchor: "center")
  draw.rect(P(336, 240), P(600, 326), radius: 10 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(414, 266), text(size: 12pt)[约束], anchor: "center")
  draw.content(P(462, 300), text(size: 12pt)[逻辑], anchor: "center")
  // 装配约束 → 约束逻辑
  arrow-line(((456, 215), (456, 233)), "d")

  // ===================== 左右零件与信息模型的连线 =====================
  // 左几何 → 装配
  arrow-line(((230, 158), (329, 158)), "r")
  // 右几何 → 装配
  arrow-line(((690, 158), (607, 158)), "l")
  // 约束逻辑 → 左拓扑（折线，箭头指向左拓扑）
  arrow-line(((336, 270), (266, 270), (266, 352), (216, 352)), "l")
  // 约束逻辑 → 右拓扑（折线，箭头指向右拓扑）
  arrow-line(((600, 270), (656, 270), (656, 352), (688, 352)), "r")
})
