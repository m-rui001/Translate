// 图 18.3  GitLab 中的 Jupyter 笔记本（原图 1351×858）
// 语义：GitLab 仓库文件的网页截图：顶栏路径 mobile_manip_notebooks / Project1 / Project1-2.ipynb，
//       提交信息 dastoqc initial commit、文件信息 164 lines、若干法语注释的 Python 单元。
#import "_kit.typ": *

#fig(1351, 858, wcm: 14.0, h => {
  let (P, rect, circle, ln, txt) = (h.P, h.rect, h.circle, h.ln, h.txt)
  rect(0, 0, 1351, 858, fill: white)
  let border = rgb("#d6d6d6")
  let gbg = rgb("#f7f7f7")
  let blue = rgb("#1f5fbf")
  let mono = "Courier New"
  let sans = "Arial"

  // 顶栏：分支选择 + 路径 + 按钮
  rect(0, 8, 1351, 44, fill: rgb("#fafafa"), stroke: st(border, 0.8pt))
  rect(8, 12, 106, 40, fill: white, stroke: st(border, 0.8pt), radius: 4pt)
  txt(58, 26, [master  ▾], size: 7.5pt, fill: rgb("#333333"), font: sans)
  txt(122, 26, [mobile_manip_notebooks / Project1 / Project1-2.ipynb], size: 10pt, fill: blue, anchor: "west", font: sans)
  rect(1200, 12, 1280, 40, fill: white, stroke: st(border, 0.8pt), radius: 4pt)
  txt(1240, 26, [转到文件], size: 7.5pt, fill: rgb("#333333"), font: sans)
  rect(1290, 12, 1338, 40, fill: white, stroke: st(border, 0.8pt), radius: 4pt)
  txt(1314, 26, [⋯], size: 9pt, fill: rgb("#333333"), font: sans)

  // 提交信息卡
  rect(4, 56, 1346, 130, fill: white, stroke: st(border, 0.8pt))
  circle(32, 76, 12, fill: rgb("#333333"))
  txt(46, 76, [dastoqc], size: 8pt, fill: rgb("#333333"), anchor: "west", font: sans, weight: "bold")
  txt(108, 76, [初始提交], size: 8pt, fill: rgb("#333333"), anchor: "west", font: sans)
  txt(990, 76, [最新提交 12b91ef 16 天前], size: 7.5pt, fill: rgb("#555555"), anchor: "west", font: sans)
  txt(1260, 76, [⚙ 历史], size: 7.5pt, fill: rgb("#333333"), anchor: "west", font: sans)
  // 贡献者行
  ln((4, 100), (1346, 100), stroke: st(border, 0.6pt))
  txt(28, 112, [1 位贡献者], size: 7.5pt, fill: rgb("#333333"), anchor: "west", font: sans)

  // 文件信息栏
  rect(4, 144, 1346, 194, fill: rgb("#fafafa"), stroke: st(border, 0.8pt))
  txt(20, 165, [可执行文件], size: 7pt, fill: rgb("#333333"), anchor: "west", font: sans, weight: "bold")
  txt(126, 165, [164 行（164 条可执行语句）], size: 7pt, fill: rgb("#333333"), anchor: "west", font: sans)
  txt(280, 165, [4.32 KB], size: 7pt, fill: rgb("#333333"), anchor: "west", font: sans)
  for (x, lab) in ((1010, [<>]), (1060, [原始]), (1124, [追溯])) {
    rect(x, 152, x + 62, 184, fill: white, stroke: st(border, 0.8pt), radius: 3pt)
    txt(x + 31, 164, lab, size: 6.8pt, fill: rgb("#333333"), font: sans)
  }
  // 右侧图标
  for x in (1210, 1250, 1290, 1328) {
    circle(x, 168, 9, fill: none, stroke: st(rgb("#777777"), 1pt))
  }

  // ---------- 笔记本单元 ----------
  let cell(x, y, w, h) = { rect(x, y, x + w, y + h, fill: rgb("#fbfbfb"), stroke: st(rgb("#dcdcdc"), 0.8pt)) }
  let prompt(y, label) = { txt(78, y + 14, label, size: 6.6pt, fill: rgb("#8a8a8a"), font: mono) }

  // 单元 1
  prompt(232, "In [ ]:")
  cell(196, 220, 1146, 54)
  txt(210, 236, [\# Insérez ici le numéro de votre équipe], size: 6.6pt, fill: rgb("#2f6f3f"), anchor: "west", font: mono)
  txt(210, 252, [VOTRE_NUMERO_EQUIPE = 0], size: 6.6pt, fill: rgb("#333333"), anchor: "west", font: mono)

  // 单元 2
  prompt(320, "In [ ]:")
  cell(196, 308, 1146, 112)
  let l2 = (
    [\# Import des paquets requis et configuration du ROS Master],
    [import sys; sys.path.append('/opt/ros/noetic/lib/python3/dist-packages/')],
    [from os import environ],
    [environ['ROS_MASTER_URI'] = "http://localhost:1137{}/".format(VOTRE_NUMERO_EQUIPE)],
    [import rospy],
    [from jackal_msgs.msg import Drive],
  )
  for (i, r) in l2.enumerate() {
    txt(210, 322 + i * 15, r, size: 6.4pt, fill: if i == 0 { rgb("#2f6f3f") } else { rgb("#333333") }, anchor: "west", font: mono)
  }

  // 标题与说明
  txt(110, 440, [脚本配置], size: 15pt, fill: rgb("#1f1f1f"), anchor: "west", font: sans, weight: "bold")
  txt(110, 482, [在此添加机器人的几何参数], size: 7.5pt, fill: rgb("#333333"), anchor: "west", font: sans)

  // 单元 3
  prompt(526, "In [ ]:")
  cell(196, 512, 1146, 86)
  let l3 = (
    [\# Compléter les variables suivantes avec les dimensions du robot en [m]],
    [interwheel_distance = 0.0],
    [left_wheel_radius = 0.0],
    [right_wheel_radius = 0.0],
  )
  for (i, r) in l3.enumerate() {
    txt(210, 526 + i * 16, r, size: 6.4pt, fill: if i == 0 { rgb("#2f6f3f") } else { rgb("#333333") }, anchor: "west", font: mono)
  }

  // 单元 4
  prompt(650, "In [ ]:")
  cell(196, 640, 1146, 52)
  txt(210, 654, [\# Créer et démarrer un nouveau noeud], size: 6.4pt, fill: rgb("#2f6f3f"), anchor: "west", font: mono)
  txt(210, 670, [rospy.init_node('dingo_controller', anonymous=True)], size: 6.4pt, fill: rgb("#333333"), anchor: "west", font: mono)

  // 单元 5
  prompt(748, "In [ ]:")
  cell(196, 736, 1146, 52)
  txt(210, 750, [\# ROS subscribers et publishers], size: 6.4pt, fill: rgb("#2f6f3f"), anchor: "west", font: mono)
  txt(210, 766, [cmd_drive_pub = rospy.Publisher('XXX', Drive, queue_size=1)], size: 6.4pt, fill: rgb("#333333"), anchor: "west", font: mono)

  // 滚动条
  rect(1328, 200, 1342, 840, fill: rgb("#e8e8e8"), stroke: st(rgb("#d0d0d0"), 0.5pt), radius: 3pt)
  rect(1330, 480, 1340, 760, fill: rgb("#b8b8b8"), stroke: none, radius: 3pt)
})
