// 图 5.23 归一化最大黏结强度与腐蚀的关系（分段拟合曲线 + 试验散点）
#set page(width: 10.5cm, height: 6.92cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 6.92)
  let m = mapper(1.15, 1.0, 8.85, 5.25, (0, 30), (0, 1.4))
  axes(1.15, 1.0, 8.85, 5.25, xr: (0, 30), yr: (0, 1.4), xt: (0, 5, 10, 15, 20, 25, 30), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失 $η$（%）], yl: [归一化黏结应力（$R$）], fs: 7.4pt, yl-pos: (0.5, 3.4))
  // 分段曲线：0~5% 平台 1.0，5~9% 下降至约 0.92，之后按指数衰减
  let curve = ()
  for i in range(61) {
    let x = i * 0.5
    let y = if x <= 5 { 1.0 } else if x <= 9 { 1.0 - (x - 5) * 0.02 } else { 0.92 * calc.exp(-(x - 9) / 7.5) }
    curve.push((x, y))
  }
  curry(m, curve, col: blue, th: 1.2pt, dash: "dashed")
  // 试验散点（橙色）
  marks(m, ((2.1, 1.28), (3.3, 1.31), (4.6, 1.22), (7.0, 0.97), (8.1, 0.97), (10.0, 0.82), (11.2, 0.72), (12.3, 0.65), (13.4, 0.56), (14.6, 0.49), (16.8, 0.38), (22.6, 0.33), (23.0, 0.27), (24.8, 0.2)), col: orange, kind: "circle", r: 0.06, filled: true)
})
