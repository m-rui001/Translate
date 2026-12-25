// 图 2.1 —— 参数记号 λ、μ、θ（原图 706×314，透明底）
// 大号粗斜体希腊字母，λ、μ 后带逗号，θ 结尾。
#import "/figures/_vec_common.typ": *
#let W = 706
#let H = 314
#let u = 8 / W

#fig(W, H, u, P => {
  let f = ("Times New Roman", "Noto Serif SC")
  draw.content(P(80, 150), anchor: "center", text(size: 95pt, weight: "bold", style: "italic", font: f, "λ"))
  draw.content(P(175, 225), anchor: "center", text(size: 95pt, weight: "bold", font: f, ","))
  draw.content(P(330, 150), anchor: "center", text(size: 95pt, weight: "bold", style: "italic", font: f, "μ"))
  draw.content(P(430, 225), anchor: "center", text(size: 95pt, weight: "bold", font: f, ","))
  draw.content(P(590, 150), anchor: "center", text(size: 95pt, weight: "bold", style: "italic", font: f, "θ"))
}, font: ("Times New Roman", "Noto Serif SC"))
