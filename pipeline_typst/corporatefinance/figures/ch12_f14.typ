// 图 12.14 气候风险情景矩阵（物理风险 × 转型风险，四象限）
#import "../cf_common.typ": *

#fig(685, 426, {
  // 坐标轴
  line(242, 36, 242, 408, color: black, w: 2)
  line(0, 232, 545, 232, color: black, w: 2)
  tc(240, 16, "实物风险", size: 14)
  tc(254, 54, "高", size: 13, anchor: "west")
  tc(4, 214, "低", size: 13, anchor: "west")
  tc(510, 214, "高", size: 13, anchor: "east")
  tc(254, 412, "低", size: 13, anchor: "west")
  tc(556, 248, "转型风险", size: 14, anchor: "west")
  // 四象限文字
  tb(18, 84, 220, [*1) 温室情景* \ • 气温上升 \ • 海平面上升 \ • 几乎没有遏止全球变暖的行动], size: 13, anchor: "north", al: left, lh: 0.65em)
  tb(282, 84, 250, [*2) 行动过少、为时已晚* \ • 气温上升 \ • 海平面上升 \ • 迟来的无序转型], size: 13, anchor: "north", al: left, lh: 0.65em)
  tb(18, 320, 220, [*3) 有序* \ • 全球变暖受限 \ • 及时出台减排政策], size: 13, anchor: "north", al: left, lh: 0.65em)
  tb(282, 300, 250, [*4) 无序* \ • 全球变暖受限 \ • 突然且出乎意料的政策应对], size: 13, anchor: "north", al: left, lh: 0.65em)
})
