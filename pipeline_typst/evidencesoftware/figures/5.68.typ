// 图 5.68　Ensembl 与 Mediawiki 的表格数量随日期的增长（散点图）
// 原图：figures/5.68.png（758×754）
// 说明：红色十字为 Ensembl，青色十字为 Mediawiki；散点沿趋势带分布，
// 用确定性伪随机序列生成（非逐点精确），整体增长趋势与原图一致。
#import "kit_es.typ": *

// 分段线性插值：给定 (x, y) 控制点，返回 x 处的 y 值
#let interp(tbl, x) = {
  let y = tbl.at(0).at(1)
  for i in range(tbl.len() - 1) {
    let a = tbl.at(i)
    let b = tbl.at(i + 1)
    if x >= a.at(0) and x <= b.at(0) {
      let t = (x - a.at(0)) / (b.at(0) - a.at(0))
      y = a.at(1) + t * (b.at(1) - a.at(1))
    }
  }
  y
}

#let W = 758
#let H = 754
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = lin(t, 1999.7, 2012.2, 130, 725)
  let Y(t) = lin(t, 12, 82, 645, 28)
  axis-y(P, 130, 645, 28, Y, ((20, "20"), (30, "30"), (40, "40"), (50, "50"), (60, "60"), (70, "70"), (80, "80")), len: 6, labdx: 5, size: 8.5)
  axis-x(P, 130, 645, 725, X, ((2000, "2000"), (2002, "2002"), (2004, "2004"), (2006, "2006"), (2008, "2008"), (2010, "2010"), (2012, "2012")), len: 6, labdy: 9, size: 8.5)
  TY(P, 46, 340, "表格", size: 9.75)
  T(P, 430, 735, "日期", size: 9.75, anchor: "north")

  // 确定性伪随机辅助
  let fr(i, k) = calc.rem(i * k + 0.318, 1.0)
  // Ensembl（红）
  let redT = ((1999.9, 17), (2000.4, 22), (2001.0, 27), (2001.8, 33), (2003.0, 38), (2004.0, 56), (2004.6, 58), (2005.2, 62), (2006.0, 69), (2007.2, 72), (2008.0, 70), (2009.5, 73), (2011.0, 76), (2012.2, 78))
  for i in range(140) {
    let x = 1999.9 + 12.3 * (fr(i, 0.61803) * 0.6 + 0.4 * fr(i, 0.7548) * 0.5)
    let yv = interp(redT, x) + (fr(i, 1.37) - 0.5) * 5.0
    yv = calc.round(yv)
    mark(P, X(x), Y(yv), kind: "plus", color: rgb("#e00000"), size: 6, width: 1.4)
  }
  // Mediawiki（青）
  let cyT = ((2003.4, 16), (2004.4, 20), (2005.0, 24), (2005.6, 26), (2006.5, 32), (2008.0, 37), (2009.5, 42), (2010.5, 46), (2011.3, 50), (2012.1, 51))
  for i in range(120) {
    let x = 2003.4 + 8.8 * (fr(i, 0.5813) * 0.65 + 0.35 * fr(i, 0.8111) * 0.6)
    let yv = interp(cyT, x) + (fr(i, 2.11) - 0.5) * 4.2
    yv = calc.round(yv)
    mark(P, X(x), Y(yv), kind: "plus", color: cyan, size: 6, width: 1.4)
  }

  // 左上角图例
  draw.rect(P(158, 60), P(180, 82), fill: rgb("#e00000"), stroke: (paint: black, thickness: 1pt))
  T(P, 196, 71, "Ensembl", size: 11, anchor: "west")
  draw.rect(P(158, 98), P(180, 120), fill: cyan, stroke: (paint: black, thickness: 1pt))
  T(P, 196, 109, "Mediawiki", size: 11, anchor: "west")
})
