// 图 3.18 —— 测试染色体在单倍型面板中的拷贝路径（5 条染色体，不同颜色路径）
// 原图 1568×582 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 582
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#7a6ae0")
  let red = rgb("#f08070")
  let grn = rgb("#8ae070")
  let w = 5pt
  let hd = ("Segoe Print", "Comic Sans MS")
  txt(480, 40, "测试染色体", size: 10.5pt, font: hd)
  curve(((480, 70), (400, 100), (360, 120)), stroke: st(o, 5pt), mark: (end: "stealth", scale: 0.8, fill: o))
  // 五个面板，每个 16 条单倍型线
  let cols = (blue, red, blue, grn, red)
  let names = (blue, red, blue, grn, red)
  for p in range(5) {
    let ox = 80 + p * 305
    // 顶条
    rect(ox, 130, ox + 280, 150, fill: names.at(p), stroke: none)
    arr((ox + 140, 160), (ox + 140, 200), col: names.at(p), t: 5pt, scale: 0.7)
    // 面板线
    for j in range(16) {
      ln((ox, 230 + j * 18), (ox + 270, 230 + j * 18), stroke: st(o, 3pt))
    }
  }
  // 拷贝路径（折线），5 面板各自形状
  // P1 蓝色
  pl(((80, 230), (130, 230), (130, 284), (190, 284), (190, 266), (240, 266), (240, 302), (280, 302), (280, 320), (340, 320)), stroke: st(blue, 24pt))
  // P2 红色
  pl(((385, 320), (470, 320), (470, 356), (540, 356), (540, 284), (580, 284), (580, 374), (660, 374)), stroke: st(red, 24pt))
  // P3 蓝色
  pl(((690, 338), (760, 338), (760, 284), (880, 284), (880, 302), (940, 302), (940, 266), (970, 266)), stroke: st(blue, 24pt))
  // P4 绿色
  pl(((995, 500), (1070, 500), (1070, 338), (1130, 338), (1130, 410), (1190, 410), (1190, 446), (1250, 446), (1250, 392), (1295, 392)), stroke: st(grn, 24pt))
  // P5 红色
  pl(((1300, 446), (1400, 446), (1400, 356), (1440, 356), (1440, 392), (1500, 392), (1500, 356), (1540, 356), (1540, 446), (1580, 446)), stroke: st(red, 24pt))
  // 左侧行号 1 2 3
  txt(40, 310, "1", size: 12.1pt, fill: blue)
  txt(40, 340, "2", size: 12.1pt, fill: red)
  txt(40, 480, "3", size: 12.1pt, fill: grn)
  // 左侧括号
  ln((60, 230), (60, 370), stroke: st(blue, 5pt)); ln((60, 380), (60, 440), stroke: st(red, 5pt)); ln((60, 450), (60, 510), stroke: st(grn, 5pt))
  // 底部标注
  curve(((210, 540), (250, 530), (290, 515)), stroke: st(o, 5pt), mark: (end: "stealth", scale: 0.8, fill: o))
  txt(310, 520, "单倍型面板", size: 10.5pt, font: hd)
  curve(((1010, 540), (1030, 520), (1050, 510)), stroke: st(o, 5pt), mark: (end: "stealth", scale: 0.8, fill: o))
  txt(1060, 520, "复制路径", size: 10.5pt, font: hd)
})
