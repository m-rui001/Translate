// 图 16.2 发行与资本结构（自由现金流的公司用途：投资、留存、支付）
#import "../cf_common.typ": *

#fig(685, 408, {
  let blue = rgb("#4472c4")
  let orange = rgb("#ed7d31")
  let gray = rgb("#a6a6a6")
  let yellow = rgb("#ffc000")
  let bx(x, y, w, h, s, fill, tc: white, size: 13) = {
    rect(x, y, w, h, fill: fill, stroke: none, radius: 6)
    tb(x + w / 2, y + h / 2, w - 10, s, size: size, fill: tc)
  }
  bx(2, 162, 128, 72, [公司运用自由现金流提升 FV], blue, size: 12)
  bx(186, 54, 126, 60, "投资", orange)
  bx(186, 162, 126, 60, [留存以建立现金储备], orange, size: 12)
  bx(188, 282, 122, 62, "支付", orange)
  // 第二级
  bx(384, 2, 142, 66, [投入价值创造型项目 / 并购], gray, size: 12)
  bx(384, 88, 142, 66, [投入价值毁损型项目 / 并购], gray, size: 12)
  bx(370, 164, 172, 70, "延迟投资", gray, size: 14)
  bx(370, 248, 172, 46, "股利", gray, size: 13)
  bx(370, 312, 172, 46, "回购", gray, size: 13)
  // 第三级
  bx(548, 260, 134, 68, "股份回购", yellow, size: 13)
  bx(548, 344, 134, 60, "债务回购", yellow, size: 13)
  // 连线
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
})
