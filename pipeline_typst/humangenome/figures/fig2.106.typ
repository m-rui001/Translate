// 图 2.109/2.106 —— 作者手绘：四种选择模式下的适合度与等位基因频率随时间变化
// 原图 608×1568
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 608
#let H = 1568
#let wcm = 9.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#e0503a")
  let bl = rgb("#3a3ad0")
  let o = rgb("#111111")
  let hd = 20.4pt
  // 顶栏标题
  txt(90, 22, "适合度", size: hd, fill: red, weight: "bold")
  txt(375, 22, "频率", size: hd, fill: red, weight: "bold")
  // 面板助手：左右两个坐标轴 + 散点/曲线绘制函数
  let axes(y0) = {
    ln((10, y0), (10, y0 + 230), stroke: st(o, 6pt))
    ln((10, y0 + 230), (240, y0 + 230), stroke: st(o, 6pt))
    ln((340, y0), (340, y0 + 230), stroke: st(o, 6pt))
    ln((340, y0 + 230), (570, y0 + 230), stroke: st(o, 6pt))
  }
  let rowtitle(y, t) = txt(60, y, t, size: 7.9pt, fill: bl, weight: "bold", anchor: "west")
  // A 正向选择
  rowtitle(110, "A. POSITIVE SELECTION")
  axes(140)
  circle(40, 330, 9, fill: o, stroke: none)
  circle(128, 300, 9, fill: o, stroke: none)
  circle(218, 258, 9, fill: o, stroke: none)
  curve(((365, 355), (380, 350), (400, 345), (420, 335), (435, 315), (445, 290), (455, 260), (470, 235), (495, 215), (520, 200), (545, 188)), stroke: st(bl, 5pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  // B 负向选择
  rowtitle(430, "B. NEGATIVE SELECTION")
  axes(460)
  circle(38, 480, 9, fill: o, stroke: none)
  circle(130, 515, 9, fill: o, stroke: none)
  circle(218, 550, 9, fill: o, stroke: none)
  curve(((360, 495), (370, 520), (380, 545), (395, 575), (415, 600), (440, 625), (470, 645), (500, 662), (530, 678)), stroke: st(bl, 5pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  curve(((360, 610), (380, 625), (405, 640), (435, 655), (465, 667), (490, 672)), stroke: st(bl, 5pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  // C 平衡选择
  rowtitle(750, "C. BALANCING SELECTION")
  axes(780)
  circle(38, 870, 9, fill: o, stroke: none)
  circle(128, 815, 9, fill: o, stroke: none)
  circle(218, 895, 9, fill: o, stroke: none)
  ln((350, 882), (570, 882), stroke: st(bl, 2pt), dash: "dashed")
  curve(((355, 800), (370, 830), (390, 855), (415, 870), (445, 878), (475, 882), (505, 880), (530, 878), (548, 876)), stroke: st(bl, 5pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  curve(((360, 935), (390, 920), (425, 905), (455, 892), (485, 884), (520, 880)), stroke: st(bl, 5pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  // D 分裂/稳定选择
  rowtitle(1065, "D. DISRUPTIVE / STABILIZING")
  axes(1095)
  circle(38, 1140, 9, fill: o, stroke: none)
  circle(128, 1245, 9, fill: o, stroke: none)
  circle(218, 1140, 9, fill: o, stroke: none)
  ln((350, 1205), (565, 1205), stroke: st(bl, 2pt), dash: "dashed")
  curve(((355, 1212), (380, 1205), (410, 1190), (440, 1160), (470, 1130), (500, 1112), (530, 1105)), stroke: st(bl, 5pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  curve(((355, 1218), (380, 1225), (410, 1235), (440, 1255), (470, 1285), (500, 1310), (530, 1325)), stroke: st(bl, 5pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  // 底部轴标签
  txt(62, 1355, "AA", size: 8.2pt, fill: red)
  txt(135, 1355, "Aa", size: 8.2pt, fill: red)
  txt(205, 1355, "aa", size: 8.2pt, fill: red)
  txt(380, 1355, "时间", size: 8.2pt, fill: red)
  txt(300, 1490, ".", size: 6.5pt)
})
