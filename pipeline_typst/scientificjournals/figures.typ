// 关键流程示意图的 CeTZ 重绘（中文标注）
#import "@preview/cetz:0.5.3": canvas, draw

#let brown = rgb("#5a2d12")
#let mid = rgb("#8a4b1f")
#let light = rgb("#fbe3b3")
#let pale = rgb("#fdeedd")
#let dark = rgb("#5a2d12")

#let fbox(x, y, w, h, body, fill: light, stroke-col: brown, tc: black, bold: false) = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
    fill: fill, stroke: (paint: stroke-col, thickness: 0.8pt), radius: 0.07)
  draw.content((x, y), text(size: 8.1pt, fill: tc, weight: if bold { "bold" } else { "regular" }, body), anchor: "center")
}

#let dbox(x, y, w, h, body) = fbox(x, y, w, h, body, fill: dark, tc: white)

#let farr(a, b, col: brown, dashed: false, trim: 0.0) = {
  let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let d = calc.sqrt(dx * dx + dy * dy)
  let u = (a.at(0) + dx / d * trim, a.at(1) + dy / d * trim)
  let v = (b.at(0) - dx / d * trim, b.at(1) - dy / d * trim)
  let st = if dashed { (paint: col, thickness: 1.0pt, dash: "dashed") } else { (paint: col, thickness: 1.0pt) }
  draw.line(u, v, stroke: st, mark: (end: "stealth", scale: 0.48, fill: col))
}

// 双向虚线（审稿人与委员会）
#let dbl(a, b, col: mid) = {
  draw.line(a, b, stroke: (paint: col, thickness: 0.9pt, dash: "dotted"), mark: (end: "stealth", scale: 0.42, fill: col))
  draw.line(b, a, stroke: (paint: col, thickness: 0.9pt, dash: "dotted"), mark: (end: "stealth", scale: 0.42, fill: col))
}

// ---------- 图 5.2：1752 年论文委员会在编辑流程中的角色 ----------
#let fig5-2() = canvas(length: 1.35cm, {
  fbox(1.8, 4.8, 2.8, 0.75, [作者提交论文])
  fbox(5.3, 4.8, 3.0, 0.75, [寄交皇家学会])
  fbox(9.2, 4.8, 2.9, 0.75, [学会会议宣读])
  fbox(5.3, 2.6, 3.4, 0.9, [1752 年论文委员会\ 审议并决定是否刊载], fill: pale)
  fbox(1.8, 2.6, 2.9, 1.0, [约翰·希尔 1751 年\ 拟议的审查委员会\ （未实行）], fill: white, stroke-col: mid)
  dbox(9.2, 2.1, 2.6, 0.75, [《哲学汇刊》])
  farr((3.2, 4.8), (3.8, 4.8))
  farr((6.8, 4.8), (7.75, 4.8))
  farr((5.3, 4.42), (5.3, 3.05))
  farr((6.95, 2.6), (8.05, 2.3))
  farr((3.3, 2.6), (3.6, 2.6), dashed: true, col: mid)
  draw.content((7.45, 3.45), text(size: 7.5pt, fill: mid)[送交委员会], anchor: "center")
})

// ---------- 图 6.1：十八世纪后期的正式与非正式编辑流程 ----------
#let fig6-1() = canvas(length: 1.35cm, {
  dbox(1.7, 5.3, 2.0, 0.68, [作者])
  fbox(1.7, 4.0, 2.7, 0.82, [学会会员\ （通讯人）])
  fbox(7.4, 4.0, 2.7, 0.82, [皇家学会会议])
  fbox(7.4, 2.1, 2.7, 0.82, [论文委员会], fill: pale)
  dbox(7.4, 0.35, 2.4, 0.68, [《哲学汇刊》])
  fbox(2.0, 1.25, 2.9, 0.86, [皇家学会干事\ （会长、秘书等）], fill: pale)
  farr((1.7, 4.96), (1.7, 4.41))
  farr((3.05, 4.0), (6.05, 4.0))
  farr((7.4, 3.59), (7.4, 2.51))
  farr((7.4, 1.69), (7.4, 0.69))
  farr((3.45, 1.35), (6.05, 1.85), dashed: true, col: mid)
  farr((3.45, 1.55), (6.05, 3.9), dashed: true, col: mid)
  farr((3.45, 1.15), (6.2, 0.58), dashed: true, col: mid)
  draw.content((4.55, 5.05), text(size: 7.4pt, fill: mid)[非正式影响（虚线）], anchor: "center")
})

// ---------- 图 8.5：1838 年之后的皇家学会编辑体系 ----------
#let fig8-5() = canvas(length: 1.35cm, {
  dbox(1.7, 6.3, 1.8, 0.62, [作者])
  fbox(1.7, 5.05, 2.7, 0.82, [学会会员\ （通讯人）])
  fbox(7.9, 5.05, 2.7, 0.82, [皇家学会会议])
  fbox(7.9, 3.15, 2.7, 0.92, [一个科学\ 委员会])
  fbox(4.7, 3.15, 2.7, 0.82, [学会会员\ （审稿人）])
  fbox(7.9, 1.55, 2.7, 0.82, [论文委员会], fill: pale)
  dbox(5.0, 0.22, 1.9, 0.56, [《会刊》])
  dbox(9.9, 0.22, 2.3, 0.56, [《汇刊》])
  fbox(2.0, 1.15, 2.8, 0.78, [学会秘书], fill: pale)
  farr((1.7, 5.99), (1.7, 5.46))
  farr((3.05, 5.05), (6.55, 5.05))
  farr((7.9, 4.64), (7.9, 3.61))
  dbl((6.05, 3.15), (6.55, 3.15))
  farr((7.9, 2.69), (7.9, 1.96))
  farr((7.4, 1.2), (5.6, 0.52))
  farr((8.4, 1.2), (9.4, 0.52))
  // 秘书的非正式影响：走空白通道，不穿过方框
  draw.line((3.2, 1.54), (3.2, 4.85), stroke: (paint: mid, thickness: 1.0pt, dash: "dashed"))
  farr((3.2, 4.85), (6.52, 4.85), dashed: true, col: mid)
  farr((2.5, 1.54), (3.7, 2.74), dashed: true, col: mid)
  farr((3.4, 1.05), (6.55, 1.3), dashed: true, col: mid)
  draw.content((2.0, 0.35), text(size: 7.3pt, fill: mid)[虚线：秘书的非正式影响], anchor: "center")
})

// ---------- 图 9.2：1860 年代的皇家学会编辑流程 ----------
#let fig9-2() = canvas(length: 1.35cm, {
  dbox(1.7, 6.1, 1.8, 0.62, [作者])
  fbox(1.7, 4.85, 2.7, 0.82, [学会会员\ （通讯人）])
  fbox(7.9, 4.85, 2.7, 0.82, [皇家学会会议])
  fbox(4.6, 3.15, 2.6, 0.8, [学会会员\ （审稿人）])
  fbox(7.9, 1.65, 2.7, 0.82, [论文委员会], fill: pale)
  dbox(5.0, 0.25, 1.9, 0.56, [《会刊》])
  dbox(9.9, 0.25, 2.3, 0.56, [《汇刊》])
  fbox(2.0, 1.15, 2.8, 0.78, [学会秘书], fill: pale)
  farr((1.7, 5.79), (1.7, 5.26))
  farr((3.05, 4.85), (6.55, 4.85))
  farr((7.9, 4.44), (7.9, 2.06))
  dbl((5.9, 3.15), (6.55, 1.98))
  farr((7.4, 1.3), (5.6, 0.53))
  farr((8.4, 1.3), (9.4, 0.53))
  // 秘书的非正式影响：沿空白通道接入会议、审稿人与论文委员会
  draw.line((3.17, 1.54), (3.17, 4.65), stroke: (paint: mid, thickness: 1.0pt, dash: "dashed"))
  farr((3.17, 4.65), (6.52, 4.65), dashed: true, col: mid)
  farr((2.5, 1.54), (4.6, 2.75), dashed: true, col: mid)
  farr((3.4, 1.05), (6.55, 1.42), dashed: true, col: mid)
  draw.content((2.0, 0.32), text(size: 7.3pt, fill: mid)[虚线：秘书的非正式影响], anchor: "center")
})

// ---------- 图 11.1：1896 年之后的编辑流程 ----------
#let fig11-1() = canvas(length: 1.25cm, {
  dbox(1.7, 6.45, 1.8, 0.6, [作者])
  fbox(1.7, 5.25, 2.7, 0.82, [学会会员\ （通讯人）])
  fbox(7.9, 5.25, 2.9, 0.9, [各科学委员会\ 主席])
  fbox(7.9, 3.25, 2.7, 0.86, [一个科学\ 委员会])
  fbox(4.6, 3.25, 2.6, 0.82, [学会会员\ （审稿人）])
  fbox(11.0, 4.45, 2.4, 0.82, [皇家学会会议], fill: pale)
  fbox(7.9, 1.68, 2.7, 0.82, [论文委员会], fill: pale)
  dbox(5.1, 0.25, 1.9, 0.56, [《会刊》])
  dbox(9.9, 0.25, 2.5, 0.62, [《汇刊》A 辑\ 或 B 辑])
  fbox(1.9, 1.55, 2.7, 0.82, [学会秘书], fill: pale)
  farr((1.7, 6.15), (1.7, 5.66))
  farr((3.05, 5.25), (6.45, 5.25))
  farr((7.9, 4.8), (7.9, 3.68))
  dbl((5.9, 3.25), (6.55, 3.25))
  farr((7.9, 2.82), (7.9, 2.09))
  farr((7.4, 1.3), (5.65, 0.54))
  farr((8.4, 1.3), (9.4, 0.57))
  // 秘书的非正式影响：虚线沿空白通道接入各机构，不穿过其他方框或文字
  // 1) 秘书 → 各科学委员会主席（沿左侧上行，在各框之间转向）
  draw.line((1.9, 2.0), (1.9, 4.45), stroke: (paint: mid, thickness: 1.0pt, dash: "dashed"))
  draw.line((1.9, 4.45), (7.0, 4.45), stroke: (paint: mid, thickness: 1.0pt, dash: "dashed"))
  farr((7.0, 4.45), (7.0, 4.78), dashed: true, col: mid)
  // 2) 秘书 → 学会会员（审稿人）
  farr((2.5, 1.96), (3.3, 2.95), dashed: true, col: mid)
  // 3) 秘书 → 一个科学委员会（从审稿人框下方掠过）
  farr((3.25, 1.75), (6.45, 3.02), dashed: true, col: mid)
  // 4) 秘书 → 论文委员会
  farr((3.25, 1.5), (6.55, 1.55), dashed: true, col: mid)
  draw.content((1.95, 0.72), text(size: 7.3pt, fill: mid)[虚线：秘书的非正式影响], anchor: "center")
})

// ---------- 图 14.5：1968 年之后的皇家学会编辑流程 ----------
#let fig14-5() = canvas(length: 1.32cm, {
  dbox(1.6, 5.7, 1.8, 0.62, [作者])
  fbox(1.6, 4.48, 2.7, 0.82, [学会会员\ （通讯人）])
  fbox(4.9, 4.48, 2.5, 0.86, [编辑部\ （编辑团队）], fill: pale)
  fbox(8.4, 4.48, 2.5, 0.86, [秘书 A\ 或秘书 B])
  fbox(8.4, 2.65, 2.8, 0.92, [副编辑\ （学会会员）])
  fbox(4.85, 2.65, 2.2, 0.82, [审稿人])
  fbox(8.4, 1.25, 2.9, 0.82, [编辑部\ （制作团队）], fill: pale)
  dbox(5.0, 0.05, 2.6, 0.86, [A 辑《会刊》\ 或《汇刊》])
  dbox(9.7, 0.05, 2.7, 0.86, [B 辑《会刊》\ 或《汇刊》])
  farr((1.6, 5.39), (1.6, 4.89))
  farr((2.95, 4.48), (3.65, 4.48))
  farr((6.15, 4.48), (7.15, 4.48))
  farr((8.4, 4.05), (8.4, 3.11))
  dbl((5.95, 2.65), (7.0, 2.65))
  farr((8.4, 2.19), (8.4, 1.66))
  farr((7.8, 0.86), (5.85, 0.47))
  farr((9.0, 0.86), (9.5, 0.47))
})

// ---------- 图 15.3：1990 年之后的皇家学会编辑流程 ----------
#let fig15-3() = canvas(length: 1.28cm, {
  dbox(1.6, 5.9, 1.8, 0.62, [作者])
  fbox(4.9, 5.1, 2.6, 0.86, [编辑部\ （编辑团队）], fill: pale)
  fbox(10.7, 5.9, 2.4, 0.78, [编辑委员会], fill: pale)
  fbox(8.6, 3.35, 2.7, 0.88, [期刊编辑\ （学会会员）])
  fbox(4.85, 3.35, 2.2, 0.78, [审稿人])
  fbox(8.6, 1.65, 2.8, 0.82, [编辑部\ （制作团队）], fill: pale)
  dbox(5.0, 0.15, 2.1, 0.56, [《会刊》A])
  dbox(9.9, 0.15, 2.4, 0.56, [《汇刊》A])
  dbox(5.0, -0.78, 2.1, 0.56, [《会刊》B])
  dbox(9.9, -0.78, 2.4, 0.56, [《汇刊》B])
  farr((1.6, 5.59), (1.6, 5.1), trim: 0.0)
  farr((1.6, 5.1), (3.6, 5.1), trim: 0.0)
  farr((6.2, 5.1), (8.6, 5.1), trim: 0.0)
  farr((8.6, 5.1), (8.6, 3.79), trim: 0.0)
  farr((10.7, 5.51), (10.7, 3.79), dashed: true, col: mid)
  dbl((5.95, 3.35), (7.25, 3.35))
  farr((8.6, 2.91), (8.6, 2.06))
  farr((7.9, 1.25), (5.8, 0.42))
  farr((9.1, 1.25), (9.7, 0.42))
  farr((7.9, 1.22), (5.8, -0.5))
  farr((9.1, 1.22), (9.7, -0.5))
})
