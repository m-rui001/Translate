// 图 16.3 支付及自由现金流的其他公司用途（标出价值毁损项目与股利）
#import "../cf_common.typ": *

#fig(685, 407, {
  let blue = rgb("#4472c4")
  let orange = rgb("#ed7d31")
  let gray = rgb("#a6a6a6")
  let yellow = rgb("#ffc000")
  let dblue = rgb("#2f5597")
  let bx(x, y, w, h, s, fill, tc: white, size: 13) = {
    rect(x, y, w, h, fill: fill, stroke: none, radius: 6)
    tb(x + w / 2, y + h / 2, w - 10, s, size: size, fill: tc)
  }
  bx(2, 162, 128, 72, [公司对自由现金流的运用], blue, size: 12)
  bx(186, 54, 126, 60, "投资", orange)
  bx(186, 162, 126, 60, [留存以建立现金储备], orange, size: 12)
  bx(188, 282, 122, 62, "支付", orange)
  bx(384, 2, 142, 66, [投入价值创造型项目 / 并购], gray, size: 12)
  bx(384, 88, 142, 66, [投入价值毁损型项目 / 并购], gray, size: 12)
  bx(370, 164, 172, 70, "延迟投资", gray, size: 14)
  bx(370, 248, 172, 46, "股利", gray, size: 13)
  bx(370, 312, 172, 46, "回购", gray, size: 13)
  bx(548, 260, 134, 68, "股份回购", yellow, size: 13)
  bx(548, 344, 134, 60, "债务回购", yellow, size: 13)
  let grey = rgb("#bfbfbf")
  line(130, 190, 186, 92, color: orange, w: 1.4)
  line(130, 198, 186, 198, color: orange, w: 1.4)
  line(130, 208, 188, 310, color: orange, w: 1.4)
  line(312, 84, 384, 36, color: grey, w: 1.4)
  line(312, 90, 384, 118, color: grey, w: 1.4)
  line(312, 192, 370, 196, color: grey, w: 1.4)
  line(314, 316, 370, 272, color: grey, w: 1.4)
  line(314, 320, 370, 334, color: grey, w: 1.4)
  line(542, 292, 548, 294, color: yellow, w: 1.4)
  line(542, 348, 548, 374, color: yellow, w: 1.4)
  // 蓝色粗箭头：从价值毁损项目流向股利（左）
  poly(((532, 104), (532, 130), (552, 130), (528, 160), (504, 130), (524, 130), (524, 104)), fill: dblue, stroke: none, close: true)
  poly(((496, 258), (528, 258), (528, 238), (560, 264), (528, 290), (528, 270), (496, 270)), fill: dblue, stroke: none, close: true)
  // 曲线箭头：从股利流向价值毁损项目
  let arc = ()
  for i in range(21) {
    let a = (-40 + i * 10) * 1deg
    arc.push((575 + 72 * calc.cos(a), 200 + 72 * calc.sin(a) * 0.85))
  }
  poly(arc, stroke: 14, color: dblue)
  poly(((500, 186), (528, 168), (524, 198)), fill: dblue, stroke: none, close: true)
})
