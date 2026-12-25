// 图 6.21　可靠性函数与经验/转换曲线（原图为书页局部截图）
// 原图：figures/6.21.png（1944×766）
// 说明：左侧为原书英文正文与公式（按截图逐行重排），右侧为经验数据
// （棕色十字）、转换线（绿/蓝）与拟合线（红）在半对数坐标下的对比。
#import "kit_es.typ": *

#let W = 1944
#let H = 766
#escanvas(W, H, 15cm, (P, u) => {
  // ---------- 左侧英文正文 ----------
  let lines = (
    (25, [分析基于已经历的故障信息。]),
    (85, [在给定此前一段时间未经历故障的条件下，经历故障的似然]),
    (145, [（即先前时间 $T$）？]),
    (232, [Bishop 与 Bloomfield#super([202]) 推导了可靠性函数的下界——]),
    (294, [程序在已运行 $T$ 时间后，继续无故障执行 $t$ 时间的概率：]),
    (356, [假设输入剖面不改变，运行 $T$ 时间无故障，]),
    (418, [$T + t$。可靠性函数为：]),
    (538, [当 $t$ 远小于 $T$ 时，该式可简化为：$R(t | T) gt.eq 1 - frac(t, (T + t) times e)$]),
    (612, [若要求程序以 0.9999 的可靠性执行 10 小时，则]),
    (668, [无故障运行时间（小时）为：]),
  )
  for it in lines {
    draw.content(P(0, it.at(0)), anchor: "west", text(size: 7.2pt, it.at(1)))
  }
  draw.content(P(55, 480), anchor: "center", text(size: 7.2pt, [$frac(t, T + t) e^(-frac(T, t) log(1 + frac(T, t)))$]))
  draw.content(P(85, 728), anchor: "center", text(size: 7.2pt, [$frac(10, dots)$]))

  // ---------- 右侧图 ----------
  let X(t) = 1365 + t * 3.92
  let Y(t) = 645 - calc.log(t, base: 10) * 174
  // 坐标轴
  draw.line(P(1320, 645), P(1320, 30), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(1320, 645), P(1880, 645), stroke: (paint: black, thickness: 1.2pt))
  for (v, lab) in ((0, "0"), (20, "20"), (40, "40"), (60, "60"), (80, "80"), (100, "100"), (120, "120")) {
    draw.line(P(X(v), 645), P(X(v), 637), stroke: (paint: black, thickness: 1pt))
    T(P, X(v), 662, lab, size: 8.5, anchor: "north")
  }
  for (v, lab) in ((1, "1"), (5, "5"), (10, "10"), (50, "50"), (100, "100"), (500, "500"), (1000, "1000")) {
    let py = Y(v)
    draw.line(P(1320, py), P(1328, py), stroke: (paint: black, thickness: 1pt))
    T(P, 1314, py, lab, size: 8.5, anchor: "east")
  }
  T(P, 1560, 56, "转换", size: 11)
  TY(P, 1272, 300, "经验", size: 9)
  T(P, 1600, 705, "故障", size: 11)

  // 经验数据（棕色十字）：沿指数趋势衰减，高故障数处取整值
  let fr(i, k) = calc.rem(i * k + 0.213, 1.0)
  let brown = rgb("#b05030")
  for i in range(150) {
    let x = 0.5 + 128 * fr(i, 0.61803)
    let ly = calc.log(2300.0, base: 10) - 0.032 * x + (fr(i * 1.7, 0.7548) - 0.5) * 0.10
    let v = calc.pow(10, ly)
    // 高故障数逻辑：故障数小于 4 时取整数，形成水平点列
    if v < 4 {
      v = calc.round(v)
      if v < 1 { v = 1 }
    }
    if x > 70 and v < 1.3 { v = 1 }
    mark(P, X(x), Y(v), kind: "plus", color: brown, size: 8, width: 1.7)
  }

  // 红色拟合线（指数衰减）
  line(P, ((X(0), Y(2500)), (X(15), Y(1100)), (X(30), Y(260)), (X(45), Y(70)), (X(60), Y(16)), (X(75), Y(3.8)), (X(90), Y(1.0))), color: rgb("#e00000"), width: 1.7)
  // 绿色转换曲线
  line(P, ((X(0), Y(2200)), (X(10), Y(900)), (X(20), Y(430)), (X(30), Y(190)), (X(40), Y(100)), (X(50), Y(58)), (X(60), Y(35)), (X(70), Y(22)), (X(80), Y(13)), (X(90), Y(8.2)), (X(100), Y(5.0)), (X(110), Y(3.3)), (X(120), Y(2.1)), (X(130), Y(1.3))), color: rgb("#00a000"), width: 1.7)
  // 蓝色线
  line(P, ((X(0), Y(50)), (X(20), Y(33)), (X(50), Y(18)), (X(80), Y(9.5)), (X(110), Y(4.8)), (X(135), Y(2.6))), color: rgb("#0000e0"), width: 1.7)
})
