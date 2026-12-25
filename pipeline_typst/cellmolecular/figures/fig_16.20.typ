// 图 16.20 主要血型（ABO）抗原与抗体
#import "_kit.typ": *

#fig(1352, 909, (u, P) => {
  let fs(n) = fpt(n, u)
  txt(P(676, 42), "主要血型", size: fs(64), weight: "bold")
  // 表格线
  let xcol = (0, 178, 424, 722, 1004, 1352)
  let yrow = (104, 196, 386, 540, 688, 902)
  for i in range(1, 5) {
    seg(P(xcol.at(i), yrow.at(0)), P(xcol.at(i), yrow.at(5)), lw: 3pt, color: black)
  }
  for i in range(0, 6) {
    seg(P(xcol.at(0), yrow.at(i)), P(xcol.at(5), yrow.at(i)), lw: 3pt, color: black)
  }
  // 表头
  for (i, s) in ("A 型", "B型", "AB型", "O型").enumerate() {
    txt(P((xcol.at(i + 1) + xcol.at(i + 2)) / 2, 150), s, size: fs(28), weight: "regular")
  }
  // 行首
  txtl(P(90, 265), ("红细胞 –", "表面", "抗原"), size: fs(26), lh: 1.25)
  txtl(P(90, 430), ("抗体", "在", "血"), size: fs(26), lh: 1.25)
  txtl(P(90, 595), ("可接受", "供者"), size: fs(26), lh: 1.25)
  txtl(P(90, 760), ("为什么红细胞", "聚集在", "不匹配的", "血"), size: fs(26), lh: 1.25)
  // 红细胞绘制
  let rbc(cx, cy, label, kind) = {
    // 红色圆盘
    circ(P(cx, cy), 52, fill: rgb(230, 20, 20), stroke: (paint: rgb(160, 10, 10), thickness: 2pt))
    circ(P(cx, cy), 38, fill: rgb(120, 15, 15), stroke: none)
    txt(P(cx, cy), label, size: fs(28), weight: "bold", fill: white)
    // 表面抗原
    if kind == "A" or kind == "AB" {
      for k in range(12) {
        let a = (k * 30) * 1deg
        let x = cx + 52 * calc.cos(a); let y = cy + 52 * calc.sin(a)
        let x2 = cx + 70 * calc.cos(a); let y2 = cy + 70 * calc.sin(a)
        seg(P(x, y), P(x2, y2), lw: 3pt, color: rgb(160, 10, 10))
        circ(P(x2, y2), 6, fill: rgb(90, 20, 110), stroke: (paint: black, thickness: 1pt))
      }
    }
    if kind == "B" or kind == "AB" {
      for k in range(12) {
        let a = calc.rem(k * 30 + 15, 360) * 1deg
        let x = cx + 52 * calc.cos(a); let y = cy + 52 * calc.sin(a)
        let x2 = cx + 70 * calc.cos(a); let y2 = cy + 70 * calc.sin(a)
        seg(P(x, y), P(x2, y2), lw: 3pt, color: rgb(160, 10, 10))
        // 青色方块
        rect(P(x2 - 6, y2 - 6), P(x2 + 6, y2 + 6), fill: rgb(0, 140, 140), color: black, lw: 1pt)
      }
    }
    if kind == "O" {
      for k in range(16) {
        let a = (k * 22.5) * 1deg
        let x = cx + 52 * calc.cos(a); let y = cy + 52 * calc.sin(a)
        let x2 = cx + 66 * calc.cos(a); let y2 = cy + 66 * calc.sin(a)
        seg(P(x, y), P(x2, y2), lw: 2.5pt, color: black)
      }
    }
  }
  rbc(300, 300, "A", "A")
  rbc(576, 300, "B", "B")
  rbc(862, 300, "AB", "AB")
  rbc(1176, 300, "O", "O")
  // 抗体 Y 形簇
  let yshape(x, y, ang, col) = {
    let a = ang * 1deg
    let rp(px, py) = {
      let dx = px - x; let dy = py - y
      (x + dx * calc.cos(a) - dy * calc.sin(a), y + dx * calc.sin(a) + dy * calc.cos(a))
    }
    let p0 = rp(x, y + 16); let p1 = rp(x, y - 8)
    seg(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), lw: 2.5pt, color: col)
    let l1 = rp(x - 12, y - 22); let l2 = rp(x + 12, y - 22)
    seg(P(p1.at(0), p1.at(1)), P(l1.at(0), l1.at(1)), lw: 2.5pt, color: col)
    seg(P(p1.at(0), p1.at(1)), P(l2.at(0), l2.at(1)), lw: 2.5pt, color: col)
  }
  let ycluster(cx, cy, col) = {
    for k in range(6) {
      let a = k * 60
      let x = cx + 26 * calc.sin(a * 1deg)
      let y = cy + 26 * calc.cos(a * 1deg)
      yshape(x, y, a, col)
    }
  }
  let teal = rgb(0, 140, 140)
  let mag = rgb(200, 30, 140)
  ycluster(300, 480, teal)
  ycluster(576, 480, mag)
  ycluster(1090, 480, teal)
  ycluster(1215, 480, mag)
  txt(P(300, 540), "Anti-B", size: fs(23), weight: "bold")
  txt(P(576, 540), "Anti-A", size: fs(23), weight: "bold")
  txt(P(862, 516), "无", size: fs(23), weight: "bold")
  txt(P(1145, 540), "抗-A和抗-B", size: fs(21), weight: "bold")
  // 可接受供体
  txtl(P(300, 580), ("A型或O型", "供者"), size: fs(23), lh: 1.25)
  txtl(P(576, 580), ("B型或O型", "供者"), size: fs(23), lh: 1.25)
  txtl(P(862, 565), ("万能受血者", "（AB型、", "A、B 或 O 型供者）"), size: fs(22), lh: 1.15)
  txtl(P(1176, 580), ("仅O型", "供者"), size: fs(23), lh: 1.25)
  // 解释行
  txtl(P(300, 710), ("抗-A 结合 &", "聚集受者", "红细胞；抗-B结合", "并聚集供体", "红细胞。"), size: fs(21), lh: 1.2)
  txtl(P(576, 710), ("抗-B结合&", "聚集受者", "红细胞；抗-A结合", "并聚集供体", "红细胞。"), size: fs(21), lh: 1.2)
  txtl(P(862, 710), ("受血者没有", "抗体来攻击", "供者红细胞 –", "既非受血者也非", "供者细胞凝集"), size: fs(21), lh: 1.2)
  txtl(P(1176, 710), ("O型血中的抗体", "血液将结合任何", "供者红细胞", "抗原并导致", "细胞聚集"), size: fs(21), lh: 1.2)
})
