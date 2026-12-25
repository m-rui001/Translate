// 图 3.12 —— 没有任何几何对象的空白 ggplot（原图 512×400，ggplot 风格）
// 只有灰色面板、白色网格与相互重叠的 x 轴刻度标签；y 轴为 n，x 轴为 样本组。
#import "/figures/_vec_common.typ": *
#let W = 512
#let H = 400
#let u = 8 / W

#let labels = ("E3.25", "E3.25 (FGF4-KO)", "E3.5 (EPI)", "E3.5 (FGF4-KO)", "E3.5 (PE)", "E4.5 (EPI)", "E4.5 (FGF4-KO)", "E4.5 (PE)")

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 470
  let py0 = 18
  let py1 = 330
  let xc(i) = 82 + i * 51
  let y(v) = 310 - v * 9.2 // n 0..30
  gpanel(P, px0, py0, px1, py1, xg: (xc(0), xc(1), xc(2), xc(3), xc(4), xc(5), xc(6), xc(7)), yg: (y(10), y(20), y(30)))
  for (v, lab) in ((10, "10"), (20, "20"), (30, "30")) {
    t(P, px0 - 6, y(v), lab, size: 8.5pt, anchor: "end")
  }
  // 相互重叠的 x 轴标签（原图未旋转，导致难以辨认）
  for i in range(8) {
    t(P, xc(i), py1 + 16, labels.at(i), size: 8pt, anchor: "center")
  }
  t(P, (px0 + px1) / 2, 386, "样本组", size: 11pt, anchor: "center")
  t(P, 20, 175, "n", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
