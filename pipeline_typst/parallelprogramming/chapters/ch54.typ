#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(54, "参考文献", "Bibliography")

以下文献按原著编号排列；方括号中的页码为原著页码。

#set par(first-line-indent: 0pt)
#let ref-item(n, body) = block(above: 0.45em, below: 0.45em)[#text(weight: "bold")[#n] #body]

#ref-item("[1]", [Pavan Balaji, Darius Buntinas, David Goodell, William Gropp, Sameer Kumar, Ewing Lusk, Rajeev Thakur, and Jesper Larsson Träff. MPI on millions of cores. _Parallel Processing Letters_, 21(01):45–60, 2011.])
#ref-item("[2]", [Y. Ben-David Kolikant. Gardeners and cinema tickets: High schools’ preconceptions of concurrency. _Computer Science Education_, 11:221–245, 2001.])
#ref-item("[3]", [Ernie Chan, Marcel Heimlich, Avi Purkayastha, and Robert van de Geijn. Collective communication: theory, practice, and experience. _Concurrency and Computation: Practice and Experience_, 19:1749–1783, 2007.])
#ref-item("[4]", [Tom Cornebize, Franz C Heinrich, Arnaud Legrand, and Jérôme Vienne. Emulating High Performance Linpack on a Commodity Server at the Scale of a Supercomputer. working paper or preprint, December 2017.])
#ref-item("[5]", [Lisandro Dalcin. MPI for Python, homepage. #link("https://github.com/mpi4py/mpi4py").])
#ref-item("[6]", [Lisandro Dalcin and Yao-Lung L. Fang. mpi4py: Status update after 12 years of development. _Computing in Science & Engineering_, 23(4):47–54, 2021.])
#ref-item("[7]", [Saeed Dehnadi, Richard Bornat, and Ray Adams. Meta-analysis of the effect of consistency on success in early learning of programming. In _Psychology of Programming Interest Group PPIG 2009_, pages 1–13. University of Limerick, Ireland, 2009.])
#ref-item("[8]", [Peter J. Denning. Computational thinking in science. _American Scientist_, pages 13–17, 2017.])
#ref-item("[9]", [Victor Eijkhout. _Parallel Programming in MPI and OpenMP_. 2016. available for download: #link("https://bitbucket.org/VictorEijkhout/parallel-computing-book/src").])
#ref-item("[10]", [Victor Eijkhout. Performance of MPI sends of non-contiguous data. _arXiv e-prints_, page arXiv:1809.10778, Sep 2018.])
#ref-item("[11]", [Brice Goglin. Managing the Topology of Heterogeneous Cluster Nodes with Hardware Locality (hwloc). In _International Conference on High Performance Computing & Simulation (HPCS 2014)_, Bologna, Italy, July 2014. IEEE.])
#ref-item("[12]", [Google. Google developer documentation style guide. #link("https://developers.google.com/style/").])
#ref-item("[13]", [W. Gropp, E. Lusk, and A. Skjellum. _Using MPI_. The MIT Press, 1994.])
#ref-item("[14]", [C.A.R. Hoare. _Communicating Sequential Processes_. Prentice Hall, 1985. ISBN-10: 0131532715, ISBN-13: 978-0131532717.])
#ref-item("[15]", [Torsten Hoefler, Prabhanjan Kambadur, Richard L. Graham, Galen Shipman, and Andrew Lumsdaine. A case for standard non-blocking collective operations. In _Proceedings, Euro PVM/MPI_, Paris, France, October 2007.])
#ref-item("[16]", [Torsten Hoefler, Christian Siebert, and Andrew Lumsdaine. Scalable communication protocols for dynamic sparse data exchange. _SIGPLAN Not._, 45(5):159–168, January 2010.])
#ref-item("[17]", [INRIA. SimGrid homepage. #link("http://simgrid.gforge.inria.fr/").])
#ref-item("[18]", [L. V. Kale and S. Krishnan. Charm++: Parallel programming with message-driven objects. In _Parallel Programming using C++_, G. V. Wilson and P. Lu, editors, pages 175–213. MIT Press, 1996.])
#ref-item("[19]", [M. Li, H. Subramoni, K. Hamidouche, X. Lu, and D. K. Panda. High performance mpi datatype support with user-mode memory registration: Challenges, designs, and benefits. In _2015 IEEE International Conference on Cluster Computing_, pages 226–235, Sept 2015.])
#ref-item("[20]", [Zhenying Liu, Barbara Chapman, Tien-Hsiung Weng, and Oscar Hernandez. Improving the performance of openmp by array privatization. In _Proceedings of the OpenMP Applications and Tools 2003 International Conference on OpenMP Shared Memory Parallel Programming, WOMPAT’03_, pages 244–259, Berlin, Heidelberg, 2003. Springer-Verlag.])
#ref-item("[21]", [Robert McLay. T3pio: TACC’s terrific too for parallel I/O. #link("https://github.com/TACC/t3pio").])
#ref-item("[22]", [MPI forum: MPI documents. #link("http://www.mpi-forum.org/docs/docs.html").])
#ref-item("[23]", [The OpenMP API specification for parallel programming. #link("http://openmp.org/wp/openmp-specifications/").])
#ref-item("[24]", [Amit Ruhela, Hari Subramoni, Sourav Chakraborty, Mohammadreza Bayatpour, Pouya Kousha, and Dhabaleswar K. Panda. Efficient asynchronous communication progress for mpi without dedicated resources. _EuroMPI’18_, New York, NY, USA, 2018. Association for Computing Machinery.])
#ref-item("[25]", [Marc Snir, Steve Otto, Steven Huss-Lederman, David Walker, and Jack Dongarra. _MPI: The Complete Reference, Volume 1, The MPI-1 Core_. MIT Press, second edition, 1998.])
#ref-item("[26]", [Jeff Squyres. Mpi-request-free is evil. Cisco Blogs, January 2013. #link("https://blogs.cisco.com/performance/mpi_request_free-is-evil").])
#ref-item("[27]", [R. Thakur, W. Gropp, and B. Toonen. Optimizing the synchronization operations in MPI one-sided communication. _Int’l Journal of High Performance Computing Applications_, 19:119–128, 2005.])
#ref-item("[28]", [Universitat Politecnica de Valencia. SLEPC – Scalable software for Eigenvalue Problem Computations. #link("http://www.grycap.upv.es/slepc/").])
#ref-item("[29]", [Leslie G. Valiant. A bridging model for parallel computation. _Commun. ACM_, 33:103–111, August 1990.])
#ref-item("[30]", [P.C. Wason and P.N. Johnson-Laird. _Thinking and Reasoning_. Harmondsworth: Penguin, 1968.])
