// ============================================================
//  以 CeTZ 重绘的关键示意图（中文标注；与原书图对照后定稿）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let _arr-stroke = (paint: luma(25), thickness: 0.7pt)
#let _arr-mark = (mark: (end: "stealth", scale: 0.65, fill: luma(25)))
#let _lab(txt, size: 10pt, fill: luma(20)) = text(font: ("Times New Roman", "Noto Sans SC"), size: size, fill: fill, txt)

// ---------- 图 2.1 科尔曼之船 ----------
#let cetz_2_1() = canvas({
  import draw: *
  set-style(stroke: _arr-stroke)
  let TL = (-2.15, 0.95)
  let TR = (2.15, 0.95)
  let BL = (-1.30, -0.75)
  let BR = (1.30, -0.75)
  // 顶边：宏观层面关联（虚线，箭头向右）
  line(TL, TR, stroke: (paint: luma(25), thickness: 0.75pt, dash: "dashed"), mark: (end: "stealth", scale: 0.7, fill: luma(25)))
  // 左边：宏观 → 微观（箭头向下）
  line(TL, BL, mark: (end: "stealth", scale: 0.7, fill: luma(25)))
  // 底边：微观层面机制（箭头向右）
  line(BL, BR, mark: (end: "stealth", scale: 0.7, fill: luma(25)))
  // 右边：微观 → 宏观（箭头向上）
  line(BR, TR, mark: (end: "stealth", scale: 0.7, fill: luma(25)))
  // 层次标签
  content((-2.72, 0.62), _lab("宏观", size: 13pt))
  content((-2.05, -1.06), _lab("微观", size: 13pt))
  // 机制/关联标签
  content((0.15, 1.34), _lab("宏观层面关联", size: 10.5pt))
  content((0.55, -1.10), _lab("微观层面机制", size: 10.5pt))
  // 编号
  content((-0.38, 0.50), _lab("4", size: 11pt))
  content((-2.02, 0.22), _lab("1", size: 11pt))
  content((0.0, -0.52), _lab("2", size: 11pt))
  content((1.80, 0.28), _lab("3", size: 11pt))
})

// ============================================================
//  第 6 章 路径分析与因果机制图（中文重绘）
// ============================================================
#let _cb = luma(20)
#let _cg = luma(125)

#let cetz_6_1() = canvas({
  import draw: *
  let nd(x, y, t) = content((x, y), text(size: 10.5pt, fill: _cb, t))
  let ar(a, b) = line(a, b, stroke: (paint: _cb, thickness: 0.7pt), mark: (end: "stealth", scale: 0.6, fill: _cb))
  let bx(x, y, w, t) = {
    rect((x - w/2, y - 0.18), (w, 0.36), stroke: (paint: luma(150), thickness: 0.6pt), fill: luma(250), radius: 0.03)
    content((x, y), text(size: 8.4pt, fill: _cb, t))
  }
  // 顶行与逐层深入的行
  nd(4.6, 4.35, [原因]); nd(7.0, 4.35, [结果])
  ar((5.0, 4.35), (6.6, 4.35))
  // 行 1
  bx(2.7, 3.6, 1.1, [M1]); ar((5.0, 4.2), (2.9, 3.75)); ar((2.9, 3.5), (6.6, 4.2))
  // 行 2
  bx(2.4, 2.85, 1.0, [M1a]); bx(4.2, 2.85, 1.0, [M1b])
  ar((5.0, 4.1), (2.5, 2.98)); ar((2.9, 2.85), (3.7, 2.85)); ar((4.7, 2.85), (6.6, 4.05))
  // 行 3
  bx(2.1, 2.1, 0.9, [M1a]); bx(3.7, 2.1, 0.9, [M1b]); bx(5.3, 2.1, 0.9, [M1c])
  ar((4.9, 4.0), (2.2, 2.22)); ar((2.55, 2.1), (3.25, 2.1)); ar((4.15, 2.1), (4.85, 2.1)); ar((5.75, 2.1), (6.7, 3.95))
  // 行 4
  bx(2.2, 1.35, 0.9, [M2a]); bx(3.8, 1.35, 0.9, [M2b])
  ar((4.8, 3.9), (2.3, 1.47)); ar((2.65, 1.35), (3.35, 1.35)); ar((4.25, 1.35), (6.8, 3.85))
  // 行 5
  bx(2.0, 0.6, 0.85, [M3a]); bx(3.4, 0.6, 0.85, [M3b]); bx(4.8, 0.6, 0.85, [M3c])
  ar((4.7, 3.8), (2.1, 0.72)); ar((2.42, 0.6), (2.98, 0.6)); ar((3.82, 0.6), (4.38, 0.6)); ar((5.22, 0.6), (6.9, 3.75))
  // 左侧纵深箭头
  line((0.7, 4.3), (0.7, 0.65), stroke: (paint: _cb, thickness: 0.8pt), mark: (end: "stealth", scale: 0.65, fill: _cb))
  content((0.98, 2.45), text(size: 7.2pt, fill: luma(60))[逼近因果\ 深度], anchor: "center")
})

#let cetz_6_2() = canvas({
  import draw: *
  let nd(x, y, t, g: false) = content((x, y), text(size: 10.5pt, fill: if g { _cg } else { _cb }, t))
  let ar(a, b, g: false) = line(a, b, stroke: (paint: if g { _cg } else { _cb }, thickness: 0.7pt), mark: (end: "stealth", scale: 0.58, fill: if g { _cg } else { _cb }))
  let lab(x, y, t) = content((x, y), text(size: 9pt, fill: _cb, t))
  let slash(p) = line((p.at(0)-0.12, p.at(1)-0.18), (p.at(0)+0.12, p.at(1)+0.18), stroke: 1.1pt + _cb)
  let panel(ox, oy, mode, title) = {
    content((ox+1.65, oy+2.55), text(size: 9.2pt, fill: luma(55), title))
    if mode == "total" {
      nd(ox+0.5, oy+0.0, [$X$]); nd(ox+2.9, oy+0.0, [$Y$]); nd(ox+1.7, oy+1.15, [$C$], g: true)
      ar((ox+0.72, oy+0.05), (ox+2.68, oy+0.05)); lab(ox+1.7, oy - 0.25, [$a$])
      ar((ox+1.5, oy+1.0), (ox+0.75, oy+0.18), g: true); ar((ox+1.9, oy+1.0), (ox+2.65, oy+0.18), g: true)
    } else if mode == "random" {
      nd(ox+0.5, oy+0.0, [$X$]); nd(ox+2.9, oy+0.0, [$Y$]); nd(ox+1.7, oy+1.15, [$C$], g: true)
      nd(ox+0.15, oy+1.25, text(size: 8.4pt)[随机])
      ar((ox+0.35, oy+1.05), (ox+0.48, oy+0.18)); ar((ox+1.55, oy+1.0), (ox+2.55, oy+0.18), g: true)
      ar((ox+1.45, oy+1.0), (ox+0.6, oy+0.18), g: true); slash((ox+1.05, oy+0.68))
      ar((ox+0.72, oy+0.05), (ox+2.68, oy+0.05)); lab(ox+1.7, oy - 0.25, [$a$])
    } else {
      nd(ox+0.5, oy+0.0, [$X$]); nd(ox+2.9, oy+0.0, [$Y$]); nd(ox+1.7, oy+1.0, [$M$])
      nd(ox+0.15, oy+1.15, [$C_1$], g: true); nd(ox+1.7, oy+2.05, [$C_2$], g: true); nd(ox+3.2, oy+1.15, [$C_3$], g: true)
      ar((ox+0.73, oy+0.06), (ox+2.67, oy+0.06)); lab(ox+1.7, oy - 0.25, [$a$])
      ar((ox+0.75, oy+0.14), (ox+1.5, oy+0.9)); lab(ox+0.95, oy+0.6, [$b$])
      ar((ox+1.9, oy+0.9), (ox+2.65, oy+0.14)); lab(ox+2.45, oy+0.6, [$c$])
      ar((ox+0.32, oy+1.02), (ox+0.62, oy+0.18), g: true); ar((ox+0.38, oy+1.02), (ox+1.5, oy+0.98), g: true)
      ar((ox+1.35, oy+1.95), (ox+0.58, oy+0.18), g: true); ar((ox+2.05, oy+1.95), (ox+2.65, oy+0.18), g: true)
      ar((ox+2.98, oy+1.02), (ox+1.9, oy+0.98), g: true); ar((ox+3.04, oy+1.02), (ox+2.88, oy+0.18), g: true)
      if mode == "mechrand" {
        nd(ox - 0.2, oy+2.1, text(size: 8.4pt)[随机])
        ar((ox+0.05, oy+1.95), (ox+0.48, oy+0.18))
        slash((ox+0.55, oy+1.1)); slash((ox+1.2, oy+1.45))
      }
    }
  }
  panel(0, 0, "total", [（a）总效应])
  panel(5.2, 0, "random", [（b）随机化])
  panel(0, -4.1, "mech", [（c）机制])
  panel(5.2, -4.1, "mechrand", [（d）随机化加机制])
})

#let cetz_6_3() = canvas({
  import draw: *
  let nd(x, y, t, g: false, s: 11pt) = content((x, y), text(size: s, fill: if g { _cg } else { _cb }, t))
  let ar(a, b, g: false) = line(a, b, stroke: (paint: if g { _cg } else { _cb }, thickness: 0.72pt), mark: (end: "stealth", scale: 0.62, fill: if g { _cg } else { _cb }))
  let lab(x, y, t) = content((x, y), text(size: 9.3pt, fill: _cb, t))
  nd(0.4, 0.8, [$X$]); nd(4.4, 0.8, [$Y$]); nd(2.4, 2.0, [$M$]); nd(4.1, 3.1, [$C$], g: true)
  content((0.4, 0.25), text(size: 8.6pt)[吸烟母亲]); content((4.4, 0.25), text(size: 8.6pt)[子女死亡率]); content((2.4, 2.45), text(size: 8.6pt)[出生体重]); content((4.25, 3.35), text(size: 8.6pt, fill: _cg)[遗传倾向])
  ar((0.65, 0.85), (4.15, 0.85)); lab(2.4, 0.55, [$a$])
  ar((0.62, 0.95), (2.15, 1.9)); lab(1.2, 1.6, [$b$])
  ar((2.65, 1.9), (4.18, 0.95)); lab(3.6, 1.55, [$c$])
  ar((3.9, 2.95), (2.62, 2.02), g: true); ar((4.25, 2.92), (4.38, 1.02), g: true)
})

#let cetz_6_4() = canvas({
  import draw: *
  let nd(x, y, t, g: false) = content((x, y), text(size: 10.5pt, fill: if g { _cg } else { _cb }, t))
  let ar(a, b, g: false) = line(a, b, stroke: (paint: if g { _cg } else { _cb }, thickness: 0.7pt), mark: (end: "stealth", scale: 0.58, fill: if g { _cg } else { _cb }))
  let lab(x, y, t) = content((x, y), text(size: 9pt, fill: _cb, t))
  // 左：基础三角
  lab(1.7, 3.05, [（a）基础模型])
  nd(0.4, 1.2, [$X$]); nd(2.9, 1.2, [$Y$]); nd(1.65, 2.3, [$M$])
  ar((0.65, 1.25), (2.65, 1.25)); lab(1.65, 0.95, [$a$])
  ar((0.65, 1.35), (1.45, 2.2)); lab(0.95, 1.95, [$b$])
  ar((1.85, 2.2), (2.65, 1.35)); lab(2.35, 1.9, [$c$])
  // 右：加混杂
  lab(6.4, 3.05, [（b）加入遗传倾向])
  nd(5.0, 1.2, [$X$]); nd(7.5, 1.2, [$Y$]); nd(6.25, 2.3, [$M$]); nd(7.35, 3.25, [$C$], g: true)
  content((7.55, 3.5), text(size: 8.4pt, fill: _cg)[遗传倾向])
  ar((5.25, 1.25), (7.25, 1.25)); lab(6.25, 0.95, [$a$])
  ar((5.25, 1.35), (6.05, 2.2)); lab(5.55, 1.95, [$b$])
  ar((6.45, 2.2), (7.25, 1.35)); lab(6.95, 1.9, [$c$])
  ar((7.15, 3.05), (6.45, 2.38), g: true); ar((7.45, 3.0), (7.55, 1.38), g: true)
})

#let cetz_6_5() = canvas({
  import draw: *
  let nd(x, y, t) = content((x, y), text(size: 10pt, fill: _cb, t))
  let ar(a, b) = line(a, b, stroke: (paint: _cb, thickness: 0.68pt), mark: (end: "stealth", scale: 0.55, fill: _cb))
  let lab(x, y, t) = content((x, y), text(size: 8.6pt, fill: _cb, t))
  let tt(x, y, t) = content((x, y), text(size: 8.8pt, fill: luma(60), t))
  // A 完全中介
  nd(0.2, 1.5, [$X$]); nd(2.2, 1.5, [$Y$]); nd(1.2, 2.45, [$M$])
  ar((0.42, 1.55), (1.03, 2.33)); lab(0.5, 2.05, [$a^(***)$])
  ar((1.37, 2.33), (1.98, 1.55)); lab(1.75, 2.05, [$b^(***)$])
  ar((0.45, 1.45), (1.95, 1.45)); lab(1.2, 1.25, [$c$])
  tt(1.2, 0.7, [完全中介])
  // B 部分中介
  nd(3.3, 1.5, [$X$]); nd(5.3, 1.5, [$Y$]); nd(4.3, 2.45, [$M$])
  ar((3.52, 1.55), (4.13, 2.33)); lab(3.6, 2.05, [$a^(***)$])
  ar((4.47, 2.33), (5.08, 1.55)); lab(4.85, 2.05, [$b^(**)$])
  ar((3.55, 1.45), (5.05, 1.45)); lab(4.3, 1.25, [$c^(*)$])
  tt(4.3, 0.7, [部分中介])
  // C 不一致中介
  nd(6.3, 1.5, [$X$]); nd(8.3, 1.5, [$Y$]); nd(7.3, 2.45, [$M$])
  ar((6.52, 1.55), (7.13, 2.33)); lab(6.6, 2.05, [$a^(***)$])
  ar((7.47, 2.33), (8.08, 1.55)); lab(7.85, 2.05, [$b^(***)$])
  ar((6.55, 1.45), (8.05, 1.45)); lab(7.3, 1.25, [$c^(*)$])
  tt(7.3, 0.7, [不一致中介])
  // D 无中介
  nd(9.3, 1.5, [$X$]); nd(11.3, 1.5, [$Y$]); nd(10.3, 2.45, [$M$])
  ar((9.52, 1.55), (10.13, 2.33)); lab(9.6, 2.05, [$a^(***)$])
  ar((10.47, 2.33), (11.08, 1.55)); lab(10.85, 2.05, [$b$])
  ar((9.55, 1.45), (11.05, 1.45)); lab(10.3, 1.25, [$c^(***)$])
  tt(10.3, 0.7, [无中介证据])
  // 图注说明放在图题中
})

#let cetz_6_6() = canvas({
  import draw: *
  let nd(x, y, t, g: false) = content((x, y), text(size: 10.5pt, fill: if g { _cg } else { _cb }, t))
  let ar(a, b, g: false) = line(a, b, stroke: (paint: if g { _cg } else { _cb }, thickness: 0.72pt), mark: (end: "stealth", scale: 0.6, fill: if g { _cg } else { _cb }))
  let lab(x, y, t) = content((x, y), text(size: 9pt, fill: _cb, t))
  nd(0.5, 2.0, [$X$]); nd(8.3, 2.0, [$Y$])
  nd(2.5, 3.3, [$M_1$]); nd(4.4, 3.3, [$M_2$]); nd(4.4, 0.65, [$M_3$])
  nd(1.3, 4.25, [$C_1$], g: true); nd(5.2, 4.25, [$C_2$], g: true); nd(7.3, 3.15, [$C_3$], g: true); nd(9.4, 2.8, [$A_1$], g: true)
  nd(6.3, 0.65, [$C_4$], g: true); nd(7.9, 0.65, [$C_5$], g: true)
  // 黑：因果路径
  ar((0.78, 1.98), (8.02, 1.98)); lab(5.6, 2.18, [$a$])
  ar((0.72, 2.1), (2.25, 3.18)); lab(1.35, 2.85, [$b$])
  ar((2.72, 3.3), (4.18, 3.3)); lab(3.45, 3.55, [$c$])
  ar((4.62, 3.2), (8.05, 2.12)); lab(6.6, 2.95, [$d$])
  ar((0.72, 1.9), (4.18, 0.72)); lab(2.4, 1.1, [$e$])
  ar((4.62, 0.72), (8.05, 1.88)); lab(6.6, 0.95, [$f$])
  // 灰：混杂
  ar((1.25, 4.1), (0.6, 2.15), g: true); ar((1.45, 4.08), (2.35, 3.4), g: true)
  ar((5.05, 4.08), (4.55, 3.4), g: true); ar((5.4, 4.08), (7.15, 3.3), g: true); ar((7.25, 3.02), (8.15, 2.15), g: true)
  ar((9.25, 2.65), (8.45, 2.05), g: true)
  ar((4.5, 0.8), (6.1, 0.68), g: true); ar((6.5, 0.65), (7.7, 0.65), g: true); ar((8.05, 0.68), (6.4, 0.82), g: true); ar((8.02, 0.8), (8.25, 1.85), g: true)
})

#let cetz_6_7() = canvas({
  import draw: *
  let nd(x, y, t, hollow: false) = content((x, y), text(size: 10pt, fill: if hollow { _cg } else { _cb }, t))
  let ar(a, b, g: false) = line(a, b, stroke: (paint: if g { _cg } else { _cb }, thickness: 0.68pt), mark: (end: "stealth", scale: 0.55, fill: if g { _cg } else { _cb }))
  let lab(x, y, t) = content((x, y), text(size: 8.8pt, fill: _cb, t))
  let tt(x, y, t) = content((x, y), text(size: 8.6pt, fill: luma(60), t))
  // 左：一般问题
  nd(0.2, 1.7, [$X$]); nd(2.4, 1.7, [$Y$]); nd(1.3, 2.75, [$M$]); nd(1.3, 0.55, [$C$], hollow: true)
  content((1.3, 0.18), text(size: 8pt, fill: _cg)[（未观测）])
  ar((0.42, 1.75), (1.08, 2.63)); lab(0.45, 2.3, [$b$])
  ar((1.52, 2.63), (2.18, 1.75)); lab(1.85, 2.3, [$c$])
  ar((0.45, 1.6), (2.15, 1.6)); lab(1.3, 1.4, [$a$])
  ar((1.3, 0.75), (0.5, 1.55), g: true); ar((1.3, 0.75), (1.3, 2.55), g: true); ar((1.3, 0.75), (2.1, 1.55), g: true)
  tt(1.3, 3.35, [（a）一般问题])
  // 中：JTPA 示例
  nd(4.0, 1.7, [$X$]); nd(6.2, 1.7, [$Y$]); nd(5.1, 2.75, [$M$]); nd(5.1, 0.55, [$C$], hollow: true)
  content((4.0, 1.15), text(size: 7.6pt)[报名]); content((6.2, 1.15), text(size: 7.6pt)[收入]); content((5.1, 3.0), text(size: 7.6pt)[到课]); content((5.1, 0.18), text(size: 7.6pt, fill: _cg)[动机（未观测）])
  ar((4.22, 1.75), (4.88, 2.63)); lab(4.3, 2.3, [$b$])
  ar((5.32, 2.63), (5.98, 1.75)); lab(5.75, 2.3, [$c$])
  ar((5.1, 0.75), (4.3, 1.55), g: true); ar((5.1, 0.75), (5.1, 2.55), g: true); ar((5.1, 0.75), (5.9, 1.55), g: true)
  tt(5.1, 3.35, [（b）JTPA 示例])
  // 右：前门方法
  nd(7.8, 1.7, [$X$]); nd(10.0, 1.7, [$Y$]); nd(8.9, 2.75, [$M$]); nd(8.9, 0.55, [$C$], hollow: true)
  ar((8.02, 1.75), (8.68, 2.63)); lab(8.1, 2.3, [$b$])
  ar((9.12, 2.63), (9.78, 1.75)); lab(9.55, 2.3, [$c$])
  ar((8.9, 0.75), (8.2, 1.55), g: true); ar((8.9, 0.75), (9.7, 1.55), g: true)
  line((8.78, 1.72), (9.02, 1.62), stroke: 1.8pt + _cb) // 屏蔽 C→M 的横杠
  tt(8.9, 3.35, [（c）前门方法])
})

#let cetz_6_8() = canvas({
  import draw: *
  let bx(x, y, lab, sub) = {
    rect((x - 0.75, y - 0.28), (1.5, 0.56), stroke: (paint: luma(70), thickness: 0.65pt), fill: luma(248), radius: 0.06)
    content((x, y + 0.09), text(size: 7.4pt, weight: "bold", fill: _cb, lab))
    content((x, y - 0.15), text(size: 5.8pt, fill: luma(80), sub))
  }
  let ar(a, b) = line(a, b, stroke: (paint: _cb, thickness: 0.65pt), mark: (end: "stealth", scale: 0.52, fill: _cb))
  bx(-4.9, 0.0, [TE], [总效应])
  bx(-3.1, 0.0, [PAI], [交互归因部分])
  bx(-0.9, 2.0, [CDE], [受控直接效应])
  bx(-0.9, 0.8, [INT#sub[ref]], [参考交互])
  bx(-0.9, -0.8, [INT#sub[med]], [中介交互])
  bx(-0.9, -2.0, [PIE], [纯间接效应])
  bx(1.5, 2.0, [PDE], [纯直接效应])
  bx(1.5, -1.35, [TIE], [总间接效应])
  bx(4.6, 0.0, [TE], [总效应])
  ar((-4.15, 0.0), (-3.85, 0.0))
  ar((-2.75, 0.2), (-1.65, 1.82)); ar((-3.1, 0.0), (-1.65, 0.75)); ar((-2.75, -0.2), (-1.65, -0.72))
  ar((-0.15, 1.95), (0.75, 1.95)); ar((-0.15, 0.75), (0.75, 1.82))
  ar((-0.15, -1.95), (0.75, -1.42)); ar((-0.15, -0.7), (0.75, -1.2)); ar((-0.15, 0.72), (0.75, -1.12))
  ar((2.25, 1.95), (4.05, 0.2)); ar((2.25, -1.35), (4.05, -0.2))
  content((-3.6, 2.95), text(size: 9pt, fill: luma(55))[交互分解])
  content((2.9, 2.95), text(size: 9pt, fill: luma(55))[中介分解])
  line((-4.7, 2.75), (4.7, 2.75), stroke: 0.5pt + luma(165))
})

#let cetz_6_9() = canvas({
  import draw: *
  let nd(x, y, t, hollow: false, size: 8.6pt) = content((x, y), text(size: size, fill: if hollow { luma(80) } else { _cb }, t))
  let note(x, y) = content((x, y), text(size: 6.6pt, fill: luma(100))[（未观测）])
  let ar(a, b, g: false, dashed: false) = line(a, b, stroke: (paint: if g { luma(115) } else { _cb }, thickness: 0.68pt, dash: if dashed { "dashed" } else { none }), mark: (end: "stealth", scale: 0.55, fill: if g { luma(115) } else { _cb }))
  nd(0.9, 2.6, [随机处理包], size: 9.2pt)
  nd(2.7, 4.5, [药物摄入]); nd(4.8, 4.5, [驱虫状态]); nd(8.2, 3.7, [到校率], size: 9.4pt)
  nd(6.7, 5.25, [溢出效应], hollow: true); note(6.7, 4.95)
  nd(2.7, 1.95, [药物以外的处理], hollow: true); note(2.7, 1.65)
  nd(4.8, 1.95, [健康教育要素], hollow: true); note(4.8, 1.65)
  nd(6.7, 1.55, [霍桑效应], hollow: true); note(6.7, 1.25)
  nd(4.8, 0.45, [安慰剂效应], hollow: true); note(4.8, 0.15)
  ar((1.15, 2.8), (2.42, 4.38)); ar((2.98, 4.5), (4.52, 4.5)); ar((5.08, 4.45), (7.82, 3.78))
  ar((1.4, 2.45), (7.75, 3.55))
  ar((1.05, 2.35), (2.4, 2.05), g: true)
  ar((2.98, 2.05), (4.5, 2.05), g: true); ar((3.0, 1.85), (6.35, 1.65), g: true)
  ar((3.05, 2.15), (4.5, 0.55), g: true)
  ar((5.0, 2.15), (4.85, 4.32), g: true); ar((5.05, 2.1), (7.8, 3.55), g: true)
  ar((4.55, 0.65), (4.45, 4.32), g: true); ar((5.05, 0.52), (7.75, 3.48), g: true)
  ar((5.1, 4.62), (6.35, 5.08), g: true); ar((7.0, 5.12), (7.9, 3.88), g: true)
  ar((6.45, 5.2), (1.0, 2.82), g: true, dashed: true)
})

// ============================================================
//  第 10 章 机制异质性示意图（中文重绘）
// ============================================================
#let cetz_10_1() = canvas({
  import draw: *
  let bx(x, y, t) = {
    rect((x - 0.42, y - 0.27), (x + 0.42, y + 0.27), stroke: 0.65pt + luma(35), fill: white)
    content((x, y), text(size: 9.2pt, fill: luma(20), t))
  }
  let ar(x1, x2, y, lab) = {
    line((x1, y), (x2, y), stroke: (paint: luma(35), thickness: 0.62pt), mark: (end: "stealth", scale: 0.55, fill: luma(35)))
    content(((x1 + x2) / 2, y + 0.23), text(size: 7.4pt, fill: luma(40), lab))
  }
  let row(x0, cy, n, labs) = {
    content((x0 + 0.62, cy + 0.38), text(size: 7.4pt, fill: luma(105))[案例 #n])
    bx(x0 + 1.05, cy, [X])
    bx(x0 + 7.15, cy, [Y])
    let ys = if labs.len() == 1 { (0,) } else if labs.len() == 2 { (-0.14, 0.14) } else { (-0.2, 0, 0.2) }
    for (k, lab) in labs.enumerate() {
      ar(x0 + 1.47, x0 + 6.73, cy + ys.at(k), lab)
    }
  }
  let panel(x0, y0, title, rows) = {
    rect((x0 + 0.05, y0 + 0.15), (x0 + 8.15, y0 + 4.65), stroke: (paint: luma(170), thickness: 0.45pt, dash: "dashed"))
    content((x0 + 4.1, y0 + 4.35), text(size: 8.1pt, fill: luma(45), title))
    for (idx, r) in rows.enumerate() {
      row(x0, y0 + 3.35 - idx * 1.65, idx + 1, r)
    }
  }
  panel(0, 5.4, [情景 1：机制同质性], (([CM1],), ([CM1],)))
  panel(8.6, 5.4, [情景 2：单一机制的机制异质性], (([CM1],), ([CM2],)))
  panel(0, 0.0, [情景 3：多重机制的机制异质性], (([CM1], [CM2]), ([CM1], [CM3])))
  panel(8.6, 0.0, [情景 4：多重机制的机制异质性], (([CM1], [CM2]), ([CM1], [CM2], [CM3])))
})

#let cetz_10_2() = canvas({
  import draw: *
  let ven(x, y, title, formula) = {
    let r = 0.78
    circle((x, y + 0.48), radius: r, stroke: 0.65pt + luma(55))
    circle((x - 0.48, y - 0.34), radius: r, stroke: 0.65pt + luma(55))
    circle((x + 0.48, y - 0.34), radius: r, stroke: 0.65pt + luma(55))
    content((x - 1.28, y - 0.28), text(size: 8.4pt, fill: luma(35))[A])
    content((x, y + 1.45), text(size: 8.4pt, fill: luma(35))[B])
    content((x + 1.28, y - 0.28), text(size: 8.4pt, fill: luma(35))[C])
    content((x, y - 1.45), text(size: 8pt, fill: luma(35), title))
    content((x, y - 1.75), text(size: 7.4pt, fill: luma(80), formula))
  }
  ven(1.8, 2.2, [（a）经典路径], [$A dot B dot C$])
  ven(5.9, 2.2, [（b）混合型一], [$A dot (B + C)$])
  ven(10.0, 2.2, [（c）混合型二], [$A B + A C + B C$])
  ven(14.1, 2.2, [（d）家族相似], [$A + B + C$])
})
