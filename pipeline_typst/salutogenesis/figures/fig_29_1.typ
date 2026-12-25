// =====================================================================
// 图 29.1 —— 学校健康促进干预逻辑模型（CeTZ 手工重绘）
// 原图 1500×1092 px；Inputs → Intervention → Outputs → Outcomes 表格。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 1092
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 5.6pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let band(x0, x1, body) = {
    draw.rect(P(x0, 10), P(x1, 50), fill: rgb("#8DB4E2"), stroke: stroke(paint: rgb("#5B8FC0"), thickness: 0.4pt))
    draw.content(P((x0 + x1) / 2, 30), text(size: 7pt, weight: "bold", body), anchor: "center")
  }
  band(15, 140, [输入])
  band(150, 380, [干预])
  band(390, 690, [输出])
  band(700, 1230, [结果])
  let sub(x0, x1, y0, y1, body) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#CFE0F3"), stroke: stroke(paint: rgb("#6B97C6"), thickness: 0.4pt))
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 6pt, weight: "bold", body), anchor: "center")
  }
  sub(155, 260, 55, 88, [干预])
  sub(265, 380, 55, 88, [参加者])
  sub(395, 510, 55, 88, [活动])
  sub(515, 685, 55, 88, [产品展示])
  sub(705, 870, 55, 88, [短期])
  sub(875, 1050, 55, 88, [中期])
  sub(1055, 1225, 55, 88, [长期])
  sub(705, 850, 95, 128, [健康行为])
  sub(855, 1010, 95, 128, [健康成果])
  sub(1015, 1225, 95, 128, [健康成果])
  let look(x0, x1, y0, y1, body, fill: rgb("#EAF1FA")) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke(paint: rgb("#9DB9D6"), thickness: 0.4pt), radius: 2pt)
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), block(width: (x1 - x0 - 10) * U * 1cm, align(left, text(size: 4.8pt, body))))
  }
  look(15, 140, 60, 980, [资源：\ • 资金与人员\ • 工作组会议\ • 培训与辅导\ • 材料\ • 手册\ • 在线资源\ • 专业平台\ • 学校董事会\ • 政策背景\ • 世界卫生组织、联合国教科文组织、欧洲委员会、健康促进学校\ • 数据收集与评估\ • 学校记录\ • 数据管理\ • 共享平台])
  // Intervention 三个子框
  for (i, y0) in (95, 330, 560).enumerate() {
    look(155, 380, y0, y0 + 210, [干预内容：[#(i + 1)]] )
  }
  // 中间活动/产出小框
  for r in range(0, 9) {
    let y0 = 100 + r * 92
    look(388, 510, y0, y0 + 84, [活动组 #(r + 1)：课程、政策、环境、学校社区])
    look(515, 685, y0, y0 + 84, [产出 #(r + 1)：学校层面的采纳与组织变革])
  }
  // 右侧短/中/长期结果小框
  for r in range(0, 8) {
    let y0 = 105 + r * 98
    look(705, 870, y0, y0 + 80, [短期结果 #(r + 1)：知识、意识、动机、技能])
    look(875, 1050, y0, y0 + 80, [中期结果 #(r + 1)：行为、环境、学校氛围])
    look(1055, 1225, y0, y0 + 80, [长期结果 #(r + 1)：健康、公平、可持续性])
  }
  // 底部说明条
  draw.rect(P(15, 1000), P(1230, 1040), fill: rgb("#D8E4F1"), stroke: stroke(paint: rgb("#6B97C6"), thickness: 0.4pt))
  draw.content(P(622, 1020), text(size: 6pt)[社会人口与环境因素，如社会资本、社会不平等、个人、家庭或地区层面的匮乏、住房条件、性别、族裔、国家和文化背景], anchor: "center")
})
