// 图 3.26 —— 混合后的单倍型：A. 某个体的 22 条染色体祖源片段 B. 全基因组非洲祖源比例分布
// 原图 1568×562
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 562
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.1pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#222222")
  let afr = rgb("#e8705a")
  let eur = rgb("#5a6a9a")
  txt(8, 22, "A", size: 12.7pt, weight: "bold", anchor: "west")
  txt(35, 22, "一个个体的祖源片段", size: 11.1pt, anchor: "west")
  txt(840, 22, "B", size: 12.7pt, weight: "bold", anchor: "west")
  txt(865, 22, "非洲祖源比例分布", size: 11.1pt, anchor: "west")
  // A 面板：22 条染色体横条
  let ox = 120
  let oy = 470
  let pw = 590
  for c in range(22) {
    let y = 70 + c * 18
    let len = (c + 1) / 22.0
    let wfull = (90 + 190 * (1 - calc.pow(1 - len, 1.2)))
    // 确定性切分：若干片段
    let nseg = 2 + calc.rem(c * 7, 5)
    let x = ox
    for s in range(nseg) {
      let frac = 0.1 + calc.rem(c * 37 + s * 53, 23) / 23.0 * 0.5
      let segw = wfull * (if s == nseg - 1 { (wfull - (x - ox)) / wfull } else { frac })
      if s == nseg - 1 { segw = ox + wfull - x }
      let isafr = calc.rem(c * 3 + s * 5, 7) != 0
      rect(x, y, x + segw, y + 11, fill: if isafr { afr } else { eur }, stroke: none)
      x += segw
      if x >= ox + wfull - 1 { break }
    }
    txt(ox - 10, y + 9, str(c + 1), size: 7.1pt, anchor: "east")
  }
  txt(40, 270, "染色体", size: 9.5pt, angle: 90deg)
  // x 轴
  ln((ox, oy + 5), (ox + pw, oy + 5), stroke: st(o, 1pt))
  for i in range(6) {
    let x = ox + i / 5 * pw
    ln((x, oy + 5), (x, oy + 11), stroke: st(o, 1pt))
    txt(x, oy + 26, str(i * 60), size: 7.9pt)
  }
  txt(ox + pw / 2, oy + 44, "遗传位置（cM）", size: 8.7pt)
  // 图例
  rect(530, 380, 560, 392, fill: afr, stroke: none); txt(566, 388, "非洲", size: 7.9pt, anchor: "west")
  rect(640, 380, 670, 392, fill: eur, stroke: none); txt(676, 388, "欧洲", size: 7.9pt, anchor: "west")
  // B 直方图
  let bx = 900
  let by = 470
  let bw = 640
  let bh = 360
  ln((bx, 80), (bx, by), stroke: st(o, 1pt))
  ln((bx, by), (bx + bw, by), stroke: st(o, 1pt))
  for (i, lab) in ("0.00", "0.25", "0.50", "0.75", "1.00").enumerate() {
    let x = bx + i / 4 * bw
    ln((x, by), (x, by + 6), stroke: st(o, 1pt))
    txt(x, by + 22, lab, size: 7.9pt)
  }
  for (i, lab) in ("0", "10", "20").enumerate() {
    let y = by - i / 20 * bh
    ln((bx, y), (bx - 6, y), stroke: st(o, 1pt))
    txt(bx - 12, y, lab, size: 7.9pt, anchor: "east")
  }
  txt(870, 260, "计数", size: 8.7pt, angle: 90deg)
  txt(bx + bw / 2, by + 44, "全基因组非洲祖源比例", size: 8.7pt)
  // 柱（近似正态，均值 .82，sd .1）
  let nb = 34
  for i in range(nb) {
    let xv = 0.1 + i * (0.9 / (nb - 1))
    let cnt = 28 * calc.exp(-calc.pow((xv - 0.82) / 0.12, 2) / 2)
    if cnt > 0.5 {
      let x = bx + xv * bw
      rect(x, by - cnt / 20 * bh, x + bw / nb * 0.8, by, fill: afr, stroke: none)
    }
  }
})
