// 图 17.2  Kinova 机械臂连杆尺寸与各关节坐标系（原图 2067×791）
// 语义：机械臂侧视线稿，标注基座到末端各致动器的坐标原点 O1–O6 与工具坐标系 O_TOOL，
//       尺寸 128.3、115、280、140、130、20、30、28.5，左下为参考坐标系 x-y-z。
#import "_kit.typ": *

#fig(2067, 791, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, arr, pl, txt, curve) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.arr, h.pl, h.txt, h.curve)
  rect(0, 0, 2067, 791, fill: white)
  let blk = rgb("#111111")
  let gry = rgb("#8a8a8a")
  let red = rgb("#d62728")
  let grn = rgb("#1e9e3c")
  let blu = rgb("#1f4fa8")
  let thin = st(blk, 1.4pt)
  let dline = st(blk, 0.9pt, dash: "dashed")

  // 机械臂外轮廓（自下而上：基座 → 大臂 → 弯头 → 小臂 → 手腕 → 夹爪）
  // 基座
  pl(((1010, 690), (1122, 690), (1122, 762), (1010, 762)), fill: rgb("#f2f2f2"), stroke: thin, close: true)
  pl(((1010, 756), (1122, 756), (1122, 770), (1010, 770)), fill: rgb("#dcdcdc"), stroke: thin, close: true)
  txt(1066, 746, [KINOVA], size: 4.2pt, fill: blk, font: "Arial", angle: -90deg)
  // 大臂（竖直细长，底部略弯）
  let arm = (
    (1018, 690), (1018, 520), (1024, 430), (1044, 392), (1110, 376), (1126, 340), (1124, 250),
    (1120, 120), (1104, 86), (1064, 78), (1048, 104), (1040, 200), (1032, 330),
    (1002, 350), (980, 380), (980, 440), (1004, 470), (1010, 520), (1010, 690),
  )
  curve(arm, fill: rgb("#f7f7f7"), stroke: thin, close: true)
  // 内轮廓线
  curve(((1036, 688), (1036, 500), (1044, 440), (1062, 416)), stroke: st(blk, 0.9pt))
  curve(((1046, 380), (1100, 360), (1106, 300), (1098, 160)), stroke: st(blk, 0.9pt))
  curve(((982, 400), (1002, 372), (1036, 356)), stroke: st(blk, 0.9pt))
  // KINOVA 字样（竖排）
  txt(1088, 250, [KINOVA], size: 6.5pt, fill: blk, font: "Arial", angle: -90deg)

  // 手腕段（上部较窄）
  pl(((1040, 86), (1104, 86), (1108, 40), (1044, 40)), fill: rgb("#fafafa"), stroke: thin, close: true)
  // 夹爪（两指张开）
  pl(((994, 66), (1024, 22), (1034, 30), (1010, 70)), fill: rgb("#e6e6e6"), stroke: thin, close: true)
  pl(((1014, 70), (1026, 44), (1038, 50), (1030, 82)), fill: rgb("#e6e6e6"), stroke: thin, close: true)
  pl(((1118, 60), (1142, 16), (1152, 24), (1132, 68)), fill: rgb("#e6e6e6"), stroke: thin, close: true)
  pl(((1122, 72), (1138, 50), (1152, 58), (1140, 88)), fill: rgb("#e6e6e6"), stroke: thin, close: true)
  circle(1058, 86, 12, fill: rgb("#d9d9d9"), stroke: thin)
  circle(1096, 86, 12, fill: rgb("#d9d9d9"), stroke: thin)

  // 坐标系辅助：原点处画三色轴
  let frame(x, y, kind) = {
    // kind: "zy"（z 上、y 右、x 出屏）, "xz", "yz", ...
    if kind == "z+y+" {
      arr((x, y), (x, y - 78), col: blu, t: 2.6pt, scale: 0.55)
      arr((x, y), (x + 78, y), col: grn, t: 2.6pt, scale: 0.55)
      circle(x, y, 9, fill: white, stroke: st(red, 2.2pt))
      circle(x, y, 3.5, fill: red, stroke: none)
    } else if kind == "z+y-" {
      arr((x, y), (x, y - 78), col: blu, t: 2.6pt, scale: 0.55)
      arr((x, y), (x - 78, y), col: grn, t: 2.6pt, scale: 0.55)
      circle(x, y, 9, fill: white, stroke: st(red, 2.2pt))
      circle(x, y, 3.5, fill: red, stroke: none)
    } else if kind == "z-x-" {
      arr((x, y), (x, y - 70), col: blu, t: 2.4pt, scale: 0.55)
      arr((x, y), (x - 74, y), col: red, t: 2.4pt, scale: 0.55)
      circle(x, y, 9, fill: white, stroke: st(grn, 2.2pt))
      circle(x, y, 3.5, fill: grn, stroke: none)
    } else if kind == "x+y+" {
      arr((x, y), (x - 70, y), col: blu, t: 2.4pt, scale: 0.55)
      arr((x, y), (x + 70, y), col: grn, t: 2.4pt, scale: 0.55)
      circle(x, y, 9, fill: white, stroke: st(red, 2.2pt))
      circle(x, y, 3.5, fill: red, stroke: none)
    } else if kind == "x+y-" {
      arr((x, y), (x - 74, y), col: blu, t: 2.4pt, scale: 0.55)
      arr((x, y), (x + 70, y), col: grn, t: 2.4pt, scale: 0.55)
      circle(x, y, 9, fill: white, stroke: st(red, 2.2pt))
      circle(x, y, 3.5, fill: red, stroke: none)
    }
  }
  // 世界坐标系（左下）
  arr((72, 704), (72, 580), col: blu, t: 3pt, scale: 0.6)
  arr((88, 720), (240, 720), col: grn, t: 3pt, scale: 0.6)
  circle(84, 716, 10, fill: white, stroke: st(red, 2.4pt))
  txt(72, 556, [$z$], size: 12pt, fill: blu)
  txt(268, 720, [$y$], size: 12pt, fill: grn)
  txt(34, 738, [$x$], size: 12pt, fill: red)

  // 各关节坐标系
  frame(1066, 760, "z+y+")
  txt(1106, 782, [$O_1$], size: 11pt, fill: blk)
  frame(1062, 540, "x+y+")
  txt(1104, 560, [$O_2$], size: 11pt, fill: blk)
  frame(1052, 372, "z+y+")
  txt(1022, 398, [$O_3$], size: 11pt, fill: blk)
  frame(1082, 388, "z+y-")
  txt(1108, 410, [$O_4$], size: 11pt, fill: blk)
  frame(1064, 244, "z+y+")
  txt(1096, 276, [$O_5$], size: 11pt, fill: blk)
  frame(1044, 104, "z-x-")
  txt(1002, 136, [$O_6$], size: 11pt, fill: blk)
  // 工具坐标系
  arr((1066, 38), (1066, -6), col: blu, t: 2.4pt, scale: 0.5)
  arr((1074, 36), (1150, 36), col: grn, t: 2.4pt, scale: 0.5)
  circle(1066, 38, 9, fill: white, stroke: st(red, 2.2pt))
  txt(1108, 26, [$O_"工具"$], size: 11pt, fill: blk)

  // 尺寸标注（右侧竖列）
  let dim(x, y0, y1, label, tx) = {
    ln((x, y0), (x, y1), stroke: st(blk, 1pt))
    arr((x, y1), (x, y0), col: blk, t: 1pt, scale: 0.4)
    arr((x, y0), (x, y1), col: blk, t: 1pt, scale: 0.4)
    txt(tx, (y0 + y1) / 2, label, size: 11pt, fill: blk, anchor: "west")
  }
  // 130：腕部到工具
  ln((1106, 86), (1290, 86), stroke: dline)
  ln((1158, 36), (1290, 36), stroke: dline)
  dim(1262, 40, 84, [130], 1274)
  // 140：肘部到腕
  ln((1124, 250), (1290, 250), stroke: dline)
  dim(1262, 250, 388, [140], 1274)
  // 280：肩部到肘
  ln((1124, 388), (1290, 388), stroke: dline)
  dim(1262, 388, 540, [280], 1274)
  // 115：基座到肩
  ln((1122, 540), (1290, 540), stroke: dline)
  ln((1122, 694), (1290, 694), stroke: dline)
  dim(1262, 540, 694, [115], 1274)
  // 128.3：基座高
  ln((1122, 760), (1290, 760), stroke: dline)
  dim(1262, 694, 760, [128.3], 1274)
  // 20 / 30：水平尺寸
  ln((1030, 350), (1030, 320), stroke: dline)
  ln((1120, 350), (1120, 320), stroke: dline)
  ln((1030, 330), (1120, 330), stroke: st(blk, 0.9pt))
  arr((1030, 330), (1120, 330), col: blk, t: 0.8pt, scale: 0.35, both: true)
  txt(1012, 334, [20], size: 10pt, fill: blk, anchor: "east")
  ln((1008, 600), (1008, 580), stroke: dline)
  ln((1136, 600), (1136, 580), stroke: dline)
  ln((1008, 590), (1136, 590), stroke: st(blk, 0.9pt))
  arr((1008, 590), (1136, 590), col: blk, t: 0.8pt, scale: 0.35, both: true)
  txt(990, 594, [30], size: 10pt, fill: blk, anchor: "east")

  // 右侧各致动器名称（与 O1–O6 对齐）
  let labels = ((690, [基座], 120), (616, [执行器 1], 0), (540, [执行器 2], 0), (388, [执行器 3], 0),
                (280, [执行器 4], 0), (180, [执行器 5], 0), (76, [执行器 6], 0))
  for (y, t, dx) in labels {
    if y == 690 {
      txt(1340, 690, [基座], size: 12pt, fill: blk, anchor: "west")
      txt(1340, 720, [坐标系], size: 12pt, fill: blk, anchor: "west")
    } else {
      txt(1340, y, t, size: 12pt, fill: blk, anchor: "west")
    }
  }
})
