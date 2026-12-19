#import "/template.typ": book, chp, heading-numbering
#show: book
#set heading(numbering: none)
#include "/chapters/preface.typ"
#set heading(numbering: heading-numbering)
#counter(heading).update(0)
#chp.update("1")
#include "/chapters/ch01.typ"
#counter(heading).update(0)
#chp.update("2")
#include "/chapters/ch02.typ"
#counter(heading).update(0)
#chp.update("3")
#include "/chapters/ch03.typ"
#counter(heading).update(0)
#chp.update("4")
#include "/chapters/ch04.typ"
