// =====================================================================
// 图 4.25 —— 分次照射间隔时间与存活分数变化（修复、再分布与再增殖）
// 原图：pipeline_typst/radiobiology/figures/fig_4.25.png（617×375 px）
// 蓝线示意：先因 SLD 修复上升至平台（非周期细胞）→ 周期细胞再分布
// 产生凹陷 → 回到平台 → 长时间间隔后再增殖使存活上升。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 617
#set page(width: W * 1cm, height: 375 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(30, 75, 160)

#context canvas({
  draw.rect(P(0, 0), P(617, 375), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(48, 330), P(48, 20), stroke: 1.8pt + black)
  draw.line(P(48, 330), P(600, 330), stroke: 1.8pt + black)
  for k in range(6) {
    let t = 2 + k * 2
    let x = 48 + t / 17 * 545
    draw.line(P(x, 330), P(x, 340), stroke: 1.6pt + black)
    draw.content(P(x, 352), text(size: 9pt)[#t], anchor: "center")
  }
  draw.content(P(250, 368), text(size: 10pt)[两次分次剂量间隔（h）], anchor: "center")
  draw.content(P(16, 175), rotate(-90deg, reflow: true, text(size: 10pt)[存活分数]), anchor: "center")

  // ---------- 蓝色曲线：两段平台 + 中间凹陷 + 后段上升 ----------
  // 用平滑折线分段绘制
  // 1) 0 → 2.4 h 上升至平台
  let p1 = ()
  for i in range(21) {
    let t = i / 20 * 2.4
    let x = 48 + t / 17 * 545
    let y = 330 - 165 * (1 - calc.exp(-1.8 * t / 1.0)) / (1 - calc.exp(-1.8 * 2.4))
    p1.push(P(x, y))
  }
  draw.line(..p1, stroke: 2.6pt + c-blue)
  // 2) 平台到 2.5 h
  draw.line(P(48 + 2.4 / 17 * 545, 165), P(48 + 2.6 / 17 * 545, 165), stroke: 2.6pt + c-blue)
  // 3) 2.6 → 9.6 h 凹陷（cos 形谷底）
  let p2 = ()
  for i in range(31) {
    let t = 2.6 + i / 30 * 7.0
    let uu = (t - 2.6) / 7.0
    let dip = (1 - calc.cos(uu * 2 * calc.pi)) / 2
    let y = 165 + 80 * dip
    p2.push(P(48 + t / 17 * 545, y))
  }
  draw.line(..p2, stroke: 2.6pt + c-blue)
  // 4) 平台 9.6 → 10.6，断开标记
  draw.line(P(48 + 9.6 / 17 * 545, 165), P(48 + 10.5 / 17 * 545, 165), stroke: 2.6pt + c-blue)
  draw.line(P(48 + 10.65 / 17 * 545, 165), P(48 + 11.0 / 17 * 545, 165), stroke: 2.6pt + c-blue)
  // 断开符号（两条竖线）
  draw.line(P(48 + 10.75 / 17 * 545, 130), P(48 + 10.75 / 17 * 545, 200), stroke: 1.8pt + black)
  draw.line(P(48 + 10.92 / 17 * 545, 130), P(48 + 10.92 / 17 * 545, 200), stroke: 1.8pt + black)
  // 5) 11 → 16.5 h 再增殖上升
  let p3 = ()
  for i in range(21) {
    let t = 11 + i / 20 * 5.5
    let uu = (t - 11) / 5.5
    let y = 165 - 130 * uu * uu
    p3.push(P(48 + t / 17 * 545, y))
  }
  draw.line(..p3, stroke: 2.6pt + c-blue)

  // ---------- 虚线：非周期细胞的平台 ----------
  draw.line(P(48 + 0.3 / 17 * 545, 165), P(48 + 11.2 / 17 * 545, 165), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))

  // ---------- 文字标注 ----------
  draw.content(P(125, 85), text(size: 9.5pt)[若细胞为非周期细胞], anchor: "center")
  draw.line(P(195, 100), P(222, 155), stroke: 1.2pt + black)
  draw.line(P(222, 155), P(212, 146), stroke: 1.2pt + black)
  draw.line(P(222, 155), P(210, 154), stroke: 1.2pt + black)

  draw.content(P(90, 250), rotate(-90deg, reflow: true, text(size: 9pt)[亚致死损伤修复]), anchor: "center")
  draw.content(P(95, 235), rotate(-90deg, reflow: true, text(size: 9pt)[（肩区）]), anchor: "center")

  draw.content(P(210, 276), text(size: 9.5pt)[再分布], anchor: "center")
  draw.content(P(210, 296), text(size: 9.5pt)[（周期细胞）], anchor: "center")

  draw.content(P(510, 240), text(size: 9.5pt)[增殖], anchor: "center")
  draw.line(P(480, 225), P(545, 150), stroke: 1.2pt + black)
  draw.line(P(545, 150), P(535, 156), stroke: 1.2pt + black)
  draw.line(P(545, 150), P(535, 165), stroke: 1.2pt + black)

})
