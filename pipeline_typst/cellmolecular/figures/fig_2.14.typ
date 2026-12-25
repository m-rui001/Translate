// 图 2.14 两个氨基酸脱水缩合形成肽键
#import "_kit.typ": *

#fig(923, 695, (u, P) => {
  let fs(n) = fpt(n, u) * 0.3907
  let red = rgb(235, 20, 20)
  let blue = rgb(20, 40, 220)
  let pur = rgb(110, 50, 170)
  let grn = rgb(30, 140, 30)
  txt(P(462, 35), "两种氨基酸", size: fs(56), weight: "bold")
  // 上方氨基酸通用结构
  let aa(cx, r) = {
    // 中心 C
    txt(P(cx, 200), "C", size: fs(52), weight: "bold")
    // R 上方
    seg(P(cx, 170), P(cx, 140), lw: 3pt, color: black)
    txt(P(cx, 115), r, size: fs(52), weight: "bold", fill: grn)
    // H 下方
    seg(P(cx, 230), P(cx, 260), lw: 3pt, color: black)
    txt(P(cx, 285), "H", size: fs(50), weight: "bold")
    // 左：N（purple）+ H 上下
    seg(P(cx - 30, 200), P(cx - 80, 200), lw: 3pt, color: black)
    txt(P(cx - 110, 200), "N", size: fs(52), weight: "bold", fill: pur)
    seg(P(cx - 110, 170), P(cx - 110, 145), lw: 3pt, color: black)
    txt(P(cx - 110, 120), "H", size: fs(50), weight: "bold", fill: pur)
    seg(P(cx - 140, 200), P(cx - 165, 200), lw: 3pt, color: black)
    txt(P(cx - 190, 200), "H", size: fs(50), weight: "bold", fill: pur)
    // 右：C=O（blue）+ OH
    seg(P(cx + 30, 200), P(cx + 80, 200), lw: 3pt, color: black)
    txt(P(cx + 112, 200), "C", size: fs(52), weight: "bold", fill: blue)
    // 双键 O
    seg(P(cx + 102, 170), P(cx + 92, 145), lw: 3pt, color: blue)
    seg(P(cx + 115, 170), P(cx + 105, 145), lw: 3pt, color: blue)
    txt(P(cx + 98, 115), "O", size: fs(52), weight: "bold", fill: blue)
    // OH 右
    seg(P(cx + 138, 200), P(cx + 168, 200), lw: 3pt, color: blue)
    txt(P(cx + 205, 200), "OH", size: fs(52), weight: "bold", fill: blue)
  }
  aa(245, "R₁")
  aa(720, "R₂")
  // 基团标签
  txt(P(100, 290), "氨基", size: fs(48), weight: "bold", fill: pur)
  txt(P(300, 290), "羧基", size: fs(48), weight: "bold", fill: blue)
  // 中间双向箭头与文字
  seg(P(400, 285), P(400, 390), lw: 5pt, color: black)
  poly((P(400, 415), P(385, 388), P(415, 388)), close: true, fill: black, color: black, lw: 0.5pt)
  seg(P(430, 390), P(430, 285), lw: 5pt, color: black)
  poly((P(430, 260), P(415, 288), P(445, 288)), close: true, fill: black, color: black, lw: 0.5pt)
  txtl(P(180, 370), ("脱水", "合成"), size: fs(48), lh: 1.04, weight: "bold", style: "italic")
  txt(P(625, 355), "水解", size: fs(48), weight: "bold", style: "italic")
  // ===== 下排：二肽 =====
  let y0 = 520
  txt(P(75, y0), "HOH", size: fs(48), weight: "bold")
  txt(P(155, y0), "+", size: fs(48), weight: "bold")
  // N 端 H
  txt(P(220, y0), "H", size: fs(50), weight: "bold", fill: pur)
  seg(P(250, y0), P(270, y0), lw: 3pt, color: black)
  txt(P(300, y0), "N", size: fs(52), weight: "bold", fill: pur)
  // N 上 H
  seg(P(300, y0 - 30), P(300, y0 - 55), lw: 3pt, color: black)
  txt(P(300, y0 - 80), "H", size: fs(50), weight: "bold", fill: pur)
  // N-C1
  seg(P(330, y0), P(375, y0), lw: 3pt, color: black)
  txt(P(405, y0), "C", size: fs(52), weight: "bold")
  // C1 上 R1、下 H
  seg(P(405, y0 - 30), P(405, y0 - 55), lw: 3pt, color: black)
  txt(P(405, y0 - 80), "R₁", size: fs(52), weight: "bold", fill: grn)
  seg(P(405, y0 + 30), P(405, y0 + 55), lw: 3pt, color: black)
  txt(P(405, y0 + 80), "H", size: fs(50), weight: "bold")
  // 肽键红色框：C(=O)-N(H)
  let bx0 = 490; let bx1 = 645; let by0 = y0 - 105; let by1 = y0 + 55
  rect(P(bx0, by0), P(bx1, by1), fill: none, color: red, lw: 5pt)
  // C=O
  seg(P(435, y0), P(468, y0), lw: 3pt, color: black)
  txt(P(490, y0), "C", size: fs(52), weight: "bold", fill: red)
  seg(P(480, y0 - 30), P(478, y0 - 60), lw: 3pt, color: red)
  seg(P(493, y0 - 30), P(491, y0 - 60), lw: 3pt, color: red)
  txt(P(485, y0 - 100), "O", size: fs(52), weight: "bold", fill: red)
  // C-N 键
  seg(P(515, y0), P(545, y0), lw: 3pt, color: red)
  txt(P(570, y0), "N", size: fs(52), weight: "bold", fill: red)
  // N 上 H
  seg(P(570, y0 - 30), P(570, y0 - 55), lw: 3pt, color: black)
  txt(P(570, y0 - 80), "H", size: fs(50), weight: "bold")
  // N-C2
  seg(P(600, y0), P(650, y0), lw: 3pt, color: black)
  txt(P(685, y0), "C", size: fs(52), weight: "bold")
  // C2 上 R2、下 H
  seg(P(685, y0 - 30), P(685, y0 - 55), lw: 3pt, color: black)
  txt(P(685, y0 - 80), "R₂", size: fs(52), weight: "bold", fill: grn)
  seg(P(685, y0 + 30), P(685, y0 + 55), lw: 3pt, color: black)
  txt(P(685, y0 + 80), "H", size: fs(50), weight: "bold")
  // C2-羧基
  seg(P(715, y0), P(760, y0), lw: 3pt, color: black)
  txt(P(790, y0), "C", size: fs(52), weight: "bold", fill: blue)
  seg(P(780, y0 - 30), P(772, y0 - 58), lw: 3pt, color: blue)
  seg(P(793, y0 - 30), P(785, y0 - 58), lw: 3pt, color: blue)
  txt(P(778, y0 - 95), "O", size: fs(52), weight: "bold", fill: blue)
  seg(P(815, y0), P(845, y0), lw: 3pt, color: blue)
  txt(P(880, y0), "OH", size: fs(52), weight: "bold", fill: blue)
  // 肽键标签
  txtl(P(575, 630), ("肽", "键", "– 肽键"), size: fs(40), lh: 1.02, weight: "bold", fill: red, style: "italic")
})
