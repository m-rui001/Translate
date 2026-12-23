#import "template.typ": *
// ============================================================
//  重绘示意图（CeTZ）：图 6.1a–c 与图 6.4
//  保留原图全部面板、节点、连线、坐标轴与标注，图中文字中文化
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let c-green = rgb("#5b9a2f")
#let c-red = rgb("#c0392b")
#let c-blue = rgb("#2c6fa8")
#let c-ink = luma(25)

// ---------- 图 6.1：三个面板共用的 Max patch ----------
#let max-panel(dx, overlay: none, annot: false) = {
  let drawbox(x, y, w, h, label, size: 7.2pt) = {
    draw.rect((dx + x, -y - h), (dx + x + w, -y), radius: 0.07, stroke: (paint: c-green, thickness: 0.9pt), fill: white)
    draw.content((dx + x + w / 2, -y - h / 2), anchor: "center", text(size: size, fill: c-ink, font: ("DejaVu Sans Mono", "Noto Sans SC"), label))
  }
  let wire(x1, y1, x2, y2) = draw.line((dx + x1, -y1), (dx + x2, -y2), stroke: 0.8pt + luma(35))
  let path-wire(pts) = {
    for i in range(pts.len() - 1) {
      wire(pts.at(i).at(0), pts.at(i).at(1), pts.at(i + 1).at(0), pts.at(i + 1).at(1))
    }
  }

  // ---- 背景色块（仅面板 2、3）----
  if overlay == "two" {
    draw.rect((dx - 0.05, -1.06), (dx + 4.2, -0.28), fill: rgb(240, 160, 160).transparentize(55%), stroke: none)
    draw.rect((dx - 0.05, -5.25), (dx + 4.2, -1.25), fill: rgb(70, 130, 200).transparentize(72%), stroke: none)
  }
  if overlay == "three" {
    draw.rect((dx - 0.05, -1.43), (dx + 2.85, -0.28), fill: rgb(240, 160, 160).transparentize(55%), stroke: none)
    draw.rect((dx + 2.6, -0.95), (dx + 4.2, -0.1), fill: rgb(90, 190, 200).transparentize(55%), stroke: none)
    draw.rect((dx - 0.05, -5.3), (dx + 3.15, -1.2), fill: rgb(210, 120, 100).transparentize(60%), stroke: none)
    draw.rect((dx + 2.9, -4.2), (dx + 4.2, -1.2), fill: rgb(120, 170, 110).transparentize(58%), stroke: none)
    draw.rect((dx - 0.05, -5.25), (dx + 2.35, -4.0), fill: rgb(235, 150, 160).transparentize(58%), stroke: none)
    draw.rect((dx + 2.35, -5.25), (dx + 4.2, -4.0), fill: rgb(150, 150, 160).transparentize(58%), stroke: none)
  }

  // ---- 连线（先画线，再画框）----
  path-wire(((0.17, 0.32), (0.17, 1.18)))
  path-wire(((1.17, 0.36), (1.17, 0.7)))
  path-wire(((1.25, 1.04), (1.25, 1.18)))
  path-wire(((2.1, 0.72), (3.45, 0.72), (3.45, 3.28), (3.83, 3.28)))
  path-wire(((0.55, 1.54), (0.55, 1.8)))
  path-wire(((0.72, 2.18), (2.95, 2.18), (2.95, 2.35)))
  path-wire(((3.25, 2.7), (3.25, 2.9)))
  path-wire(((3.25, 3.24), (3.25, 3.45)))
  path-wire(((3.25, 3.8), (3.25, 3.98), (1.25, 3.98)))
  path-wire(((0.72, 2.18), (0.72, 2.35), (0.78, 2.35), (0.78, 3.68)))
  path-wire(((0.78, 4.05), (0.78, 4.35), (0.92, 4.35), (0.92, 4.6)))

  // ---- 节点 ----
  // toggle 小方框
  draw.rect((dx - 0.02, -0.32), (dx + 0.32, -0.02), radius: 0.05, stroke: 0.9pt + luma(35), fill: white)
  drawbox(0.40, 0.0, 1.70, 0.34, "loadmess 1000")
  drawbox(0.85, 0.68, 0.72, 0.34, "1000", size: 6.8pt)
  draw.line((dx + 0.9, -0.72), (dx + 0.9, -0.92), (dx + 0.98, -0.82), (dx + 0.9, -0.72), stroke: 0.4pt + luma(35), fill: luma(35))
  drawbox(0.22, 1.18, 0.75, 0.34, "metro", size: 6.6pt)
  drawbox(0.12, 1.8, 1.25, 0.34, "t 60 b", size: 6.8pt)
  drawbox(2.46, 2.35, 1.35, 0.34, "random 100", size: 6.6pt)
  drawbox(2.75, 2.9, 1.00, 0.34, "/ 100.", size: 6.6pt)
  drawbox(2.65, 3.45, 1.18, 0.34, "* 1.", size: 6.6pt)
  drawbox(0.05, 3.66, 2.10, 0.38, "makenote 120 500", size: 6.4pt)
  drawbox(0.30, 4.6, 1.20, 0.34, "noteout 1", size: 6.4pt)

  // ---- 标注（面板 2、3；中文化）----
  if annot {
    draw.content((dx - 0.25, -0.17), anchor: "east", text(size: 6.8pt, fill: c-red, font: ("Noto Sans SC",), [开关]))
    draw.content((dx + 1.25, 0.34), anchor: "center", text(size: 7.0pt, fill: c-red, font: ("Noto Sans SC",), [人类]))
    draw.content((dx + 1.72, -0.85), anchor: "west", text(size: 6.8pt, fill: c-red, font: ("Noto Sans SC",), [整数]))
    draw.content((dx + 1.05, -1.35), anchor: "west", text(size: 6.8pt, fill: c-blue, font: ("Noto Sans SC",), [触发器]))
    draw.content((dx + 1.05, -1.68), anchor: "west", text(size: 7.0pt, fill: c-blue, font: ("Noto Sans SC",), [非人类]))
  }
}

#let fig61() = canvas(length: 1.25cm, {
  import draw: *
  max-panel(0.3)
  max-panel(5.3, overlay: "two", annot: true)
  max-panel(10.3, overlay: "three")
  content((0.25, 0.72), anchor: "west", text(size: 9pt, weight: "bold", fill: luma(45), "(a)"))
  content((5.25, 0.72), anchor: "west", text(size: 9pt, weight: "bold", fill: luma(45), "(b)"))
  content((10.25, 0.72), anchor: "west", text(size: 9pt, weight: "bold", fill: luma(45), "(c)"))
})

// ---------- 图 6.4：三种 Max 使用技术的交叉轴 ----------
#let fig64() = canvas(length: 11cm, {
  import draw: *
  let cy = -3.4            // 原点高度

  // 坐标轴：竖直（现场处理）、左上斜（物理计算）、右下斜（素材生成）
  line((0, cy - 0.35), (0, 5.65), stroke: 0.9pt + luma(30))
  line((0, cy), (-2.75, 4.4), stroke: 0.9pt + luma(30))
  line((0, cy), (2.75, 2.0), stroke: 0.9pt + luma(30))
  // 轴线延长（装饰）
  line((0, cy), (2.0, 1.45), stroke: 0.9pt + luma(30))

  // 左侧弧线：从顶部 (0,5.0) 经左侧各点至原点
  draw.bezier((0, 5.0), (-1.0, 5.15), (-2.35, 4.55), (-2.1, 2.9), stroke: 0.9pt + luma(30))
  draw.bezier((-2.1, 2.9), (-1.95, 1.35), (-1.85, 0.55), (-1.42, -0.35), stroke: 0.9pt + luma(30))
  draw.bezier((-1.42, -0.35), (-1.05, -1.2), (-0.55, -2.3), (0, -3.4), stroke: 0.9pt + luma(30))

  // 横贯曲线：左侧延伸，经 hugo morales、右侧弧线回到原点
  draw.bezier((-2.9, 3.35), (-2.4, 3.05), (-2.2, 2.92), (-2.1, 2.9), stroke: 0.9pt + luma(30))
  draw.bezier((-2.1, 2.9), (-1.2, 2.2), (-0.65, 1.62), (0, 1.35), stroke: 0.9pt + luma(30))
  draw.bezier((0, 1.35), (1.25, 0.95), (2.55, -0.35), (2.25, -1.45), stroke: 0.9pt + luma(30))
  draw.bezier((2.25, -1.45), (2.05, -2.25), (1.2, -2.95), (0, -3.4), stroke: 0.9pt + luma(30))

  // 点与标签辅助
  let pt(x, y, label, side: "l") = {
    draw.circle((x, y), radius: 0.075, fill: luma(20), stroke: none)
    if side == "l" {
      content((x - 0.18, y), anchor: "east", text(size: 7.4pt, fill: luma(20), font: ("Times New Roman", "Noto Sans SC"), label))
    } else {
      content((x + 0.18, y), anchor: "west", text(size: 7.4pt, fill: luma(20), font: ("Times New Roman", "Noto Sans SC"), label))
    }
  }
  // 竖直轴上的点
  pt(0, 5.0, "simon scott & autechre", side: "r")
  pt(0, 3.55, "kouhei harada", side: "r")
  pt(0, 2.95, "dudu tsuda", side: "r")
  pt(0, 1.35, "hugo morales & simon steen andersen", side: "r")
  pt(0, -3.4, "holly herndon", side: "r")
  // 左侧弧线上的点
  pt(-0.95, 4.78, "john maccallum", side: "l")
  pt(-1.62, 4.0, "ed campion", side: "l")
  pt(-2.1, 2.9, "david wessel", side: "l")
  pt(-1.72, 0.65, "oval", side: "r")
  pt(-1.42, -0.35, "satoshi hattori", side: "l")
  // 右侧弧线上的点
  pt(1.22, 0.82, "taro yasuno", side: "r")
  pt(2.25, -1.45, "michael cutting", side: "r")
  pt(1.25, -2.45, "keisuke kimoto", side: "r")

  // 轴标签（中文）
  content((-1.15, cy - 0.62), anchor: "center", angle: -40deg, text(size: 7.2pt, fill: luma(30), font: ("Noto Sans SC",), [物理计算]))
  content((-0.24, cy - 1.35), anchor: "center", angle: -90deg, text(size: 7.2pt, fill: luma(30), font: ("Noto Sans SC",), [现场处理]))
  content((1.05, cy - 1.15), anchor: "center", angle: -55deg, text(size: 7.2pt, fill: luma(30), font: ("Noto Sans SC",), [素材生成]))
})

#let fig61-block(caption) = figcetz("6.1a–c", caption, fig61(), width: 100%)
#let fig64-block(caption) = figcetz("6.4", caption, fig64(), width: 78%)
