// 算法框:近端梯度下降求解 LASSO(LaTeX 数学排版风格的算法说明)
// 原图 1384×663，按原图像素坐标排版(画布宽 16.7cm,左上原点)。
// 结构:标题 + 下方横线、三条编号步骤、两行居中公式、一处说明文字、底部横线。
#import "@preview/cetz:0.5.3"
#set page(width: 16.7cm, height: 8.0cm, margin: 0pt, fill: white)

#cetz.canvas(length: 1cm, {
  // 像素 → 厘米的比例因子;CeTZ 的 y 轴向上,故用 Y(y) 翻转成左上原点
  let s = 16.7 / 1384
  let P(x, y) = (x * s, (663 - y) * s)
  // 横线辅助函数:给定像素起止 x 与 y
  let hrule(x0, x1, y) = cetz.draw.line(P(x0, y), P(x1, y), stroke: 0.7pt)

  // 顶部与底部的通栏横线,以及标题下方的分隔线
  hrule(0, 1381, 1.5)
  hrule(0, 1340, 82.5)
  hrule(0, 1381, 661.5)

  // 标题
  cetz.draw.content(P(51, 20), anchor: "north-west",
    text(size: 11.5pt, [求解 LASSO 的近端梯度下降算法]))

  // 第 1 步:梯度下降步
  cetz.draw.content(P(5, 128), anchor: "north-west",
    text(size: 10.5pt)[1. #h(0.4em) 以合适的学习率 $ϱ_(t+1) > 0$ 执行梯度下降步])
  // 居中公式 1
  cetz.draw.content(P(715, 204), anchor: "north",
    text(size: 11.5pt)[$ bold(beta)^((t)) |-> tilde(bold(beta))^((t+1)) = bold(beta)^((t)) - ϱ_(t+1) nabla_beta g (bold(beta)^((t))) . $])

  // 第 2 步:软阈值
  cetz.draw.content(P(2, 311), anchor: "north-west",
    text(size: 10.5pt)[2. #h(0.4em) 对梯度下降解执行软阈值化])
  // 居中公式 2
  cetz.draw.content(P(714, 392), anchor: "north",
    text(size: 11.5pt)[$ tilde(bold(beta))^((t+1)) |-> bold(beta)^((t+1)) = cal(S)_(ϱ_(t+1) λ)^"LASSO" (tilde(bold(beta))^((t+1))) , $])

  // 说明文字
  cetz.draw.content(P(51, 507), anchor: "north-west",
    text(size: 10.5pt)[其中后者软阈值函数定义见引理 6.7。])

  // 第 3 步:迭代
  cetz.draw.content(P(2, 574), anchor: "north-west",
    text(size: 10.5pt)[3. #h(0.4em) 重复这两步，直至满足停止准则。])
})
