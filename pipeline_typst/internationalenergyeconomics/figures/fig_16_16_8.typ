// ============================================================
// 图 16.8：电力系统灵活性资源按响应时间与布置位置的分布示意
// 原图 843×667 px；气泡/椭圆分类图（颜色=资源类型，位置=时间/地点）
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 12.66cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 843
#let H = 667

#canvas(length: 16cm / 843, {
  rect(0, 0, W, H, fill: white)
  let yel = rgb("#f5c242").transparentize(40%)
  let grn = rgb("#7cc576").transparentize(40%)
  let blu = rgb("#7ec8e3").transparentize(40%)
  let org = rgb("#f08a5d").transparentize(40%)

  // 顶部横轴（时间尺度）
  arrow(82, 62, 820, 62, col: ink, w: 1.4pt, markscale: 0.35)
  rtxt(56, 76, "选址（何处）", size: 9pt, fill: ink, weight: "bold")
  txt(452, 18, "时长（何时）", size: 9pt, fill: ink, weight: "bold")
  let times = ((160, "秒"), (330, "分钟"), (455, "小时"), (620, "天"), (790, "月"))
  for (x, s) in times { txt(x, 52, s, size: 8.5pt, fill: ink) }
  // 时间轴下方功能标签
  txt(190, 80, "调频", size: 8pt, fill: ink)
  txt(343, 80, "运行备用", size: 8pt, fill: ink)
  txt(520, 80, "负荷平衡", size: 8pt, fill: ink)
  txt(700, 80, "季节性套利", size: 8pt, fill: ink)

  // 左侧纵轴（布置位置）
  arrow(82, 100, 82, 580, col: ink, w: 1.4pt, markscale: 0.35)
  rtxt(28, 300, "选址（何处）", size: 9pt, fill: ink, weight: "bold")
  rtxt(58, 190, "集中式/输电侧", size: 8.5pt, fill: ink, weight: "bold")
  rtxt(58, 455, "终端用户/分布式", size: 8.5pt, fill: ink, weight: "bold")
  rtxt(92, 248, "输电网运营商/公用事业", size: 8pt, fill: ink)
  rtxt(92, 455, "第三方/配电网运营商/公用事业", size: 8pt, fill: ink)

  // 各类资源椭圆（中心 x、中心 y、rx、ry、填充、标签、标签 y 偏移）
  ellipse(380, 168, 142, 40, fill: yel)
  txt(380, 165, "抽水蓄能", size: 8.5pt, fill: ink)
  ellipse(585, 98, 112, 34, fill: grn)
  txt(585, 96, "互联线路", size: 8.5pt, fill: ink)
  ellipse(700, 138, 92, 44, fill: blu)
  txt(700, 130, "电转燃料/", size: 8.5pt, fill: ink)
  txt(700, 146, "氢气", size: 8.5pt, fill: ink)
  ellipse(560, 238, 152, 40, fill: blu)
  txt(560, 236, "灵活发电", size: 8.5pt, fill: ink)
  ellipse(300, 300, 116, 64, fill: yel)
  txt(300, 296, "电池储能", size: 8.5pt, fill: ink)
  ellipse(492, 332, 94, 42, fill: org)
  txt(492, 330, "需求响应", size: 8.5pt, fill: ink)
  ellipse(255, 428, 66, 48, fill: grn)
  txt(255, 418, "数字电网/", size: 8.5pt, fill: ink)
  txt(255, 434, "物联网", size: 8.5pt, fill: ink)
  txt(255, 450, "事项", size: 8.5pt, fill: ink)
  ellipse(345, 462, 56, 42, fill: blu)
  txt(345, 450, "虚拟", size: 8.5pt, fill: ink)
  txt(345, 466, "电力", size: 8.5pt, fill: ink)
  txt(345, 482, "电厂", size: 8.5pt, fill: ink)
  ellipse(492, 436, 78, 40, fill: org)
  txt(492, 434, "智能充电", size: 8.5pt, fill: ink)

  // 底部图例
  let lg = ((rgb("#f5c242"), "储能", 130), (rgb("#6bbf5a"), "电网升级", 320), (rgb("#4fadd6"), "灵活发电", 500), (rgb("#e26440"), "需求侧灵活性", 690))
  for (col, lab, x) in lg {
    rect(x, 636, 11, 11, fill: col)
    txt(x + 17, 642, lab, size: 7.8pt, fill: ink, anchor: "west")
  }
})
