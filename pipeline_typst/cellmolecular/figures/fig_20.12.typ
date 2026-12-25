// 图 20.12 自催化自我复制的 AATE 分子（构象变构模型）
#import "_kit.typ": *

// AATE 分子：蓝色酯块 + 红色氨基腺苷块 + 蓝色小突起
#let aate(P, x, y, variant) = {
  let blu = rgb(20, 20, 230)
  let red = rgb(235, 20, 20)
  // 蓝色下半（两块）
  rect(P(x, y + 60), P(x + 55, y + 115), fill: blu, color: black, lw: 3pt)
  rect(P(x + 55, y + 60), P(x + 110, y + 115), fill: blu, color: black, lw: 3pt)
  if variant == "left" {
    // 右侧白凹槽
    rect(P(x + 72, y + 60), P(x + 92, y + 100), fill: white, color: black, lw: 2pt)
  } else if variant == "中" {
    rect(P(x + 72, y + 60), P(x + 92, y + 100), fill: white, color: black, lw: 2pt)
    // 顶部小突起
    rect(P(x + 25, y + 32), P(x + 40, y + 60), fill: red, color: black, lw: 2pt)
  } else if variant == "right" {
    rect(P(x + 5, y + 60), P(x + 25, y + 100), fill: white, color: black, lw: 2pt)
    rect(P(x + 25, y + 35), P(x + 42, y + 60), fill: red, color: black, lw: 2pt)
    rect(P(x + 72, y + 55), P(x + 95, y + 90), fill: white, color: black, lw: 2pt)
  } else if variant == "bottom" {
    rect(P(x + 72, y + 60), P(x + 92, y + 100), fill: white, color: black, lw: 2pt)
    rect(P(x + 25, y + 32), P(x + 40, y + 60), fill: red, color: black, lw: 2pt)
  }
  // 红色上半（氨基腺苷）
  rect(P(x + 10, y + 10), P(x + 100, y + 60), fill: red, color: black, lw: 3pt)
  // 凹槽（黑色三角）
  poly((P(x + 50, y + 55), P(x + 65, y + 42), P(x + 80, y + 55)), close: true, fill: rgb(30, 20, 150), color: rgb(30, 20, 150), lw: 0.5pt)
  // 顶部红突起
  rect(P(x + 20, y - 18), P(x + 38, y + 10), fill: red, color: black, lw: 2pt)
}

#fig(1238, 716, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6095
  let red = rgb(235, 20, 20)
  let blue = rgb(20, 20, 230)
  txt(P(619, 35), "氨基腺苷三酸酯 (AATE)", size: fs(56), weight: "bold")
  // 左侧 AATE 标注
  txt(P(205, 118), "AATE", size: fs(52), weight: "bold")
  txtl(P(40, 185), ("氨基-", "腺苷"), size: fs(40), lh: 1.0, weight: "bold", fill: red, anchor: "left")
  txt(P(100, 305), "酯", size: fs(40), weight: "bold", fill: blue)
  // 分子 1（左）
  aate(P, 195, 195, "left")
  // 变构箭头 1
  arrow(P(285, 255), P(495, 255), lw: 4pt, color: black, head: 16)
  txtl(P(390, 165), ("构象的", "（变构）", "变化"), size: fs(38), lh: 1.0, weight: "bold")
  // 分子 2（中间，带顶部突起）
  aate(P, 520, 195, "中")
  // 弯箭头 1（蓝色酯供体 + 红色氨基腺苷供体 → 分子 2）
  // 顶部蓝块
  rect(P(665, 90), P(790, 130), fill: blue, color: black, lw: 3pt)
  rect(P(712, 130), P(735, 160), fill: blue, color: black, lw: 2pt)
  rect(P(695, 130), P(712, 150), fill: white, color: black, lw: 2pt)
  txt(P(650, 135), "1", size: fs(42), weight: "bold")
  bez((P(660, 135), P(610, 150), P(555, 165), P(555, 175)), lw: 4pt, color: black)
  arrow(P(556, 170), P(555, 185), lw: 4pt, color: black, head: 14)
  // 红色供体块右中
  rect(P(780, 205), P(825, 315), fill: red, color: black, lw: 3pt)
  poly((P(790, 215), P(815, 215), P(805, 235)), close: true, fill: white, color: black, lw: 2pt)
  rect(P(800, 315), P(812, 340), fill: red, color: black, lw: 2pt)
  txt(P(690, 255), "2", size: fs(42), weight: "bold")
  bez((P(775, 255), P(705, 245), P(650, 235), P(632, 230)), lw: 4pt, color: black)
  arrow(P(645, 233), P(628, 228), lw: 4pt, color: black, head: 14)
  // 变构箭头 2
  arrow(P(850, 255), P(1060, 255), lw: 4pt, color: black, head: 16)
  txtl(P(960, 165), ("构象的", "（变构）", "变化"), size: fs(38), lh: 1.0, weight: "bold")
  // 分子 3（右，双体）
  aate(P, 1105, 195, "right")
  // 下方箭头 3（大弧线返回）
  bez((P(1055, 430), P(850, 560), P(550, 590), P(270, 550)), lw: 4pt, color: black)
  arrow(P(290, 555), P(265, 548), lw: 4pt, color: black, head: 16)
  txt(P(750, 485), "3", size: fs(42), weight: "bold")
  // 底部 AATE（复制产物）
  aate(P, 195, 480, "bottom")
  txt(P(210, 660), "AATE", size: fs(52), weight: "bold")
  txt(P(700, 640), "...一种自催化、自我复制的分子", size: fs(48), weight: "bold")
})
