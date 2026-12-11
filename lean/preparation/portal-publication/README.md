# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Day and Sarkar’s type TK conjecture for the six-vertex graph

## Original statement

    Let $G_6$ be the graph on $\{1,2,3,4,5,6\}$ with edge set
    $$
    \bigl\{\{1,2\},\{1,3\},\{2,3\},\{3,4\},\{4,5\},\{4,6\}\bigr\}.
    $$
    Day and Sarkar conjectured that $G_6$ has type $\mathrm{TK}$. Is there a threshold $\gamma\in(0,1)$ satisfying both of the following?
    
    - For every $\beta\in[0,\gamma]$, there exists $q\in(0,1)$ for which $t_T(\beta,q)=F(\beta)$.
    - For every $\beta\in[\gamma,1]$, the quasi-clique is optimal, so $t_T(\beta,1)=F(\beta)$.
    
    Here $F(\beta)$ is the global upper profile boundary defined below. The first condition allows $q$ to depend on $\beta$. Both conditions apply at $\beta=\gamma$.

## Source or original work

    A. Nicholas Day and Amites Sarkar, On a Conjecture of Nagy on Extremal Densities, SIAM Journal on Discrete Mathematics 35, no. 1 (2021), 294–306. DOI 10.1137/19M1296525. ArXiv preprint version one, Section Five, printed page fourteen, the definition of type TK and the authors’ conjecture about the six-vertex graph. Section Three, subsection one, printed pages eight and nine, defines and illustrates the graph.

## Definitions and assumptions

    Let $\mathcal H$ be the class of finite nonempty simple graphs. For $H\in\mathcal H$ with $n$ vertices, let $\operatorname{hom}(G_6,H)$ count all adjacency-preserving maps from $G_6$ to $H$, allowing noninjective maps. Set
    
    $$
    p(H)=\left(\frac{2|E(H)|}{n^2},\frac{\operatorname{hom}(G_6,H)}{n^6}\right),
    \qquad
    \mathcal P=\overline{\{p(H):H\in\mathcal H\}}.
    $$
    
    The closure is in $\mathbb R^2$. The upper profile boundary at $\beta\in[0,1]$ is $F(\beta)=\max\{d\in\mathbb R:(\beta,d)\in\mathcal P\}$.
    
    For $\beta,q\in[0,1]$, let $T_n(\beta,q)$ be the three-class graph on $n$ vertices with yellow, red and blue classes of limiting proportions
    
    $$
    y=\sqrt{\beta}\,q,\qquad
    r=1-\sqrt{1-\beta(1-q^2)},\qquad
    b=\sqrt{1-\beta(1-q^2)}-\sqrt{\beta}\,q.
    $$
    
    The yellow and red classes each span a clique. The blue class is independent. The red class is fully joined to both other classes, and there are no yellow–blue edges. At $q=1$ this gives the quasi-clique in the limit.
    
    Let $\mathcal C$ be the set of maps $c:V(G_6)\to\{R,Y,B\}$ that send the endpoints of each edge either to a pair with at least one red endpoint or to a pair with both endpoints yellow. With $w_R=r$, $w_Y=y$ and $w_B=b$, the limiting density is
    
    $$
    t_T(\beta,q)
    =\lim_{n\to\infty}\frac{\operatorname{hom}(G_6,T_n(\beta,q))}{n^6}
    =\sum_{c\in\mathcal C}\prod_{v\in V(G_6)} w_{c(v)}.
    $$
