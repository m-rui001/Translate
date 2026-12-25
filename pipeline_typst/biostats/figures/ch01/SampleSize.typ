// 插图 —— 样本量图标“n?”（原图 1675×1379，透明底）
// 粗体衬线字母 n 与问号，居中排布。
#import "/figures/_vec_common.typ": *
#let W = 1675
#let H = 1379
#let u = 6.5 / W

#fig(W, H, u, P => {
  t(P, 815, 690, "n?", size: 118pt, fill: black, anchor: "center", weight: "bold")
}, font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
