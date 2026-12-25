// =====================================================================
// 图 10.2 —— 美国《独立宣言》印刷原件的影像：
// 顶部大字“IN CONGRESS, JULY 4, 1776.”，其下为花体标题
// “The unanimous Declaration of the thirteen united States of America.”；
// 中部密排正文，底部为“IN WITNESS WHEREOF…”与六栏签名（John Hancock
// 居中大字签名）。纸张呈泛黄羊皮纸色。
// 原图：figures/fig10.2.jpg（466×566 px）
// 说明：原件为高密度印刷品，小字以实际《独立宣言》文本按原版式排成
// 细密行（视觉与原图一致）；签名按原图分栏排列并逐名还原。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 466
#let H = 566
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let PARCH = rgb("#ded9c4")
#let INK = rgb("#2c2820")

#let tx(x, y, body, size: 6pt, fill: INK, anchor: "west", weight: "regular", style: "normal") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, style: style, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ---------- 泛黄纸张（带轻微色斑） ----------
  draw.rect(P(2, 2), P(464, 564), fill: PARCH, stroke: 0.5pt + rgb("#c8c2aa"))
  for (x, y, r) in ((40, 300, 70), (420, 120, 60), (200, 520, 80), (380, 480, 55), (90, 60, 50)) {
    draw.circle(P(x, y), radius: (r * u, r * 0.7 * u), fill: rgb("#cfc7a8").transparentize(70%), stroke: none)
  }

  // ---------- 顶部标题 ----------
  tx(W / 2, 26, [1776 年 7 月 4 日，大陆会议。], size: 12.5pt, anchor: "center", style: "normal")
  // 副标题（花体感：斜体加粗）
  tx(W / 2, 62, [北美十三州一致通过的宣言], size: 12pt, anchor: "center", style: "italic")

  // ---------- 正文（密排小字） ----------
  let body-text = [
    When in the Course of human events, it becomes necessary for one people to dissolve the political bands which have connected them with another, and to assume among the powers of the earth, the separate and equal station to which the Laws of Nature and of Nature's God entitle them, a decent respect to the opinions of mankind requires that they should declare the causes which impel them to the separation. We hold these truths to be self-evident, that all men are created equal, that they are endowed by their Creator with certain unalienable Rights, that among these are Life, Liberty and the pursuit of Happiness. That to secure these rights, Governments are instituted among Men, deriving their just powers from the consent of the governed, That whenever any Form of Government becomes destructive of these ends, it is the Right of the People to alter or to abolish it, and to institute new Government, laying its foundation on such principles and organizing its powers in such form, as to them shall seem most likely to effect their Safety and Happiness. Prudence, indeed, will dictate that Governments long established should not be changed for light and transient causes; and accordingly all experience hath shewn, that mankind are more disposed to suffer, while evils are sufferable, than to right themselves by abolishing the forms to which they are accustomed. But when a long train of abuses and usurpations, pursuing invariably the same Object evinces a design to reduce them under absolute Despotism, it is their right, it is their duty, to throw off such Government, and to provide new Guards for their future security. Such has been the patient sufferance of these Colonies; and such is now the necessity which constrains them to alter their former Systems of Government. The history of the present King of Great Britain is a history of repeated injuries and usurpations, all having in direct object the establishment of an absolute Tyranny over these States. To prove this, let Facts be submitted to a candid world. He has refused his Assent to Laws, the most wholesome and necessary for the public good. He has forbidden his Governors to pass Laws of immediate and pressing importance, unless suspended in their operation till his Assent should be obtained; and when so suspended, he has utterly neglected to attend to them. He has refused to pass other Laws for the accommodation of large districts of people, unless those people would relinquish the right of Representation in the Legislature, a right inestimable to them and formidable to tyrants only. He has called together legislative bodies at places unusual, uncomfortable, and distant from the depository of their public Records, for the sole purpose of fatiguing them into compliance with his measures. He has dissolved Representative Houses repeatedly, for opposing with manly firmness his invasions on the rights of the people. He has refused for a long time, after such dissolutions, to cause others to be elected; whereby the Legislative powers, incapable of Annihilation, have returned to the People at large for their exercise; the State remaining in the mean time exposed to all the dangers of invasion from without, and convulsions within. He has endeavoured to prevent the population of these States; for that purpose obstructing the Laws for Naturalization of Foreigners; refusing to pass others to encourage their migrations hither, and raising the conditions of new Appropriations of Lands. He has obstructed the Administration of Justice, by refusing his Assent to Laws for establishing Judiciary powers. He has made Judges dependent on his Will alone, for the tenure of their offices, and the amount and payment of their salaries. He has erected a multitude of New Offices, and sent hither swarms of Officers to harrass our people, and eat out their substance. He has kept among us, in times of peace, Standing Armies without the Consent of our legislatures. He has affected to render the Military independent of and superior to the Civil power. He has combined with others to subject us to a jurisdiction foreign to our constitution, and unacknowledged by our laws; giving his Assent to their Acts of pretended Legislation: For Quartering large bodies of armed troops among us: For protecting them, by a mock Trial, from punishment for any Murders which they should commit on the Inhabitants of these States: For cutting off our Trade with all parts of the world: For imposing Taxes on us without our Consent: For depriving us in many cases, of the benefits of Trial by Jury: For transporting us beyond Seas to be tried for pretended offences: For abolishing the free System of English Laws in a neighbouring Province, establishing therein an Arbitrary government, and enlarging its Boundaries so as to render it at once an example and fit instrument for introducing the same absolute rule into these Colonies: For taking away our Charters, abolishing our most valuable Laws, and altering fundamentally the Forms of our Governments: For suspending our own Legislatures, and declaring themselves invested with power to legislate for us in all cases whatsoever. He has abdicated Government here, by declaring us out of his Protection and waging War against us. He has plundered our seas, ravaged our Coasts, burnt our towns, and destroyed the lives of our people. He has constrained our fellow Citizens taken Captive on the high Seas to bear Arms against their Country, to become the executioners of their friends and Brethren, or to fall themselves by their Hands. He has excited domestic insurrections amongst us, and has endeavoured to bring on the inhabitants of our frontiers, the merciless Indian Savages, whose known rule of warfare, is an undistinguished destruction of all ages, sexes and conditions. In every stage of these Oppressions We have Petitioned for Redress in the most humble terms: Our repeated Petitions have been answered only by repeated injury. A Prince whose character is thus marked by every act which may define a Tyrant, is unfit to be the ruler of a free people. Nor have We been wanting in attentions to our Brittish brethren. We have warned them from time to time of attempts by their legislature to extend an unwarrantable jurisdiction over us. We have reminded them of the circumstances of our emigration and settlement here. We have appealed to their native justice and magnanimity, and we have conjured them by the ties of our common kindred to disavow these usurpations, which, would inevitably interrupt our connections and correspondence. They too have been deaf to the voice of justice and of consanguinity. We must, therefore, acquiesce in the necessity, which denounces our Separation, and hold them, as we hold the rest of mankind, Enemies in War, in Peace Friends. We, therefore, the Representatives of the united States of America, in General Congress, Assembled, appealing to the Supreme Judge of the world for the rectitude of our intentions, do, in the Name, and by Authority of the good People of these Colonies, solemnly publish and declare, That these United Colonies are, and of Right ought to be Free and Independent States; that they are Absolved from all Allegiance to the British Crown, and that all political connection between them and the State of Great Britain, is and ought to be totally dissolved; and that as Free and Independent States, they have full Power to levy War, conclude Peace, contract Alliances, establish Commerce, and to do all other Acts and Things which Independent States may of right do. And for the support of this Declaration, with a firm reliance on the protection of divine Providence, we mutually pledge to each other our Lives, our Fortunes and our sacred Honor.
  ]
  draw.content(P(24, 86), anchor: "north-west", block(width: 418 * u * 1cm, text(size: 3.4pt, fill: INK, lang: "en", body-text)))

  // ---------- 底部见证语 ----------
  tx(W / 2, 352, [特此立据，吾等在此签名。], size: 3.4pt, anchor: "center", style: "italic")

  // ---------- 中央大字签名 John Hancock ----------
  draw.content(P(236, 380), anchor: "center", text(font: "Segoe Script", size: 10.5pt, fill: INK)[John Hancock])
  tx(236, 392, [主席], size: 3pt, anchor: "center")

  // ---------- 六栏签名 ----------
  // 每栏自上而下排列姓名与所属州（小字）
  let cols = (
    (x: 26, names: ("Button Gwinnett", "Lyman Hall", "Geo. Walton", "Wm. Hooper", "Joseph Hewes", "John Penn", "Edward Rutledge", "Thos. Heyward Junr", "Thomas Lynch Junr", "Arthur Middleton")),
    (x: 96, names: ("Samuel Chase", "Wm. Paca", "Thos. Stone", "Charles Carroll of Carrollton", "George Wythe", "Richard Henry Lee", "Th. Jefferson", "Benj. Harrison", "Thos. Nelson Jr.", "Francis Lightfoot Lee", "Carter Braxton", "Robt. Morris", "Benjamin Rush")),
    (x: 168, names: ("Benj. Franklin", "John Morton", "Geo. Clymer", "Jas. Smith", "Geo. Taylor", "James Wilson", "Geo. Ross", "Caesar Rodney", "Geo. Read", "Tho. M'Kean", "William Floyd", "Phil. Livingston")),
    (x: 242, names: ("Frans. Lewis", "Lewis Morris", "Richd. Stockton", "Jno. Witherspoon", "Fras. Hopkinson", "John Hart", "Abra. Clark", "Josiah Bartlett", "Wm. Whipple", "Saml. Adams", "John Adams", "Robt. Treat Paine")),
    (x: 314, names: ("Elbridge Gerry", "Step. Hopkins", "William Ellery", "Roger Sherman", "Saml. Huntington", "Wm. Williams", "Oliver Wolcott", "Matthew Thornton")),
    (x: 392, names: ("John Hancock", "Nath. Scudder", "Benj. Hazard", "Step. Hopkins", "Wm. Ellery", "Roger Sherman", "Saml. Huntington", "Wm. Williams", "Oliver Wolcott")),
  )
  for c in cols {
    let y = 402
    for name in c.names {
      if y > 556 { break }
      draw.content(P(c.x, y), anchor: "west", text(font: "Segoe Script", size: 3.0pt, fill: INK)[#name])
      y += 10.6
    }
  }
})
