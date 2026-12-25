#import "/figures/_vec_common.typ": *
#let W = 400
#let H = 400
#let u = 10 / W
#fig(W, H, u, P => {
  cr(P, 200, 200, 100 * u, fill: red)
})
