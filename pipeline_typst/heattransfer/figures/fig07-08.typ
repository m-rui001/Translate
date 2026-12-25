// 图 7.8 长管均匀热流加热液态金属的测量与预测努塞尔数历史比较
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.08cm, height: 8.43cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1790
#let ph = 1004
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 双对数图：Pe_D ∈ [10, 6e4]，Nu_D ∈ [1, 100]
  let x0 = 155.0
  let x1 = 1700.0
  let yt = 30.0
  let yb = 850.0
  let X(v) = x0 + (x1 - x0) * (calc.log(v, base: 10) - 1.0) / (calc.log(6e4, base: 10) - 1.0)
  let Y(v) = yb - (yb - yt) * (calc.log(v, base: 10) - 0.0) / 2.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.0pt)
  // 刻度数字
  let xlabs = ((10, "10"), (100, "10^2"), (1000, "10^3"), (10000, "10^4"), (60000, "6×10^4"))
  for lb in xlabs {
    let xx = X(lb.at(0))
    draw.line(P(xx, yb), P(xx, yb - 26), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt + 26), stroke: 2.0pt)
    L(xx, yb + 40, if lb.at(0) == 10 { [10] } else if lb.at(0) == 100 { $10^2$ } else if lb.at(0) == 1000 { $10^3$ } else if lb.at(0) == 10000 { $10^4$ } else { $6 times 10^4$ }, size: 15pt)
  }
  for pp in (1, 2, 3) {
    for m in range(2, 10) {
      let xx = X(m * calc.pow(10, pp))
      if xx > x0 + 5 and xx < x1 - 5 {
        draw.line(P(xx, yb), P(xx, yb - 22), stroke: 1.5pt)
        draw.line(P(xx, yt), P(xx, yt + 22), stroke: 1.5pt)
      }
    }
  }
  let ylabs = ((1, "1"), (10, "10"), (100, "10^2"))
  for lb in ylabs {
    let yy = Y(lb.at(0))
    draw.line(P(x0, yy), P(x0 + 30, yy), stroke: 2.0pt)
    draw.line(P(x1, yy), P(x1 - 30, yy), stroke: 2.0pt)
    L(x0 - 45, yy + 4, if lb.at(0) == 1 { [1] } else if lb.at(0) == 10 { [10] } else { $10^2$ }, size: 15pt)
  }
  for pp in (0, 1) {
    for m in range(2, 10) {
      let yy = Y(m * calc.pow(10, pp))
      if yy > yt + 5 and yy < yb - 5 {
        draw.line(P(x0, yy), P(x0 + 16, yy), stroke: 1.4pt)
        draw.line(P(x1, yy), P(x1 - 16, yy), stroke: 1.4pt)
      }
    }
  }
  L(42, (yt + yb) / 2, [$"努塞尔数, Nu"_D = h D \/ k$], size: 15pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 100, [$"Péclet number Pe"_D = "Re"_D "Pr"$], size: 15pt)
  // 两条预测线
  let red = rgb("#111")
  let c1 = ()
  for i in range(0, 61) {
    let lv = calc.log(60, base: 10) + (calc.log(5e4, base: 10) - calc.log(60, base: 10)) * i / 60.0
    let v = calc.pow(10, lv)
    let nn = 0.625 * calc.pow(v, 0.4)
    c1.push((X(v), Y(nn)))
  }
  draw.line(..c1.map(p => P(p.at(0), p.at(1))), stroke: 2.6pt + red)
  let c2 = ()
  for i in range(0, 61) {
    let lv = calc.log(120, base: 10) + (calc.log(3e4, base: 10) - calc.log(120, base: 10)) * i / 60.0
    let v = calc.pow(10, lv)
    let nn = 7.0 + 0.025 * calc.pow(v, 0.8)
    c2.push((X(v), Y(nn)))
  }
  draw.line(..c2.map(p => P(p.at(0), p.at(1))), stroke: 2.6pt + red)
  // 图例（左上）
  draw.circle(P(225, 100), radius: 10 * u, fill: white, stroke: 2.0pt)
  L(255, 92, [Isakoff 与 Drew（汞，], size: 14pt, anchor: "start")
  L(255, 135, [$T_w$ 由流体温度分布], size: 14pt, anchor: "start")
  L(255, 178, [计算）。], size: 14pt, anchor: "start")
  draw.circle(P(225, 232), radius: 10 * u, fill: black, stroke: none)
  L(255, 225, [其他研究者（汞、], size: 14pt, anchor: "start")
  L(255, 268, [铅铋、钠、铅铋镁], size: 14pt, anchor: "start")
  L(255, 311, [等）。], size: 14pt, anchor: "start")
  // 公式标注及引线
  L(980, 118, [$"Nu"_D = 7 + 0.025 "Pe"_D^0.8$], size: 15pt, anchor: "start")
  draw.line(P(905, 130), P(850, 130), P(940, 390), stroke: 1.8pt)
  arrow((905, 130), (900, 370), stroke: 1.8pt)
  L(1100, 760, [$"Nu"_D = 0.625 "Pe"_D^0.4$], size: 15pt, anchor: "start")
  draw.line(P(1070, 750), P(1020, 750), P(800, 600), stroke: 1.8pt)
  arrow((940, 675), (858, 630), stroke: 1.8pt)
  // 散点（示意：二系列）
  // 空心圆（Isakoff & Drew）少量
  let opens = ((1400, 12), (1700, 15), (2200, 16.5), (2600, 16), (3500, 17.5), (4200, 18.5), (4800, 21), (5600, 22), (6200, 24), (7000, 25), (8000, 30), (9500, 32), (12000, 36))
  for d in opens {
    draw.circle(P(X(d.at(0)), Y(d.at(1))), radius: 9 * u, fill: white, stroke: 1.8pt)
  }
  // 实心圆（其他研究者）：密集群
  for k in range(0, 250) {
    // 沿下预测线分布（低 Pe 段）及主群
    let seed1 = calc.sin(k * 12.9898) * 43758.5453
    let seed2 = calc.sin(k * 78.233 + 1.3) * 12345.678
    let r1 = seed1 - calc.floor(seed1)
    let r2 = seed2 - calc.floor(seed2)
    let lv = 1.45 + 3.4 * r1 * r1
    let v = calc.pow(10, lv)
    if v > 20 and v < 3e4 {
      let base = 0.625 * calc.pow(v, 0.4)
      // 在低 Pe 处形成向下分支
      let nn = base * (0.72 + 0.55 * r2)
      if calc.rem(k, 3) == 0 and v > 400 and v < 6000 {
        nn = base * (0.35 + 0.5 * r2)
      }
      draw.circle(P(X(v), Y(calc.max(1.05, calc.min(95, nn)))), radius: 9 * u, fill: black, stroke: none)
    }
  }
  // 主群沿预测线的额外点
  for k in range(0, 90) {
    let seed1 = calc.sin(k * 31.7 + 2.1) * 5678.13
    let r1 = seed1 - calc.floor(seed1)
    let lv = 1.55 + 2.9 * r1
    let v = calc.pow(10, lv)
    if v > 30 and v < 2.4e4 {
      let base = 0.625 * calc.pow(v, 0.4)
      let nn = base * (0.9 + 0.22 * calc.rem(k, 5) / 5.0) + 0.25
      draw.circle(P(X(v), Y(calc.min(90, nn))), radius: 9 * u, fill: black, stroke: none)
    }
  }
})
