#import "../_vec_common.typ": *
// 系统发育树与核苷酸比对热图并列（tips t1–t6；a/c/g/t 四色）
#fig(640, 720, 9.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 720), fill: rgb("#ebebeb"), stroke: none)
  let st = (paint: black, thickness: 3pt, join: "round")
  // 树（横枝 + 竖枝）
  draw.line(P(190, 70), P(245, 70), stroke: st)
  draw.line(P(190, 70), P(190, 155), stroke: st)
  draw.line(P(190, 155), P(255, 155), stroke: st)
  draw.line(P(190, 155), P(190, 270), stroke: st)
  draw.line(P(190, 270), P(250, 270), stroke: st)
  draw.line(P(190, 270), P(190, 330), stroke: st)
  draw.line(P(190, 330), P(270, 330), stroke: st)
  draw.line(P(190, 330), P(190, 530), stroke: st)
  draw.line(P(190, 530), P(215, 530), stroke: st)
  draw.line(P(190, 530), P(190, 660), stroke: st)
  draw.line(P(190, 660), P(225, 660), stroke: st)
  // 叶标签
  t(P, 250, 62, [t4], size: 9pt)
  t(P, 260, 100, [t2], size: 9pt)
  t(P, 258, 222, [t5], size: 9pt)
  t(P, 274, 300, [t6], size: 9pt)
  t(P, 232, 516, [t3], size: 9pt)
  t(P, 232, 656, [t1], size: 9pt)
  // 比对热图：6 行 × 60 列，四色格
  let cols = (rgb("#e4584c"), rgb("#3c8f3c"), rgb("#38b6c4"), rgb("#a05fd0")) // a c g t
  let x0 = 300
  let y0 = 40
  let cw = 6
  let ch = 100
  for r in range(6) {
    for k in range(58) {
      let c = cols.at(calc.rem(r * 13 + k * 7 + calc.floor(k * k / 9), 4))
      draw.rect(P(x0 + k * cw, y0 + r * ch), P(x0 + (k + 1) * cw, y0 + (r + 1) * ch), fill: c, stroke: none)
    }
    draw.line(P(x0, y0 + r * ch), P(x0 + 58 * cw, y0 + r * ch), stroke: (paint: white, thickness: 2pt))
  }
  // 图例
  t(P, 500, 470, [值], size: 9pt)
  for (i, (c, s)) in ((cols.at(0), [a]), (cols.at(1), [c]), (cols.at(2), [g]), (cols.at(3), [t])).enumerate() {
    draw.rect(P(470, 495 + i * 30), P(530, 520 + i * 30), fill: c, stroke: none)
    t(P, 500, 512 + i * 30, s, size: 9pt, anchor: "center")
  }
})
