// 图 11.6  扫地机器人的传感器/执行器布置（左）与两层前馈神经网络（右）
// 原图 1181×481
#import "_kit.typ": *
#fig(1181, 481, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let gray = rgb("#808080")
  let ink = rgb("#111111")
  // ============ 左：机器人俯视图 ============
  circle(252, 240, 236, fill: white, stroke: st(blk, 3.2pt))
  // 电机（灰色圆角矩形）
  rect(112, 166, 138, 368, fill: gray, stroke: none, radius: 12pt)
  rect(370, 166, 396, 368, fill: gray, stroke: none, radius: 12pt)
  // 上下两个圆形部件
  circle(258, 47, 23, fill: gray, stroke: none)
  circle(258, 440, 23, fill: gray, stroke: none)
  // 左右红外传感器
  rect(2, 212, 50, 272, fill: white, stroke: st(blk, 1.8pt))
  rect(468, 212, 516, 272, fill: white, stroke: st(blk, 1.8pt))
  // 文本
  txt(70, 162, "左", size: 15pt)
  txt(70, 188, "IR(IR1)", size: 15pt)
  txt(388, 170, "右", size: 15pt)
  txt(388, 196, "IR(IR2)", size: 15pt)
  txt(214, 236, "左", size: 15pt)
  txt(214, 262, "电机（M1）", size: 15pt)
  txt(266, 236, "右", size: 15pt)
  txt(266, 262, "电机（M2）", size: 15pt)
  // ============ 右：两层前馈神经网络 ============
  let node(x, y, label) = {
    circle(x, y, 32, fill: white, stroke: st(blk, 1.8pt))
    txt(x, y, label, size: 16pt)
  }
  let in1 = (642, 166)
  let in2 = (642, 316)
  let h1 = ((800, 66), (800, 166), (800, 266), (800, 366))
  let h2 = ((954, 66), (954, 166), (954, 266), (954, 366))
  let o1 = (1127, 166)
  let o2 = (1127, 316)
  // 输入层到隐藏层 1
  for a in (in1, in2) {
    for b in h1 {
      ln(a, b, stroke: st(ink, 1.3pt))
    }
  }
  // 隐藏层 1 到隐藏层 2（全连接）
  for a in h1 {
    for b in h2 {
      ln(a, b, stroke: st(ink, 1.3pt))
    }
  }
  // 隐藏层 2 到输出层
  for o in (o1, o2) {
    for b in h2 {
      ln(b, o, stroke: st(ink, 1.3pt))
    }
  }
  // 节点盖在连线之上
  for p in h1 { node(p.at(0), p.at(1), "") }
  for p in h2 { node(p.at(0), p.at(1), "") }
  node(in1.at(0), in1.at(1), "IR1")
  node(in2.at(0), in2.at(1), "IR2")
  node(o1.at(0), o1.at(1), "M1")
  node(o2.at(0), o2.at(1), "M2")
})
