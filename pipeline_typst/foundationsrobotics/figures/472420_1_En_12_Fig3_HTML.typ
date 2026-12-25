// 图 12.3  Creo Parametric 中的驱动关节装配体与完整模型树（原图 1358×841）
// 语义：Creo Parametric Student Edition 界面截图：顶部标题与功能区，左侧展开的 Model Tree
//       显示 DRIVE_JOINT_SKEL.PRT 下的基准面/轴/点等 26 项特征，右侧视口显示带齿轮与同步带的
//       长臂装配体，底部状态栏提示图层状态已更改。
#import "_kit.typ": *

#fig(1358, 841, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1358, 762, fill: rgb("#e9e9e9"))
  let mono = "Arial"

  // ---------- 标题栏 ----------
  rect(0, 0, 1358, 30, fill: rgb("#dee7ee"))
  txt(10, 15, [creo  \*], size: 10pt, fill: rgb("#1f5f7a"), anchor: "west", font: mono, weight: "bold")
  txt(640, 15, [DRIVE_JOINT (Active) - Creo Parametric Student Edition (for educational use only)], size: 7pt, fill: rgb("#333333"), anchor: "center", font: mono)
  for i in range(0, 3) { rect(1300 + i * 16, 10, 1306 + i * 16, 20, fill: rgb("#555555"), stroke: none) }

  // ---------- 选项卡 ----------
  rect(0, 30, 1358, 58, fill: rgb("#eef2f5"))
  rect(4, 30, 54, 58, fill: rgb("#2e8b57"))
  txt(29, 44, [文件], size: 7pt, fill: white, font: mono)
  let tabs = ((84, "模型"), (160, "Analysis"), (236, "Live Simulation"), (336, "Annotate"),
              (420, "Manikin"), (488, "Tools"), (544, "View"), (600, "Framework"), (686, "Applications"))
  for (x, t) in tabs {
    txt(x, 44, t, size: 7pt, fill: rgb("#333333"), font: mono)
  }
  // 右上搜索框与头像
  rect(1008, 34, 1190, 54, fill: white, stroke: st(rgb("#b8c0c6"), 0.8pt))
  circle(1328, 44, 9, fill: rgb("#7a9ab0"), stroke: none)

  // ---------- 功能区 ----------
  rect(0, 58, 1358, 142, fill: rgb("#f4f6f8"), stroke: st(rgb("#c9d0d5"), 0.8pt))
  let groups = (
    (30, "Regenerate", "Operations"), (110, "Copy", "Get Data"), (188, "Assemble", "Component"),
    (292, "Plane", "Datum"), (380, "Sketch", "Datum"), (458, "Hole", "Cut & Surface"),
    (540, "Extrude", "Cut & Surface"), (626, "Pattern", "Modifiers"), (712, "Manage Views", "Model Display"),
    (806, "Appearances", "Model Display"), (892, "Perspective View", "Model Display"),
    (982, "Component Interface", "Model Intent"), (1070, "Publish Geometry", "Model Intent"),
    (1160, "Family Table", "Model Intent"), (1244, "Bill of Materials", "Investigate"),
  )
  for (x, t, grp) in groups {
    // 图标（简化小方块）
    rect(x - 14, 72, x + 14, 100, fill: rgb("#d9e4ec"), stroke: st(rgb("#9fb3c0"), 0.8pt), radius: 2pt)
    txt(x, 114, t, size: 4.3pt, fill: rgb("#333333"), anchor: "center", font: mono)
  }
  txt(30, 132, [操作], size: 5pt, fill: rgb("#666666"), anchor: "center", font: mono)
  txt(188, 132, [组件], size: 5pt, fill: rgb("#666666"), anchor: "center", font: mono)
  txt(292, 132, [基准], size: 5pt, fill: rgb("#666666"), anchor: "center", font: mono)
  txt(292, 132, [基准], size: 5pt, fill: rgb("#666666"), anchor: "center", font: mono)
  txt(626, 132, [修饰符], size: 5pt, fill: rgb("#666666"), anchor: "center", font: mono)
  txt(850, 132, [模型显示], size: 5pt, fill: rgb("#666666"), anchor: "center", font: mono)
  txt(1050, 132, [模型意图], size: 5pt, fill: rgb("#666666"), anchor: "center", font: mono)
  txt(1280, 132, [检查], size: 5pt, fill: rgb("#666666"), anchor: "center", font: mono)

  // ---------- 左侧模型树 ----------
  rect(0, 142, 372, 809, fill: white, stroke: st(rgb("#c9d0d5"), 0.8pt))
  rect(0, 142, 372, 168, fill: rgb("#eef2f5"))
  txt(14, 156, [模型树], size: 6.8pt, fill: rgb("#333333"), anchor: "west", font: mono, weight: "bold")
  txt(14, 180, [模型树], size: 6.4pt, fill: rgb("#333333"), anchor: "west", font: mono)
  // 搜索框
  rect(10, 188, 282, 210, fill: white, stroke: st(rgb("#c0c8ce"), 0.8pt))
  txt(120, 216, [Feat \#], size: 6pt, fill: rgb("#333333"), anchor: "center", font: mono)
  // 树条目
  let tree = (
    ("DRIVE_JOINT.ASM", 0, false), ("DRIVE_JOINT_SKEL.PRT", 0, true), ("Bodies (1)", 1, false),
    ("RIGHT", 2, false), ("TOP", 2, false), ("FRONT", 2, false), ("FULL_SIDE_VIEW", 2, false),
    ("A_1", 2, false), ("A_2", 2, false), ("A_3", 2, false), ("PULLEY_CENTRE_TOP", 2, false),
    ("Datum Point id 61", 2, false), ("Datum Point id 64", 2, false),
    ("MOTOR_PULLEYS_TOP", 2, false), ("PNT8", 2, false), ("PNT12", 2, false),
    ("GEAR_ARMS_TOP", 2, false), ("A_5", 2, false), ("PNT11", 2, false),
    ("LOWER_ARMS_TOP", 1, false), ("MOTOR_END_SIDE_INNER", 2, false),
    ("MOTOR_SHAFT_SIDE_INNER", 2, false), ("MOTOR_PROFILE_FRONT", 2, false),
    ("A_6", 2, false), ("A_8", 2, false), ("A_9", 2, false), ("A_10", 2, false),
  )
  let featno = (1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 19, 20, 21, 22, 23, 24, 25, 26)
  for (i, (name, dep, folder)) in tree.enumerate() {
    let y = 226 + i * 18.2
    if y > 722 { break }
    // 小图标
    rect(20 + dep * 10, y - 4, 30 + dep * 10, y + 4, fill: if folder { rgb("#7aa8c8") } else { rgb("#cfd8de") }, stroke: st(rgb("#7f8c94"), 0.5pt))
    txt(38 + dep * 10, y - 4, name, size: 4.9pt, fill: rgb("#222222"), anchor: "west", font: mono)
    if i - 1 >= 0 and i - 1 < featno.len() {
      txt(332, y - 4, str(featno.at(i - 1)), size: 5.4pt, fill: rgb("#444444"), anchor: "east", font: mono)
    }
  }
  // 滚动条
  rect(352, 188, 364, 799, fill: rgb("#e4e8ea"), stroke: st(rgb("#c0c8ce"), 0.5pt))
  rect(354, 210, 362, 330, fill: rgb("#aab4ba"), stroke: none)

  // ---------- 右侧视口 ----------
  rect(372, 142, 1358, 809, fill: rgb("#f3f4f6"))
  // 视口工具条
  for i in range(0, 14) {
    rect(660 + i * 28, 148, 682 + i * 28, 170, fill: rgb("#dfe5e9"), stroke: st(rgb("#b8c2c8"), 0.6pt), radius: 2pt)
  }
  // 装配体：从右上斜向左下的长臂（两板夹齿轮与带）
  let arm = rgb("#c4c6c8")
  let arm-d = rgb("#8f9296")
  let arm-l = rgb("#e3e4e5")
  // 主长框（斜向）
  let A = (1010, 200)
  let B = (470, 660)
  // 上下两条导轨
  pl((A, (A.at(0) - 80, A.at(1) - 40), (B.at(0) - 80, B.at(1) - 40), B), fill: arm, stroke: st(arm-d, 1.6pt), close: true)
  pl(((A.at(0) - 10, A.at(1) + 34), (A.at(0) - 96, A.at(1) + 4), (B.at(0) - 88, B.at(1) - 10), (B.at(0) - 26, B.at(1) + 24)),
     fill: rgb("#b2b5b8"), stroke: st(arm-d, 1.6pt), close: true)
  // 右端大块（电机/外壳）
  pl(((1096, 150), (1296, 198), (1290, 318), (1240, 336), (1070, 292), (1064, 200)),
     fill: arm-l, stroke: st(arm-d, 1.8pt), close: true)
  pl(((1064, 200), (1096, 150), (1270, 194), (1240, 244), (1070, 240)), fill: rgb("#d6d8da"), stroke: st(arm-d, 1.4pt), close: true)
  // 中部齿轮（大带轮）
  circle(820, 420, 54, fill: rgb("#b0b3b6"), stroke: st(arm-d, 2pt))
  circle(820, 420, 38, fill: arm-l, stroke: st(arm-d, 1.6pt))
  circle(820, 420, 16, fill: rgb("#8c9094"), stroke: st(arm-d, 1pt))
  for i in range(0, 20) {
    let a = (i * 18) * 1deg
    ln((820 + 44 * calc.cos(a), 420 + 44 * calc.sin(a)), (820 + 54 * calc.cos(a), 420 + 54 * calc.sin(a)), stroke: st(arm-d, 1.6pt))
  }
  // 小带轮
  circle(712, 546, 30, fill: rgb("#b0b3b6"), stroke: st(arm-d, 1.8pt))
  circle(712, 546, 20, fill: arm-l, stroke: st(arm-d, 1.2pt))
  // 同步带（两轮外公切连线）
  ln((766, 380), (682, 522), stroke: st(rgb("#333333"), 4pt))
  ln((872, 448), (760, 574), stroke: st(rgb("#333333"), 4pt))
  // 左侧小齿轮与轴
  circle(560, 640, 34, fill: rgb("#b0b3b6"), stroke: st(arm-d, 1.8pt))
  circle(560, 640, 14, fill: rgb("#8c9094"), stroke: st(arm-d, 1pt))
  // 长轴与圆柱
  ln((690, 530), (540, 650), stroke: st(rgb("#9a9da0"), 12pt))
  ln((690, 530), (540, 650), stroke: st(rgb("#c9ccce"), 5pt))
  // 端部关节
  circle(1236, 262, 22, fill: rgb("#9a9da0"), stroke: st(arm-d, 1.6pt))
  circle(1236, 262, 9, fill: rgb("#666666"), stroke: none)

  // ---------- 底部状态栏 ----------
  rect(0, 809, 1358, 841, fill: rgb("#eef2f5"), stroke: st(rgb("#c9d0d5"), 0.8pt))
  circle(14, 825, 5, fill: rgb("#2e8b57"), stroke: none)
  txt(28, 820, [图层状态已成功更改。重新绘制即可查看结果。], size: 6.4pt, fill: rgb("#333333"), anchor: "west", font: mono)
  rect(1168, 815, 1344, 835, fill: white, stroke: st(rgb("#b8c0c6"), 0.8pt))
  txt(1256, 820, [几何], size: 6.4pt, fill: rgb("#333333"), anchor: "center", font: mono)
})
