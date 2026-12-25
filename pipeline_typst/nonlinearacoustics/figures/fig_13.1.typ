// =====================================================================
// 图 13.1 —— (a) 谐波振幅平方 N_n S 随归一化距离 √2 x/x̄ 的变化
//           (b) 2–7 次谐波声压级随传播距离的衰减（理论实线和实验方框）
// 原图：figures/fig_13.1.png（964×567 px）
//   (a) 纵轴 N_n S · 10²（0–14），横轴 √2 x/x̄（0–2）；n=2、n=3 各 3 条虚线（Γ=10,100,1000）
//   (b) 纵轴声压级（dB，各组带偏移标注），横轴 Distance (m)（0–50）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 964
#let H = 567
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// (a) 框：x∈[0,2] → px 65..545；y∈[0,14] → px 520..22
#let AX(x) = 65 + (545 - 65) * x / 2
#let AY(v) = 520 - (520 - 22) * v / 14
// (b) 框：x∈[0,50] → px 635..960；y 按各谐波分组偏移（使用 0..130 统一像素映射）
#let BX(d) = 635 + (960 - 635) * d / 50
#let BY(v) = 520 - (520 - 20) * (v - 50) / 90

// (a) 谐波曲线：n=2 三条（Γ=10,100,1000），n=3 三条
#let an2(x, k) = {
  // k=0: Γ=1000（最高、峰最靠右），k=1: Γ=100，k=2: Γ=10
  let peak = 12.6 - 1.3 * k
  let xp = 1.32 - 0.16 * k
  let w = 0.75 - 0.12 * k
  if x < xp { peak * calc.pow(x / xp, 2.3) } else { peak * calc.exp(-calc.pow((x - xp) / w, 2)) }
}
#let an3(x, k) = {
  let peak = 4.95 - 1.15 * k
  let xp = 1.32 - 0.05 * k
  let w = 0.72
  if x < xp { peak * calc.pow(x / xp, 2.7) } else { peak * calc.exp(-calc.pow((x - xp) / w, 2)) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.rect(P(65, 22), P(545, 520), stroke: 1.3pt)
  for i in range(0, 15) {
    let v = i
    draw.line(P(65, AY(v)), P(55, AY(v)), stroke: 0.9pt)
    draw.content(P(51, AY(v)), text(size: 9pt)[#v], anchor: "east")
  }
  draw.content(P(34, 250), rotate(-90deg, reflow: true, text(size: 10.5pt, weight: "bold")[N#sub[n]S·10#super[2]]), anchor: "center")
  for (lab, x) in (("0", 0), ("1", 1), ("2", 2)) {
    draw.line(P(AX(x), 520), P(AX(x), 532), stroke: 1pt)
    draw.content(P(AX(x), 550), text(size: 10pt)[#lab], anchor: "center")
  }
  draw.content(P(300, 585), text(size: 10.5pt)[√2 x/x̄], anchor: "center")
  draw.content(P(110, 58), text(size: 12pt)[(a)], anchor: "center")

  // n=2 三条虚线
  for k in range(0, 3) {
    let pts = ()
    for i in range(0, 241) {
      let x = 2 * i / 240
      pts.push((AX(x), AY(an2(x, k))))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.5pt, dash: (8pt, 5pt)))
  }
  // n=3 三条虚线
  for k in range(0, 3) {
    let pts = ()
    for i in range(0, 241) {
      let x = 2 * i / 240
      pts.push((AX(x), AY(an3(x, k))))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.5pt, dash: (8pt, 5pt)))
  }
  // 标签 n=2, n=3
  draw.content(P(475, 230), text(size: 10.5pt)[n=2], anchor: "center")
  draw.content(P(475, 350), text(size: 10.5pt)[n=3], anchor: "center")
  // Γ 标注
  draw.content(P(385, 125), text(size: 10pt)[√2 Γ = 100], anchor: "west")
  draw.line(P(340, 135), P(330, 170), stroke: 1pt)
  draw.content(P(400, 225), text(size: 10.5pt)[100], anchor: "center")
  draw.line(P(360, 232), P(320, 220), stroke: 1pt)
  draw.content(P(400, 300), text(size: 10.5pt)[10], anchor: "center")
  draw.line(P(360, 305), P(320, 285), stroke: 1pt)
  draw.content(P(405, 420), text(size: 10.5pt)[100], anchor: "center")
  draw.line(P(360, 420), P(305, 400), stroke: 1pt)
  draw.content(P(405, 490), text(size: 10.5pt)[10], anchor: "center")
  draw.line(P(360, 492), P(330, 470), stroke: 1pt)

  // ================= (b) =================
  draw.rect(P(635, 20), P(960, 520), stroke: 1.3pt)
  draw.content(P(655, 42), text(size: 12pt)[(b)], anchor: "west")
  // 横轴 0..50
  for i in range(0, 6) {
    let d = i * 10
    draw.line(P(BX(d), 520), P(BX(d), 530), stroke: 1pt)
    draw.content(P(BX(d), 548), text(size: 9pt)[#d], anchor: "center")
  }
  draw.content(P(797, 580), text(size: 10.5pt)[距离（m）], anchor: "center")
  // 纵轴：显示分组刻度（画 7 个偏移刻度带）
  let bands = ((122, "2 次", 86), (106, "3 次", 144), (96, "4 次", 206), (88, "5 次", 262), (84, "6 次", 320), (74, "7 次", 378))
  for (base, name, dy) in bands {
    draw.content(P(742, dy), text(size: 9pt)[#name], anchor: "center")
    // 刻度小标（原图每 5 dB 一个刻度，这里示意 10 dB 主刻度）
    for j in range(0, 8) {
      let yv = base - 20 + j * 5
      draw.line(P(635, BY(yv)), P(644, BY(yv)), stroke: 0.8pt)
    }
  }
  draw.content(P(600, 270), rotate(-90deg, reflow: true, text(size: 9.5pt)[Sound pressure level (dB relative to 2×10#super[-5] N/m#super[2])]), anchor: "center")

  // 各阶理论曲线与实验方框
  for (k, band) in bands.enumerate() {
    let base = band.at(0)
    let curve = ()
    let peak = base + 2
    for i in range(0, 181) {
      let d = 50 * i / 180
      // 在 d≈12 处达峰，随后缓慢下降，远处下降加快
      let v = peak - 0.35 * d - 7 * calc.pow(calc.max(d - 12, 0) / 25, 1.6) + 3 * calc.exp(-calc.pow((d - 15) / 9, 2))
      curve.push((BX(d), BY(v)))
    }
    draw.line(..curve.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
    // 实验方框
    for j in range(0, 9) {
      let d = 2 + j * 5.4
      let v = peak - 0.35 * d - 7 * calc.pow(calc.max(d - 12, 0) / 25, 1.6) + 3 * calc.exp(-calc.pow((d - 15) / 9, 2)) + 2.2 * calc.sin(j * 2.3 + k)
      let x = BX(d)
      let y = BY(v)
      draw.rect(P(x - 3.0, y - 3.0), P(x + 3.0, y + 3.0), fill: white, stroke: 1.1pt)
    }
  }
})
