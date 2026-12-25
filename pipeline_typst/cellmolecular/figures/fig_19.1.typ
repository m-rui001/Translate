// 图 19.1 细菌二分裂循环
#import "_kit.typ": *

// 黄色杆状细胞（双层圆角矩形）+ 内部 DNA
#let bcell(P, cx, cy, w, h, dna) = {
  let yel = rgb(250, 240, 0)
  rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: yel, color: black, lw: 5pt, r: 28)
  rect(P(cx - w / 2 + 10, cy - h / 2 + 10), P(cx + w / 2 - 10, cy + h / 2 - 10), fill: yel, color: black, lw: 4pt, r: 22)
  if dna == "tri" {
    // 三角形 DNA
    poly((P(cx - 22, cy - 10), P(cx + 5, cy - 38), P(cx + 15, cy + 5)), close: true, fill: yel, color: black, lw: 4pt)
    poly((P(cx + 15, cy + 5), P(cx - 18, cy + 32)), lw: 4pt, color: black)
  } else if dna == "环路" {
    // 环状 DNA
    arc(P(cx, cy), 28, 32, 20, 330, lw: 4pt, color: black)
    seg(P(cx + 26, cy - 8), P(cx - 8, cy + 25), lw: 4pt, color: black)
  } else if dna == "单个" {
    arc(P(cx, cy), 24, 34, 20, 310, lw: 4pt, color: black)
    seg(P(cx + 18, cy + 18), P(cx - 2, cy + 34), lw: 4pt, color: black)
  }
}

#fig(1112, 702, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5475
  txt(P(556, 50), "细菌细胞分裂", size: fs(58), weight: "bold")
  // 顶部细胞
  bcell(P, 555, 160, 265, 125, "tri")
  // 右侧两个细胞（分裂中）
  bcell(P, 770, 375, 165, 145, "tri")
  bcell(P, 945, 375, 165, 145, "环路")
  bcell(P, 1020, 390, 150, 130, "单个")
  // 底部两个子细胞
  bcell(P, 470, 600, 175, 125, "单个")
  bcell(P, 650, 600, 175, 125, "单个")
  // 左侧细胞
  bcell(P, 175, 360, 230, 140, "环路")
  // 四个阶段箭头（黑色斜箭头 + 蓝色数字）
  arrow(P(695, 185), P(810, 265), lw: 3pt, color: black, head: 14)
  txt(P(745, 205), "1", size: fs(44), weight: "bold", fill: rgb(20, 30, 220))
  arrow(P(850, 440), P(680, 535), lw: 3pt, color: black, head: 14)
  txt(P(745, 485), "2", size: fs(44), weight: "bold", fill: rgb(20, 30, 220))
  arrow(P(370, 545), P(180, 450), lw: 3pt, color: black, head: 14)
  txt(P(235, 500), "3", size: fs(44), weight: "bold", fill: rgb(20, 30, 220))
  arrow(P(190, 305), P(405, 190), lw: 3pt, color: black, head: 14)
  txt(P(260, 230), "4", size: fs(44), weight: "bold", fill: rgb(20, 30, 220))
  // 顶部说明框
  rect(P(335, 245), P(760, 320), fill: white, color: black, lw: 3pt)
  txtl(P(548, 258), ("细胞生长；复制", "继续"), size: fs(42), lh: 1.05, weight: "bold")
  // 右侧说明框
  rect(P(725, 465), P(1045, 565), fill: white, color: black, lw: 3pt)
  txtl(P(885, 478), ("复制仍在继续，", "二分裂开始"), size: fs(38), lh: 1.05, weight: "bold", style: "italic")
  // 左侧文字
  txtl(P(130, 455), ("DNA 仍然附着", "到细胞膜；", "复制继续"), size: fs(40), lh: 1.05, weight: "bold")
  // 底部文字
  txt(P(330, 665), "二分裂", size: fs(40), weight: "bold", style: "italic")
  txt(P(590, 665), "完整：部分复制的DNA", size: fs(40), weight: "bold")
  txt(P(590, 715), "附着在子细胞的细胞膜上", size: fs(40), weight: "bold")
})
