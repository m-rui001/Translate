// =====================================================================
// 图 9.22 —— FreeBSD 与 OpenBSD 开发人员之间的电子邮件有向图
// 原图：figures/9.22.png（757×1945 px，图位于页面下方）
// 绿色：openbsd；红色：freebsd；紫色：freebsdopenbsd。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 8.6
#let u = W / 757
#set page(width: W*1cm, height: 1945 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let GRN = rgb("#28a040")
#let RD = rgb("#d04040")
#let PUR = rgb("#8030a8")
#let EGY = rgb("#888888")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 4.4) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(757, 1945), fill: white, stroke: none)
  // 图例
  for (i, (col, lab)) in ((GRN, "openbsd"), (RD, "freebsd"), (PUR, "freebsdopenbsd")).enumerate() {
    draw.circle(P(48, 66 + i * 30), radius: 6 * u, fill: col, stroke: none)
    draw.content(P(64, 66 + i * 30), text(size: 9pt)[#lab], anchor: "west")
  }
  // 节点：绿簇在左、红簇在右、紫簇在中间
  let pts = ()
  for i in range(0, 96) {
    let grp = calc.rem(i, 3)
    let ang = rnd(i + 3) * 6.283185
    if grp == 0 {
      pts.push((205 + 150 * rnd(i + 41) * calc.cos(ang), 1715 + 175 * rnd(i + 81) * calc.sin(ang), 0))
    } else if grp == 1 {
      pts.push((560 + 150 * rnd(i + 41) * calc.cos(ang), 1715 + 175 * rnd(i + 81) * calc.sin(ang), 1))
    } else {
      pts.push((385 + 70 * calc.cos(ang), 1715 + 175 * rnd(i + 81) * calc.sin(ang), 2))
    }
  }
  // 边：组内与跨组
  for i in range(0, 96) {
    let a = pts.at(i)
    for k in range(1, 3) {
      let j = calc.rem(i * 7 + k * 13 + 5, 96)
      let b = pts.at(j)
      let same = a.at(2) == b.at(2)
      let cross = (a.at(2) == 2 or b.at(2) == 2)
      if same or cross {
        let col = if same { EGY } else { PUR }
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.45pt + col)
      }
    }
  }
  for (x, y, grp) in pts {
    let col = if grp == 0 { GRN } else if grp == 1 { RD } else { PUR }
    draw.circle(P(x, y), radius: 4.6 * u, fill: col, stroke: none)
  }
  draw.content(P(378, 1928), text(size: 11pt)[电子邮件有向图], anchor: "center")
})
