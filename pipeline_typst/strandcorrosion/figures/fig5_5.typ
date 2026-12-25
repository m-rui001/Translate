// 图 5.5 摩擦力产生的扭矩（三根外丝接触区摩擦力矩示意）
#set page(width: 7cm, height: 6.5cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(7, 6.5)
  // 三根外丝（上、左下、右下）与中心区域
  let rc = 0.85
  let R = 1.05
  let W = R + 0.3
  circle((3.5, 3.75), radius: W, fill: rgb("#e7e2bd"), stroke: 0.75pt + ink)
  circle((3.5, 3.75), radius: rc, fill: rgb("#ded8ab"), stroke: 0.75pt + ink)
  circle((3.5, 2.15), radius: W, fill: rgb("#e7e2bd"), stroke: 0.75pt + ink)
  circle((2.25, 4.65), radius: 0.72, fill: rgb("#e7e2bd"), stroke: 0.75pt + ink)
  circle((4.75, 4.65), radius: 0.72, fill: rgb("#e7e2bd"), stroke: 0.75pt + ink)
  // 中心连线与角度/半径
  line((2.25, 4.65), (3.5, 3.75), stroke: 0.5pt + ink, dash: "dashed")
  line((4.75, 4.65), (3.5, 3.75), stroke: 0.5pt + ink, dash: "dashed")
  line((3.5, 3.75), (5.0, 3.75), stroke: 0.5pt + ink, dash: "dashed")
  arrow((3.5, 3.75), (4.45, 4.75), th: 0.7pt)
  lbl(3.05, 4.15, [$r_a$], size: 7.5pt, style: "italic")
  lbl(2.95, 4.72, [$θ$], size: 7.5pt, style: "italic")
  // 接触微元 dA 与摩擦应力
  poly(((4.15, 3.25), (4.55, 3.25), (4.55, 3.55), (4.15, 3.55)), fill: white, col: ink, th: 0.6pt, close: true)
  arrow((4.4, 3.4), (4.95, 3.15), col: ink, th: 0.75pt)
  lbl(4.5, 2.92, [$τ = μ σ_n$], size: 7pt, style: "italic")
  lbl(4.45, 3.72, [$d A$], size: 7.5pt, style: "italic")
  lbl(2.65, 3.35, [（扭矩）], size: 8pt)
  lbl(2.75, 2.85, [$M_("fri")$], size: 8pt, style: "italic")
  // 大扭矩弯箭头（左侧）
  let ps = ()
  for i in range(31) {
    let t = 130deg + 130deg * i / 30
    ps.push((1.45 + 1.35 * calc.cos(t), 2.55 + 1.6 * calc.sin(t)))
  }
  line(..ps, stroke: 3.5pt + ink)
  // 箭头头部
  let pe = ps.at(30)
  let pp = ps.at(29)
  let ang = calc.atan2(pe.at(1) - pp.at(1), pe.at(0) - pp.at(0))
  let nx = calc.cos(ang)
  let ny = calc.sin(ang)
  line(pe, (pe.at(0) + 0.28 * nx - 0.22 * ny, pe.at(1) + 0.28 * ny + 0.22 * nx), stroke: 3.0pt + ink)
  line(pe, (pe.at(0) + 0.28 * nx + 0.22 * ny, pe.at(1) + 0.28 * ny - 0.22 * nx), stroke: 3.0pt + ink)
  // x 轴与半径 r_b
  arrow((3.5, 3.75), (5.55, 3.75), th: 0.7pt)
  lbl(5.62, 3.75, [$x$], size: 8pt, style: "italic")
  lbl(4.05, 3.95, [$r_b$], size: 7.5pt, style: "italic")
  // 法向应力标注
  lbl(4.55, 4.3, [$μ σ_n d A$], size: 7.2pt)
  arrow((4.85, 4.33), (4.15, 3.85), th: 0.55pt)
  // 下方两丝中心
  lbl(3.5, 1.0, [外丝], size: 6.6pt)
})
