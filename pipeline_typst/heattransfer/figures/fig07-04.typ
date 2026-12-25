// 图 7.4 水力充分发展层流圆管热入口区的局部与平均努塞尔数
// 原图：figures/fig07-04.png（2037×1206 px）
// 三条曲线按正文式 (7.28)、(7.29)/(Hausen 平均)、式 (7.30) 绘制。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 8.88cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let pw = 2037
#let ph = 1206
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 8pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let leader(pts) = {
  let pp = pts.map(p => P(p.at(0), p.at(1)))
  let last2 = pts.slice(pts.len() - 2)
  draw.line(..pp.slice(0, pts.len() - 1), stroke: 1.0pt)
  draw.line(P(last2.at(0).at(0), last2.at(0).at(1)), P(last2.at(1).at(0), last2.at(1).at(1)),
    stroke: 1.0pt, mark: (end: "stealth", scale: 0.5, fill: black))
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 半对数图：x = 2(1/Gz) ∈ [0.001, 0.4]，y ∈ [0, 13]
  let x0 = 255.0
  let x1 = 1855.0
  let yt = 72.0
  let yb = 1010.0
  let X(v) = x0 + (x1 - x0) * (calc.log(v, base: 10) + 3.0) / 2.60206
  let Y(y) = yb - (yb - yt) * y / 13.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 1.3pt)
  // x 对数刻度（0.001,0.01,0.1,0.4）与次刻度
  for pp in (3, 2, 1) {
    let x = X(calc.pow(10, -pp))
    draw.line(P(x, yb), P(x, yb - 30), stroke: 1.2pt)
    draw.line(P(x, yt), P(x, yt + 42), stroke: 1.2pt)
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, -pp - 1))
      if xm > x0 and xm < x1 {
        draw.line(P(xm, yb), P(xm, yb - (if m == 5 { 22 } else { 11 })), stroke: 1.0pt)
        draw.line(P(xm, yt), P(xm, yt + 20), stroke: 1.0pt)
      }
    }
  }
  let xr = X(0.4)
  draw.line(P(xr, yb), P(xr, yb - 30), stroke: 1.2pt)
  // x 轴数字
  for v in (0.001, 0.01, 0.1, 0.4) { L(X(v), yb + 42, str(v), size: 7.8pt) }
  L((x0 + x1) / 2, 1122, [$2 ("Inverse Graetz number"), x \/ R " Re"_D "Pr"$], size: 8.4pt)
  // y 轴刻度 0,1,2,...13（标 0、5、10、13）
  for k in range(0, 14) {
    let y = Y(k)
    draw.line(P(x0, y), P(x0 + 26, y), stroke: 1.0pt)
    draw.line(P(x1, y), P(x1 - 26, y), stroke: 1.0pt)
  }
  for (k, s) in ((0, "0"), (5, "5"), (10, "10"), (13, "13")) {
    L(x0 - 30, Y(k), s, size: 7.8pt, anchor: "east")
  }
  L(88, (yt + yb) / 2, [$"Nusselt number", "Nu"_D = (h(x) D) \/ k " or " overline("Nu")_D$], size: 8.2pt, rot: -90deg)

  // 三条曲线（Gz = 2/v）：
  // top    恒壁温平均 Nu_D（Hausen 型）
  // middle 恒热流局部 Nu_D，式 (7.30)
  // bottom 恒壁温局部 Nu_D，式 (7.28)
  let c-top = ()
  let c-q = ()
  let c-tw = ()
  for i in range(0, 241) {
    let lv = -3.0 + 2.60206 * i / 240.0
    let v = calc.pow(10, lv)
    let gz = 2.0 / v
    let nu-avg-tw = 3.657 + 0.0668 * gz / (1 + 0.04 * calc.pow(gz, 2.0 / 3.0))
    let nu-q = if gz <= 667 {
      4.364 + 0.263 * calc.pow(gz, 0.506) * calc.exp(-41 / gz)
    } else {
      1.302 * calc.pow(gz, 1.0 / 3.0) - 0.5
    }
    let nu-tw = if gz <= 1000 {
      3.657 + 0.2362 * calc.pow(gz, 0.488) * calc.exp(-57.2 / gz)
    } else {
      1.077 * calc.pow(gz, 1.0 / 3.0) - 0.7
    }
    c-top.push((X(v), Y(calc.min(13.0, nu-avg-tw))))
    c-q.push((X(v), Y(calc.min(13.0, nu-q))))
    c-tw.push((X(v), Y(calc.min(13.0, nu-tw))))
  }
  let toP(pts) = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..toP(c-top), stroke: 1.25pt + rgb("#111"))
  draw.line(..toP(c-q), stroke: 1.25pt + rgb("#111"))
  draw.line(..toP(c-tw), stroke: 1.25pt + rgb("#111"))
  // 右端渐近值标注
  L(x1 + 12, Y(4.364), [4.364], size: 8pt, anchor: "start")
  L(x1 + 12, Y(3.658), [3.658], size: 8pt, anchor: "start")

  // 曲线标注（坐标对应原图位置，避免与曲线/边框重叠）
  L(935, 292, [$"Nu"_D " for constant heat flux," q_w, " at"$], size: 8pt, anchor: "start")
  L(935, 347, [管壁], size: 8pt, anchor: "start")
  leader(((925, 293), (862, 293), (778, 384)))

  L(1155, 430, [$overline("Nu")_D " for constant pipe-wall"$], size: 8pt, anchor: "start")
  L(1155, 483, [$"temperature, " T_w$], size: 8pt, anchor: "start")
  leader(((1145, 430), (1100, 430), (1062, 478)))

  L(430, 765, [$"Nu"_D " for constant pipe-wall"$], size: 8pt, anchor: "start")
  L(430, 817, [$"temperature, " T_w$], size: 8pt, anchor: "start")
  leader(((825, 786), (900, 786), (1052, 660)))
})
