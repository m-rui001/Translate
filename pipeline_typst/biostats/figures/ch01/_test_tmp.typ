#import "/figures/_vec_common.typ": *
#let W = 400
#let H = 300
#let u = 10 / W
#fig(W, H, u, P => {
  gpanel(P, 50, 30, 370, 240, xg: (100, 200, 300), yg: (80, 150, 220))
  t(P, 200, 270, "横轴 label", anchor: "center", size: 8pt)
  t(P, 20, 140, "纵轴 label", anchor: "center", rot: 90deg, size: 8pt)
  t(P, 50, 255, "0", anchor: "center")
  ln(P, ((60, 220), (150, 120), (250, 160), (350, 60)), paint: rgb("#1F77B4"), sw: 1.2pt)
  box(P, 100, 180, 130, 240, fill: rgb("#E64B35"))
})
