// 图 14.2  移动机器人相关安全标准的适用范围决策图（改编自 ANSI/RIA R15.08）
// 原图 1354×1135
#import "_kit.typ": *
#fig(1354, 1135, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let blue = rgb("#1f6f9a")
  let green = rgb("#3f9a4f")
  let red = rgb("#b83a3a")
  let lw = st(blk, 1.6pt)
  // 背景色块（先画）
  rect(610, 90, 1354, 1135, fill: rgb("#aee0f4"), stroke: none)
  rect(610, 218, 1162, 1135, fill: white, stroke: none)
  rect(0, 565, 512, 1135, fill: rgb("#bfe8c6"), stroke: none)
  rect(512, 565, 914, 1135, fill: rgb("#f6c5c9"), stroke: none)
  // 起始/结束椭圆
  let oval(x0, y0, x1, y1, rows, size: 12pt) = {
    rect(x0, y0, x1, y1, fill: white, stroke: lw, radius: ((y1 - y0) / 2) * 1pt)
    let cy = (y0 + y1) / 2
    for (i, r) in rows.enumerate() {
      txt((x0 + x1) / 2, cy + (i - (rows.len() - 1) / 2) * 15, r, size: size)
    }
  }
  let diamond(cx, cy, hw, hh, rows, size: 12pt) = {
    pl(((cx, cy - hh), (cx + hw, cy), (cx, cy + hh), (cx - hw, cy)), fill: white, stroke: lw, close: true)
    let rowsh = rows.len() * 15
    for (i, r) in rows.enumerate() {
      txt(cx, cy + (i - (rows.len() - 1) / 2) * 15, r, size: size)
    }
  }
  let box(x0, y0, x1, y1, rows, size: 12pt) = {
    rect(x0, y0, x1, y1, fill: white, stroke: lw)
    for (i, r) in rows.enumerate() {
      txt((x0 + x1) / 2, (y0 + y1) / 2 + (i - (rows.len() - 1) / 2) * 15, r, size: size)
    }
  }
  let a(a, b) = arr(a, b, col: blk, t: 2pt, scale: 0.55)
  // 流程节点
  oval(447, 14, 583, 60, ("START",), size: 13pt)
  diamond(515, 152, 140, 56, ("Industrial", "Application?"), size: 12pt)
  diamond(515, 333, 132, 55, ("Mobile", "Platform?"), size: 12pt)
  diamond(515, 500, 116, 52, ("Navigation?",), size: 12pt)
  diamond(1058, 420, 102, 50, ("Manipulator", "(3+ axes)?"), size: 12pt)
  box(164, 602, 446, 666, ("Autonomous Mobile Robot", "(AMR)"), size: 12pt)
  box(612, 602, 894, 666, ("Automatic Guided Vehicle", "(AGV)"), size: 12pt)
  diamond(305, 750, 112, 62, ("Attachment", "Type?"), size: 12pt)
  diamond(750, 750, 112, 62, ("Attachment", "Type?"), size: 12pt)
  box(5, 880, 190, 946, ("IMR Type A", "AMR"), size: 12pt)
  box(205, 880, 405, 946, ("IMR Type B", "AMR w/Attachment"), size: 12pt)
  box(428, 880, 595, 946, ("IMR Type C", "Mobile Manipulator"), size: 12pt)
  oval(2, 1008, 548, 1072, ("Industrial Mobile Robot", "[参见 ANSI/RIA R15.08]"), size: 12pt)
  oval(630, 1008, 984, 1072, ("Automatic Guided Vehicle", "(AGV)", "[参见 ANSI/ITSDF B56.5]"), size: 11pt)
  oval(910, 1018, 1162, 1074, ("Industrial Robot (System)", "[参见 ANSI/RIA R15.06]"), size: 12pt)
  oval(1182, 1018, 1340, 1074, ("END",), size: 13pt)
  // 连线
  a((515, 60), (515, 96))
  txt(536, 150, "否", size: 12pt, anchor: "west")
  ln((655, 152), (1225, 152), stroke: lw)
  ln((1225, 152), (1225, 1000), stroke: lw)
  a((1225, 1000), (1225, 1018))
  txt(515, 196, "是", size: 12pt)
  a((515, 208), (515, 278))
  txt(634, 330, "否", size: 12pt, anchor: "west")
  ln((647, 333), (885, 333), stroke: lw)
  ln((885, 333), (885, 420), stroke: lw)
  a((885, 420), (956, 420))
  txt(1100, 405, "否", size: 12pt)
  ln((1160, 420), (1225, 420), stroke: lw)
  txt(1040, 478, "是", size: 12pt)
  a((1058, 470), (1058, 1018))
  txt(515, 392, "是", size: 12pt)
  a((515, 388), (515, 448))
  txt(300, 470, "AUTONOMOUS", size: 12pt)
  ln((399, 500), (300, 500), stroke: lw)
  ln((300, 500), (300, 602), stroke: lw)
  a((300, 598), (300, 602))
  txt(640, 486, "MANUAL", size: 12pt, anchor: "west")
  ln((631, 500), (885, 500), stroke: lw)
  ln((885, 500), (885, 420), stroke: lw)
  txt(568, 542, "GUIDED", size: 12pt, anchor: "west")
  ln((540, 552), (540, 580), stroke: lw)
  ln((540, 580), (750, 580), stroke: lw)
  a((750, 580), (750, 602))
  // AMR 分支
  a((305, 666), (305, 688))
  txt(192, 714, "无", size: 12pt)
  ln((193, 750), (95, 750), stroke: lw)
  ln((95, 750), (95, 880), stroke: lw)
  a((95, 876), (95, 880))
  txt(430, 712, "机械臂（3 轴以上）", size: 12pt)
  ln((417, 750), (512, 750), stroke: lw)
  ln((512, 750), (512, 880), stroke: lw)
  a((512, 876), (512, 880))
  txt(305, 798, "其他", size: 12pt)
  a((305, 812), (305, 880))
  a((98, 946), (98, 1008))
  a((305, 946), (305, 1008))
  a((512, 946), (512, 1008))
  // AGV 分支
  a((750, 666), (750, 688))
  txt(878, 714, "无", size: 12pt)
  ln((862, 750), (898, 750), stroke: lw)
  ln((898, 750), (898, 868), stroke: lw)
  ln((898, 868), (750, 868), stroke: lw)
  a((750, 868), (750, 846))
  txt(750, 798, "其他", size: 12pt)
  a((750, 812), (750, 1008))
  // 区域大标签
  txt(60, 520, "AMR", size: 30pt, fill: green)
  txt(885, 545, "AGV", size: 30pt, fill: red)
  txt(985, 38, "基本与通用机械安全标准", size: 22pt, fill: blue)
  txt(985, 68, "且技术规范仍然适用。", size: 22pt, fill: blue)
})
