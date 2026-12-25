// 图 5.4  ROS 话题 Odometry 的内容（消息嵌套结构）
// 原图 886×692
#import "_kit.typ": *
#fig(886, 720, wcm: 13, h => {
  let (P, txt, curve) = (h.P, h.txt, h.curve)
  let red = rgb("#e3262b")
  let fs = 12.5pt
  let mono = "Consolas"
  // 第一层：Odometry 消息
  txt(0, 22, [里程计消息：], size: fs, anchor: "west", font: mono)
  txt(112, 68, [STD_MSGS/HEADER HEADER], size: fs, anchor: "west", font: mono)
  txt(112, 108, [STRING CHILD_FRAME_ID], size: fs, anchor: "west", font: mono)
  txt(112, 148, [GEOMETRY_MSGS/POSEWITHCOVARIANCE POSE], size: fs, anchor: "west", font: mono)
  txt(112, 188, [GEOMETRY_MSGS/TWISTWITHCOVARIANCE TWIST], size: fs, anchor: "west", font: mono)
  // 第二层：PoseWithCovariance
  txt(0, 260, [带协方差位姿消息：], size: fs, anchor: "west", font: mono)
  txt(112, 304, [GEOMETRY_MSGS/POSE POSE], size: fs, anchor: "west", font: mono)
  txt(112, 344, [FLOAT64[36] COVARIANCE], size: fs, anchor: "west")
  // 第三层：Pose
  txt(0, 416, [位姿消息：], size: fs, anchor: "west", font: mono)
  txt(112, 462, [GEOMETRY_MSGS/POINT POSITION], size: fs, anchor: "west", font: mono)
  txt(112, 504, [GEOMETRY_MSGS/QUATERNION ORIENTATION], size: fs, anchor: "west", font: mono)
  // 第四层：Point
  txt(0, 566, [点消息：], size: fs, anchor: "west", font: mono)
  txt(112, 612, [FLOAT64 X], size: fs, anchor: "west", font: mono)
  txt(112, 648, [FLOAT64 Y], size: fs, anchor: "west", font: mono)
  txt(112, 684, [FLOAT64 Z], size: fs, anchor: "west", font: mono)
  // 红色弯箭头：TWIST → POSE WITH COVARIANCE
  curve(((856, 190), (888, 215), (874, 258), (800, 270), (700, 274), (590, 268), (528, 260)),
    stroke: st(red, 2pt), mark: (end: "stealth", scale: 0.55, fill: red))
  // POSE → POSE MESSAGE
  curve(((556, 300), (610, 318), (606, 358), (544, 392), (470, 410), (360, 420), (268, 418)),
    stroke: st(red, 2pt), mark: (end: "stealth", scale: 0.55, fill: red))
  // POINT POSITION → POINT MESSAGE
  curve(((636, 464), (700, 490), (720, 540), (668, 572), (560, 592), (430, 596), (300, 582)),
    stroke: st(red, 2pt), mark: (end: "stealth", scale: 0.55, fill: red))
})
