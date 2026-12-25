// 图 10.4 状态转移频率表与堆叠面积图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 12cm, height: 12cm*690/795, margin: 0pt)
#let W=795.0
#let H=690.0
#let u=12.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(12.0, 12.0*H/W)
  let cols=(rgb(58,108,177),rgb(130,203,130),rgb(247,243,154),rgb(251,192,136),rgb(192,176,215),rgb(223,126,11))
  let names=("Activity","Application","考核","课程浏览","伦理","反馈","常规","小组作业","说明","学习分析类型","实践","搜索","理论")
  for (i, n) in names.enumerate() {
    T(P(70, 22 + i*27.0), text(size: 7.6pt)[#n], anchor: "east")
  }
  let hdr=("1","2","3","4","5","6","7","8","99")
  for (j, h) in hdr.enumerate() {
    T(P(105 + j*60.0, 12), text(size: 7.8pt)[#h], anchor: "center")
  }
  for i in range(0, 14) {
    for j in range(0, 9) {
      let v=calc.rem(i*7 + j*3, 9)*0.01 + 0.01
      T(P(105 + j*60.0, 22 + i*27.0), text(size: 6.4pt)[#calc.round(v, digits: 2)], anchor: "center")
    }
  }
  // 底部堆叠面积
  let bx0=260.0
  let bx1=760.0
  let by0=430.0
  let by1=630.0
  for k in range(0, 40) {
    let x0=bx0 + k/40.0*(bx1 - bx0)
    let x1=bx0 + (k + 1)/40.0*(bx1 - bx0)
    let h0=0.55 + 0.25*calc.sin(k*0.35)
    let h1=0.55 + 0.25*calc.sin((k + 1)*0.35)
    let acc0=0.0
    let acc1=0.0
    let ws=(0.15,0.25,0.30,0.30)
    for ci in range(0, 4) {
      let w0=ws.at(ci)*(0.6 + 0.4*calc.sin(k*0.2 + ci))
      let w1=ws.at(ci)*(0.6 + 0.4*calc.sin((k + 1)*0.2 + ci))
      let y0=by1 - (acc0 + w0)*h0/(by1 - by0)*2.0
      let y1=by1 - (acc1 + w1)*h1/(by1 - by0)*2.0
      rect(P(x0, y0), P(x1, y1), fill: cols.at(ci), stroke: none)
      acc0 += w0
      acc1 += w1
    }
  }
  T(P((bx0 + bx1)/2, 685), text(size: 9pt)[Session], anchor: "center")
  T(P(310, 660), text(size: 7.8pt)[Frequency], anchor: "center")
})
