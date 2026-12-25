// 图 20.13 RNA 中腺嘌呤脱氨形成肌苷（腺嘌呤脱氨酶催化）
#import "_kit.typ": *
#let fs(n) = n * (11.5 / 950) * 28.3465pt

// 单侧 RNA 核苷酸骨架（磷酸-核糖-碱基）
#let nucleotide(P, cx, cy, is_inosine) = {
  let blu = rgb(20, 40, 220)
  // 顶部磷酸
  txt(P(cx - 45, 120), "O", size: fs(30), weight: "bold")
  txt(P(cx - 45, 175), "P", size: fs(34), weight: "bold")
  txt(P(cx - 100, 165), "HO⁻", size: fs(28), weight: "bold")
  txt(P(cx + 45, 165), "O⁻", size: fs(28), weight: "bold")
  txt(P(cx + 45, 120), "O", size: fs(30), weight: "bold")
  // P 与 O 键
  seg(P(cx - 45, 190), P(cx - 45, 230), lw: 2pt, color: black)
  seg(P(cx - 82, 165), P(cx - 55, 165), lw: 2pt, color: black)
  seg(P(cx + 55, 165), P(cx + 95, 165), lw: 2pt, color: black)
  seg(P(cx - 45, 145), P(cx - 45, 132), lw: 2pt, color: black)
  seg(P(cx + 25, 145), P(cx + 42, 130), lw: 2pt, color: black)
  // 核糖五元环（五边形）
  let rib = ((cx - 60, 290), (cx + 55, 290), (cx + 85, 360), (cx + 10, 415), (cx - 75, 365))
  poly(rib.map(t => P(t.at(0), t.at(1))), close: true, fill: white, color: rgb(60, 60, 60), lw: 3pt)
  poly(((cx - 60, 290), (cx + 55, 290), (cx + 85, 360), (cx + 10, 415)).map(t => P(t.at(0), t.at(1))), close: true, fill: none, color: rgb(60, 60, 60), lw: 5pt)
  txt(P(cx + 5, 350), "核糖", size: fs(24), weight: "bold")
  // 环上 O
  txt(P(cx - 5, 275), "O", size: fs(28), weight: "bold")
  // 上方连磷酸的 O
  txt(P(cx - 45, 255), "O", size: fs(28), weight: "bold")
  seg(P(cx - 45, 235), P(cx - 45, 245), lw: 2pt, color: black)
  // 下方磷酸：O-P-O
  txt(P(cx - 50, 445), "O", size: fs(28), weight: "bold")
  seg(P(cx - 50, 418), P(cx - 50, 428), lw: 2pt, color: black)
  txt(P(cx - 50, 486), "P", size: fs(32), weight: "bold")
  seg(P(cx - 50, 458), P(cx - 50, 470), lw: 2pt, color: black)
  txt(P(cx - 110, 486), "HO⁻", size: fs(28), weight: "bold")
  txt(P(cx + 45, 486), "O⁻", size: fs(28), weight: "bold")
  txt(P(cx - 50, 528), "O", size: fs(28), weight: "bold")
  seg(P(cx - 50, 500), P(cx - 50, 512), lw: 2pt, color: black)
  seg(P(cx - 85, 486), P(cx - 62, 486), lw: 2pt, color: black)
  seg(P(cx + 5, 486), P(cx + 48, 486), lw: 2pt, color: black)
  // 虚线向下（RNA 链延续）
  for k in range(4) {
    seg(P(cx - 50, 545 + k * 12), P(cx - 50, 551 + k * 12), lw: 3pt, color: black)
  }
  // 虚线向上（链延续）
  for k in range(3) {
    seg(P(cx - 45, 60 + k * 12), P(cx - 45, 66 + k * 12), lw: 3pt, color: black)
  }
  // 核糖 2' OH（右）
  txt(P(cx + 65, 435), "OH", size: fs(30), weight: "bold")
  seg(P(cx + 30, 410), P(cx + 55, 430), lw: 2pt, color: black)
  // ===== 嘌呤双环 =====
  let bx = cx + 60; let by = 230
  // 六元环
  let hex = ((bx + 90, by - 50), (bx + 160, by - 20), (bx + 160, by + 55), (bx + 90, by + 85), (bx + 30, by + 55), (bx + 30, by - 20))
  poly(hex.map(t => P(t.at(0), t.at(1))), close: true, fill: white, color: black, lw: 2.5pt)
  // 五元环（左）
  let pent = ((bx + 30, by - 20), (bx + 30, by + 55), (bx - 12, by + 75), (bx - 40, by + 20), (bx - 12, by - 35))
  poly(pent.map(t => P(t.at(0), t.at(1))), close: true, fill: white, color: black, lw: 2.5pt)
  // 环 N 原子
  txt(P(bx + 12, by - 22), "N", size: fs(26), weight: "bold")
  txt(P(bx + 12, by + 60), "N", size: fs(26), weight: "bold")
  txt(P(bx + 160, by - 20), "N", size: fs(26), weight: "bold")
  txt(P(bx + 160, by + 60), "N", size: fs(26), weight: "bold")
  // 双键示意短线
  seg(P(bx + 60, by - 44), P(bx + 110, by - 26), lw: 2pt, color: black)
  if not is_inosine {
    // 腺嘌呤：顶部 NH2，右下 N
    txt(P(bx + 100, by - 90), "NH₂", size: fs(28), weight: "bold")
    seg(P(bx + 90, by - 52), P(bx + 100, by - 70), lw: 2pt, color: black)
    txt(P(bx + 100, by + 85), "N", size: fs(26), weight: "bold")
  } else {
    // 肌苷：顶部 C=O，右下 N
    txt(P(bx + 100, by - 90), "O", size: fs(28), weight: "bold")
    seg(P(bx + 88, by - 52), P(bx + 96, by - 70), lw: 2pt, color: black)
    seg(P(bx + 102, by - 52), P(bx + 110, by - 70), lw: 2pt, color: black)
    txt(P(bx + 100, by + 85), "N", size: fs(26), weight: "bold")
  }
}

#fig(950, 631, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6681
  // 中间黑色竖条
  rect(P(430, 135), P(505, 631), fill: black, color: black, lw: 0.1pt)
  // 顶部被裁的标题
  txt(P(500, 8), "将碱基转化为肌苷", size: fs(52), weight: "bold")
  // 左侧：腺苷酸
  nucleotide(P, 165, 290, false)
  txt(P(340, 380), "腺嘌呤", size: fs(38), weight: "bold")
  // 右侧：肌苷酸
  nucleotide(P, 705, 290, true)
  txt(P(870, 385), "肌苷", size: fs(38), weight: "bold")
  // 下方标注
  txtl(P(245, 515), ("腺嘌呤", "单磷酸盐", "在RNA中"), size: fs(25), lh: 1.06, weight: "bold")
  txtl(P(725, 515), ("肌苷", "单磷酸盐", "在RNA中"), size: fs(25), lh: 1.06, weight: "bold")
  // 中间反应箭头与酶名
  arrow(P(320, 455), P(620, 455), lw: 4pt, color: black, head: 16)
  rect(P(392, 420), P(560, 500), fill: white, color: white, lw: 0.1pt)
  txt(P(475, 447), "腺嘌呤", size: fs(34), weight: "bold")
  txt(P(475, 485), "脱氨酶", size: fs(34), weight: "bold")
})
