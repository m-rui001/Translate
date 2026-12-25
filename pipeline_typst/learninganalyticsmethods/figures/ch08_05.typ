// 图 8.5 轮廓系数图：按轮廓宽度排序并显示两个簇（n=439）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 12cm, height: 12cm*659/1113, margin: 0pt)
#let W=1113.0
#let H=659.0
#let u=12.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(12.0, 12.0*H/W)
  let bx0=207.0
  let bx1=1038.0
  let by0=18.0
  let by1=620.0
  let zero=bx0 + (0.0 + 0.2)/(1.0 + 0.2)*(bx1 - bx0)
  let xmap(v)=bx0 + (v + 0.2)/1.2*(bx1 - bx0)
  // 簇 1（红，49 个，平均 0.24）
  for k in range(0, 120) {
    let t=k/119.0
    let v=0.44*calc.pow(1 - t, 0.85)
    let y=by0 + 10 + t*(105.0)
    line(P(calc.min(zero, xmap(v)), y), P(calc.max(zero, xmap(v)), y), stroke: 1.1pt + rgb(223,82,107))
  }
  // 簇 2（绿，390 个，平均 0.70）
  for k in range(0, 240) {
    let t=k/239.0
    let v=0.05 + 0.72*(1 - calc.pow(t, 1.6))
    let y=by0 + 135 + t*(by1 - by0 - 145)
    line(P(calc.min(zero, xmap(v)), y), P(calc.max(zero, xmap(v)), y), stroke: 0.8pt + rgb(98,201,86))
  }
  line(P(bx0,by1), P(bx1,by1), stroke: 0.7pt + black)
  for v in (-0.2,0.0,0.2,0.4,0.6,0.8,1.0) {
    line(P(xmap(v), by1), P(xmap(v), by1 + 12))
    T(P(xmap(v), by1 + 32), text(size: 8.2pt)[#v], anchor: "center")
  }
  T(P((bx0 + bx1)/2, by1 + 68), text(size: 9.5pt)[Silhouette width s#sub[i]], anchor: "center")
  T(P(bx0, 22), text(size: 9pt)[n = 439], anchor: "west")
  T(P(bx1, 22), text(size: 9.5pt)[2 clusters C#sub[j]], anchor: "east")
  T(P(bx1, 48), text(size: 8.6pt)[j : n#sub[j] | ave#sub[i∈Cj] s#sub[i]], anchor: "east")
  T(P(bx1, 76), text(size: 8.6pt)[1 : 49 | 0.24], anchor: "east")
  T(P(bx1, 300), text(size: 8.6pt)[2 : 390 | 0.70], anchor: "east")
  T(P(bx0, 645), text(size: 9.2pt)[Average silhouette width : 0.65], anchor: "west")
})
