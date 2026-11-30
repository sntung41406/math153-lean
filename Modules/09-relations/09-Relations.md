# Module 9 – Relations

## Learning goals

By the end of this lecture, you can:
- Define a relation on a set, and check whether it is reflexive, symmetric, antisymmetric, or transitive, by hand and in Lean.
- Identify an equivalence relation and explain where each of reflexivity, symmetry, and transitivity is used.
- Describe the equivalence class of an element, prove that $[a] = [b]$ exactly when $a$ and $b$ are related, and explain why the classes form a partition.
- Identify a partial order, decide whether two elements are comparable, and give a partial order that is not a total order.

## Motivation

Equality is the simplest way to compare two elements, but it's often too strict — "has the same remainder mod 5," "divides," and "is a subset of" are all useful ways two things can relate to each other without being equal. A **relation** captures any such comparison. Whether a relation behaves like a loosened-up equality (an *equivalence relation*) or like a loosened-up $\le$ (a *partial order*) depends entirely on which of a handful of properties it satisfies — and checking those properties is a direct application of the logic from Module 5.

## Definition

### Relations and their properties

A **relation** $R$ on a set $A$ gives a proposition $R(a,b)$ for each pair $a, b \in A$. We write $a \mathrel{R} b$ (or $a \sim b$) when $R(a,b)$ holds. The same information is a subset of $A \times A$: the set of ordered pairs $\{(a,b) \in A\times A \mid a \mathrel{R} b\}$. In Lean, a relation on a type `α` has type `α → α → Prop`: it takes two elements and returns a proposition.

**Example.** Let $A = \{1,2,4,8\}$ and let $a \mathrel{R} b$ mean $a \mid b$. Show that $a \mathrel{R} b$ holds exactly when $a \le b$, so $R$ is the set of the $10$ pairs marked ✓ below.

| $a \backslash b$ | $1$ | $2$ | $4$ | $8$ |
| :---: | :---: | :---: | :---: | :---: |
| $1$ | ✓ | ✓ | ✓ | ✓ |
| $2$ | | ✓ | ✓ | ✓ |
| $4$ | | | ✓ | ✓ |
| $8$ | | | | ✓ |

**Proof.** Each element of $A$ is a power of $2$: write $a = 2^i$ and $b = 2^j$ with $0 \le i, j \le 3$. If $a \le b$, then $i \le j$ and $b = a \cdot 2^{j-i}$, so $a \mid b$. If $a > b$, then $a \nmid b$, because a divisor of a positive number is at most that number. So the pairs in $R$ are exactly the pairs on or above the diagonal of the table, and there are $4+3+2+1 = 10$ of them. For example, $(2,8) \in R$ but $(8,2) \notin R$: the order of the pair matters.

Four properties come up constantly:

| Property | Statement |
| :--- | :--- |
| Reflexive | $\forall x,\ x \sim x$ |
| Symmetric | $\forall x\,y,\ x\sim y \to y\sim x$ |
| Antisymmetric | $\forall x\,y,\ (x\sim y \wedge y\sim x) \to x=y$ |
| Transitive | $\forall x\,y\,z,\ (x\sim y \wedge y\sim z) \to x\sim z$ |

**Example.** Show that divisibility ($a \mid b$) on $\mathbb{N}$ is reflexive, antisymmetric, and transitive, but not symmetric.

**Proof.** Recall that $a \mid b$ means $b = ak$ for some $k \in \mathbb{N}$.

- **Reflexive.** $a = a \cdot 1$, so $a \mid a$.
- **Not symmetric.** $1 \mid 2$, since $2 = 1 \cdot 2$. But $2 \nmid 1$, since $2k$ is $0$ or at least $2$, so it is never $1$.
- **Antisymmetric.** Suppose $a \mid b$ and $b \mid a$. If $a = 0$, then $b = 0 \cdot k = 0$, so $a = b$. In the same way, if $b = 0$, then $a = 0$. Otherwise $a$ and $b$ are both positive. A divisor of a positive number is at most that number, so $a \le b$ and $b \le a$, and therefore $a = b$.
- **Transitive.** Suppose $a \mid b$ and $b \mid c$. Write $b = ak$ and $c = b\ell$. Then $c = (ak)\ell = a(k\ell)$, so $a \mid c$.

See this proof formalized in Lean: [Module 9 - Divisibility properties example](Lean/Module%209%20-%20Divisibility%20properties%20example.md)

Symmetric and antisymmetric are not opposites: a relation can have both properties.

**Example.** Show that equality on any set $A$ is both symmetric and antisymmetric.

**Proof.** Symmetric: if $x = y$, then $y = x$. Antisymmetric: if $x = y$ and $y = x$, then in particular $x = y$, which is the conclusion we need.

### Equivalence relations

A relation that is reflexive, symmetric, *and* transitive is an **equivalence relation** — a relation that behaves like equality while allowing genuinely different elements to count as "the same" for some purpose.

**Example.** Fix an integer $n$, and let $x \equiv y \pmod n$ mean $n \mid x - y$. Show that congruence modulo $n$ is an equivalence relation on $\mathbb{Z}$.

**Proof.**

- **Reflexive.** $x - x = 0 = n \cdot 0$, so $x \equiv x \pmod n$.
- **Symmetric.** If $x - y = nk$, then $y - x = n(-k)$, so $y \equiv x \pmod n$.
- **Transitive.** If $x - y = nk$ and $y - z = n\ell$, then adding the two equations gives $x - z = n(k + \ell)$, so $x \equiv z \pmod n$.

See this proof formalized in Lean: [Module 9 - Congruence equivalence example](Lean/Module%209%20-%20Congruence%20equivalence%20example.md)

### Equivalence classes

Given an equivalence relation $\sim$ on $A$ and $a \in A$, the **equivalence class** of $a$ is $[a] = \{x \in A \mid a \sim x\}$ — everything "the same as" $a$. We call $a$ a **representative** of $[a]$.

**Example.** For congruence mod $3$ on $\mathbb{Z}$, show $[1] = [4]$, that is, $\{x \mid 1 \equiv x \pmod 3\} = \{x \mid 4 \equiv x \pmod 3\}$.

**Proof.** First, $1 \equiv 4 \pmod 3$, since $1 - 4 = 3 \cdot (-1)$. We show each set is contained in the other.

- If $x \in [1]$, then $1 \equiv x$. By symmetry $4 \equiv 1$, and by transitivity $4 \equiv x$. So $x \in [4]$.
- If $x \in [4]$, then $4 \equiv x$. Together with $1 \equiv 4$, transitivity gives $1 \equiv x$. So $x \in [1]$.

See this proof formalized in Lean: [Module 9 - Equivalence class example](Lean/Module%209%20-%20Equivalence%20class%20example.md)

The argument did not depend on the numbers $1$ and $4$. It only used that they are related, together with symmetry and transitivity. This gives a general theorem.

**Theorem.** Let $\sim$ be an equivalence relation on $A$, and let $a, b \in A$. Then $[a] = [b]$ if and only if $a \sim b$.

**Proof.**

- ($\Rightarrow$) Suppose $[a] = [b]$. By reflexivity $b \sim b$, so $b \in [b]$. Since $[b] = [a]$, we get $b \in [a]$, which means $a \sim b$.
- ($\Leftarrow$) Suppose $a \sim b$. If $x \in [a]$, then $a \sim x$. By symmetry $b \sim a$, and by transitivity $b \sim x$, so $x \in [b]$. If $x \in [b]$, then $b \sim x$, and transitivity with $a \sim b$ gives $a \sim x$, so $x \in [a]$. Each class is contained in the other, so $[a] = [b]$.

Each property has its own job here. Reflexivity puts every element in its own class: $a \in [a]$. Symmetry and transitivity let us change representatives: any element related to $a$ names the same class as $a$.

See this proof formalized in Lean: [Module 9 - Equivalence class equality example](Lean/Module%209%20-%20Equivalence%20class%20equality%20example.md)

**Theorem.** Let $\sim$ be an equivalence relation on $A$. If two classes $[a]$ and $[b]$ have a common element, then $[a] = [b]$.

**Proof.** Let $c$ be in both classes, so $a \sim c$ and $b \sim c$. By symmetry $c \sim b$, and by transitivity $a \sim b$. By the previous theorem, $[a] = [b]$.

### Partitions and quotients

A **partition** of a set $A$ is a collection of subsets of $A$, called **blocks**, such that:

1. every block is nonempty;
2. every element of $A$ is in some block;
3. two different blocks have no common element.

**Theorem.** The equivalence classes of an equivalence relation $\sim$ on $A$ form a partition of $A$.

**Proof.** By reflexivity, $a \in [a]$ for every $a \in A$. So every class is nonempty (condition 1), and every element of $A$ is in a class (condition 2). For condition 3, if two classes have a common element, then they are equal by the previous theorem. So two *different* classes have no common element.

The set of all equivalence classes is called the **quotient** of $A$ by $\sim$, written $A/{\sim}$:
$$A/{\sim} = \{[a] \mid a \in A\}.$$
Each element of $A/{\sim}$ is an equivalence class, so it is a subset of $A$. Different representatives can name the same element of the quotient: for congruence mod $3$, $[1]$ and $[4]$ are one element of $\mathbb{Z}/{\equiv}$, not two.

**Example.** For congruence mod $4$ on $\mathbb{Z}$, show that the quotient has exactly four elements, $[0]$, $[1]$, $[2]$, and $[3]$.

**Proof.** Every integer $x$ can be written as $x = 4q + r$ with $r \in \{0,1,2,3\}$ (division with remainder). Then $r - x = 4 \cdot (-q)$, so $r \equiv x \pmod 4$, and by the theorem above $[x] = [r]$. So every class is one of $[0], [1], [2], [3]$. These four are different: for $0 \le r < s \le 3$, the difference $r - s$ is $-1$, $-2$, or $-3$, which is not a multiple of $4$. So $r \not\equiv s$, and by the theorem $[r] \ne [s]$. Listing their elements:
$$[0] = \{\dots,-4,0,4,8,\dots\},\quad [1] = \{\dots,-3,1,5,9,\dots\},\quad [2] = \{\dots,-2,2,6,10,\dots\},\quad [3] = \{\dots,-1,3,7,11,\dots\}.$$

A partition also gives back a relation: say that $x$ and $y$ are related when they belong to the same block.

**Example.** Using the partition $\{[0],[1],[2],[3]\}$ of $\mathbb{Z}$ from the previous example, show that "$x$ and $y$ belong to the same block" holds exactly when $x \equiv y \pmod 4$.

**Proof.**

- Suppose $x \equiv y \pmod 4$. Then $y \in [x]$, and $x \in [x]$ by reflexivity, so $x$ and $y$ are in the same block $[x]$.
- Suppose $x$ and $y$ are both in the block $[r]$. Then $r \equiv x$ and $r \equiv y$. By symmetry $x \equiv r$, and by transitivity $x \equiv y \pmod 4$.

The same argument works for any equivalence relation: two elements are related exactly when they lie in the same class.

### Partial orders

A relation that is reflexive, antisymmetric, *and* transitive is a **partial order** — it behaves like $\le$. Two elements $a$ and $b$ are **comparable** when $a \mathrel{R} b$ or $b \mathrel{R} a$; otherwise they are **incomparable**. A partial order in which every two elements are comparable is a **total order**, like $\le$ on $\mathbb{R}$.

Divisibility on $\mathbb{N}$ is a partial order, by the example above that checks the four properties on all of $\mathbb{N}$. Whether a relation is symmetric does not enter the definition: equality is reflexive, antisymmetric, and transitive, so it is a partial order, and it is also symmetric.

**Example.** Show that $2$ and $3$ are incomparable under divisibility, so divisibility on $\mathbb{N}$ is not a total order.

**Proof.** $2 \nmid 3$, since $2k$ is $0$, $2$, or at least $4$. And $3 \nmid 2$, since $3k$ is $0$ or at least $3$.

**Example.** Show that inclusion $\subseteq$ is a partial order on $\mathcal{P}(\{0,1\}) = \{\varnothing, \{0\}, \{1\}, \{0,1\}\}$, and that $\{0\}$ and $\{1\}$ are incomparable.

**Proof.**

- **Reflexive.** Every element of $A$ is an element of $A$, so $A \subseteq A$.
- **Antisymmetric.** If $A \subseteq B$ and $B \subseteq A$, then $A$ and $B$ have the same elements, so $A = B$. This is the proof of set equality by mutual inclusion from Module 8.
- **Transitive.** If $A \subseteq B$ and $B \subseteq C$, then every $x \in A$ is in $B$, and so it is in $C$. So $A \subseteq C$.
- **Incomparable pair.** $0 \in \{0\}$ but $0 \notin \{1\}$, so $\{0\} \not\subseteq \{1\}$. And $1 \in \{1\}$ but $1 \notin \{0\}$, so $\{1\} \not\subseteq \{0\}$.

The Lean version proves the three properties for all sets of natural numbers. Every subset of $\{0,1\}$ is also a set of natural numbers, so the Lean proof covers this power set too.

See this proof formalized in Lean: [Module 9 - Subset partial order example](Lean/Module%209%20-%20Subset%20partial%20order%20example.md)

### Not every relation is well-behaved

It's tempting to assume reflexive + symmetric is already "good enough," but dropping transitivity breaks the equivalence-class idea completely.

**Example.** Let $x \sim y$ mean $(x-y)^2 \le 1$ on $\mathbb{R}$ ("close in value"). Show this relation is reflexive and symmetric, but neither antisymmetric nor transitive.

**Proof.**

- **Reflexive.** $(x-x)^2 = 0 \le 1$.
- **Symmetric.** $(y-x)^2 = (x-y)^2$, so if $(x-y)^2 \le 1$ then $(y-x)^2 \le 1$.
- **Not antisymmetric.** $(1 - 1.1)^2 = 0.01 \le 1$, so $1 \sim 1.1$ and $1.1 \sim 1$, but $1 \ne 1.1$.
- **Not transitive.** $1 \sim 1.9$ and $1.9 \sim 2.5$, since $(1-1.9)^2 = 0.81$ and $(1.9-2.5)^2 = 0.36$. But $1 \not\sim 2.5$, since $(1-2.5)^2 = 2.25 > 1$.

See this proof formalized in Lean: [Module 9 - Non-transitive relation example](Lean/Module%209%20-%20Non-transitive%20relation%20example.md)

## Common pitfalls

- **Confusing symmetric with antisymmetric.** Symmetric says the relation goes both ways whenever it goes one way; antisymmetric says it can *only* go both ways when the two elements are equal. A relation can be symmetric but not antisymmetric (like "close in value" above), antisymmetric but not symmetric (like divisibility), or both (like equality).
- **Assuming reflexive + symmetric is enough for an equivalence relation.** "Close in value" above shows transitivity genuinely does extra work — without it, elements that are each individually "close" to a common third element need not be close to each other.
- **Treating equivalence classes as if they could partially overlap.** For an equivalence relation, two classes $[a]$ and $[b]$ are either exactly equal or have no common element — there's no in-between, unlike general subsets of $A$.
- **Counting representatives instead of classes.** $[1]$ and $[4]$ are the same element of the quotient for congruence mod $3$. To count the elements of a quotient, count the different classes, not the elements of $A$ that name them.
- **Assuming a partial order makes every pair comparable.** Divisibility only orders numbers that happen to divide one another, and $\subseteq$ cannot compare $\{0\}$ with $\{1\}$; $\le$ is unusual in being a *total* order where every pair is comparable.

## References

- Macbeth, Heather. *The Mechanics of Proof*, Chapter 10 (Relations). <https://hrmacbeth.github.io/math2001/10_Relations.html>
- UBC Math Department. *Prove It: A Structured Approach*, Topics 26, 27, 28, 29. <https://personal.math.ubc.ca/~PLP/>
