// =====================================================================
// 图 2.32 —— 辐射诱发的基因组不稳定性（RIGI）三阶段：
// INITIATION（起始）/ PERPETUATION（维持）/ INDUCTION OF DELAYED EFFECTS
// 及右侧机制列表、底部总结条。
// 原图：fig_2.32.png（1248×754 px）
// 纯 CeTZ：三个彩色圆圈流程、文字列表、底部灰色条与 RIGI 标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 754
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let cyan = rgb("#7ad0e8")
#let purple = rgb("#7a3f8c")
#let dkpurple = rgb("#3a1a5e")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部淡蓝背景条
  draw.rect(P(0, 0), P(W, 8), fill: rgb("#bfe0f0"), stroke: none)

  // ================= 左列文字 =================
  // 阶段 1 左侧
  T(290, 92, [DNA 损伤因子], size: 13pt, fill: cyan)
  T(250, 118, [（IR、X 射线、限制性内切酶 HinFI）], size: 12pt)
  T(280, 146, [拟放射药物], size: 13pt, fill: cyan)
  T(250, 172, [（博来霉素与 Neocarzinostatin）], size: 12pt)
  T(270, 200, [环境诱变剂], size: 13pt, fill: cyan)
  // 竖线
  draw.line(P(510, 62), P(510, 180), stroke: (paint: cyan, thickness: 3pt))

  // 阶段 2 左侧
  T(280, 344, [核结构改变], size: 13pt, fill: purple, weight: "bold")
  T(280, 372, [基因转录的上调或沉默], size: 13pt, fill: purple, weight: "bold")
  draw.line(P(510, 310), P(510, 440), stroke: (paint: purple, thickness: 3pt))

  // 阶段 3 左侧
  T(290, 555, [迟发性 DNA 损伤——], size: 13pt, fill: dkpurple, weight: "bold")
  T(290, 583, [与迟发表型相关], size: 13pt, fill: dkpurple, weight: "bold")
  draw.line(P(510, 530), P(510, 620), stroke: (paint: dkpurple, thickness: 3pt))

  // ================= 中央三圆 =================
  let cx = 625
  // 圆 1 INITIATION
  draw.circle(P(cx, 105), radius: 100 * u, fill: cyan, stroke: none)
  // 圆内细胞小圆
  for i in range(14) {
    let a = i * 47deg
    let rr = 30 + calc.rem(i * 7, 55)
    draw.circle(P(cx + rr * calc.cos(a), 105 + rr * calc.sin(a)), radius: 15 * u, fill: rgb("#e8f7fc"), stroke: (paint: rgb("#a8dff0"), thickness: 0.8pt))
  }
  T(cx, 110, [起始], size: 17pt, fill: white, weight: "bold")
  // 闪电
  let bolt = ((620, 15), (640, 15), (628, 45), (648, 45), (618, 82), (632, 50), (614, 50))
  for i in range(bolt.len() - 1) {
    draw.line(P(bolt.at(i).at(0), bolt.at(i).at(1)), P(bolt.at(i + 1).at(0), bolt.at(i + 1).at(1)), stroke: (paint: rgb("#f0c020"), thickness: 2pt))
  }

  // 圆 2 PERPETUATION
  draw.circle(P(cx, 305), radius: 100 * u, fill: purple, stroke: none)
  // 内部 DNA/染色体简画
  for k in range(2) {
    draw.line(P(cx - 50 + k * 30, 260), P(cx - 40 + k * 30, 360), stroke: (paint: rgb("#a87ab8"), thickness: 3pt))
  }
  draw.line(P(cx - 20, 330), P(cx + 30, 330), stroke: (paint: rgb("#a87ab8"), thickness: 3pt))
  draw.line(P(cx + 30, 330), P(cx + 45, 315), stroke: (paint: rgb("#a87ab8"), thickness: 3pt))
  draw.line(P(cx + 30, 330), P(cx + 45, 345), stroke: (paint: rgb("#a87ab8"), thickness: 3pt))
  T(cx, 305, [维持], size: 17pt, fill: white, weight: "bold")

  // 圆 3 INDUCTION OF DELAYED EFFECTS
  draw.circle(P(cx, 530), radius: 100 * u, fill: dkpurple, stroke: none)
  // 内部细胞周期与 DNA
  draw.circle(P(cx + 20, 500), radius: 30 * u, fill: rgb("#5a3a7a"), stroke: none)
  for k in range(3) {
    draw.line(P(cx - 35 + k * 12, 490), P(cx - 30 + k * 12, 550), stroke: (paint: rgb("#a87ab8"), thickness: 2pt))
  }
  T(cx, 548, [迟发效应], size: 15pt, fill: white, weight: "bold")
  T(cx, 566, [诱导], size: 15pt, fill: white, weight: "bold")

  // 圆之间的连接箭头
  draw.line(P(cx, 205), P(cx, 215), stroke: (paint: rgb("#555555"), thickness: 2pt))
  draw.line(P(cx, 405), P(cx, 430), stroke: (paint: rgb("#555555"), thickness: 2pt))
  // 虚线连接左右
  for yy in (105, 305, 530) {
    draw.line(P(515, yy), P(555, yy), stroke: (paint: rgb("#777777"), thickness: 1.2pt, dash: "dotted"))
    draw.line(P(695, yy), P(720, yy), stroke: (paint: rgb("#777777"), thickness: 1.2pt, dash: "dotted"))
  }
  // 大括号状底边
  draw.line(P(525, 625), P(525, 660), P(570, 680), P(690, 680), P(735, 660), P(735, 625), stroke: (paint: rgb("#555555"), thickness: 1.6pt))

  // ================= 右侧三个框 =================
  // 框 1（青边）
  draw.rect(P(735, 45), P(1240, 205), fill: white, stroke: (paint: cyan, thickness: 2pt))
  let list1 = (
    "• DNA 双链断裂",
    "• DNA 损伤聚集",
    "• 多次染色体内断裂",
    "• 染色质大范围重排",
  )
  for i in range(list1.len()) {
    T(760, 72 + i * 32, list1.at(i), size: 13pt, fill: cyan, anchor: "west")
  }
  // 框 2（紫边）
  draw.rect(P(735, 225), P(1240, 455), fill: white, stroke: (paint: purple, thickness: 2pt))
  let list2 = (
    "• 未修复的 DNA 链断裂",
    "• 细胞具有野生型 p53 功能",
    "• 可传递的潜在不稳定",
    "   染色体区段（PUCR）",
    "• X 染色体伴迟发性大片段",
    "   缺失",
    "• 基因表达谱改变",
  )
  for i in range(list2.len()) {
    T(760, 250 + i * 30, list2.at(i), size: 12pt, fill: purple, anchor: "west")
  }
  // 框 3（深紫边）
  draw.rect(P(735, 475), P(1240, 675), fill: white, stroke: (paint: dkpurple, thickness: 2pt))
  let list3 = (
    "• 活化的 ATM 介导",
    "   p53 磷酸化——一种抑癌",
    "   蛋白，随后反式激活",
    "   存活细胞子代中的多种",
    "   下游基因",
    "• 细胞周期阻滞",
    "• 细胞凋亡",
    "• 衰老样生长阻滞",
  )
  for i in range(list3.len()) {
    T(760, 498 + i * 22, list3.at(i), size: 11.5pt, fill: dkpurple, anchor: "west")
  }

  // ================= 底部灰色总结条 =================
  draw.rect(P(15, 690), P(1235, 750), fill: rgb("#8a8a8a"), stroke: none)
  T(625, 682, [RIGI], size: 16pt, fill: white, weight: "bold")
  T(625, 712, [增强遗传改变的积累；加速基因组不稳定；既为多步放射致癌提供驱动力，], size: 11pt, fill: white)
  T(625, 734, [也激活细胞防御机制以维护基因组完整性。], size: 11pt, fill: white)
})
