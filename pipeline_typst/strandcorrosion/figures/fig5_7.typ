// 图 5.7 厚壁圆筒模型（外围混凝土圆筒 + 内部七丝钢绞线及锈胀裂缝）
#set page(width: 8.4cm, height: 7.7cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(8.4, 7.7)
  let cx = 4.3
  let cy = 3.85
  // 外围混凝土圆筒
  circle((cx, cy), radius: 3.25, fill: rgb("#f2f2f2"), stroke: 0.8pt + ink)
  circle((cx, cy), radius: 2.75, fill: white, stroke: 0.7pt + ink)
  // 内部钢绞线（7 丝）
  let rc = 0.36
  let ro = 0.62
  circle((cx, cy), radius: rc, fill: rgb("#e8e8e8"), stroke: 0.7pt + ink)
  for k in range(6) {
    let a = (90 - k * 60) * calc.pi / 180
    circle((cx + ro * calc.cos(a), cy + ro * calc.sin(a)), radius: rc, fill: rgb("#e8e8e8"), stroke: 0.7pt + ink)
  }
  // 外丝包络圆
  circle((cx, cy), radius: ro + rc, stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  // 锈胀裂缝（红色，沿径向裂开）
  for k in range(3) {
    let a = 20 + k * 120
    for (r0, r1, w) in ((ro + rc, 2.35, 0.1), (ro + rc + 0.15, 2.55, 0.08)) {
      let p0 = (cx + r0 * calc.cos(a * calc.pi / 180), cy + r0 * calc.sin(a * calc.pi / 180))
      let p1 = (cx + r1 * calc.cos((a + w * 90) * calc.pi / 180), cy + r1 * calc.sin((a + w * 90) * calc.pi / 180))
      line(p0, p1, stroke: 0.9pt + red)
    }
    // 裂缝分叉
    let aa = a * calc.pi / 180
    let p0 = (cx + 2.35 * calc.cos(aa), cy + 2.35 * calc.sin(aa))
    line(p0, (cx + 2.6 * calc.cos(aa + 0.18), cy + 2.6 * calc.sin(aa + 0.18)), stroke: 0.8pt + red)
    line(p0, (cx + 2.62 * calc.cos(aa - 0.15), cy + 2.62 * calc.sin(aa - 0.15)), stroke: 0.8pt + red)
  }
  // 标注：半径引线
  let labpole(x1, y1, x2, y2, txt) = {
    line((x1, y1), (x2, y2), stroke: 0.5pt + ink)
    lbl(x2 + 0.05, y2, txt, size: 7.4pt, style: "italic", anchor: "west")
  }
  labpole(cx, cy, cx - 0.25, cy + 0.22, [$r_i$])
  labpole(cx + 0.45, cy + 0.3, cx + 1.0, cy + 1.05, [$r_e$])
  labpole(cx + 0.8, cy + 0.5, cx + 1.75, cy + 1.45, [$r_o$])
  labpole(cx + 2.0, cy + 1.2, cx + 2.45, cy + 2.05, [$r$])
  labpole(cx - 0.9, cy - 1.4, cx - 2.0, cy - 2.3, [$r_c$])
})
