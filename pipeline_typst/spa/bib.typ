#import "template.typ": *

#heading(level: 1, numbering: none, outlined: true)[参考文献]

#let bibitem(k, body) = block(above: 0.4em, below: 0.4em, text(size: 9pt)[
  #box(width: 3.6em)[#text(weight: "bold")[#k]] #body
])

#bibitem("[1]")[Frances E. Allen. Control flow analysis. _SIGPLAN Not._, 5(7):1–19, July 1970.]

#bibitem("[2]")[Alfred V. Aho, Monica S. Lam, Ravi Sethi, and Jeffrey D. Ullman. _Compilers: Principles, Techniques, and Tools_. Addison Wesley, 2006.]

#bibitem("[3]")[Esben Sparre Andreasen, Anders Møller, and Benjamin Barslev Nielsen. Systematic approaches for increasing soundness and precision of static analyzers. In _Proceedings of the 6th ACM SIGPLAN International Workshop on State Of the Art in Program Analysis, SOAP\@PLDI 2017_, Barcelona, Spain, June 18, 2017, pages 31–36. ACM, 2017.]

#bibitem("[4]")[Lars Ole Andersen. _Program analysis and specialization for the C programming language_. PhD thesis, University of Copenhagen, 1994.]

#bibitem("[5]")[Sam Blackshear, Bor-Yuh Evan Chang, Sriram Sankaranarayanan, and Manu Sridharan. The flow-insensitive precision of Andersen's analysis in practice. In _Static Analysis – 18th International Symposium, SAS 2011_, Venice, Italy, September 14–16, 2011. Proceedings, volume 6887 of _Lecture Notes in Computer Science_, pages 60–76. Springer, 2011.]

#bibitem("[6]")[Thomas Ball and Sriram K. Rajamani. The SLAM project: debugging system software via static analysis. In _Conference Record of POPL 2002: The 29th SIGPLAN-SIGACT Symposium on Principles of Programming Languages_, Portland, OR, USA, January 16–18, 2002, pages 1–3. ACM, 2002.]

#bibitem("[7]")[Andrew Booker and Andrew Sutherland. Sum of three cubes for 42 finally solved – using real life planetary computer. #link("https://www.bristol.ac.uk/news/2019/september/sum-of-three-cubes-.html")[www.bristol.ac.uk/news/2019/september/sum-of-three-cubes-.html], 2019.]

#bibitem("[8]")[Patrick Cousot and Radhia Cousot. Static determination of dynamic properties of programs. In _Proceedings of the 2nd International Symposium on Programming_, Paris, France, pages 106–130. Dunod, 1976.]

#bibitem("[9]")[Patrick Cousot and Radhia Cousot. Abstract interpretation: A unified lattice model for static analysis of programs by construction or approximation of fixpoints. In _Conference Record of the Fourth ACM Symposium on Principles of Programming Languages_, Los Angeles, California, USA, January 1977, pages 238–252. ACM, 1977.]

#bibitem("[10]")[Patrick Cousot and Radhia Cousot. Constructive versions of Tarski's fixed point theorems. _Pacific Journal of Mathematics_, 82(1):43–57, 1979.]

#bibitem("[11]")[Patrick Cousot and Radhia Cousot. Systematic design of program analysis frameworks. In _Conference Record of the Sixth Annual ACM Symposium on Principles of Programming Languages_, San Antonio, Texas, USA, January 1979, pages 269–282. ACM, 1979.]

#bibitem("[12]")[Patrick Cousot and Radhia Cousot. Comparing the Galois connection and widening/narrowing approaches to abstract interpretation. In _Programming Language Implementation and Logic Programming, 4th International Symposium, PLILP'92_, Leuven, Belgium, August 26–28, 1992, Proceedings, volume 631 of _Lecture Notes in Computer Science_, pages 269–295. Springer, 1992.]

#bibitem("[13]")[Venkatesan T. Chakaravarthy. New results on the computability and complexity of points-to analysis. In _Conference Record of POPL 2003: The 30th SIGPLAN-SIGACT Symposium on Principles of Programming Languages_, New Orleans, Louisiana, USA, January 15–17, 2003, pages 115–125. ACM, 2003.]

#bibitem("[14]")[Swarat Chaudhuri. Subcubic algorithms for recursive state machines. In _Proceedings of the 35th ACM SIGPLAN-SIGACT Symposium on Principles of Programming Languages, POPL 2008_, San Francisco, California, USA, January 7–12, 2008, pages 159–169. ACM, 2008.]

#bibitem("[15]")[Patrick Cousot. Asynchronous iterative methods for solving a fixed point system of monotone equations in a complete lattice. Res. rep. R.R. 88, Laboratoire IMAG, Université scientifique et médicale de Grenoble, Grenoble, France, Sep. 1977. 15 p.]

#bibitem("[16]")[David R. Chase, Mark N. Wegman, and Frank Kenneth Zadeck. Analysis of pointers and structures. In _Proceedings of the ACM SIGPLAN'90 Conference on Programming Language Design and Implementation (PLDI)_, White Plains, New York, USA, June 20–22, 1990, pages 296–310. ACM, 1990.]

#bibitem("[17]")[Edsger W. Dijkstra. Notes on structured programming. Technical Report EWD249, Technological University Eindhoven, 1970.]

#bibitem("[18]")[Manuel Fähndrich, Jeffrey S. Foster, Zhendong Su, and Alexander Aiken. Partial online cycle elimination in inclusion constraint graphs. In _Proceedings of the ACM SIGPLAN '98 Conference on Programming Language Design and Implementation (PLDI)_, Montreal, Canada, June 17–19, 1998, pages 85–96. ACM, 1998.]

#bibitem("[19]")[Cormac Flanagan, Amr Sabry, Bruce F. Duba, and Matthias Felleisen. The essence of compiling with continuations. In _Proceedings of the ACM SIGPLAN'93 Conference on Programming Language Design and Implementation (PLDI)_, Albuquerque, New Mexico, USA, June 23–25, 1993, pages 237–247. ACM, 1993.]

#bibitem("[20]")[Bernard A. Galler and Michael J. Fischer. An improved equivalence algorithm. _Commun. ACM_, 7(5):301–303, 1964.]

#bibitem("[21]")[Roberto Giacobazzi, Francesco Logozzo, and Francesco Ranzato. Analyzing program analyses. In _Proceedings of the 42nd Annual ACM SIGPLAN-SIGACT Symposium on Principles of Programming Languages, POPL 2015_, Mumbai, India, January 15–17, 2015, pages 261–273. ACM, 2015.]

#bibitem("[22]")[Roberto Giacobazzi, Francesco Ranzato, and Francesca Scozzari. Making abstract interpretations complete. _J. ACM_, 47(2):361–416, 2000.]

#bibitem("[23]")[Matthew S. Hecht. _Flow Analysis of Computer Programs_. Elsevier Science Inc., New York, NY, USA, 1977.]

#bibitem("[24]")[Fritz Henglein. Type inference with polymorphic recursion. _ACM Trans. Program. Lang. Syst._, 15(2):253–289, 1993.]

#bibitem("[25]")[Roger Hindley. The principal type-scheme of an object in combinatory logic. _Transactions of the American Mathematical Society_, 146:29–60, 1969.]

#bibitem("[26]")[Susan Horwitz. Precise flow-insensitive may-alias analysis is NP-hard. _ACM Trans. Program. Lang. Syst._, 19(1):1–6, 1997.]

#bibitem("[27]")[Nevin Heintze and Olivier Tardieu. Demand-driven pointer analysis. In _Proceedings of the 2001 ACM SIGPLAN Conference on Programming Language Design and Implementation (PLDI)_, Snowbird, Utah, USA, June 20–22, 2001, pages 24–34. ACM, 2001.]

#bibitem("[28]")[Nevin Heintze and Olivier Tardieu. Ultra-fast aliasing analysis using CLA: A million lines of C code in a second. In _Proceedings of the 2001 ACM SIGPLAN Conference on Programming Language Design and Implementation (PLDI)_, Snowbird, Utah, USA, June 20–22, 2001, pages 254–263. ACM, 2001.]

#bibitem("[29]")[Jacques-Henri Jourdan, Vincent Laporte, Sandrine Blazy, Xavier Leroy, and David Pichardie. A formally-verified C static analyzer. In _Proceedings of the 42nd Annual ACM SIGPLAN-SIGACT Symposium on Principles of Programming Languages, POPL 2015_, Mumbai, India, January 15–17, 2015, pages 247–259. ACM, 2015.]

#bibitem("[30]")[Suresh Jagannathan and Stephen Weeks. A unified treatment of flow analysis in higher-order languages. In _Conference Record of POPL'95: 22nd ACM SIGPLAN-SIGACT Symposium on Principles of Programming Languages_, San Francisco, California, USA, January 23–25, 1995, pages 393–407. ACM Press, 1995.]

#bibitem("[31]")[Gary A. Kildall. A unified approach to global program optimization. In _Conference Record of the ACM Symposium on Principles of Programming Languages_, Boston, Massachusetts, USA, October 1973, pages 194–206. ACM, 1973.]

#bibitem("[32]")[Stephen Cole Kleene. _Introduction to Metamathematics_. North-Holland Publ. Comp., Amsterdam, 1952.]

#bibitem("[33]")[Assaf J. Kfoury, Jerzy Tiuryn, and Pawel Urzyczyn. ML typability is DEXPTIME-complete. In _CAAP '90, 15th Colloquium on Trees in Algebra and Programming_, Copenhagen, Denmark, May 15–18, 1990, Proceedings, volume 431 of _Lecture Notes in Computer Science_, pages 206–220. Springer, 1990.]

#bibitem("[34]")[Assaf J. Kfoury, Jerzy Tiuryn, and Pawel Urzyczyn. Type reconstruction in the presence of polymorphic recursion. _ACM Trans. Program. Lang. Syst._, 15(2):290–311, 1993.]

#bibitem("[35]")[John B. Kam and Jeffrey D. Ullman. Monotone data flow analysis frameworks. _Acta Inf._, 7:305–317, 1977.]

#bibitem("[36]")[Chris Lattner and Vikram Adve. Data structure analysis: A fast and scalable context-sensitive heap analysis. Technical report, University of Illinois at Urbana-Champaign, November 2003.]

#bibitem("[37]")[Ondřej Lhoták and Laurie J. Hendren. Scaling Java points-to analysis using SPARK. In _Compiler Construction, 12th International Conference, CC 2003_, held as part of the Joint European Conferences on Theory and Practice of Software, ETAPS 2003, Warsaw, Poland, April 7–11, 2003, Proceedings, volume 2622 of _Lecture Notes in Computer Science_, pages 153–169. Springer, 2003.]

#bibitem("[38]")[Benjamin Livshits, Manu Sridharan, Yannis Smaragdakis, Ondřej Lhoták, J. Nelson Amaral, Bor-Yuh Evan Chang, Samuel Z. Guyer, Uday P. Khedker, Anders Møller, and Dimitrios Vardoulakis. In defense of soundiness: A manifesto. _Communications of the ACM_, 58(2):44–46, 2015.]

#bibitem("[39]")[Harry G. Mairson. Deciding ML typability is complete for deterministic exponential time. In _Conference Record of the Seventeenth Annual ACM Symposium on Principles of Programming Languages_, San Francisco, California, USA, January 1990, pages 382–401. ACM Press, 1990.]

#bibitem("[40]")[Jan Midtgaard. Control-flow analysis of functional programs. _ACM Comput. Surv._, 44(3):10:1–10:33, 2012.]

#bibitem("[41]")[Robin Milner. A theory of type polymorphism in programming. _Journal of Computer and System Sciences_, 17(3):348–375, 1978.]

#bibitem("[42]")[Fernando Magno Quintão Pereira and Daniel Berlin. Wave propagation and deep propagation for pointer analysis. In _Proceedings of the CGO 2009, The Seventh International Symposium on Code Generation and Optimization_, Seattle, Washington, USA, March 22–25, 2009, pages 126–135. IEEE Computer Society, 2009.]

#bibitem("[43]")[David J. Pearce, Paul H. J. Kelly, and Chris Hankin. Online cycle detection and difference propagation: Applications to pointer analysis. _Softw. Qual. J._, 12(4):311–337, 2004.]

#bibitem("[44]")[David J. Pearce, Paul H. J. Kelly, and Chris Hankin. Efficient field-sensitive pointer analysis of C. _ACM Trans. Program. Lang. Syst._, 30(1):4, 2007.]

#bibitem("[45]")[Atanas Rountev and Satish Chandra. Off-line variable substitution for scaling points-to analysis. In _Proceedings of the 2000 ACM SIGPLAN Conference on Programming Language Design and Implementation (PLDI)_, Vancouver, British Columbia, Canada, June 18–21, 2000, pages 47–56. ACM, 2000.]

#bibitem("[46]")[Thomas W. Reps, Susan Horwitz, and Shmuel Sagiv. Precise interprocedural dataflow analysis via graph reachability. In _Conference Record of POPL'95: 22nd ACM SIGPLAN-SIGACT Symposium on Principles of Programming Languages_, San Francisco, California, USA, January 23–25, 1995, pages 49–61. ACM Press, 1995.]

#bibitem("[47]")[Henry Gordon Rice. Classes of recursively enumerable sets and their decision problems. _Transactions of the American Mathematical Society_, 74(2):358–366, 1953.]

#bibitem("[48]")[Xavier Rival and Laurent Mauborgne. The trace partitioning abstract domain. _ACM Trans. Program. Lang. Syst._, 29(5):26, 2007.]

#bibitem("[49]")[Eric Roosendaal. On the 3x + 1 problem. #link("http://www.ericr.nl/wondrous/")[www.ericr.nl/wondrous/], 2019.]

#bibitem("[50]")[Manu Sridharan, Satish Chandra, Julian Dolby, Stephen J. Fink, and Eran Yahav. Alias analysis for object-oriented programs. In _Aliasing in Object-Oriented Programming. Types, Analysis and Verification_, volume 7850 of _Lecture Notes in Computer Science_, pages 196–232. Springer, 2013.]

#bibitem("[51]")[Olin Grigsby Shivers. _Control-Flow Analysis of Higher-Order Languages, or Taming Lambda_. PhD thesis, Carnegie Mellon University, 1991.]

#bibitem("[52]")[Micha Sharir and Amir Pnueli. Two approaches to interprocedural data flow analysis, chapter 7, pages 189–234. Prentice-Hall, 1981.]

#bibitem("[53]")[Shmuel Sagiv, Thomas W. Reps, and Susan Horwitz. Precise interprocedural dataflow analysis with applications to constant propagation. _Theor. Comput. Sci._, 167(1&2):131–170, 1996.]

#bibitem("[54]")[Bjarne Steensgaard. Points-to analysis in almost linear time. In _Conference Record of POPL'96: The 23rd ACM SIGPLAN-SIGACT Symposium on Principles of Programming Languages_, Papers Presented at the Symposium, St. Petersburg Beach, Florida, USA, January 21–24, 1996, pages 32–41. ACM, 1996.]

#bibitem("[55]")[Alfred Tarski. A lattice-theoretical fixpoint theorem and its applications. _Pacific Journal of Mathematics_, 5(2):285–309, 1955.]

#bibitem("[56]")[Alan Mathison Turing. On computable numbers, with an application to the Entscheidungsproblem. _Proceedings of the London Mathematical Society_, 2(1):230–265, 1937.]

#bibitem("[57]")[Mitchell Wand. A simple algorithm and proof for type inference. _Fundamenta Informaticae_, 10(2):115–121, 1987.]
