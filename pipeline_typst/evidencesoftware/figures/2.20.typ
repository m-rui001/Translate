// 图 2.20 —— 数字负载对推理时间与错误百分比的影响（双纵轴）
// 原图：figures/2.20.png（758×649）
// 说明：红色“+”与折线为推理时间（左轴，秒）；青色“+”为错误百分比（右轴，%）。
#import "hug13_kit.typ": *

#fig(758, 649, wcm: 11.0, (u, P) => {
  let X = lin(0.72, 9.9, 122, 636)
  let YL = lin(2.2, 2.92, 539, 28)
  let YR = lin(3.5, 6.6, 549, 196)
  let time-data = ((1, 2.21), (2, 2.20), (3, 2.24), (4, 2.36), (5, 2.43), (6, 2.495), (7, 2.575), (8, 2.76), (9, 2.90))
  let err-data = ((1, 4.9), (2, 4.5), (3, 5.4), (4, 4.6), (5, 6.0), (6, 4.8), (7, 4.6), (8, 3.6), (9, 3.8))

  // 左轴与底轴
  line(u, ((122, 15), (122, 562)), color: ink, w: 1.4pt)
  line(u, ((122, 562), (636, 562)), color: ink, w: 1.4pt)
  for xv in (2, 4, 6, 8) {
    line(u, ((X(xv), 562), (X(xv), 553)), color: ink, w: 1.3pt)
    txt(u, X(xv), 598, str(xv), size: 8.5pt)
  }
  for yv in (2.2, 2.4, 2.6, 2.8) {
    line(u, ((122, YL(yv)), (131, YL(yv))), color: ink, w: 1.3pt)
    txt(u, 108, YL(yv), str(yv), size: 8.5pt, anchor: "east")
  }
  txt(u, 375, 625, [数字负载], size: 11pt)
  txt(u, 38, 300, [推理时间（秒）], size: 11pt, rot: -90deg)

  // 右轴（青色）
  line(u, ((642, 208), (642, 552)), color: cyan, w: 1.4pt)
  let rticks = ((3.5, "3.5"), (4.0, "4.0"), (4.5, "4.5"), (5.0, "5.0"), (5.5, "5.5"), (6.0, "6.0"), (6.5, "6.5"))
  for t in rticks {
    let yy = YR(t.at(0))
    line(u, ((642, yy), (651, yy)), color: cyan, w: 1.3pt)
    txt(u, 657, yy, t.at(1), size: 8.5pt, color: cyan, anchor: "west")
  }
  txt(u, 735, 380, [错误百分比], size: 11pt, rot: 90deg)

  // 红色推理时间折线与标记
  line(u, time-data.map(p => (X(p.at(0)), YL(p.at(1)))), color: red, w: 1.7pt)
  marks(u, time-data, X, YL, kind: "plus", s: 7, color: red, w: 1.9pt)
  // 青色错误点
  marks(u, err-data, X, YR, kind: "plus", s: 7, color: cyan, w: 1.9pt)
})
