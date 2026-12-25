// ============================================================
//  图 9.1（原 ch09_fig1.png） 儿童肥胖病因的概念框架：
//  嵌套层级轴（全球→宏观→中观→微观；多器官→细胞→分子）与时间轴
//  （上游/受孕与生命早期→下游/晚年）在“体现”处交汇，
//  由机会、约束塑造人类行动/行为及其表达。
//  原图 1305×989；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1305
#let H = 989
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let c-arr = rgb("#111111")
  let fill-outer = rgb("#d0d0d0")
  let fill-second = rgb("#ececec")
  let fill-lav = rgb("#d9d9f0")

  // ---------- 左侧大号竖向箭头（上游→下游）----------
  pl(((60, 5), (0, 105), (22, 105), (22, 790), (98, 790), (98, 105), (120, 105)),
     fill: c-arr, stroke: none, close: true)
  rect(22, 828, 98, 880, fill: c-arr, stroke: none)
  rect(22, 917, 98, 968, fill: c-arr, stroke: none)

  // 左侧文字（带下划线）
  txt(125, 130, [上坡], size: 8.0pt, weight: "bold", anchor: "west")
  ln((123, 144), (185, 144), stroke: st(c-ink, 0.8pt))
  txt(115, 505, [下坡/ 水面以上], size: 8.0pt, weight: "bold", anchor: "west")
  ln((113, 519), (385, 519), stroke: st(c-ink, 0.8pt))
  txt(125, 648, [水下], size: 8.0pt, weight: "bold", anchor: "west")
  ln((123, 662), (205, 662), stroke: st(c-ink, 0.8pt))

  // ---------- 顶部标题 ----------
  txt(145, 48, [嵌套层级轴], size: 10.0pt, weight: "bold", anchor: "west")
  ln((143, 64), (565, 64), stroke: st(c-ink, 1.0pt))

  // ---------- 右上方嵌套层级框 ----------
  rect(292, 73, 1215, 440, fill: fill-outer, stroke: st(rgb("#8a8a8a"), 1.4pt))
  rect(322, 145, 1190, 420, fill: fill-second, stroke: st(rgb("#8a8a8a"), 1.2pt))
  rect(360, 235, 1140, 405, fill: fill-lav, stroke: st(rgb("#7b6ba0"), 1.2pt))
  rect(438, 325, 1090, 385, fill: white, stroke: st(c-ink, 1.2pt))
  txt(330, 116, [全球层面], size: 9.2pt, weight: "bold", anchor: "west")
  txt(500, 116, [（地缘政治、经济与环境动态）], size: 7.4pt, anchor: "west")
  txt(360, 200, [宏观层面], size: 9.2pt, weight: "bold", anchor: "west")
  txt(555, 200, [（国家/州及大区域动态）], size: 7.4pt, anchor: "west")
  txt(435, 282, [中观层面], size: 9.2pt, weight: "bold", anchor: "west")
  txt(635, 282, [（工作场所、学校、社区、医疗保健）], size: 7.2pt, anchor: "west")
  txt(500, 356, [微观层面], size: 9.2pt, weight: "bold", anchor: "west")
  txt(635, 356, [（群体、家庭、社会网络等）], size: 7.2pt, anchor: "west")

  // ---------- 右下方嵌套层级框 ----------
  rect(292, 715, 1215, 975, fill: fill-outer, stroke: st(rgb("#8a8a8a"), 1.4pt))
  rect(322, 755, 1190, 940, fill: fill-second, stroke: st(rgb("#8a8a8a"), 1.2pt))
  rect(360, 795, 1140, 878, fill: fill-lav, stroke: st(rgb("#7b6ba0"), 1.2pt))
  rect(438, 765, 1090, 825, fill: white, stroke: st(c-ink, 1.2pt))
  txt(500, 796, [多器官系统层面], size: 9.0pt, weight: "bold", anchor: "west")
  txt(455, 850, [细胞层面], size: 9.0pt, weight: "bold", anchor: "west")
  txt(365, 905, [亚细胞/分子层面], size: 9.0pt, weight: "bold", anchor: "west")
  txt(320, 955, [基因组基础（“河床”）], size: 7.6pt, anchor: "west")

  // ---------- 中央时间轴黑色横带 ----------
  pl(((100, 548), (1195, 548), (1195, 525), (1278, 578), (1195, 630), (1195, 605), (100, 605)),
     fill: c-arr, stroke: none, close: true)
  txt(104, 558, [上游], size: 8.0pt, weight: "bold", fill: white, anchor: "west")
  txt(101, 586, [受孕/生命早期], size: 7.8pt, fill: white, anchor: "west")
  txt(1045, 558, [下游], size: 8.0pt, weight: "bold", fill: white, anchor: "west")
  txt(1045, 586, [生命晚期], size: 7.8pt, fill: white, anchor: "west")

  // 时间轴标题
  txt(1165, 682, [时间轴], size: 8.0pt, weight: "bold")
  ln((1150, 698), (1295, 698), stroke: st(c-ink, 1.0pt))

  // 顶部右侧小箭头（原图右上角）
  arr((1205, 14), (1292, 14), ink: c-ink, t: 1.2pt, scale: 0.5)

  // ---------- 体现胶囊及上层下来的粗箭头 ----------
  arr((555, 440), (555, 692), ink: c-ink, t: 2.4pt, scale: 0.62)
  rect(438, 560, 692, 600, fill: white, stroke: st(c-ink, 1.2pt), radius: 20pt)
  txt(565, 580, [体现], size: 9.4pt, weight: "bold")

  // ---------- 机会 / 约束 / 行为 / 表达 ----------
  rect(572, 438, 815, 478, fill: white, stroke: st(c-ink, 1.2pt), radius: 20pt)
  txt(693, 458, [机会], size: 9.2pt, weight: "bold")
  rect(920, 438, 1160, 478, fill: white, stroke: st(c-ink, 1.2pt), radius: 20pt)
  txt(1040, 458, [约束], size: 9.2pt, weight: "bold")

  // 圆形“人类行动/行为”
  circle(855, 575, 78, fill: rgb("#cccccc"), stroke: st(c-ink, 1.4pt))
  mtext(855, 542, ([人类行动/], [行为]), dy: 28, size: 7.2pt, weight: "bold")
  // 圆周上的三个黑点
  circle(790, 520, 14, fill: c-ink, stroke: none)
  circle(915, 520, 14, fill: c-ink, stroke: none)
  circle(852, 650, 14, fill: c-ink, stroke: none)
  // 连接线
  ln((705, 478), (790, 520), stroke: st(c-ink, 2.0pt))
  ln((1045, 478), (915, 520), stroke: st(c-ink, 2.0pt))
  // 表达胶囊
  rect(742, 690, 985, 728, fill: white, stroke: st(c-ink, 1.2pt), radius: 20pt)
  txt(862, 709, [表达], size: 9.4pt, weight: "bold")
  ln((852, 664), (852, 690), stroke: st(c-ink, 2.0pt))

}, length: 1cm))
