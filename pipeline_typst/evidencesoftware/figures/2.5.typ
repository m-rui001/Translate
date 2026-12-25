// 图 2.5 —— CAT3 与非语言测验中男女比例（上下两个面板）
// 原图：figures/2.5.png（746×1493）
// 说明：红色“+”折线为男孩、青色“+”折线为女孩；上下两图数据略有差异，
// 分别对应 CAT3 与非语言测验。
#import "hug13_kit.typ": *

#fig(746, 1493, wcm: 10.5, (u, P) => {
  let xs = (1, 2, 3, 4, 5, 6, 7, 8, 9)
  // 上面板数据
  let boy1 = (57.8, 56.8, 52.0, 49.1, 47.3, 47.6, 49.7, 51.0, 53.7)
  let girl1 = (42.1, 42.8, 47.5, 50.7, 52.6, 52.3, 50.1, 48.8, 46.2)
  // 下面板数据
  let boy2 = (54.4, 55.7, 52.7, 49.0, 46.7, 47.0, 49.5, 52.1, 54.4)
  let girl2 = (45.6, 44.2, 47.3, 50.9, 53.3, 53.0, 50.5, 48.0, 45.5)

  let panel(ytop, ybot, boy, girl, xlabel) = {
    let X = lin(0.58, 10.0, 138, 738)
    let Y = lin(40, 61.5, ybot, ytop)
    let draw-series(vals, col) = {
      let d = ()
      for i in range(xs.len()) {
        d.push((xs.at(i), vals.at(i)))
      }
      line(u, d.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, w: 1.6pt)
      marks(u, d, X, Y, kind: "plus", s: 9, color: col, w: 1.6pt)
    }
    draw-series(boy, red)
    draw-series(girl, cyan)
    xaxis(u, 138, 738, ybot, X, ticks: (2, 4, 6, 8), fs: 8.5pt, tick: 8)
    let yt = if ybot < 800 { (40, 45, 50, 55, 60) } else { (40, 45, 50, 55, 60) }
    yaxis(u, 138, ytop, ybot, Y, ticks: yt, fs: 17pt, tick: 8)
    txt(u, 438, ybot + 48, xlabel, size: 11pt)
    txt(u, 50, (ytop + ybot) / 2, [斯坦因内的性别百分比], size: 9.75pt, rot: -90deg)
    // 图例
    swatch(u, 383, ytop + 26, 23, fill: red, color: ink, w: 1.6pt)
    txt(u, 440, ytop + 38, [男孩], size: 9.75pt, anchor: "west")
    swatch(u, 383, ytop + 68, 23, fill: cyan, color: ink, w: 1.6pt)
    txt(u, 440, ytop + 80, [女孩], size: 9.75pt, anchor: "west")
  }
  panel(20, 642, boy1, girl1, [CAT3])
  panel(795, 1447, boy2, girl2, [非语言])
})
