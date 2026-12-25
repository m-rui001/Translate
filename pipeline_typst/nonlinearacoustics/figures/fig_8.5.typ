// =====================================================================
// 图 8.5 —— (a) 不同模式声压幅值随 z/z₀ 的轴向分布（双对数）
//           (b) 各次谐波声压级随横向距离的分布
// 原图：figures/fig_8.5.png（1048×444 px）
//   (a) 纵轴 p [kPa]（0.1–1000），横轴 z/z₀（0–1.7）；虚线 theory，实线 experiment
//   (b) 纵轴 Level（dB re 1 μPa，105–225），横轴 transverse distance (mm)（0–120）
//       n=1..4 四组曲线（方块/空心/实心/空心），粗实线 theory
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1048
#let H = 444
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// (a) 框：x∈[0,1.7] → px 85..525；log10 p∈[-1,3] → px 380..22
#let AX(z) = 85 + (525 - 85) * z / 1.7
#let AY(lp) = 380 - (380 - 22) * (lp + 1) / 4
// (b) 框：x∈[0,120] → px 610..1030；level∈[105,225] → px 380..22
#let BX(d) = 610 + (1030 - 610) * d / 120
#let BY(v) = 380 - (380 - 22) * (v - 105) / 120

// (a) 四条轴向曲线（对数域 y）：低场 → 上升 → 平台缓降
#let axcurve(k, z) = {
  // k=0 最高（~300 kPa），k=3 最低（~30 kPa）
  let plateau = 2.48 - 0.28 * k
  let rise = -1.0 + (4.8 - 0.25 * k) * z
  let lp = calc.min(rise, plateau) - 0.05 * calc.max(z - 0.4, 0)
  // 近场振荡（z<0.35）
  if z < 0.36 { lp = lp + 0.35 * calc.sin(38 * z + k) * calc.exp(-6 * z) }
  lp
}

// (b) 各阶曲线：随距离振荡下降；k=0 n=1 最高
#let bycurve(k, d) = {
  let base = 208 - 18 * k
  // 整体下降
  let dec = 0.10 * d
  // 周期性振荡与在 ~52 mm 处的主零陷
  let osc = (5 + 2 * k) * calc.sin(calc.pi * d / 38 + 0.7 * k) * (0.5 + 0.5 * calc.cos(calc.pi * d / 76))
  let dip = -(22 - 4 * k) * calc.exp(-calc.pow((d - 52) / 5.5, 2)) - (8 - 2 * k) * calc.exp(-calc.pow((d - 88) / 6, 2))
  base - dec + osc + dip
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.rect(P(85, 22), P(525, 380), stroke: 1.3pt)
  // x 刻度 0, 0.5, 1.0, 1.5
  for (lab, z) in (("0", 0), ("0.5", 0.5), ("1.0", 1), ("1.5", 1.5)) {
    draw.line(P(AX(z), 380), P(AX(z), 392), stroke: 1pt)
    draw.content(P(AX(z), 410), text(size: 9pt)[#lab], anchor: "center")
  }
  draw.content(P(305, 440), text(size: 10pt)[z/z#sub[0]], anchor: "center")
  // y 对数刻度 0.1,1,10,100,1000
  for (lab, lp) in (("0.1", -1), ("1", 0), ("10", 1), ("100", 2), ("1000", 3)) {
    draw.line(P(85, AY(lp)), P(73, AY(lp)), stroke: 1pt)
    draw.content(P(67, AY(lp)), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.content(P(26, 200), rotate(-90deg, reflow: true, text(size: 10pt)[p [kPa]]), anchor: "center")
  draw.content(P(490, 40), text(size: 11pt)[(a)], anchor: "center")

  // 曲线（theory 虚线 + experiment 实线），4 组
  for k in range(0, 4) {
    let th = ()
    let ex = ()
    for i in range(0, 241) {
      let z = 1.7 * i / 240
      th.push((AX(z), AY(axcurve(k, z) + 0.03)))
      ex.push((AX(z), AY(axcurve(k, z) - 0.04)))
    }
    draw.line(..th.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.3pt, dash: (6pt, 4pt)))
    draw.line(..ex.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt)
  }
  // 图例
  draw.line(P(330, 300), P(365, 300), stroke: (paint: black, thickness: 1.3pt, dash: (6pt, 4pt)))
  draw.content(P(372, 300), text(size: 9.5pt)[理论], anchor: "west")
  draw.line(P(330, 322), P(365, 322), stroke: 1.3pt)
  draw.content(P(372, 322), text(size: 9.5pt)[实验], anchor: "west")

  // ================= (b) =================
  draw.rect(P(610, 22), P(1030, 380), stroke: 1.3pt)
  for i in range(0, 7) {
    let d = i * 20
    draw.line(P(BX(d), 380), P(BX(d), 392), stroke: 1pt)
    draw.content(P(BX(d), 410), text(size: 9pt)[#d], anchor: "center")
  }
  draw.content(P(820, 440), text(size: 10pt)[横向距离（mm）], anchor: "center")
  for i in range(0, 7) {
    let v = 105 + i * 20
    draw.line(P(610, BY(v)), P(598, BY(v)), stroke: 1pt)
    draw.content(P(592, BY(v)), text(size: 8.5pt)[#v], anchor: "east")
  }
  draw.content(P(570, 200), rotate(-90deg, reflow: true, text(size: 9.5pt)[声级（dB re 1 μPa）]), anchor: "center")
  draw.content(P(990, 40), text(size: 11pt)[(b)], anchor: "center")

  // 四组曲线
  for k in range(0, 4) {
    let pts = ()
    for i in range(0, 241) {
      let d = 120 * i / 240
      pts.push((BX(d), BY(bycurve(k, d))))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 3.0pt)
  }
  // 沿曲线画标记：n=1 方块、n=2 空心圆、n=3 实心圆、n=4 空心圆
  for k in range(0, 4) {
    for j in range(0, 25) {
      let d = 2 + j * 4.9
      let v = bycurve(k, d)
      let x = BX(d)
      let y = BY(v)
      if k == 0 {
        draw.rect(P(x - 2.8, y - 2.8), P(x + 2.8, y + 2.8), fill: white, stroke: 1.0pt)
      } else if k == 1 {
        draw.circle(P(x, y), radius: 2.8 * u, fill: white, stroke: 1.0pt)
      } else if k == 2 {
        draw.circle(P(x, y), radius: 2.8 * u, fill: black, stroke: none)
      } else {
        draw.circle(P(x, y), radius: 2.8 * u, fill: white, stroke: 1.0pt)
      }
    }
  }

  // 图例（左下）
  draw.rect(P(640, 280), P(646, 286), fill: white, stroke: 1pt)
  draw.content(P(652, 283), text(size: 9pt)[n=1], anchor: "west")
  draw.circle(P(643, 300), radius: 2.8 * u, fill: white, stroke: 1pt)
  draw.content(P(652, 300), text(size: 9pt)[n=2], anchor: "west")
  draw.circle(P(643, 317), radius: 2.8 * u, fill: black, stroke: none)
  draw.content(P(652, 317), text(size: 9pt)[n=3], anchor: "west")
  draw.circle(P(643, 334), radius: 2.8 * u, fill: white, stroke: 1pt)
  draw.content(P(652, 334), text(size: 9pt)[n=4], anchor: "west")
  draw.line(P(636, 351), P(650, 351), stroke: 2.4pt)
  draw.content(P(652, 351), text(size: 9pt)[理论], anchor: "west")
})
