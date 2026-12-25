// 图 2.9 —— 左手与右手书写阿拉伯数字的错误率（带误差棒）
// 原图：figures/2.9.png（723×755）
// 说明：红色为左手、青色为右手，每个数字 1—8 的错误率（%）及误差棒。
#import "hug13_kit.typ": *

#fig(723, 755, wcm: 11.0, (u, P) => {
  let X = lin(0.65, 8.2, 100, 690)
  let Y = lin(1.38, 13.06, 637, 30)
  let left = (4.7, 7.2, 7.2, 1.4, 5.4, 9.0, 6.4, 7.2)
  let right = (12.2, 9.0, 4.5, 7.7, 5.9, 7.2, 6.2, 4.1)
  let err = 0.22

  // 数据点与误差棒
  let draw-series(vals, col) = {
    let d = ()
    for i in range(vals.len()) {
      d.push((i + 1, vals.at(i)))
    }
    line(u, d.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, w: 1.5pt)
    for p in d {
      let px = X(p.at(0))
      let py = Y(p.at(1))
      // 短竖线与两端横帽（黑色）
      line(u, ((px, Y(p.at(1) - err)), (px, Y(p.at(1) + err))), color: ink, w: 1.3pt)
      line(u, ((px - 6, Y(p.at(1) - err)), (px + 6, Y(p.at(1) - err))), color: ink, w: 1.3pt)
      line(u, ((px - 6, Y(p.at(1) + err)), (px + 6, Y(p.at(1) + err))), color: ink, w: 1.3pt)
      // 彩色点标记
      mark(u, "plus", px, py, s: 6, color: col, w: 1.6pt)
    }
  }
  draw-series(left, red)
  draw-series(right, cyan)

  xaxis(u, 100, 725, 637, X, ticks: (1, 2, 3, 4, 5, 6, 7, 8), fs: 10.5pt, tick: 8)
  yaxis(u, 100, 30, 637, Y, ticks: (2, 4, 6, 8, 10, 12), fs: 10.5pt, tick: 8)
  txt(u, 410, 690, [阿拉伯数字], size: 12.5pt)
  txt(u, 48, 330, [错误率（%）], size: 12pt, rot: -90deg)

  // 图例
  swatch(u, 482, 52, 25, fill: red, color: ink, w: 1.6pt)
  txt(u, 522, 64, [左手], size: 12pt, anchor: "west")
  swatch(u, 482, 96, 25, fill: cyan, color: ink, w: 1.6pt)
  txt(u, 522, 108, [右手], size: 12pt, anchor: "west")
})
