// =====================================================================
// 图 5.1 —— 弛豫过程的色散与吸收：(a) 归一化衰减 (2c₀α/m)τ_r；(b) 声速 c₁(ω)
// 原图：figures/fig_5.1.png（1044×356 px）
//   两幅均为半对数坐标：横轴 ωτ_r（10⁻²–10²）
//   (a) 纵轴跨 5 个量级（10⁻⁴–10¹）；(b) 纵轴标注 c₀（低频）与 c∞（高频）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1044
#let H = 356
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.6pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// (a) 框：x∈[88,520]，y∈[10,290]；x: ωτ_r∈[1e-2,1e2] 对数；y∈[1e-4,1e1] 对数
#let ax(s) = 88 + (520 - 88) * (calc.log(s, base: 10) + 2) / 4
#let ay(v) = 290 - (290 - 10) * (calc.log(v, base: 10) + 4) / 5

// (b) 框：x∈[590,1035]，y∈[14,296]；x 对数；y 归一化 0–1
#let bx(s) = 590 + (1035 - 590) * (calc.log(s, base: 10) + 2) / 4
#let by(v) = 296 - (296 - 14) * v

// 衰减函数（近似）：低频线性上升、高频饱和于 1
#let atten(s) = 1 / (1 + calc.pow(2.5 / s, 1.8))
// 声速色散函数：频率升高从 c₀ 过渡到 c∞
#let cdisp(s) = 1 / (1 + calc.pow(1.5 / s, 3.0))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.rect(P(88, 10), P(520, 290), stroke: 1.1pt)
  // 横轴对数刻度标注
  for (lab, s) in (([10#super[-2]], 1e-2), ([10#super[-1]], 1e-1), ("1", 1), ([10#super[1]], 10), ([10#super[2]], 100)) {
    draw.line(P(ax(s), 290), P(ax(s), 298), stroke: 1pt)
    draw.content(P(ax(s), 315), text(size: 9pt)[#lab], anchor: "center")
  }
  // 纵轴对数刻度标注
  for (lab, v) in (([10#super[-4]], 1e-4), ([10#super[-3]], 1e-3), ([10#super[-2]], 1e-2), ([10#super[-1]], 1e-1), ("1", 1), ([10#super[1]], 10)) {
    draw.line(P(88, ay(v)), P(80, ay(v)), stroke: 1pt)
    draw.content(P(75, ay(v)), text(size: 9pt)[#lab], anchor: "east")
  }
  // 曲线
  let pa = ()
  for i in range(0, 241) {
    let lg = -2 + 4 * i / 240
    let s = calc.pow(10, lg)
    pa.push((ax(s), ay(atten(s))))
  }
  pline(pa, stroke: 1.7pt)
  // 轴标题
  draw.content(P(304, 338), text(size: 10pt)[ωt#sub[r]], anchor: "center")
  draw.content(P(34, 150), rotate(-90deg, reflow: true, text(size: 10pt)[$(2c_0 alpha slash m) tau_r (omega)$]), anchor: "center")
  draw.content(P(120, 40), text(size: 10pt)[(a)], anchor: "center")
  draw.content(P(178, 150), text(size: 10pt)[10#super[0]], anchor: "center")

  // ================= (b) =================
  draw.rect(P(590, 14), P(1035, 296), stroke: 1.1pt)
  for (lab, s) in (([10#super[-2]], 1e-2), ([10#super[-1]], 1e-1), ("1", 1), ([10#super[1]], 10), ([10#super[2]], 100)) {
    draw.line(P(bx(s), 296), P(bx(s), 304), stroke: 1pt)
    draw.content(P(bx(s), 321), text(size: 9pt)[#lab], anchor: "center")
  }
  // 纵轴 c0 / c∞ 标注（中间短刻度）
  draw.line(P(590, by(0)), P(582, by(0)), stroke: 1pt)
  draw.line(P(590, by(1)), P(582, by(1)), stroke: 1pt)
  draw.content(P(572, by(0)), text(size: 10pt)[c#sub[0]], anchor: "east")
  draw.content(P(572, by(1)), text(size: 10pt)[c#sub[∞]], anchor: "east")
  let pb = ()
  for i in range(0, 241) {
    let lg = -2 + 4 * i / 240
    let s = calc.pow(10, lg)
    pb.push((bx(s), by(cdisp(s))))
  }
  pline(pb, stroke: 1.7pt)
  draw.content(P(808, 344), text(size: 10pt)[ωt#sub[r]], anchor: "center")
  draw.content(P(630, 42), text(size: 10pt)[(b)], anchor: "center")
  draw.content(P(612, 105), text(size: 10pt)[$c_1 (omega)$], anchor: "center")
})
