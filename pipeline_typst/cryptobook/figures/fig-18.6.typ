// 图 18.6：时间-存储权衡（可逆/不可逆）中寻找碰撞/求原像的算法伪代码
#set page(width: 16cm, height: 4.58cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let u = W / 1031.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body, anchor: "west") = draw.content(P(x, y), body, anchor: anchor)

#canvas({
  draw.rect(P(0, 0), P(1031, 295), fill: white, stroke: none)
  t(21, 44)[输入：$x_0 in cal(X)$，难度 $d in bb(Z)^(> 0)$]
  t(21, 78)[1.]
  t(64, 78)[对 $i = 1, dots.h, d$: #h(0.8em) $x_i arrow.l h(x_(i - 1))$]
  t(504, 78)[$italic("//")$ #h(0.3em) $italic("Then") x_i = h^((i))(x_0)$]
  t(21, 110)[2.]
  t(64, 110)[$y_0 arrow.l x_d$]
  t(21, 142)[3.]
  t(64, 142)[对 $i = 1, dots.h, d$:]
  t(21, 174)[4.]
  t(64, 174)[$j arrow.l "int"(y_(i - 1)) mod (d + 1)$]
  t(510, 174)[$italic("//")$ #h(0.3em) $"int"(y_(i - 1))$ converts $y_(i - 1) in cal(X)$ to an integer]
  t(21, 206)[5.]
  t(64, 206)[$y_i arrow.l h(y_(i - 1) xor x_j)$]
  t(510, 206)[$italic("//")$ #h(0.3em) read random location in the array $(x_0, dots.h, x_d)$]
  t(21, 238)[输出 $y_d in cal(X)$]
})
