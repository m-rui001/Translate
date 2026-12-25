// 图 11.1 幂方差分布的单位偏差示例（左：固定均值 μ=2 随 y 变化；右：固定观测 y=2 随 μ 变化）
// 手写 CeTZ 矢量图；画布 1379×675。曲线由幂方差单位偏差公式直接计算采样。
#import "/fig_kit.typ": *

// 幂方差单位偏差 d_p(y, mu)
#let unit_dev(p, y, mu) = {
  if p == 0 { (y - mu) * (y - mu) }
  else if p == 2 { 2 * (y / mu - 1 - calc.ln(y / mu)) }
  else {
    2 * (calc.pow(y, 2 - p) / ((1 - p) * (2 - p))
         - y * calc.pow(mu, 1 - p) / (1 - p)
         + calc.pow(mu, 2 - p) / (2 - p))
  }
}

#let pcols = (rgb(20, 20, 20), rgb(40, 70, 190), rgb(240, 150, 20), rgb(220, 30, 30), rgb(60, 170, 50))
#let plabs = ([Gauss p=0], [Gamma p=2], [情形 p=2.5], [逆 Gauss p=3], [情形 p=3.5])
#let pvals = (0, 2, 2.5, 3, 3.5)

#fig(1379, 675, (u, p) => {
  let f = n => fpt(n, u)
  // 像素坐标映射：x=92 对应 0，每单位 92.2px；y=574 对应 0，每单位 49.4px
  let X(v) = 92 + v * 92.0
  let Y(v) = 574 - v * 49.4

  // 单个面板：mode=0 固定 mu=2 对 y 作图；mode=1 固定 y=2 对 mu 作图
  let panel(mode, xoff) = {
    let x0 = 70 + xoff
    let x1 = 667 + xoff
    frame(p, x0, 60, x1, 594, lw: 0.8pt)
    txt(p, (x0 + x1) / 2, 16, [幂方差示例的单位偏差],
        size: f(25), weight: "bold", anchor: "center")
    let xl = if mode == 0 { [数据 y] } else { [均值 mu] }
    txt(p, (x0 + x1) / 2, 640, xl, size: f(24), anchor: "center")
    let yl = if mode == 0 { [单位偏差  d(y, mu)] } else { [单位偏差  d(y, mu)] }
    txt(p, x0 - 40, 330, yl, size: f(22), rot: -90deg)
    // x 轴刻度 0..6
    for v in range(0, 7) {
      let xx = X(v) + xoff
      seg(p, (xx, 594), (xx, 604), lw: 0.7pt)
      txt(p, xx, 626, str(v), size: f(22), anchor: "center")
    }
    // y 轴刻度 0,2,4,6,8,10
    for k in range(0, 6) {
      let v = k * 2
      let yy = Y(v)
      seg(p, (x0 - 9, yy), (x0, yy), lw: 0.7pt)
      txt(p, x0 - 20, yy, str(v), size: f(22), rot: -90deg)
    }
    // 竖直参考线：x=0,4,6 虚线，x=2 实线
    for v in (0, 4, 6) {
      seg(p, (X(v) + xoff, 60), (X(v) + xoff, 594), lw: 0.6pt, dash: (4pt, 4pt))
    }
    seg(p, (X(2) + xoff, 60), (X(2) + xoff, 594), lw: 0.8pt)
    // 五条单位偏差曲线
    for k in range(0, 5) {
      let pv = pvals.at(k)
      let pts = ()
      let n = 120
      let a = if pv == 0 { 0.0 } else { 0.06 }
      for i in range(0, n + 1) {
        let xv = a + (6 - a) * i / n
        let dv = if mode == 0 { unit_dev(pv, xv, 2) } else { unit_dev(pv, 2, xv) }
        if dv <= 10.3 {
          pts.push((X(xv) + xoff, Y(dv)))
        }
      }
      curve(p, pts, lw: 1.3pt, color: pcols.at(k))
    }
    // 图例（面板右上角）
    let lx = 440 + xoff
    draw.rect(p(lx - 10, 68), p(lx + 225, 204), fill: white, stroke: none)
    for k in range(0, 5) {
      let ly = 86 + k * 24
      seg(p, (lx, ly), (lx + 44, ly), lw: 1.3pt, color: pcols.at(k))
      txt(p, lx + 55, ly, plabs.at(k), size: f(21), anchor: "west")
    }
  }
  panel(0, 0)
  panel(1, 708)
})
