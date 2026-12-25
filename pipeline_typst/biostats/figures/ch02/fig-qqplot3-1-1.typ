// 图 2.8 —— 模拟统计量与 χ²_30 分布的 QQ 图（原图 544×640，base R 风格）
// 横轴为 χ²_30 理论分位数，纵轴为抽样分位数；红色直线为 y=x 参考线。
#import "/figures/_vec_common.typ": *
#let W = 544
#let H = 640
#let u = 7.8 / W

#fig(W, H, u, P => {
  let bx0 = 130
  let bx1 = 477
  let by0 = 130
  let by1 = 477
  // 映射：x、y 均为 10..70 → 对应框内 151..456
  let x(v) = 151 + (v - 10) * (305 / 60)
  let y(v) = 456 - (v - 10) * (305 / 60)
  // 坐标轴框（boxes 为坐标轴框，原图为 L 形? 原图带完整框线）
  seg(P, bx0, by1, bx1, by1, sw: 1.1pt)
  seg(P, bx0, by0, bx0, by1, sw: 1.1pt)
  // 刻度与标签 10..60
  for v in (10, 20, 30, 40, 50, 60) {
    seg(P, x(v), by1, x(v), by1 + 9, sw: 0.9pt)
    t(P, x(v), by1 + 20, str(v), size: 10pt, anchor: "center")
    seg(P, bx0, y(v), bx0 - 9, y(v), sw: 0.9pt)
    t(P, bx0 - 14, y(v), str(v), size: 10pt, anchor: "center", rot: 90deg)
  }
  t(P, 330, 610, "χ²_30", size: 11pt, anchor: "center")
  t(P, 42, 300, "simulstat", size: 11pt, anchor: "center", rot: 90deg)
  // 红色 y=x 参考线
  seg(P, x(10), y(10), x(66), y(66), paint: rgb("#FF0000"), sw: 1.5pt)
  // 黑色散点：主体沿 y=x，尾部略向上偏离（根据原图尾部形态构造）
  for k in range(74) {
    let xv = 12.5 + k * 0.72
    let yv = xv + 0.15 * calc.sin(k * 0.9)
    if xv > 52 {
      yv = xv + (xv - 52) * 0.22 + 0.5 * calc.sin(k * 1.3)
    }
    cr(P, x(xv), y(yv), 3.1 * u, fill: black)
  }
}, size: 8pt)
