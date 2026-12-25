// 图 9.2 潜在剖面分析三类别的 9 个指标散点矩阵。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 15cm, height: 15cm*712/882, margin: 0pt)
#let W=882.0
#let H=712.0
#let u=15.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(15.0, 15.0*H/W)
  let vars=("InDegree","OutDegree","Closeness_total","中介中心性","Eigen","Diffusion.degree","Coreness","Cross_clique_connectivity")
  let cols=(rgb(72,142,197),rgb(98,201,86),rgb(223,82,107))
  let x0=38.0
  let y0=18.0
  let s=100.0
  for i in range(8) {
    for j in range(8) {
      let px=x0 + j*s
      let py=y0 + i*s
      rect(P(px,py), P(px + s,py + s), stroke: none)
      if i == j {
        T(P(px + s/2, py + s/2), text(size: 6.8pt)[#vars.at(i)], anchor: "center")
      } else {
        for c in range(3) {
          let cx=0.30 + c*0.2
          let cy=0.40 + (i + j + c)*0.07
          for k in range(22) {
            let t=k/21.0
            let xx=cx + (t - 0.5)*0.42*(0.5 + c*0.2) + 0.05*calc.sin(k + i)
            let yy=cy + (t - 0.5)*0.30*(1 + c*0.3) + 0.05*calc.cos(k + j)
            let X=px + 6 + calc.max(0.02, calc.min(0.96, xx))*(s - 12)
            let Y=py + s - 6 - calc.max(0.02, calc.min(0.96, yy))*(s - 12)
            if c == 0 { circ(P(X,Y), 0.035, fill: cols.at(0), stroke: none) }
            else if c == 1 { tri(P(X,Y), 0.045, fill: cols.at(1), stroke: none) }
            else { circ(P(X,Y), 0.04, fill: cols.at(2), stroke: none) }
          }
        }
      }
    }
  }
  for k in range(1,8) {
    T(P(x0 + k*s + s/2, y0 + 8), text(size: 6.2pt)[0], anchor: "center")
    T(P(x0 + k*s + s/2, y0 + 8*s - 6), text(size: 6.2pt)[0], anchor: "center")
  }
})
