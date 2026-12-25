// 图 13.4：X.509 证书的两个字段面板（主体/签发者信息与有效期/公钥信息）
#set page(width: 20cm, height: 7.57cm, margin: 0pt)
#set text(font: "Times New Roman", size: 6.6pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 20.0
#let u = W / 999.0
#let P(x, y) = (x * u, -y * u)
#let grey = rgb(128, 128, 128)
#let border = rgb(110, 166, 217)
#let lab(x, y, body) = draw.content(P(x, y), text(size: 6.6pt, fill: grey, body), anchor: "east")
#let val(x, y, body) = draw.content(P(x, y), text(size: 6.6pt, fill: black, body), anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(999, 378), fill: white, stroke: none)
  // 左右两个圆角面板
  draw.rect(P(17, 17), P(489, 362), stroke: (paint: border, thickness: 0.9pt), fill: white, radius: 0.13)
  draw.rect(P(524, 17), P(981, 362), stroke: (paint: border, thickness: 0.9pt), fill: white, radius: 0.13)
  // 分隔细线
  draw.line(P(169, 36), P(470, 36), stroke: (paint: luma(190), thickness: 0.5pt))
  draw.line(P(169, 171), P(470, 171), stroke: (paint: luma(190), thickness: 0.5pt))
  draw.line(P(658, 120), P(960, 120), stroke: (paint: luma(190), thickness: 0.5pt))
  draw.line(P(658, 294), P(960, 294), stroke: (paint: luma(190), thickness: 0.5pt))

  // ---- 左面板：主体与签发者 ----
  lab(152, 30)[主体名称]
  val(169, 49)[US]
  lab(152, 49)[国家]
  val(169, 68)[CA]
  lab(152, 68)[州/省]
  val(169, 89)[Menlo Park]
  lab(152, 89)[城市]
  val(169, 109)[Facebook, Inc.]
  lab(152, 109)[组织]
  val(169, 128)[#text("*.facebook.com")]
  lab(152, 128)[通用名称]

  lab(152, 166)[颁发者名称]
  val(169, 186)[US]
  lab(152, 186)[国家]
  val(169, 206)[DigiCert Inc]
  lab(152, 206)[组织]
  val(169, 225)[www.digicert.com]
  lab(152, 225)[组织单位]
  val(169, 245)[DigiCert SHA2 High Assurance Server CA]
  lab(152, 245)[通用名称]

  val(169, 278)[0E CB 09 39 B2 B1 01 54 B8 95 70 C7 B2 2B 7A 47]
  lab(152, 278)[序列号]
  val(169, 297)[3]
  lab(152, 297)[版本]

  val(169, 331)[SHA-256 with RSA Encryption]
  lab(152, 331)[签名算法]
  val(169, 346)[( 1.2.840.113549.1.1.11 )]

  // ---- 右面板：有效期与公钥信息 ----
  lab(642, 31)[生效时间]
  val(658, 31)[2014 年 8 月 27 日（星期三）17:00:00 太平洋]
  val(658, 47)[夏令时]
  lab(642, 67)[失效时间]
  val(658, 67)[2016 年 12 月 30 日（星期五）04:00:00 太平洋]
  val(658, 81)[标准时间]

  lab(642, 115)[公钥信息]
  val(658, 135)[椭圆曲线公钥 ( 1.2.840.10045.2.1 )]
  lab(642, 135)[算法]
  val(658, 155)[椭圆曲线 secp256r1 ( 1.2.840.10045.3.1.7 )]
  lab(642, 155)[参数]
  val(658, 175)[65 字节： 04 D8 D1 DD 35 BD E2 59 B6 FB 9B 1F 54]
  val(658, 189)[15 8C DB BF 4E 58 BD 47 BE B8 10 FC 22 E9 D2 9E]
  val(658, 205)[98 F8 49 2A 25 FB 94 46 E4 42 99 84 50 1C 5F 01]
  val(658, 220)[FD 14 25 31 5C 4E D9 64 FD C5 0C B3 46 D2 A1 BC]
  val(658, 236)[70 B4 87 8E]
  lab(642, 175)[公钥]
  val(658, 256)[256 位]
  lab(642, 256)[密钥长度]
  val(658, 276)[加密、验证、派生]
  lab(642, 276)[密钥用途]

  lab(642, 310)[签名]
  val(658, 310)[256 字节： AA 91 AE 52 01 8C 60 F6 02 B6 94 EB]
  val(658, 325)[AF 6E EB DD 3C C8 E1 6F 17 AB B8 28 80 EC DC 54]
  val(658, 340)[82 56 24 C1 16 08 E1 C2 C8 3E 3C 0F 53 18 40 7F]
  val(658, 355)[DF 41 36 93 95 5F B1 D9 35 43 5E 94 60 F9 D6 A7...]
})
