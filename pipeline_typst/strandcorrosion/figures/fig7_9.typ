// 图 7.9 混凝土—灌浆材料界面与灌浆材料—钢绞线界面的相互作用
#set page(width: 13cm, height: 6.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(13, 6.4)

  // ---------- 左：混凝土—灌浆界面 ----------
  let drawInterface = (x0, y0, outerFill, outerLab, innerFill, innerLab, itfLab, itfCol) => {
    // 外层（混凝土/灌浆）
    rect((x0, y0), (x0 + 5.1, y0 + 2.3), fill: outerFill, stroke: 0.6pt + ink)
    for i in range(40) {
      dot(x0 + 0.2 + calc.rem(i, 20) * 0.24, y0 + 0.25 + calc.floor(i / 20) * 1.7 + 0.1 * calc.sin(i), r: 0.022, fill: luma(130))
    }
    // 内层（灌浆/钢绞线）
    rect((x0 + 1.6, y0 + 0.55), (x0 + 4.2, y0 + 1.75), fill: innerFill, stroke: 0.6pt + ink)
    // 钢绞线 7 丝（右图）
    if outerLab == [灌浆材料] {
      for k in range(6) {
        let a = k * 60deg
        circle((x0 + 2.9 + 0.38 * calc.cos(a), y0 + 1.15 + 0.38 * calc.sin(a)), radius: 0.3, fill: luma(215), stroke: 0.45pt + gray)
      }
      circle((x0 + 2.9, y0 + 1.15), radius: 0.32, fill: luma(210), stroke: 0.45pt + gray)
    }
    // 界面红色虚框
    rect((x0 + 1.55, y0 + 0.5), (x0 + 4.25, y0 + 1.8), stroke: (paint: red, thickness: 0.7pt, dash: "dashed"), fill: none)
    // 界面切向/法向作用
    for i in range(4) {
      let xx = x0 + 1.95 + i * 0.55
      arrow((xx, y0 + 0.28), (xx + 0.35, y0 + 0.28), th: 0.55pt, col: itfCol)
      arrow((x0 + 1.36, y0 + 0.82 + i * 0.28), (x0 + 1.36, y0 + 1.08 + i * 0.28), th: 0.55pt, col: itfCol)
    }
    lbl(x0 + 2.55, y0 + 2.5, outerLab, size: 6.6pt)
    lbl(x0 + 2.9, y0 + 1.15, innerLab, size: 6.2pt)
    lbl(x0 + 2.9, y0 - 0.45, itfLab, size: 6.4pt, fill: red)
    // 坐标/法向
    arrow((x0 + 5.55, y0 + 0.3), (x0 + 5.55, y0 + 1.1), th: 0.6pt)
    arrow((x0 + 5.55, y0 + 0.3), (x0 + 6.15, y0 + 0.3), th: 0.6pt)
    lbl(x0 + 5.75, y0 + 1.12, [法向], size: 5.4pt)
    lbl(x0 + 6.25, y0 + 0.24, [切向], size: 5.4pt)
  }
  drawInterface(0.6, 2.4, rgb("#e4e9ef"), [混凝土], rgb("#d5e0ec"), [灌浆材料], [混凝土—灌浆界面], blue)
  drawInterface(6.6, 2.4, rgb("#d5e0ec"), [灌浆材料], rgb("#cfd8e3"), [钢绞线], [灌浆材料—钢绞线界面], red)
  // 图例
  line((1.0, 0.9), (2.5, 0.9), stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
  content((2.65, 0.9), anchor: "west", text(size: 6.2pt, [界面（接触单元）]))
  line((5.2, 0.9), (6.2, 0.9), stroke: 0.7pt + blue)
  content((6.35, 0.9), anchor: "west", text(size: 6.2pt, [法向/切向相互作用]))
  lbl(6.5, 5.75, [界面相互作用示意], size: 7.4pt)
})
