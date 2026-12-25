// 图 5.18 常见局部黏结应力—滑移模型：a 分段均匀分布；b 多折线分布；c 对数分布；d CEB 模式规范建议分布
#set page(width: 13cm, height: 7.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(13, 7.4)
  let axesbox(x0, y0, w, h, tag) = {
    let m = mapper(x0, y0, w, h, (0, 1.0), (0, 1.0))
    // 仅画 L 形坐标轴
    arrow((x0, y0), (x0 + w + 0.15, y0), th: 0.8pt)
    arrow((x0, y0), (x0, y0 + h + 0.15), th: 0.8pt)
    content((x0 - 0.12, y0 + h), anchor: "east", text(size: 7pt)[$τ_"黏结"$])
    content((x0 + w, y0 - 0.14), anchor: "north", text(size: 7pt)[滑移])
    lbl(x0 + w / 2, y0 - 0.55, [(#tag)], size: 8.6pt)
    return m
  }
  // (a)
  let m1 = axesbox(0.75, 4.45, 4.6, 2.1, "a")
  let pts1 = ((0, 0), (0.18, 0.72), (0.42, 0.72), (0.42, 0.4), (0.95, 0.4))
  curry(m1, pts1, col: ink, th: 1.0pt)
  lbl(m1(0.2, 0.85).at(0), m1(0.2, 0.85).at(1), [$τ_"ave"$], size: 7.4pt, style: "italic")
  lbl(m1(0.62, 0.5).at(0), m1(0.62, 0.5).at(1), [$τ_f$], size: 7.4pt, style: "italic")
  line(m1(0.42, 0), m1(0.42, 0.38), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  lbl(m1(0.42, -0.07).at(0), m1(0.42, -0.07).at(1) + 0.1, [$s_1$], size: 7pt, style: "italic")

  // (b)
  let m2 = axesbox(7.35, 4.45, 4.6, 2.1, "b")
  let pts2 = ((0, 0), (0.18, 0.42), (0.32, 0.86), (0.42, 1.0), (0.55, 0.72), (0.76, 0.42))
  curry(m2, pts2, col: ink, th: 1.0pt)
  for (sx, lab) in ((0.32, "$s_1$"), (0.42, "$s_2$"), (0.76, "$s_3$")) {
    line(m2(sx, 0), m2(sx, 0.18), stroke: (paint: ink, thickness: 0.45pt, dash: "dashed"))
    lbl(m2(sx, 0).at(0), m2(sx, 0).at(1) - 0.16, lab, size: 7pt, style: "italic")
  }

  // (c)
  let m3 = axesbox(0.75, 0.95, 4.6, 2.1, "c")
  let pts3 = ()
  for i in range(31) {
    let x = i / 30 * 0.95
    let y = 0.72 * calc.ln(1 + x * 9) / calc.ln(10)
    pts3.push((x, y))
  }
  curry(m3, pts3, col: ink, th: 1.0pt)
  lbl(m3(0.55, 0.42).at(0), m3(0.55, 0.42).at(1), [对数型], size: 7pt)

  // (d)
  let m4 = axesbox(7.35, 0.95, 4.6, 2.1, "d")
  let pts4 = ((0, 0), (0.1, 0.7), (0.2, 1.0), (0.45, 1.0), (0.62, 0.62), (0.72, 0.42), (0.95, 0.42))
  curry(m4, pts4, col: ink, th: 1.0pt)
  lbl(m4(0.3, 1.08).at(0), m4(0.3, 1.08).at(1), [$τ_max$], size: 7.4pt, style: "italic")
  lbl(m4(0.8, 0.55).at(0), m4(0.8, 0.55).at(1), [$τ_f$], size: 7.4pt, style: "italic")
  for (sx, lab) in ((0.2, "$s_1$"), (0.45, "$s_2$"), (0.72, "$s_3$")) {
    line(m4(sx, 0), m4(sx, 0.16), stroke: (paint: ink, thickness: 0.45pt, dash: "dashed"))
    lbl(m4(sx, 0).at(0), m4(sx, 0).at(1) - 0.16, lab, size: 7pt, style: "italic")
  }
})
