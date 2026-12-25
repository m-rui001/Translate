// 图 6.12 混凝土裂缝的厚壁圆筒理论（半圆保护层、锈胀压力与裂缝分区）
#set page(width: 11cm, height: 7.58cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11, 7.58)
  let cx = 5.3
  let cy = 1.35
  let R = 4.3
  // 半圆混凝土保护层
  let outer = ()
  for i in range(61) {
    let t = i / 60 * calc.pi
    outer.push((cx + R * calc.cos(t), cy + R * calc.sin(t)))
  }
  poly(outer + ((cx - R, cy), (cx + R, cy)), fill: rgb("#ededed"), col: ink, th: 0.8pt, close: true)
  // 内部开裂区（半圆）
  let inner = ()
  let ri = 1.55
  for i in range(61) {
    let t = i / 60 * calc.pi
    inner.push((cx + ri * calc.cos(t), cy + ri * calc.sin(t)))
  }
  poly(inner + ((cx - ri, cy), (cx + ri, cy)), fill: rgb("#fbe0cb"), col: rgb("#b9825c"), th: 0.5pt, close: true)
  // 中央钢绞线半圆（7 丝）
  let rc = 0.36
  let ro = 0.62
  for k in range(4) {
    let a = k * 60deg
    circle((cx, cy + ro * calc.sin(a)), radius: rc, fill: rgb("#eef2f8"), stroke: 0.65pt + ink)
  }
  circle((cx - ro, cy), radius: rc, fill: rgb("#eef2f8"), stroke: 0.65pt + ink)
  circle((cx + ro, cy), radius: rc, fill: rgb("#eef2f8"), stroke: 0.65pt + ink)
  circle((cx, cy), radius: rc, fill: rgb("#eef2f8"), stroke: 0.65pt + ink)
  circle((cx, cy), radius: ro + rc, stroke: 0.6pt + ink)
  // 红色裂缝（从钢绞线向外放射，若干条）
  for k in range(5) {
    let a = (28 + k * 31) * calc.pi / 180
    wavy((cx + 1.05 * calc.cos(a), cy + 1.05 * calc.sin(a)), (cx + ri * 1.25 * calc.cos(a), cy + ri * 1.25 * calc.sin(a)), amp: 0.04, n: 6, seed: k, th: 0.75pt, col: red)
  }
  // 压力箭头 P、P_c
  arrow((cx + 0.15, cy + 0.55), (cx + 0.15, cy + 1.55), th: 0.75pt)
  lbl(cx + 0.28, cy + 1.45, [$P$], size: 7.6pt, style: "italic")
  arrow((cx, cy + ri), (cx, cy + ri + 0.75), th: 0.75pt)
  lbl(cx + 0.22, cy + ri + 0.6, [$P_c$], size: 7.6pt, style: "italic")
  // 尺寸标注：C（保护层）、R_o、R_c、R_u
  line((cx, cy - 0.35), (cx + R, cy - 0.35), stroke: 0.5pt + ink)
  line((cx, cy - 0.45), (cx, cy - 0.25), stroke: 0.5pt + ink)
  line((cx + R, cy - 0.45), (cx + R, cy - 0.25), stroke: 0.5pt + ink)
  lbl(cx + R / 2, cy - 0.55, [$R_u$], size: 7.6pt, style: "italic")
  line((cx, cy - 0.82), (cx + ri, cy - 0.82), stroke: 0.5pt + ink)
  lbl(cx + ri / 2, cy - 1.02, [$R_c$], size: 7.6pt, style: "italic")
  line((cx - 1.0, cy + 0.55), (cx - 1.0, cy + 0.55), stroke: 0.4pt + ink)
  lbl(cx - 1.15, cy + 0.55, [$C$], size: 7.6pt, style: "italic")
  lbl(cx - 0.65, cy + 0.2, [$R_o$], size: 7.6pt, style: "italic")
  // 文字标注
  lbl(2.4, 5.6, [混凝土结构], size: 7.6pt)
  lbl(2.5, 1.75, [开裂钢绞线], size: 7.2pt)
  line((1.7, 2.2), (3.7, 2.6), stroke: 0.5pt + ink)
})
