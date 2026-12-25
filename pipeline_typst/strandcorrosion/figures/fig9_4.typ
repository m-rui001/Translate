// 图 9.4 PC 梁抗弯承载力计算流程
#set page(width: 13.0cm, height: 15.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(13.0, 15.4)
  let bw = 9.2
  let cx = 6.55
  let lane = 0.95
  // (文本, 高度)
  let steps = (
    ([第 1 步　将梁沿长度方向划分为若干单元], 0.62),
    ([第 2 步　计算任意截面在荷载 $P$ 作用下的弯矩 $M_(o k)$], 0.62),
    ([第 3 步　假定所有单元的有效预应力 $f_(p e)$；未锈蚀段取 $f_(p e) = f_(p 0)$], 0.74),
    ([第 4 步　由钢筋本构（式 9.6、9.8）和混凝土本构 $(f'_c)$ 计算各材料应力], 0.86),
    ([第 5 步　检验平衡方程（式 9.4、9.15），修订应变 $epsilon_(c k)$ 与 $epsilon_(s k)$，直至满足], 0.86),
    ([第 6 步　由第 5 步求得混凝土应变，计算钢绞线应变 $epsilon_(p k)$（式 9.1、9.2、9.3、9.5、9.6 与 8.1～8.3 节）], 1.02),
    ([第 7 步　重新假定钢绞线应变 $epsilon_(p k)$，重复第 4～6 步直至假定值与计算值一致], 0.86),
    ([第 8 步　计算截面曲率并确定最大挠度], 0.62),
    ([第 9 步　计算其他截面的挠度], 0.62),
    ([第 10 步　增加荷载 $P$ 并重复以上步骤，直至达到极限状态（$epsilon_(c t, max) >= epsilon_(c u)$ 或 $epsilon_(p, max) >= epsilon_(p u)$），输出结果], 0.95),
  )
  let gap = 0.22
  let total = steps.map(s => s.at(1)).sum() + gap * (steps.len() - 1)
  let y = 14.85
  let yTop = y
  let prevY = none
  let topBoxY = none
  let bottomY = none
  for (i, s) in steps.enumerate() {
    let h = s.at(1)
    let yy = y - h
    rect((cx - bw / 2, yy), (cx + bw / 2, y), fill: if i == 0 or i == steps.len() - 1 { rgb("#eef4fa") } else { white }, stroke: 0.6pt + ink)
    content((cx, yy + h / 2), anchor: "center",
      box(width: (bw - 0.45) * 1cm, par(first-line-indent: 0pt, justify: false, leading: 0.58em, text(size: 6.5pt, s.at(0)))))
    if prevY != none { arrow((cx, prevY), (cx, y), th: 0.6pt) }
    if i == 0 { topBoxY = (y + yy) / 2 }
    if i == steps.len() - 1 { bottomY = (y + yy) / 2 }
    prevY = yy
    y = yy - gap
  }
  // 左侧循环返回：从最后一步回到第一步
  line((cx - bw / 2, bottomY), (lane, bottomY), stroke: 0.6pt + blue)
  line((lane, bottomY), (lane, topBoxY), stroke: 0.6pt + blue)
  arrow((lane, topBoxY), (cx - bw / 2, topBoxY), th: 0.6pt, col: blue)
  lbl(0.48, (bottomY + topBoxY) / 2, trot([循环]), size: 6.6pt, fill: blue)
})
