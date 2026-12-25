// 图 8.2 债券的分类（债务工具的树状分类图）
#import "../cf_common.typ": *

#fig(685, 182, {
  let bx(x, y, w, h, s, size: 11) = {
    rect(x, y, w, h, fill: white, stroke: 1.6, color: black, radius: 6)
    tb(x + w / 2, y + h / 2, w - 8, s, size: size)
  }
  bx(2, 66, 132, 48, [债务], size: 12)
  bx(186, 38, 132, 52, [债券（公开债务）])
  bx(186, 102, 132, 52, [私人债务])
  bx(376, 2, 120, 48, [政府债券])
  bx(376, 54, 120, 48, [公司债券])
  bx(488, 56, 128, 48, [有担保公司债券], size: 10.5)
  bx(488, 120, 128, 48, [无担保公司债券], size: 10.5)
  // 连线
  line(134, 84, 186, 64, color: black, w: 1.6)
  line(134, 96, 186, 126, color: black, w: 1.6)
  line(318, 64, 376, 28, color: black, w: 1.6)
  line(318, 78, 376, 78, color: black, w: 1.6)
  line(496, 78, 616, 78, color: black, w: 1.6)
  line(496, 88, 616, 120, color: black, w: 1.6)
})
