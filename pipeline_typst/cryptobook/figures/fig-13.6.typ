// 图 13.6：X.509 证书扩展字段（CRL 分发点与在线证书状态协议信息）
#set page(width: 18cm, height: 4.42cm, margin: 0pt)
#set text(font: "Times New Roman", size: 7.2pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18.0
#let u = W / 1127.0
#let P(x, y) = (x * u, -y * u)
#let grey = rgb(128, 128, 128)
#let lab(x, y, body, fill: grey) = draw.content(P(x, y), text(size: 7.2pt, fill: fill, body), anchor: "east")
#let val(x, y, body, fill: black) = draw.content(P(x, y), text(size: 7.2pt, fill: fill, body), anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(1127, 277), fill: white, stroke: none)
  // 扩展：CRL Distribution Points
  lab(449, 40)[扩展]
  val(470, 40)[CRL 分发点（2.5.29.31）]
  lab(449, 60)[关键]
  val(470, 60)[否]
  lab(449, 80)[URI]
  val(470, 80, fill: rgb(0, 0, 238))[http://crl3.digicert.com/sha2-ha-server-g5.crl]
  lab(449, 100)[URI]
  val(470, 100, fill: rgb(0, 0, 238))[http://crl4.digicert.com/sha2-ha-server-g5.crl]
  // 扩展：Authority Information Access
  lab(449, 131)[扩展]
  val(470, 131)[证书颁发机构信息访问]
  val(470, 146)[( 1.3.6.1.5.5.7.1.1 )]
  lab(449, 165)[关键]
  val(470, 165)[否]
  lab(449, 184)[方法 #1]
  val(470, 184)[在线证书状态协议]
  val(470, 200)[( 1.3.6.1.5.5.7.48.1 )]
  lab(449, 220)[URI]
  val(470, 220, fill: rgb(0, 0, 238))[http://ocsp.digicert.com]
})
