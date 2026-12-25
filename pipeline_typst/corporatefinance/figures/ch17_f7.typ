// 图 17.7 IFRS 机构与准则（IFRS 基金会 → IASB/ISSB → 准则）
#import "../cf_common.typ": *

#fig(685, 208, {
  let blue = rgb("#4472c4")
  let bx(x, y, w, h, s, size: 15) = {
    rect(x, y, w, h, fill: blue, stroke: none, radius: 8)
    tb(x + w / 2, y + h / 2, w - 10, s, size: size, fill: white)
  }
  bx(2, 78, 176, 110, [IFRS], size: 20)
  bx(250, 4, 180, 88, [IASB], size: 17)
  bx(250, 114, 180, 88, [ISSB], size: 17)
  bx(460, 4, 222, 88, [IFRS 准则], size: 16)
  bx(460, 114, 222, 88, [IFRS 可持续性准则], size: 16)
  line(178, 122, 250, 48, color: blue, w: 2.4)
  line(178, 144, 250, 158, color: blue, w: 2.4)
  line(430, 48, 460, 48, color: blue, w: 2.4)
  line(430, 158, 460, 158, color: blue, w: 2.4)
})
