// =====================================================================
// p235_0 —— 羔羊出生/妊娠检查结果分类与繁殖失败原因流程图
// 原图：p235_0.jpg（943×652）
// 内容：左侧括号分 Lambs present at birth / Lambs absent at birth；
//       分支 Dying after 7 days、Dying before 7 days、Present/Absent at pregnancy testing、
//       Ewes mated / Ewes not mated、Rams sound/not sound、normal/abnormal；
//       右侧深红框给出 Various causes of postnatal/perinatal deaths、Abortion、
//       Ewe infertility、Ram infertility、Ewe anoestrus, insufficient rams、Ram failures to mate。
// 说明：方框、箭线与文字位置按原图像素量取；深红粗箭头为原图粗箭。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 943
#let H = 652
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let c-dk = rgb("#7a2030")
#let c-gray = rgb("#999999")

// 深红粗箭头（水平向右）：(x0,y) → (x1,y)
#let thick(x0, x1, y) = {
  draw.line(P(x0, y), P(x1 - 6, y), stroke: st(c-dk, 5pt))
  draw.line(P(x1 - 14, y - 8), P(x1, y), P(x1 - 14, y + 8), close: true, fill: c-dk, stroke: none)
}
// 深红边框
#let dbox(x0, y0, x1, y1) = {
  rect(x0, y0, x1, y1, fill: none, stroke: st(c-dk, 1.6pt))
}
// 细括号箭线（灰色）
#let barrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: st(c-gray, 1pt), mark: (end: "stealth", scale: 0.55, fill: c-gray))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左侧主括号 ----------------
  draw.line(P(167, 42), P(167, 385), stroke: st(c-gray, 1pt))
  draw.line(P(167, 52), P(202, 52), stroke: st(c-gray, 1pt), mark: (end: "stealth", scale: 0.55, fill: c-gray))
  draw.line(P(167, 178), P(202, 178), stroke: st(c-gray, 1pt), mark: (end: "stealth", scale: 0.55, fill: c-gray))
  draw.line(P(167, 292), P(202, 292), stroke: st(c-gray, 1pt), mark: (end: "stealth", scale: 0.55, fill: c-gray))
  draw.line(P(167, 385), P(202, 385), stroke: st(c-gray, 1pt), mark: (end: "stealth", scale: 0.55, fill: c-gray))
  txt(80, 88, [存活羔羊], size: 7.6pt, anchor: "east")
  txt(80, 110, [出生时], size: 7.6pt, anchor: "east")
  txt(70, 290, [无羔羊], size: 7.6pt, anchor: "east")
  txt(70, 312, [出生时], size: 7.6pt, anchor: "east")

  // ---------------- 上两支：死亡 ----------------
  txt(208, 52, [7 日后死亡], size: 7.6pt, anchor: "west")
  thick(385, 520, 52)
  dbox(525, 38, 850, 68)
  txt(688, 53, [出生后死亡的各种原因], size: 7.4pt)
  txt(208, 178, [7 日前死亡], size: 7.6pt, anchor: "west")
  thick(395, 520, 178)
  dbox(522, 160, 840, 192)
  txt(681, 176, [围产期死亡的各种原因], size: 7.4pt)

  // ---------------- 中支：妊娠检查 ----------------
  txt(208, 286, [有胎], size: 7.6pt, anchor: "west")
  txt(208, 310, [妊娠检查], size: 7.6pt, anchor: "west")
  thick(400, 520, 292)
  dbox(525, 278, 655, 308)
  txt(590, 293, [流产], size: 7.6pt)
  txt(215, 385, [无胎], size: 7.6pt, anchor: "west")
  txt(215, 410, [妊娠检查], size: 7.6pt, anchor: "west")

  // ---------------- 配种/未配种分支 ----------------
  draw.line(P(380, 322), P(380, 480), stroke: st(c-gray, 1pt))
  barrow(380, 410, 322)
  txt(402, 322, [已配种母羊], size: 7.6pt, anchor: "west")
  barrow(380, 410, 480)
  txt(402, 480, [未配种母羊], size: 7.6pt, anchor: "west")

  // Ewes mated 分支
  draw.line(P(555, 350), P(555, 445), stroke: st(c-gray, 1pt))
  barrow(555, 580, 350)
  txt(592, 350, [公羊健壮], size: 7.6pt, anchor: "west")
  barrow(555, 580, 445)
  txt(592, 445, [公羊不健壮], size: 7.6pt, anchor: "west")
  thick(700, 748, 350)
  dbox(752, 336, 935, 366)
  txt(843, 351, [母羊不育], size: 7.4pt)
  thick(755, 798, 445)
  dbox(800, 432, 935, 458)
  txt(868, 445, [公羊不育], size: 7.4pt)

  // Ewes not mated 分支
  draw.line(P(555, 485), P(555, 550), stroke: st(c-gray, 1pt))
  barrow(555, 582, 485)
  txt(592, 485, [公羊正常], size: 7.6pt, anchor: "west")
  barrow(555, 582, 550)
  txt(592, 550, [公羊异常], size: 7.6pt, anchor: "west")
  thick(705, 750, 485)
  dbox(780, 468, 930, 520)
  txt(855, 485, [母羊乏情、], size: 7.4pt)
  txt(855, 505, [公羊不足], size: 7.4pt)
  thick(765, 798, 550)
  dbox(790, 540, 930, 575)
  txt(860, 550, [公羊配种失败], size: 7.4pt)
  txt(860, 568, [], size: 7.4pt)
})
