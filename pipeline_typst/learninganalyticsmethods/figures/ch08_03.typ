// 图 8.3 四种相异度度量的 K-中心点聚类肘部图（2×2 面板）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 15cm, height: 15cm*761/853, margin: 0pt)
#let W=853.0
#let H=761.0
#let u=15.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(15.0, 15.0*H/W)
  let panels=(
    (x0:103.0, y0:12.0, x1:411.0, y1:272.0, title:"Euclidean Distance with PAM", ylab:"WCTD", yt:(0.8,1.2,1.6,2.0),
      data:(1.95,1.55,1.18,1.02,0.93,0.87,0.83,0.79,0.76,0.73)),
    (x0:536.0, y0:12.0, x1:844.0, y1:272.0, title:"Manhattan Distance with PAM", ylab:"WCTD", yt:(1.5,2.5,3.5,4.5),
      data:(4.35,3.15,2.52,2.08,1.92,1.82,1.73,1.65,1.57,1.50)),
    (x0:103.0, y0:397.0, x1:411.0, y1:658.0, title:"Minkowski Distance with PAM", ylab:"WCTD", yt:(1.0,1.4,1.8),
      data:(1.72,1.24,0.99,0.84,0.76,0.70,0.66,0.63,0.61,0.59)),
    (x0:536.0, y0:397.0, x1:844.0, y1:658.0, title:"Gower Distance with PAM", ylab:"WCTD", yt:(0.10,0.14,0.18),
      data:(0.204,0.171,0.149,0.134,0.124,0.116,0.110,0.104,0.099,0.095)),
  )
  for pn in panels {
    rect(P(pn.x0,pn.y0), P(pn.x1,pn.y1), stroke: 0.6pt + black)
    let lo=calc.min(..pn.yt) - 0.15
    let hi=calc.max(..pn.yt) + 0.15
    let pts=()
    for k in range(10) {
      let px=pn.x0 + k/9.0*(pn.x1 - pn.x0)
      let v=pn.data.at(k)
      let py=pn.y1 - (v - lo)/(hi - lo)*(pn.y1 - pn.y0)
      pts.push(P(px,py))
    }
    line(..pts, stroke: 0.8pt + black)
    for q in pts { circle(q, radius: 0.053, fill: black, stroke: none) }
    for (i,v) in pn.yt.enumerate() {
      let py=pn.y1 - (v - lo)/(hi - lo)*(pn.y1 - pn.y0)
      line(P(pn.x0 - 10,py), P(pn.x0,py))
      T(P(pn.x0 - 18,py), text(size: 7.8pt)[#v], anchor: "east")
    }
    for k in (2,4,6,8,10) {
      let px=pn.x0 + (k - 1)/9.0*(pn.x1 - pn.x0)
      line(P(px,pn.y1), P(px,pn.y1 + 9))
      T(P(px,pn.y1 + 26), text(size: 8pt)[#k], anchor: "center")
    }
    T(P((pn.x0 + pn.x1)/2, pn.y1 + 66), text(size: 8.6pt)[#pn.title], anchor: "center")
    T(P(pn.x0 - 48,(pn.y0 + pn.y1)/2), text(size: 8.6pt)[#pn.ylab], anchor: "center", rot: -90deg)
  }
})
