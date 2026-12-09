# Module 11 – Linear Algebra

## Learning goals

By the end of this lecture, you can:
- State the vector space axioms. Tell apart *checking* an axiom in one space, such as $a(u+v)=au+av$ in $\mathbb{R}^2$ by coordinates, from *deriving* a consequence such as $0v=0$ from the axioms, which then holds in every vector space.
- Write a given vector as a linear combination of other vectors, and describe the span of a set of vectors, for example as a line.
- Determine whether a small set of vectors is linearly independent, by hand and in Lean.
- Explain what a basis is, verify that a pair of vectors forms a basis of $\mathbb{R}^2$, and compute the unique coordinates of a vector in that basis.

## Motivation

Groups (Module 10) captured what makes a single operation "work." A **vector space** does the same for a *pair* of operations — adding vectors and scaling them by numbers — the structure underlying directions, displacements, and (later, outside this course) data represented as lists of numbers. This lecture follows one question: **when does a pair of vectors give every vector in $\mathbb{R}^2$ a unique pair of coordinates?** The answer is: exactly when the pair is a *basis*.

## Definition

### Vector spaces

A **vector space** over $\mathbb{R}$ is a set $V$ of "vectors" with a vector addition $+$ and a scalar multiplication $a \cdot v$ (for $a \in \mathbb{R}$, $v \in V$), satisfying the expected rules: $+$ makes $V$ an abelian group (Module 10), and scalar multiplication interacts with it via

- $a(u+v) = au + av$
- $(a+b)v = av + bv$
- $(ab)v = a(bv)$
- $1v = v$

The main example is $\mathbb{R}^2$, the set of pairs of real numbers. Addition and scalar multiplication act on each coordinate separately:

$$(u_1,u_2) + (v_1,v_2) = (u_1+v_1,\ u_2+v_2), \qquad a(v_1,v_2) = (av_1,\ av_2).$$

The zero vector is $(0,0)$, and the negative of $(v_1,v_2)$ is $(-v_1,-v_2)$.

**Example.** Show that scalar multiplication distributes over vector addition in $\mathbb{R}^2$: $a(u+v) = au+av$.

**Proof.** Let $a \in \mathbb{R}$, $u=(u_1,u_2)$ and $v=(v_1,v_2)$. Then
$$a(u+v) = (a(u_1+v_1),\ a(u_2+v_2)) = (au_1+av_1,\ au_2+av_2) = (au_1, au_2) + (av_1, av_2) = au+av.$$
The middle step uses the distributive law for real numbers in each coordinate. The same kind of check proves $(a+b)v = av+bv$ in $\mathbb{R}^2$.

This proof *checks* an axiom in one particular space, by computing with coordinates. The next proof works differently: it *derives* a new fact from the axioms alone, so the fact holds in every vector space.

**Example.** Show that $0v = 0$ for every vector $v$ in every vector space $V$. (On the left, $0$ is the real number zero; on the right, it is the zero vector.)

**Proof.** Let $z = 0v$. Since $0 + 0 = 0$ in $\mathbb{R}$, the axiom $(a+b)v = av+bv$ gives
$$z = (0+0)v = 0v + 0v = z + z.$$
Also $z + 0 = z$, because $0$ is the identity for $+$. So $z + 0 = z + z$. Now add $-z$ to the left of both sides (cancellation, as in Module 10): this gives $0 = z$, that is, $0v = 0$.

The proof used only the axioms, never coordinates. So it holds in $\mathbb{R}^2$, and in every other vector space too.

See both proofs in Lean: [Module 11 - Vector space axiom example](Lean/Module%2011%20-%20Vector%20space%20axiom%20example.md). In Lean, the two distributive laws for $\mathbb{R}^2$ come directly from Mathlib's general lemmas, and $0v=0$ is derived as above.

### Linear combinations and span

A **linear combination** of vectors $v_1,\dots,v_n$ is any vector of the form $a_1v_1 + \cdots + a_nv_n$ for scalars $a_i$. The **span** of $v_1,\dots,v_n$ is the set of *all* such combinations — everything reachable by scaling and adding them.

**Example.** Show that $(5,7)$ is a linear combination of $(1,2)$ and $(1,1)$ in $\mathbb{R}^2$.

**Proof.** We look for $a, b$ with $a(1,2)+b(1,1) = (5,7)$. Comparing coordinates gives $a+b=5$ and $2a+b=7$. Subtracting the first equation from the second gives $a=2$, and then $b=3$. Check: $2(1,2)+3(1,1) = (2,4)+(3,3) = (5,7)$.

See this proof formalized in Lean: [Module 11 - Linear combination example](Lean/Module%2011%20-%20Linear%20combination%20example.md)

A span can be smaller than the whole space.

**Example.** Show that the span of $(1,2)$ and $(2,4)$ is exactly the line $\{(x,2x) : x\in\mathbb{R}\}$.

**Proof.** We show that each set is contained in the other.

- **Every combination lies on the line.** For any $a, b$,
  $$a(1,2) + b(2,4) = (a+2b,\ 2a+4b) = (a+2b,\ 2(a+2b)).$$
  This is $(x, 2x)$ with $x = a+2b$.
- **Every point of the line is a combination.** Given $(x,2x)$, take $a = x$ and $b = 0$: then $x(1,2) + 0(2,4) = (x, 2x)$.

See this proof formalized in Lean: [Module 11 - Span of a line example](Lean/Module%2011%20-%20Span%20of%20a%20line%20example.md)

The vector $(2,4) = 2(1,2)$ lies on the line through $(1,2)$, so adding it to $(1,2)$ reaches no new points. The next section makes this idea precise.

### Linear independence

Vectors $v_1,\dots,v_n$ are **linearly independent** if the *only* linear combination equal to the zero vector is the trivial one: $a_1v_1+\cdots+a_nv_n = 0 \implies a_1=\cdots=a_n=0$. If some other combination also gives $0$, the vectors are **linearly dependent** — one is redundant, expressible in terms of the others.

**Example.** Show that $(1,0)$ and $(0,1)$ are linearly independent in $\mathbb{R}^2$, but $(1,2)$ and $(2,4)$ are not.

**Proof.** For the first pair: $a(1,0)+b(0,1) = (a,b)$, which is $(0,0)$ only when $a=b=0$. For the second pair: $2(1,2) + (-1)(2,4) = (2,4)+(-2,-4) = (0,0)$. This combination gives zero, but its coefficients $2$ and $-1$ are not both zero, so the pair is dependent. (Indeed $(2,4) = 2(1,2)$, so the second vector was redundant all along — which is why the span example above was only a line.)

See this proof formalized in Lean: [Module 11 - Linear independence example](Lean/Module%2011%20-%20Linear%20independence%20example.md)

### Basis

A **basis** of $V$ is a linearly independent set of vectors that also spans $V$. Independence rules out redundancy; spanning guarantees nothing is missing. Together, they guarantee that every vector in $V$ can be written as a linear combination of the basis vectors in *exactly one* way. The coefficients in that combination are the **coordinates** of the vector in the basis.

**Example.** Show that $(1,0)$ and $(0,1)$ form a basis of $\mathbb{R}^2$ (the *standard basis*).

**Proof.** They are independent (shown above). They also span: any $(x,y) = x(1,0) + y(0,1)$.

See this proof formalized in Lean: [Module 11 - Standard basis example](Lean/Module%2011%20-%20Standard%20basis%20example.md)

In the standard basis, the coordinates of $(x,y)$ are just $x$ and $y$. Other pairs of vectors also form bases, with different coordinates.

**Example.** Show that every $(x,y)\in\mathbb{R}^2$ can be written as $a(1,2)+b(1,1)$ in exactly one way, namely with $a = y-x$ and $b = 2x-y$.

**Proof.** *Finding the coefficients.* Suppose $a(1,2)+b(1,1) = (x,y)$. The left side is $(a+b,\ 2a+b)$, so comparing coordinates gives
$$a + b = x, \qquad 2a + b = y.$$
Subtracting the first equation from the second gives $a = y - x$. Then $b = x - a = 2x - y$.

*Checking that they work.* With $a = y-x$ and $b = 2x-y$: $a + b = (y-x)+(2x-y) = x$, and $2a + b = (2y-2x)+(2x-y) = y$. So $(y-x)(1,2) + (2x-y)(1,1) = (x,y)$.

*Uniqueness.* The first step started from *any* coefficients $a, b$ with $a(1,2)+b(1,1)=(x,y)$, and showed that they must equal $y-x$ and $2x-y$. So no other coefficients work.

For example, $(5,7)$ gets $a = 7-5 = 2$ and $b = 10-7 = 3$, as in the linear combination example.

This shows that $(1,2)$ and $(1,1)$ form a basis. They span $\mathbb{R}^2$, because every $(x,y)$ has coefficients. They are independent, because of uniqueness at $(x,y)=(0,0)$: the zero coefficients already give one way to write $(0,0)$, so uniqueness says that any combination equal to $(0,0)$ has $a = b = 0$. In general, "every vector can be written in exactly one way" is an equivalent definition of a basis.

See this proof formalized in Lean: [Module 11 - Nonstandard basis example](Lean/Module%2011%20-%20Nonstandard%20basis%20example.md)

## Common pitfalls

- **Mixing up checking an axiom and deriving a consequence.** Checking $a(u+v)=au+av$ by coordinates shows that this one axiom holds in $\mathbb{R}^2$. It says nothing about the other axioms — for example, whether $(ab)v = a(bv)$ holds — and nothing about other spaces. Deriving $0v=0$ works the other way: the proof uses only the axioms, so the result holds in every vector space at once.
- **Thinking "independent" means "unrelated" or "different."** $(1,2)$ and $(2,4)$ are certainly different vectors, but they're linearly *dependent* — one is just a scalar multiple of the other, so together they span only a line.
- **Forgetting a basis needs both properties.** A spanning set that isn't independent has redundant vectors (multiple ways to write the same vector); an independent set that doesn't span misses part of the space. Neither alone is a basis.
- **Assuming a basis is unique.** $\mathbb{R}^2$ has infinitely many different bases. The standard basis $(1,0),(0,1)$ is the most convenient, but $(1,2),(1,1)$ is a basis too. The *coordinates* of a vector depend on the basis: $(5,7)$ has coordinates $5, 7$ in the standard basis and $2, 3$ in the basis $(1,2),(1,1)$.

## References

- Avigad, Jeremy, Patrick Massot, et al. *Mathematics in Lean*, Chapter 10: Linear Algebra, Sections 10.1.1 (Vector spaces), 10.2.3 (Subspace spanned by a set) and 10.4.2 (Bases). <https://leanprover-community.github.io/mathematics_in_lean/C10_Linear_Algebra.html> — Section 10.2.3 notes that the span is made of all linear combinations, and Section 10.4.2 lists "every vector can be written uniquely as a linear combination" among the equivalent definitions of a basis. The chapter works abstractly with Mathlib's `Module`, `Submodule` and `Basis`; this lecture instead works concretely in $\mathbb{R}^2$, and skips linear maps, subspaces and quotients, endomorphisms, matrices, and dimension theory as out of scope for a first pass.
- Axler, Sheldon. *Linear Algebra Done Right*. <https://linear.axler.net/> — a free, widely-used undergraduate textbook; Chapters 1–2 cover vector spaces, span, linear independence and bases at the level of this lecture, and Section 1B derives $0v = 0$ from the axioms.
