// =====================================================================
// 图 5.13 —— Altair Inspire 几何建模工具栏（矢量示意）
// 原图：figures/fig5.13.jpg（778×117）。上方一排图标（创建 / Modify
// 两组），图标下方为英文名称；左下角为 Altair® Inspire™ 标识。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 125
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#c0392b")
#let icon-grey = rgb("#5a5a5a")
#let icon-light = rgb("#b8b8b8")
#let lbl = rgb("#3a3a3a")

// 一个图标 + 标签单元
#let item(cx, name, rows: none, kind: "geo") = {
  // 图标底板（浅灰圆角）
  draw.rect(P(cx - 18, 8), P(cx + 18, 40), radius: 3pt, fill: rgb("#f2f2f2"), stroke: st(rgb("#d0d0d0"), 0.5pt))
  if kind == "geo" {
    // 线框几何图标：几条灰/红线示意
    ln((cx - 12, 32), (cx - 2, 18), stroke: st(icon-grey, 1.4pt))
    ln((cx - 2, 18), (cx + 10, 30), stroke: st(icon-grey, 1.4pt))
    circle(cx - 2, 18, 3.5, fill: red, stroke: none)
    ln((cx - 12, 32), (cx + 10, 30), stroke: st(icon-grey, 1.0pt))
  } else {
    // 实体图标：灰块 + 红面
    pl(((cx - 13, 28), (cx - 4, 16), (cx + 10, 16), (cx + 10, 30), (cx + 1, 32)), close: true, fill: icon-light, stroke: st(icon-grey, 0.9pt))
    pl(((cx - 4, 16), (cx - 13, 28), (cx + 1, 32), (cx + 10, 30)), close: true, fill: rgb("#e0e0e0"), stroke: st(icon-grey, 0.7pt))
    pl(((cx + 2, 20), (cx + 12, 20), (cx + 12, 34), (cx + 2, 34)), close: true, fill: red, stroke: none)
  }
  if rows == none {
    txt(cx, 48, name, size: 5.2pt, fill: lbl, anchor: "north")
  } else {
    txt(cx, 44, rows.at(0), size: 5.2pt, fill: lbl, anchor: "north")
    txt(cx, 52, rows.at(1), size: 5.2pt, fill: lbl, anchor: "north")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#ffffff"), stroke: none)
  // 顶部分隔线
  ln((0, 1), (W, 1), stroke: st(rgb("#d8d8d8"), 0.6pt))

  // ---------- 创建 组 ----------
  item(30, none, rows: ("点", "线"), kind: "geo")
  item(88, "矩形", kind: "geo")
  item(140, "圆", kind: "geo")
  item(190, "圆弧", kind: "geo")
  item(240, none, rows: ("修剪", "断开"), kind: "geo")
  item(290, "补片", kind: "solid")
  item(340, none, rows: ("多边形", "NURBS"), kind: "solid")
  txt(155, 68, [创建], size: 6.0pt, fill: rgb("#2a2a2a"))

  // 组分隔竖线
  ln((366, 4), (366, 58), stroke: st(rgb("#dddddd"), 0.7pt))

  // ---------- Modify 组 ----------
  item(390, "推/拉", kind: "solid")
  item(440, "镜像", kind: "solid")
  item(490, "缩放", kind: "solid")
  item(540, "布尔", kind: "solid")
  item(590, "切割", kind: "solid")
  item(645, "简化", kind: "solid")
  item(705, "中面", kind: "solid")
  item(760, "圆角", kind: "solid")
  txt(566, 68, [修改], size: 6.0pt, fill: rgb("#2a2a2a"))

  // ---------- 左下角品牌标识 ----------
  txt(8, 105, [Altair#super[®] Inspire#super[™]], size: 13pt, fill: rgb("#1a1a1a"), anchor: "west", weight: "bold")
})
