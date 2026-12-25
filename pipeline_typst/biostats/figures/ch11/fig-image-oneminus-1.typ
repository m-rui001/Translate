#import "../_vec_common.typ": *
// 1-I 图像（白底黑核）：四象限拼合的组织细胞核图像
#fig(640, 720, 10 / 640, P => {
  draw.rect(P(0, 0), P(640, 720), fill: white, stroke: none)
  // 四个象限（各自独立布局的黑色模糊核）
  let quads = ((0, 0, 320, 360), (320, 0, 640, 360), (0, 360, 320, 720), (320, 360, 640, 720))
  for (qi, (xa, ya, xb, yb)) in quads.enumerate() {
    let w = xb - xa
    let h = yb - ya
    for k in range(170) {
      // 确定性伪随机核位置
      let x = xa + 8 + calc.rem(k * 97.3 + qi * 37, w - 16)
      let y = ya + 10 + calc.rem(k * 61.7 + qi * 53, h - 20)
      let rx = 5 + calc.rem(k, 4)
      let ry = 4 + calc.rem(k * 3, 5)
      let ang = calc.rem(k * 13, 180)
      // 核：黑色椭圆（用旋转小矩形近似）+ 灰色晕
      draw.circle(P(x, y), radius: (rx * 1.6) * 1pt, fill: rgb("#b0b0b0").transparentize(60%), stroke: none)
      let c = rgb("#1a1a1a")
      draw.line(P(x - rx * calc.cos(ang * 1deg), y - ry * calc.sin(ang * 1deg)),
        P(x + rx * calc.cos(ang * 1deg), y + ry * calc.sin(ang * 1deg)),
        stroke: (paint: c, thickness: ry * 1.6pt, cap: "round"))
    }
  }
})
