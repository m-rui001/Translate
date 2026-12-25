// 图 8.4 四种距离-连接方式组合的层次聚类树状图（2×2）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 15cm, height: 15cm*636/885, margin: 0pt)
#let W=885.0
#let H=636.0
#let u=15.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(15.0, 15.0*H/W)
  let panels=(
    (x0:105.0,y0:14.0,x1:415.0,y1:241.0,title:"Minkowski Distance (p=3) with Complete Linkage",yt:(0.0,5.0,10.0,15.0), top:(0.92,0.55,0.30,0.12)),
    (x0:530.0,y0:14.0,x1:838.0,y1:241.0,title:"Manhattan Distance with Single Linkage",yt:(0.0,5.0,10.0,15.0), top:(0.95,0.62,0.42,0.36)),
    (x0:105.0,y0:335.0,x1:415.0,y1:562.0,title:"Gower Distance with Average Linkage",yt:(0.0,0.2,0.4,0.6), top:(0.92,0.62,0.38,0.18)),
    (x0:530.0,y0:335.0,x1:838.0,y1:562.0,title:"Euclidean Distance with the Ward Criterion",yt:(0.0,10.0,30.0,50.0), top:(0.95,0.70,0.55,0.25)),
  )
  for pn in panels {
    rect(P(pn.x0,pn.y0), P(pn.x1,pn.y1), stroke: 0.5pt + black)
    let lo=0.0
    let hi=calc.max(..pn.yt)*1.05
    let ymap(v)=pn.y1 - (v - lo)/(hi - lo)*(pn.y1 - pn.y0)
    for v in pn.yt {
      line(P(pn.x0 - 9, ymap(v)), P(pn.x0, ymap(v)))
      T(P(pn.x0 - 16, ymap(v)), text(size: 7.5pt)[#v], anchor: "east")
    }
    // 主要分支骨架：顶层合并 + 次级合并
    let xa=pn.x0 + 18
    let xb=pn.x1 - 30
    let h1=ymap(pn.top.at(0))
    let h2=ymap(pn.top.at(1))
    let h3=ymap(pn.top.at(2))
    line(P(xa,h1), P(xb,h1))
    line(P(xa,h1), P(xa,h2))
    line(P(xb,h1), P(xb,h3))
    let xc=pn.x0 + 0.52*(pn.x1 - pn.x0)
    line(P(xc,h2), P(xb,h2))
    let xd=pn.x0 + 0.30*(pn.x1 - pn.x0)
    line(P(xd,h2), P(xd,ymap(pn.top.at(3))))
    // 密集底层叶节点
    for k in range(140) {
      let x=pn.x0 + 10 + k/139.0*(pn.x1 - pn.x0 - 16)
      let hh=0.35 + 0.55*calc.abs(calc.sin(k*1.7))*((k*17/140.0))
      let ytop=pn.y1 - calc.min(hh*28.0, 28.0)
      line(P(x, pn.y1), P(x, ytop), stroke: 0.35pt + black)
    }
    line(P(xa,h3), P(xa,pn.y1)); line(P(xc,h3), P(xc,pn.y1)); line(P(xd,ymap(pn.top.at(3))), P(xd,pn.y1))
    T(P((pn.x0 + pn.x1)/2, pn.y1 + 62), text(size: 8.8pt)[#pn.title], anchor: "center")
    T(P(pn.x0 - 55, (pn.y0 + pn.y1)/2), text(size: 8.6pt)[Height], anchor: "center", rot: -90deg)
  }
})
