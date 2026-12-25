// 图 8.1 MOOC 中心性数据集 8 变量成对散点图矩阵（重绘，示意性点云 + 红色 ✕ 离群点）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 15cm, height: 15cm*923/922, margin: 0pt)
#let W=922.0
#let H=923.0
#let u=15.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(15.0, 15.0*H/W)
  let vars=("InDegree","OutDegree","Closeness_total","中介中心性","Eigen","Diffusion.degree","Coreness","Cross_clique_connectivity")
  let x0=57.0
  let y0=14.0
  let s=113.0
  // 面板网格与对角线变量名
  for i in range(8) {
    for j in range(8) {
      let px=x0 + j*s
      let py=y0 + i*s
      if i == j {
        T(P(px+s/2, py+s/2), text(size: 7.2pt)[#vars.at(i)], anchor: "center")
      } else if i > j {
        // 下三角：确定性点云（低值密集、右尾少量）；x=第 j 变量，y=第 i 变量
        rect(P(px,py), P(px+s,py+s), stroke: none)
        for k in range(64) {
          let t=calc.rem(k*37, 64)/64.0
          let xv=calc.pow(t, 2.1)
          let yv=(calc.rem(k*53, 67)/67.0)*0.25 + xv*0.72 + 0.03*calc.sin(k*1.7)
          if yv > 0.97 { yv=0.97 }
          circle(P(px + 5 + xv*(s - 10), py + s - 5 - yv*(s - 10)), radius: 0.02, fill: black, stroke: none)
        }
        cross(P(px + s - 8, py+8), 0.11, red, w: 0.6pt)
      } else {
        // 上三角：对称点云
        for k in range(64) {
          let t=calc.rem(k*41, 64)/64.0
          let xv=calc.pow(t, 2.0)
          let yv=(calc.rem(k*59, 61)/61.0)*0.22 + xv*0.70 + 0.03*calc.sin(k*1.3)
          if yv > 0.97 { yv=0.97 }
          circle(P(px + 5 + xv*(s - 10), py + s - 5 - yv*(s - 10)), radius: 0.02, fill: black, stroke: none)
        }
        cross(P(px + s - 8, py+8), 0.11, red, w: 0.6pt)
      }
    }
    // 下三角面板边框
    for j in range(i) { rect(P(x0 + j*s,y0 + i*s), P(x0+(j + 1)*s,y0+(i + 1)*s), stroke: 0.4pt+luma(40)) }
  }
  // 外侧刻度
  for j in range(1,8) {
    T(P(x0 + j*s + s/2, y0 + 2), text(size: 6.2pt)[0], anchor: "center")
    T(P(x0 + j*s + s/2, H - 4), text(size: 6.2pt)[0], anchor: "center")
  }
  for i in range(1,8) {
    T(P(26, y0 + i*s + s/2), text(size: 6.2pt)[0], anchor: "center", rot: -90deg)
    T(P(W - 12, y0 + i*s + s/2), text(size: 6.2pt)[0], anchor: "center", rot: -90deg)
  }
  T(P(522, H - 2), text(size: 6.2pt)[0], anchor: "center")
})
