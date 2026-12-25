// 图 2.80 —— 选择后基因型频率：AA/Aa/aa 的频率、适应度与选择后频率
// 原图 3971×1293，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3971
#let H = 1293
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let hd = 11.5pt
  txt(20, 90, "基因型", size: hd, anchor: "west"); ln((10, 140), (480, 140), stroke: st(o, 9pt))
  txt(690, 90, "频率", size: hd, anchor: "west"); ln((680, 140), (1260, 140), stroke: st(o, 9pt))
  txt(1420, 90, "适合度", size: hd, anchor: "west"); ln((1410, 140), (1910, 140), stroke: st(o, 9pt))
  txt(2700, 90, "频率", size: hd, anchor: "west"); ln((2690, 140), (3320, 140), stroke: st(o, 9pt))
  txt(3380, 30, "选择后", size: 7.9pt); txt(3350, 100, "选择", size: 7.9pt)
  // 括号
  curve(((3350, 20), (3330, 90), (3340, 160)), stroke: st(o, 5pt))
  curve(((3840, 20), (3860, 90), (3850, 160)), stroke: st(o, 5pt))
  // 行标签
  for (y, lab) in ((280, "AA"), (480, "Aa"), (690, "aa")) {
    txt(160, y, lab, size: hd)
  }
  // 频率列
  txt(850, 270, "$q^2$", size: 12.2pt)
  txt(850, 480, "$2 p q$", size: 12.2pt)
  txt(850, 690, "$p^2$", size: 12.2pt)
  // 绿点簇
  for (x, y) in ((1110, 220), (1160, 210), (1200, 230), (1120, 260), (1160, 270), (1190, 255)) {
    circle(x, y, 12, fill: rgb("#5fe06a"), stroke: none)
  }
  // 浅蓝点
  for (x, y) in ((1080, 420), (1120, 430), (1160, 420), (1200, 440), (1090, 470), (1140, 480), (1180, 470), (1220, 480), (1150, 510), (1200, 515)) {
    circle(x, y, 12, fill: rgb("#8fe8c8"), stroke: st(rgb("#8fe8c8"), 0.1pt))
  }
  // 深蓝点
  for (x, y) in ((1080, 690), (1110, 710), (1080, 750), (1120, 760), (1150, 700), (1170, 730), (1140, 790), (1080, 800), (1130, 820)) {
    circle(x + 60, y - 40, 12, fill: rgb("#2f7fd0"), stroke: none)
  }
  // 适应度
  txt(1550, 280, "1", size: 12.2pt)
  txt(1550, 480, "$1 + h s$", size: 12.2pt)
  txt(1550, 690, "$1 + s$", size: 12.2pt)
  // 箭头
  arr((2050, 520), (2550, 520), col: o, t: 9pt, scale: 1.2)
  txt(2130, 620, "选择", size: 9.6pt)
  // 选择后频率
  txt(2750, 280, "$q^2 (1) slash macron(w)$", size: 11.3pt)
  txt(2740, 480, "$2 p q (1 + h s) slash macron(w)$", size: 11.3pt)
  txt(2760, 690, "$p^2 (1 + s) slash macron(w)$", size: 11.3pt)
  // 右侧点簇
  for (x, y) in ((3510, 220), (3550, 205), (3590, 225), (3520, 260), (3560, 265), (3600, 250)) {
    circle(x, y, 12, fill: rgb("#5fe06a"), stroke: none)
  }
  for (x, y) in ((3460, 420), (3520, 430), (3580, 420), (3480, 470), (3530, 480), (3590, 475), (3560, 510), (3500, 505)) {
    circle(x, y, 12, fill: rgb("#8fe8c8"), stroke: none)
  }
  circle(3570, 690, 12, fill: rgb("#2f7fd0"), stroke: none)
  // 底部公式
  txt(2800, 900, "其中", size: 9.6pt)
  txt(2740, 1090, "$macron(w) = q^2 + 2 p q (1 + h s) + p^2 (1 + s)$", size: 12.7pt)
})
