// =====================================================================
// 图 4.63 —— 集成过程设计方法学六步流程与体系定义
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_63.png（1062×386 px）
//
// 上排 7 个圆角框：Step 1 System & Goals（深灰）→ Step 2 Influence
//   identification → Step 3 Prescreening of the system → Step 4a Unit design
//   for plant operation → Step 4b Controlla-bility Analysis → Step 5 Full
//   system mapping → Step 6 Equipment dimensioning，框间以黑色细箭头相连。
// 下方大圆角灰框给出体系定义的三栏内容（目标、限制、组分体系）。
// 虚线自 Step 1 左下角沿左侧下行，再斜向右上方连至底部说明框。
// 坐标全部取自原图像素。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 20 / 1062
#set page(width: 20cm, height: 386 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn", top-edge: 0.75em)

#let P(x, y) = (x * u, -y * u)
#let lw(px) = px * u * 28.346 * 1pt
#let ink = rgb("#111111")
#let c-dark = rgb("#6D6E70")    // Step 1 深灰框
#let c-grey = rgb("#BBBDC0")    // 其余步骤框与底部说明框

// 圆角流程框（文字居中，按行换行）
#let step(x0, x1, y0, y1, fillc, body) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 7 * u, fill: fillc, stroke: none)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), body, anchor: "center")
}
// 框间箭头
#let flow-arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: stroke(paint: ink, thickness: lw(2.2)))
  draw.line(P(x1, y), P(x1 - 10, y - 8), stroke: stroke(paint: ink, thickness: lw(2.2)))
  draw.line(P(x1, y), P(x1 - 10, y + 8), stroke: stroke(paint: ink, thickness: lw(2.2)))
}
// 项目符号列表的方点
#let bullet(x, y) = draw.rect(P(x - 2.5, y - 2.5), P(x + 2.5, y + 2.5), fill: ink, stroke: none)

#canvas({
  draw.rect(P(0, 0), P(1062, 386), fill: white, stroke: none)

  // ================= 上排：七个步骤框 =================
  // 各框 x 范围（宽约 112 px），y 范围 12–114
  let bxs = ((12, 125), (167, 278), (321, 432), (475, 586), (628, 740), (782, 894), (936, 1048))
  step(bxs.at(0).at(0), bxs.at(0).at(1), 12, 114, c-dark, text(size: 9pt)[第 1 步\系统和\目标])
  step(bxs.at(1).at(0), bxs.at(1).at(1), 12, 114, c-grey, text(size: 9pt)[第2步\影响\识别])
  step(bxs.at(2).at(0), bxs.at(2).at(1), 12, 114, c-grey, text(size: 9pt)[第 3 步\系统\预筛查])
  step(bxs.at(3).at(0), bxs.at(3).at(1), 12, 114, c-grey, text(size: 9pt)[第4a步\单元设计\用于工厂\设计])
  step(bxs.at(4).at(0), bxs.at(4).at(1), 12, 114, c-grey, text(size: 9pt)[第4b步\可控性\性分析])
  step(bxs.at(5).at(0), bxs.at(5).at(1), 12, 114, c-grey, text(size: 9pt)[第 5 步\全系统\映射])
  step(bxs.at(6).at(0), bxs.at(6).at(1), 12, 114, c-grey, text(size: 9pt)[第 6 步\设备\尺寸确定])

  // 框间箭头（y = 64）
  for i in range(0, 6) {
    flow-arrow(bxs.at(i).at(1) + 3, bxs.at(i + 1).at(0) - 3, 64)
  }

  // ================= 连接虚线 =================
  // 自 Step 1 左下角 (12,114) 竖直向下至 (12,180)，再略向下倾斜至说明框右上 (1000,188)
  draw.line(P(12, 114), P(12, 180), stroke: stroke(paint: ink, thickness: lw(2.0), dash: (lw(10), lw(9))))
  draw.line(P(12, 180), P(1000, 188), stroke: stroke(paint: ink, thickness: lw(2.0), dash: (lw(10), lw(9))))

  // ================= 底部说明框 =================
  draw.rect(P(13, 188), P(1048, 372), radius: 9 * u, fill: c-grey, stroke: none)

  // 标题
  draw.content(P(25, 207), text(size: 9.5pt)[系统要求/系统规格的定义和组件系统的选择], anchor: "west")

  // --- 第一栏：系统要求（目标） ---
  draw.content(P(80, 243), text(size: 9.5pt, style: "italic")[系统要求（目标）], anchor: "west")
  let col1 = ("增溶作用", "组分分布", "期望的吞吐量，", "最大停留时间，", "分离质量")
  for (i, t) in col1.enumerate() {
    bullet(101, 261 + i * 20)
    draw.content(P(110, 261 + i * 20), text(size: 9.5pt, t), anchor: "west")
  }

  // --- 第二栏：系统限制 ---
  draw.content(P(421, 243), text(size: 9.5pt, style: "italic")[系统限制], anchor: "west")
  bullet(523, 261)
  draw.content(P(532, 261), text(size: 9.5pt)[可用设备], anchor: "west")
  bullet(523, 281)
  draw.content(P(532, 281), text(size: 9.5pt)[可用传感器], anchor: "west")
  bullet(523, 301)
  draw.content(P(532, 301), text(size: 9.5pt)[温度限制], anchor: "west")
  draw.content(P(542, 321), text(size: 9.5pt, "/压力"), anchor: "west")

  // --- 第三栏：组分体系 ---
  draw.content(P(736, 243), text(size: 9.5pt, style: "italic")[组件系统], anchor: "west")
  bullet(841, 261)
  draw.content(P(850, 261), text(size: 9.5pt)[系统性选择], anchor: "west")
  draw.content(P(850, 281), text(size: 9.5pt)[表面活性剂], anchor: "west")
  bullet(841, 301)
  draw.content(P(850, 301), text(size: 9.5pt)[可能的反应], anchor: "west")
  draw.content(P(850, 321), text(size: 9.5pt)[副产品], anchor: "west")
})
