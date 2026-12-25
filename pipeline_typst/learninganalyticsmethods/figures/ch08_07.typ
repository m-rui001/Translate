// 图 8.7 3 个簇的轮廓图（K-Means 与三种 K-Medoids，2×2）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 15cm, height: 15cm*1075/930, margin: 0pt)
#let W=930.0
#let H=1075.0
#let u=15.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(15.0, 15.0*H/W)
  let red=rgb(223,82,107)
  let green=rgb(98,201,86)
  let blue=rgb(72,142,197)
  let panels=(
    (ox:0.0,oy:0.0, title:"K–Means (K=2)", xl:(-0.2,0.0,0.2,0.4,0.6,0.8,1.0), avg:"0.65",
      groups:((col:red, frac:0.56, peak:0.78, label:"1 : 390 | 0.70", ly:39), (col:green, frac:0.06, peak:0.42, label:"2 : 49 | 0.26", ly:85))),
    (ox:465.0,oy:0.0, title:"K–Medoids (Manhattan, K=2)", xl:(-0.2,0.0,0.2,0.4,0.6,0.8,1.0), avg:"0.6",
      groups:((col:red, frac:0.12, peak:0.58, label:"1 : 98 | 0.14", ly:23), (col:green, frac:0.47, peak:0.77, label:"2 : 341 | 0.73", ly:63))),
    (ox:0.0,oy:535.0, title:"K–Medoids (Minkowski, K=3)", xl:(-0.4,-0.2,0.0,0.2,0.4,0.6,0.8,1.0), avg:"0.48",
      groups:((col:red, frac:0.05, peak:0.42, label:"1 : 68 | 0.07", ly:11), (col:green, frac:0.15, peak:0.63, label:"2 : 126 | 0.62", ly:43), (col:blue, frac:0.40, peak:0.57, label:"3 : 245 | 0.52", ly:79))),
    (ox:465.0,oy:535.0, title:"K–Medoids (Euclidean, K=3)", xl:(-0.2,0.0,0.2,0.4,0.6,0.8,1.0), avg:"0.47",
      groups:((col:red, frac:0.05, peak:0.37, label:"1 : 67 | 0.10", ly:11), (col:green, frac:0.16, peak:0.64, label:"2 : 122 | 0.63", ly:43), (col:blue, frac:0.42, peak:0.54, label:"3 : 250 | 0.49", ly:79))),
  )
  for pn in panels {
    let bx0=45.0 + pn.ox
    let bx1=432.0 + pn.ox
    let by0=95.0 + pn.oy
    let by1=500.0 + pn.oy
    let xmin=pn.xl.first()
    let xmax=pn.xl.last()
    let xmap(v)=bx0 + (v - xmin)/(xmax - xmin)*(bx1 - bx0)
    let zero=xmap(0.0)
    let y=by0
    for g in pn.groups {
      let gh=(by1 - by0)*g.frac
      for k in range(120) {
        let t=k/119.0
        let v=g.peak*(1 - calc.pow(t, 1.5))
        let yy=y + t*gh
        if v >= 0 { line(P(zero, yy), P(xmap(v), yy), stroke: 0.7pt + g.col) }
        else { line(P(xmap(v), yy), P(zero, yy), stroke: 0.7pt + g.col) }
      }
      T(P(bx1 - 8, y + g.ly), text(size: 8.4pt)[#g.label], anchor: "east")
      y += gh
    }
    line(P(bx0, by1), P(bx1, by1), stroke: 0.6pt + black)
    for v in pn.xl {
      line(P(xmap(v), by1), P(xmap(v), by1 + 8))
      T(P(xmap(v), by1 + 26), text(size: 7.8pt)[#v], anchor: "center")
    }
    T(P((bx0 + bx1)/2, by1 + 60), text(size: 9.2pt)[Silhouette width s#sub[i]], anchor: "center")
    T(P(bx0, by1 + 92), text(size: 9pt)[Average silhouette width : #pn.avg], anchor: "west")
    T(P(bx0 - 4, by0 - 60), text(size: 11pt, weight: "bold")[#pn.title], anchor: "west")
    T(P(bx0, by0 - 36), text(size: 9pt)[n = 439], anchor: "west")
    T(P(bx1, by0 - 48), text(size: 9.5pt)[#pn.groups.len() clusters C#sub[j]], anchor: "east")
    T(P(bx1, by0 - 26), text(size: 7.6pt)[j : n#sub[j] | ave#sub[i∈Cj] s#sub[i]], anchor: "east")
  }
})
