// ============================================================
//  图 10.1（原 ch10_fig1.png） 理解 2 型糖尿病风险、预防与治疗的
//  生命历程路径：左侧为预防/治疗/监测、筛查、决定因素三层，
//  横向按孕前→青少年时间轴展开，绿字为共识推荐、红字为待研究领域。
//  原图 1297×700；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1297
#let H = 700
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let grn = rgb("#548235")
  let red = rgb("#c0392b")
  let blu = rgb("#2e75b6")
  let pur = rgb("#7b4fa0")

  // ---------- 左侧三层标签与括号 ----------
  mtext(122, 55, ([预防、], [治疗与], [监测]), dy: 23, size: 7.2pt, weight: "bold", anchor: "west")
  txt(128, 278, [筛查], size: 7.2pt, weight: "bold", anchor: "west")
  mtext(128, 455, ([决定因素、], [风险因素], [T2DM]), dy: 23, size: 7.0pt, weight: "bold", anchor: "west")
  // 蓝色大括号（左侧外框）
  bez((112, 40), (42, 40), (38, 44), (38, 75), stroke: st(blu, 2.2pt))
  ln((38, 75), (38, 455), stroke: st(blu, 2.2pt))
  bez((38, 455), (38, 476), (42, 480), (70, 480), stroke: st(blu, 2.2pt))
  ln((70, 480), (112, 480), stroke: st(blu, 2.2pt))
  // 小蓝箭头（向上）
  arr((10, 380), (10, 200), ink: blu, t: 1.6pt, scale: 0.5)
  // 紫色括号（筛查）
  bez((112, 278), (86, 278), (82, 282), (82, 305), stroke: st(pur, 2.2pt))
  ln((82, 305), (82, 438), stroke: st(pur, 2.2pt))
  bez((82, 438), (82, 456), (86, 460), (112, 460), stroke: st(pur, 2.2pt))
  // 绿色小箭头（向上）
  arr((66, 420), (66, 308), ink: rgb("#70ad47"), t: 1.6pt, scale: 0.5)
  // 顶部横向箭头
  arr((1165, 12), (1290, 12), ink: c-ink, t: 1.4pt, scale: 0.5)

  // ---------- 时间网格（蓝色细线；列边界取自原图）----------
  let vxs = (291, 434, 574, 711, 865, 1000, 1137)
  let hys = (14, 186, 374, 607)
  for xx in vxs {
    ln((xx, 14), (xx, 607), stroke: st(blu, 1.0pt))
  }
  for yy in hys {
    ln((291, yy), (1290, yy), stroke: st(blu, 1.0pt))
  }

  // ---------- 底部时间阶段标签框 ----------
  rect(308, 642, 1288, 687, fill: white, stroke: st(c-ink, 1.2pt))
  let cells = (
    (379, [孕前]), (507, [孕期]), (641, [第一年]), (787, [2–3 岁]),
    (934, [学前]), (1082, [学龄期]), (1205, [青少年]),
  )
  for (cx, lab) in cells {
    txt(cx, 664, lab, size: 5.6pt, weight: "bold")
  }

  // ---------- 上层：预防、治疗、监测 ----------
  txt(448, 24, [糖尿病治疗——], size: 4.4pt, fill: red, anchor: "west")
  txt(448, 40, [2 型糖尿病或 GDM], size: 4.4pt, fill: red, anchor: "west")
  txt(448, 56, [（HAPO 研究）], size: 4.4pt, fill: red, anchor: "west")
  txt(448, 72, [饮食质量], size: 4.4pt, fill: red, anchor: "west")

  // 顶部横向黑色箭头与纵向随访说明
  arr((585, 57), (1045, 57), ink: c-ink, t: 1.4pt, scale: 0.45)
  mtext(800, 75, ([对糖尿病/GDM 母亲所生儿童纵向随访，], [针对高危人群开展靶向干预]), dy: 15, size: 5.6pt, fill: red)

  // 右上：今日研究 / 健康研究 / 社区项目 / 学前肥胖治疗
  txt(1085, 30, [今日研究], size: 5.0pt, fill: red)
  txt(1085, 44, [（治疗）], size: 4.6pt, fill: red)
  txt(1085, 62, [健康研究], size: 5.0pt, fill: grn)
  txt(1085, 76, [（预防）], size: 4.6pt, fill: grn)
  txt(1085, 96, [社区项目], size: 4.8pt, fill: red)
  txt(1085, 110, [（YMCA）], size: 4.8pt, fill: red)
  txt(1085, 124, [TAT], size: 4.8pt, fill: red)
  txt(925, 132, [学前肥胖治疗], size: 5.2pt, fill: red)
  arr((865, 158), (985, 158), ink: c-ink, t: 1.4pt, scale: 0.45)
  txt(1025, 148, [运动试验], size: 5.0pt, fill: red)
  arr((1010, 172), (1150, 172), ink: c-ink, t: 1.4pt, scale: 0.45)
  txt(1175, 148, [减重手术], size: 5.2pt, fill: red, weight: "bold")
  arr((1135, 166), (1190, 166), ink: c-ink, t: 1.4pt, scale: 0.45)

  // 右上角：过渡至成人照护与并发症监测
  txt(1145, 30, [过渡至成人照护], size: 5.0pt, fill: red, anchor: "west")
  mtext(1145, 55, ([糖尿病与代谢], [综合征并发症监测：], [视网膜病变、血压、], [血脂、甘油三酯]), dy: 13, size: 4.4pt, anchor: "west")

  // ---------- 中层：筛查 ----------
  mtext(458, 198, ([糖尿病筛查 @], [第 1 次产前检查，], [然后进行风险分层], [设定最佳增重目标], [戒烟]), dy: 15, size: 4.6pt, fill: grn, anchor: "west")

  arr((585, 213), (1185, 213), ink: c-ink, t: 1.4pt, scale: 0.45)
  txt(820, 238, [“应激”评估：家庭及个体儿童], size: 5.8pt, fill: red, weight: "bold")

  arr((585, 285), (1260, 285), ink: c-ink, t: 1.4pt, scale: 0.45)
  mtext(985, 254, ([高危组：BMI 百分位>85，], [从 1.0 岁或青春期开始筛查 T2DM]), dy: 13, size: 4.4pt, anchor: "west")
  arr((585, 302), (1185, 302), ink: c-ink, t: 1.4pt, scale: 0.45)
  txt(890, 326, [生长轨迹：身高与体重], size: 5.8pt, fill: red, weight: "bold")

  // ---------- 下层：决定因素与生活方式 ----------
  mtext(306, 398, ([母亲 GDM、], [家族 DM 史、BMI、], [吸烟、], [活动水平、], [饮食]), dy: 23, size: 5.2pt, fill: grn, anchor: "west")

  mtext(452, 398, ([GDM、家族], [DM 史、BMI、], [吸烟、高度], [应激、母亲], [饮食质量；], [种族/民族]), dy: 17, size: 4.8pt, fill: grn, anchor: "west")

  mtext(590, 398, ([饮食/喂养——], [营养组成]), dy: 16, size: 5.0pt, fill: red, anchor: "west")
  mtext(590, 470, ([喂养——], [过程]), dy: 16, size: 5.0pt, fill: red, anchor: "west")

  // 指向左侧的粗箭头（生长轨迹反馈）
  arr((878, 382), (755, 382), ink: c-ink, t: 1.4pt, scale: 0.45)
  // 生活方式因素长箭头
  arr((720, 505), (1265, 505), ink: c-ink, t: 1.4pt, scale: 0.45)
  mtext(870, 432, ([生活方式因素：饮食、活动，], [并结合家族史与个体糖尿病风险]), dy: 22, size: 5.8pt, fill: red, weight: "bold")

  // ---------- 左下注释框 ----------
  rect(8, 542, 242, 682, fill: white, stroke: st(c-ink, 1.2pt))
  mtext(20, 558, ([注：绿色表示基于共识文件], [（我们已知的内容）的建议。], [红色表示需要进一步研究的], [领域（即我们知之甚少的], [领域）。]), dy: 22, size: 5.4pt, anchor: "west")
}, length: 1cm))
