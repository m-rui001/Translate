// 图 19.22 p53、Mdm2、Chk2 的活性及磷酸化调控
#import "_kit.typ": *

// 蛋白小图标
#let p53(P, cx, cy, s, col: black, fill: white) = {
  let pts = (
    (cx - 32 * s, cy - 10 * s), (cx - 10 * s, cy - 34 * s), (cx + 20 * s, cy - 30 * s), (cx + 36 * s, cy - 12 * s),
    (cx + 20 * s, cy + 4 * s), (cx + 32 * s, cy + 22 * s), (cx + 4 * s, cy + 30 * s), (cx - 16 * s, cy + 26 * s),
    (cx - 8 * s, cy + 8 * s), (cx - 34 * s, cy + 8 * s),
  )
  poly(pts.map(t => P(t.at(0), t.at(1))), close: true, fill: fill, color: col, lw: 4pt)
  poly(((cx - 12 * s, cy - 16 * s), (cx + 8 * s, cy - 6 * s), (cx - 4 * s, cy + 6 * s)), lw: 3pt, color: col)
}
#let mdm2(P, cx, cy, s, col: rgb(20, 40, 220)) = {
  let pts = ((cx - 20 * s, cy - 15 * s), (cx, cy - 5 * s), (cx + 20 * s, cy - 20 * s), (cx + 25 * s, cy), (cx + 15 * s, cy + 20 * s), (cx, cy + 10 * s), (cx - 18 * s, cy + 22 * s), (cx - 25 * s, cy + 2 * s))
  poly(pts.map(t => P(t.at(0), t.at(1))), close: true, fill: white, color: col, lw: 4pt)
  seg(P(cx - 10 * s, cy - 8 * s), P(cx + 12 * s, cy + 12 * s), lw: 4pt, color: col)
}
#let chk2(P, cx, cy, s, col: black) = {
  let pts = ((cx - 30 * s, cy - 10 * s), (cx - 5 * s, cy - 25 * s), (cx + 25 * s, cy - 12 * s), (cx + 30 * s, cy + 10 * s), (cx + 8 * s, cy + 8 * s), (cx + 18 * s, cy + 25 * s), (cx - 8 * s, cy + 30 * s), (cx - 18 * s, cy + 12 * s), (cx - 35 * s, cy + 15 * s))
  poly(pts.map(t => P(t.at(0), t.at(1))), close: true, fill: white, color: col, lw: 4pt)
  seg(P(cx - 15 * s, cy - 10 * s), P(cx + 15 * s, cy + 20 * s), lw: 4pt, color: col)
}
#let arf(P, cx, cy, s) = {
  circ(P(cx, cy), 17 * s, fill: white, stroke: (paint: black, thickness: 4pt))
  seg(P(cx - 10 * s, cy - 10 * s), P(cx + 10 * s, cy + 10 * s), lw: 3pt, color: black)
}
// 磷酸化 P- 标记
#let ph(P, x, y) = { txt(P(x, y), "P-", size: 21.64pt, weight: "bold", fill: rgb(220, 20, 20), anchor: "left") }

#fig(1221, 832, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6011
  let grn = rgb(30, 140, 40)
  let blue = rgb(20, 40, 220)
  let red = rgb(220, 20, 20)
  let mag = rgb(220, 40, 200)
  txtl(P(610, 18), (
    "Activities and the Consequences of p53, Mdm2 & Chk2",
    "磷酸化和去磷酸化调节",
  ), size: fs(42), lh: 1.05, weight: "bold")
  txt(P(610, 20), "Mdm2 和 Chk2", size: fs(42), weight: "bold")
  // 彩色标题重绘（Mdm2 蓝 Chk2 红）
  rect(P(470, 18), P(760, 60), fill: white, color: white, lw: 0.1pt)
  txt(P(610, 18), "Mdm2 和 Chk2", size: fs(42), weight: "bold", fill: blue)
  // 各列标号 A-E
  let cols = ((100, "A"), (350, "B"), (590, "C"), (830, "D"), (1090, "E"))
  for (x, s) in cols {
    txt(P(x, 110), s, size: fs(40), weight: "bold", fill: mag)
  }
  // ---------- A ----------
  txtl(P(100, 165), ("不活泼的", "p53"), size: fs(38), lh: 1.02, weight: "bold")
  txtl(P(240, 165), ("活性", "Mdm2"), size: fs(38), lh: 1.02, weight: "bold")
  p53(P, 100, 250, 1.0)
  mdm2(P, 240, 250, 1.0)
  // 汇合箭头
  bez((P(140, 290), P(160, 330), P(165, 360), P(165, 400)), lw: 4pt, color: black)
  bez((P(230, 300), P(190, 330), P(170, 350), P(165, 400)), lw: 4pt, color: black)
  arrow(P(165, 390), P(165, 420), lw: 4pt, color: black, head: 14)
  // 复合物
  p53(P, 145, 455, 0.9)
  mdm2(P, 190, 450, 0.9)
  // 箭头向下
  bez((P(170, 500), P(170, 540), P(160, 570), P(155, 600)), lw: 4pt, color: black)
  arrow(P(156, 590), P(152, 610), lw: 4pt, color: black, head: 14)
  txtl(P(165, 640), ("泛素化", "& 蛋白酶体", "降解 =", "少p53"), size: fs(38), lh: 1.05, weight: "bold")
  // ---------- B ----------
  txtl(P(340, 165), ("活性", "Mdm2"), size: fs(38), lh: 1.02, weight: "bold")
  txt(P(490, 185), "p14ARF", size: fs(38), weight: "bold")
  mdm2(P, 340, 250, 1.0)
  arf(P, 490, 270, 1.1)
  bez((P(370, 280), P(400, 320), P(420, 350), P(420, 400)), lw: 4pt, color: black)
  arrow(P(420, 390), P(420, 415), lw: 4pt, color: black, head: 14)
  mdm2(P, 415, 450, 0.9)
  arf(P, 480, 460, 1.0)
  // B/C 的括号说明
  seg(P(300, 560), P(300, 585), lw: 3pt, color: black)
  seg(P(300, 585), P(545, 585), lw: 3pt, color: black)
  seg(P(545, 585), P(545, 560), lw: 3pt, color: black)
  seg(P(360, 585), P(360, 605), lw: 3pt, color: black)
  // 箭头从 B 复合物向下
  arrow(P(420, 500), P(420, 540), lw: 4pt, color: black, head: 12)
  txtl(P(420, 640), ("隔离的", "在核仁中"), size: fs(38), lh: 1.05, weight: "bold")
  // ---------- C ----------
  txtl(P(610, 165), ("不活泼的", "Mdm2"), size: fs(38), lh: 1.02, weight: "bold")
  mdm2(P, 610, 245, 1.0, col: black)
  ph(P, 565, 235)
  arrow(P(650, 270), P(650, 480), lw: 4pt, color: black, head: 14)
  txtl(P(625, 530), ("无结合", "至 p53"), size: fs(38), lh: 1.05, weight: "bold")
  txtl(P(420, 700), ("整体池", "p53的", "增加"), size: fs(38), lh: 1.05, weight: "bold")
  // ---------- D ----------
  txtl(P(830, 155), ("活性", "p53"), size: fs(38), lh: 1.02, weight: "bold")
  p53(P, 830, 235, 1.0, col: red)
  ph(P, 785, 225)
  txtl(P(830, 310), ("转录", "控制……的因子", "的表达", "基因："), size: fs(38), lh: 1.05, weight: "bold")
  // 分两叉
  poly((P(830, 385), P(830, 410), P(730, 560)), lw: 3pt, color: black)
  arrow(P(735, 550), P(725, 570), lw: 3pt, color: black, head: 12)
  seg(P(830, 410), P(930, 560), lw: 3pt, color: black)
  arrow(P(926, 550), P(934, 568), lw: 3pt, color: black, head: 12)
  txtl(P(840, 415), ("DNA", "修复", "蛋白质"), size: fs(36), lh: 1.02, weight: "bold")
  txtl(P(730, 600), ("因素", "细胞周期停滞", "在G1、G2"), size: fs(38), lh: 1.05, weight: "bold")
  arrow(P(730, 665), P(730, 710), lw: 4pt, color: black, head: 12)
  txtl(P(942, 600), ("细胞凋亡", "蛋白质"), size: fs(38), lh: 1.05, weight: "bold")
  arrow(P(942, 665), P(942, 710), lw: 4pt, color: black, head: 12)
  // ---------- E ----------
  txtl(P(1090, 155), ("活性", "Chk2"), size: fs(38), lh: 1.02, weight: "bold")
  chk2(P, 1090, 230, 1.0, col: red)
  ph(P, 1045, 220)
  // 点线向下到 inactive cyclin
  for k in range(0, 12, step: 1) {
    let y = 275 + k * 10
    if calc.even(k) { seg(P(1090, y), P(1090, y + 5), lw: 4pt, color: black) }
  }
  arrow(P(1090, 390), P(1090, 425), lw: 4pt, color: black, head: 14)
  txtl(P(1090, 440), ("不活泼的", "细胞周期蛋白"), size: fs(38), lh: 1.02, weight: "bold")
  arrow(P(1090, 510), P(1090, 555), lw: 4pt, color: black, head: 14)
  txtl(P(1090, 570), ("泛素化", "& 蛋白酶体", "降解"), size: fs(38), lh: 1.05, weight: "bold")
  arrow(P(1090, 665), P(1090, 710), lw: 4pt, color: black, head: 12)
  // 底部总结
  txtl(P(610, 735), (
    "细胞周期停滞等待 DNA 或其他",
    "修复——已经产生的凋亡蛋白",
    "如果无法修复则激活",
  ), size: fs(40), lh: 1.05, weight: "bold")
})
