// 图 8.12 竖直平板上层流膜状凝结精确边界层分析的结果
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.54cm, height: 18.70cm, margin: (left: 0.03cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1730
#let ph = 1837
#let u = 13.5 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.5pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ 上图：预测传热结果 ============
  let x0 = 330.0
  let x1 = 1250.0
  let yt = 105.0
  let yb = 700.0
  let X(j) = x0 + (x1 - x0) * (calc.log(j, base: 10) + 4.0) / 4.0
  let Y(v) = yb - (yb - yt) * (v - 0.5) / 0.6
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.2pt)
  // x 轴刻度 1e-4..1
  for pp in range(-4, 1) {
    let xx = X(calc.pow(10, pp))
    draw.line(P(xx, yb), P(xx, yb + 26), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt - 20), stroke: 2.0pt)
    L(xx, yb + 42, $10^#pp$, size: 16pt)
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, pp))
      if xm < x1 - 3 {
        draw.line(P(xm, yb), P(xm, yb + 14), stroke: 1.3pt)
        draw.line(P(xm, yt), P(xm, yt - 12), stroke: 1.3pt)
      }
    }
  }
  L((x0 + x1) / 2, yb + 100, [$"Ja" = c_p Delta T \/ h_"fg"$], size: 17pt)
  // y 轴刻度 0.5..1.1
  for k in range(0, 13) {
    let v = 0.5 + k * 0.05
    let yy = Y(v)
    let h = if calc.rem(k, 2) == 0 { 28.0 } else { 14.0 }
    draw.line(P(x0, yy), P(x0 + h, yy), stroke: 2.0pt)
    draw.line(P(x1, yy), P(x1 - h, yy), stroke: 2.0pt)
    if calc.rem(k, 2) == 0 {
      L(x0 - 42, yy + 4, str(v), size: 15pt)
    }
  }
  // 左轴复合标题（旋转）
  L(55, (yt + yb) / 2, [$ "Nu"_x \/ ("Nu"_x)_("Nusselt") = "Nu"_x \/ [(Pi_4 \/ 4)^(1\/4) (("g"(rho_f - rho_g) h'_("fg") x^3) \/ (4 nu k Delta T))^(1\/4)]$], size: 14pt, rot: -90deg)
  // 各 Pr 曲线
  let prs = ((0.003, 0.30), (0.008, 0.34), (0.03, 0.40), (1.0, 0.45), (100.0, 0.46))
  for i in range(0, prs.len()) {
    let p = prs.at(i)
    let pts = ()
    for k in range(0, 101) {
      let lj = -4.0 + 4.0 * k / 100.0
      let j = calc.pow(10, lj)
      let yv = if lj < p.at(1) {
        1.0 - 0.02 * calc.pow(j / calc.pow(10, p.at(1)), 0.16) * (1.0)
      } else {
        1.0 + 0.06 * calc.pow(j / calc.pow(10, p.at(1)), 0.9)
      }
      // 使在 Ja=1 处约 1.06，且高 Ja 向下弯
      let drop = 0.42 * calc.pow(j / calc.pow(10, p.at(1)), 0.15)
      let yv2 = if lj > p.at(1) { 1.0 - p.at(2) * calc.pow(j / calc.pow(10, p.at(1)), 0.22) + 0.06 * calc.pow(j, 0.15) } else { 1.0 - 0.015 * calc.pow(j / calc.pow(10, p.at(1)), 0.2) }
      pts.push((X(j), Y(calc.max(0.5, calc.min(1.1, yv2)))))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 2.6pt)
  }
  // 曲线标签
  L(720, Y(0.96), [$"Pr" = 0.03$], size: 16pt, anchor: "start")
  L(760, Y(0.86), [$"Pr" = 0.008$], size: 16pt, anchor: "start")
  L(740, Y(0.74), [$"Pr" = 0.003$], size: 16pt, anchor: "start")
  L(960, Y(0.98), [$"Pr" = 1$], size: 16pt, anchor: "start")
  draw.line(P(945, Y(0.975)), P(900, Y(0.96)), P(850, Y(0.98)), stroke: 2.0pt)
  L(895, Y(0.91), [$"Pr" = 100$], size: 16pt, anchor: "start")
  draw.line(P(880, Y(0.91)), P(830, Y(0.95)), P(790, Y(0.98)), stroke: 2.0pt)
  // Nusselt's theory 标注
  L(1280, Y(1.0) - 8, [Nusselt 理论], size: 16pt, anchor: "start")
  draw.line(P(1265, Y(1.0)), P(1190, Y(1.0)), P(1120, Y(1.01)), stroke: 2.4pt)
  arrow((1190, Y(1.0)), (1130, Y(1.01)), stroke: 2.4pt)
  L((x0 + x1) / 2, yb + 165, [预测传热结果], size: 16pt)

  // ============ 下图：凝结膜中的预测温度剖面 ============
  let bx0 = 520.0
  let bx1 = 1190.0
  let byt = 920.0
  let byb = 1610.0
  let BX(r) = bx0 + (bx1 - bx0) * r
  let BY(v) = byb - (byb - byt) * v
  draw.rect(P(bx0, byt), P(bx1, byb), stroke: 3.2pt)
  // 刻度 0..1 每 0.2
  for k in range(0, 6) {
    let v = k * 0.2
    let xx = BX(v)
    let yy = BY(v)
    draw.line(P(xx, byb), P(xx, byb + 24), stroke: 2.0pt)
    draw.line(P(xx, byt), P(xx, byt - 20), stroke: 2.0pt)
    draw.line(P(bx0, yy), P(bx0 - 24, yy), stroke: 2.0pt)
    draw.line(P(bx1, yy), P(bx1 + 24, yy), stroke: 2.0pt)
    L(xx, byb + 42, if k == 0 { [0] } else { str(v) }, size: 15pt)
    L(bx0 - 42, yy + 4, if k == 0 { [0] } else { str(v) }, size: 15pt)
  }
  for k in range(1, 21) {
    let v = k * 0.05
    draw.line(P(BX(v), byb), P(BX(v), byb + 12), stroke: 1.3pt)
    draw.line(P(BX(v), byt), P(BX(v), byt - 10), stroke: 1.3pt)
    draw.line(P(bx0, BY(v)), P(bx0 - 12, BY(v)), stroke: 1.3pt)
    draw.line(P(bx1, BY(v)), P(bx1 + 12, BY(v)), stroke: 1.3pt)
  }
  L((bx0 + bx1) / 2, byb + 100, [$y \/ delta$], size: 17pt)
  L(200, (byt + byb) / 2, [$ (T - T_w) \/ (T_"sat" - T_w) $], size: 17pt, rot: -90deg)
  // 各 Ja 的温度剖面（接近直线，Ja 越大略向下弯）
  let jas = (2.0, 1.32, 0.604, 0.257, 0.0258)
  for i in range(0, jas.len()) {
    let ja = jas.at(i)
    let bend = calc.min(0.09, 0.04 * ja)
    let pts = ()
    for k in range(0, 101) {
      let r = k / 100.0
      // 曲线：T* ~ r - bend * r*(1-r)*2
      let v = r - bend * 2.0 * r * (1 - r)
      pts.push((BX(r), BY(v)))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 2.4pt)
  }
  // 标签与引线
  L(470, BY(0.78), [$"Ja" = 2.0$], size: 15pt, anchor: "end")
  L(470, BY(0.70), [1.32], size: 15pt, anchor: "end")
  L(470, BY(0.62), [0.604], size: 15pt, anchor: "end")
  L(470, BY(0.54), [0.257], size: 15pt, anchor: "end")
  L(470, BY(0.44), [$"Ja" <= 0.0258$], size: 15pt, anchor: "end")
  draw.line(P(560, BY(0.78)), P(610, BY(0.72)), P(640, BY(0.66)), stroke: 2.0pt)
  draw.line(P(560, BY(0.62)), P(590, BY(0.60)), stroke: 2.0pt)
  // Pr = 1 方框
  draw.rect(P(700, BY(0.26)), P(830, BY(0.18)), stroke: 2.6pt)
  L(765, BY(0.22), [$"Pr" = 1$], size: 16pt)
  L((bx0 + bx1) / 2, byb + 170, [凝结膜中的预测温度分布], size: 16pt)
})
