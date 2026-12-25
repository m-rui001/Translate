// =====================================================================
// 图 56.3 —— 数字健康路径/分级诊疗流程（CeTZ 手工重绘）
// 原图 1500×1060 px；左侧患者概况，中间登录/分诊与分级，右侧干预。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 1060
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 6pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let box(x0, y0, x1, y1, body, fill, sz: 6pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke(paint: rgb("#777"), thickness: 0.5pt), radius: 2pt)
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), block(width: (x1 - x0 - 8) * U * 1cm, align(center, text(size: sz, body))))
  }
  let arrow(a, b) = draw.line(a, b, stroke: stroke(thickness: 0.7pt), mark: (end: "stealth", fill: black, size: 3pt))
  let blue = rgb("#C9DAF8")
  let green = rgb("#D9EAD3")
  let yellow = rgb("#FFF2CC")
  let red = rgb("#F4CCCC")
  // 左列：患者档案
  draw.rect(P(15, 20), P(250, 420), fill: rgb("#F7F7F7"), stroke: stroke(thickness: 0.5pt))
  draw.content(P(25, 35), block(width: 220 * U * 1cm, text(size: 6pt)[概况：\ 患者年龄、性别、就业、婚姻状况、教育程度、生活状况、总体健康状况、疼痛强度、合并症等。\ 诊断：\ 就诊原因、紧急程度、近期诊断、症状类型等。]), anchor: "north-west")
  // 右列：患者登记
  draw.rect(P(1320, 20), P(1485, 360), fill: rgb("#F7F7F7"), stroke: stroke(thickness: 0.5pt))
  draw.content(P(1328, 35), block(width: 150 * U * 1cm, text(size: 6pt)[患者登记：\ • 患者年龄、性别、就业、公民身份、教育程度、生活状况\ • 房屋位置、家庭\ • 等等。]), anchor: "north-west")
  // 顶部登录
  box(420, 20, 540, 60, [基层医疗], blue)
  box(600, 20, 720, 60, [病人 ID], blue)
  box(780, 20, 900, 60, [登录], blue)
  box(640, 100, 760, 140, [退出], blue)
  arrow(P(540, 40), P(598, 40)); arrow(P(720, 40), P(778, 40))
  arrow(P(840, 60), P(760, 100))
  // 黄色/绿色分级框
  box(380, 180, 560, 250, [登记/\ 自我声明数据], yellow)
  box(600, 180, 780, 250, [初步临床评估], blue)
  box(820, 180, 1020, 250, [结构化临床信息], green)
  box(1060, 180, 1280, 250, [临床决策支持], blue)
  arrow(P(770, 60), P(470, 180)); arrow(P(560, 215), P(598, 215)); arrow(P(780, 215), P(818, 215)); arrow(P(1020, 215), P(1058, 215))
  // 中央分诊
  box(620, 300, 800, 370, [紧急\ 程度分级？], yellow)
  arrow(P(690, 250), P(690, 298))
  // 中间层级列表
  let rows = (
    ([1级 自我保健], red, 60), ([2级 全科医生], yellow, 120),
    ([3级 非工作时间服务], yellow, 190), ([4级 急诊科], yellow, 260),
  )
  for r in rows {
    let (body, fillc, y) = r
    box(470, 470 + y, 740, 470 + y + 48, body, fillc, sz: 6.5pt)
  }
  // 中间右侧绿色状态
  for i in range(0, 6) {
    let y = 470 + i * 82
    box(830, y, 1080, y + 60, [问诊/治疗\ 状态 #(i + 1)], green)
    box(1120, y, 1300, y + 60, [随访/\ 转诊 #(i + 1)], yellow)
    arrow(P(740, 500 + i * 20), P(828, y + 30)); arrow(P(1080, y + 30), P(1118, y + 30))
  }
  // 底部数据/评估条
  for i in range(0, 4) {
    box(380 + i * 175, 960, 540 + i * 175, 1030, [数据收集与\ 监测 #(i + 1)], blue)
  }
  arrow(P(690, 650), P(690, 958))
  draw.content(
    P(690, 435),
    block(width: 320 * U * 1cm, align(center, text(size: 6.5pt)[根据紧急程度分层护理路径])),
    anchor: "center",
  )
})
