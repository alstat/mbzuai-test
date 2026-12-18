#let title = "Introduction to Probability, Calculus, & Machine Learning"
#let subtitle = "A problem / solution"
#let author = "Al-Ahmadgaid B. Asaad"
#let ink = rgb("#512A35")
#let paper = rgb("#F5EBE0")
#let gold = rgb("#A7764D")

#set document(title: title, author: author)
#set page(paper: "a5", margin: 20mm)
#set text(size: 11pt)
#set par(justify: false)
#set heading(numbering: "1.1")

#page(fill: paper)[
  #set text(fill: ink)
  #line(length: 100%, stroke: 0.6pt + gold)
  #v(33mm)
  #text(size: 34pt, weight: "bold")[#title]

  #text(size: 16pt, style: "italic")[#subtitle]
  #v(1em)
  #smallcaps(author)

  #v(1fr)
  #smallcaps[ZiyaLab]
  #line(length: 100%, stroke: 0.6pt + gold)
]

#outline(title: [Contents], depth: 2)
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#show heading.where(level: 1): it => block(below: 14pt)[
  #text(fill: gold, size: 11pt, tracking: 1.6pt, weight: "bold")[
    CHAPTER #counter(heading).display("1")
  ]

  #text(fill: ink, size: 26pt, weight: "bold")[#it.body]
]

#let proof(body) = block[
  *Proof.* #body #h(1fr) □
]

= Introduction
This chapter will focus on the concept of probability theory.

== Probability
+ Suppose $P(A)=0.45, P(B)=0.35,$ and $P(A union B)=0.6$, what is the $P(A|B)?$

  #proof[
    $
      P(A|B) & = frac(P(A inter B), P(B))
               = frac(P(A) + P(B) - P(A union B), P(B)) \
             & = frac(0.45 + 0.35 - 0.6, 0.35) = frac(0.2, 0.35) = frac(4, 7)
    $]

+ A box contains 5 working and 4 defective parts. Three are drawn uniformly without replacement. What is the probability of drawing exactly two working parts?
  #proof[We'll solve this in different approaches:
    $
      frac(binom(5, 2) binom(4, 1), binom(9, 3))
      = frac(10 times 4, 84) = frac(10, 21)
    $
  ]
  // ziya:cell julia id=1qcx output=none
  //binomial(5, 2)
  // binomial(9, 3)
  // 40//84
  // ziya:end
  The other proof is as follows:
  #proof[
    Let $A$ be the event of drawing parts and let $a_i in A$. So that, $Omega := {W, D}$, so that the following are the combinations of drawing exactly two working parts:
    $
      {W, W, D}, {W, D, W}, {D, W, W}
    $
    Therefore,
    $
      P({W, W, D}) = & P(d_1 = W) times P(d_2 = W|d_1 = W) \
                     & times P(d_3 = D | d_1 = W, d_2 = W) \
                   = & frac(5, 9) times frac(4, 8) times frac(4, 7) = frac(10, 63). \
      P({W, D, W}) = & P(d_1 = W) times P(d_2 = D|d_1 = W) \
                     & times P(d_3 = W | d_1 = W, d_2 = D) \
                   = & frac(5, 9) times frac(4, 8) times frac(4, 7) = frac(10, 63). \
      P({D, W, W}) = & P(d_1 = D) times P(d_2 = W|d_1 = D) \
                     & times P(d_3 = W | d_1 = D, d_2 = W) \
                   = & frac(4, 9) times frac(5, 8) times frac(4, 7) = frac(10, 63). \
    $
    Finally,
    $
      P({W, W, D}, {W, D, W}, {D, W, W}) = 3 times frac(10, 63) = frac(10, 21).
    $
  ]
// ziya:cell julia id=8sy5 output=none
// 5//9 * 4//8 * 4//7
// 3*10//63
// ziya:end

+ A condition affects 1% of people. A test has 90% sensitivity and a 4% false-positive rate. What is the $P("condition"|"positive")$?
  #proof[
    The sensitivity of a model is $frac("True Positive", "True Positive" + "False Negative")$, so that 90% sensitivity means $frac(90, 90+10)=0.9$, therefore the false negative is $10%$. For the false-positive rate, the formula is $frac("False Positive", "False Positive" + "True Negative")$
  ]

+ A website visitor independently converts with probability $frac(1, 4)$. With six visitors, what is the probability of zero conversions?
  #proof[
    Let $A$ be the event of a website getting a visitor, and suppose $C$ is converted visitor and $D$ is not. Then,
    $
      P(A=C) = frac(1, 4); P(A=D) = frac(3, 4).
    $
    So that,
    $
      P(A=C)^0 P(A=D)^6 = frac(3, 4)^6 = frac(1, 64)
    $
    // ziya:cell julia id=psk2 output=none
    //(3//6)^6
    // ziya:end
  ]
+ If $bb(E)(X)=2$ and $bb(V)(X)=4$, find $(bb(E)(3X - 2), bb(V)(3X - 2))$.
  #proof[
    Since $bb(E)(a X + b Y + c) = a bb(E) + b bb(E)Y + c$, then $bb(E)(3X - 2) = 3 bb(E)(X) - 2 = 3 times 2 - 2 = 6 - 2 = 4$. Moreover, $bb(V)(a X + b) = a^2bb(V)(X)$, then $bb(V)(3X - 2) = 9bb(V)(X) = 9 times 4 = 36$.
  ]
+ Independent counts $X$ and $Y$ are Poisson with means 2 and 3. What is $P(X + Y = 0)$? \
  #h(2em) Answer: Poisson with mean $2 + 3 = 5$.

+ If $bb(V)(X)=4, bb(V)(Y)=9, bb(C)"ov"(X, Y)=2,$ what is $bb(V)(X-Y)$?
  #proof[
    Since $bb(V)(X + Y) = bb(V)(X) + bb(V)(Y) - 2bb(C)"ov"(X, Y)$. Then, $bb(V)(X - Y) = bb(V)(X) + (-1)^2 bb(V)(Y) - 2bb(C)"ov"(X, Y) = 4 + 9 - 4 = 9$.
  ]

+ Which result gives the limiting standard normal distribution of the standardized sample mean for i.i.d. draws with finite positive variance? \
  #h(2em) Answer: Central Limit Theorem

== Mathematics
+ If $A$ is $3 times 4$ and $B$ is $4 times 2$, what is the shape of $A B$? \
  #h(2em) Answer: $3 times 2$

+ An $m times 3$ matrix $A$ has rank 1. Given that $A x = b$ is consistent, what is the dimension of its solution set?

+ Project $u = mat(3, 1)^top$ orthogonally onto the span of $v = mat(1, 1)^top$.
  #proof[
    Using the projection formula we have:
    $
      "proj"_"span"{v}(u) = frac(u^top v, norm(v))v= frac(3 + 1, 1 + 1)mat(1; 1) = frac(4, 2)mat(1; 1) = mat(2; 2).
    $
  ]
// ziya:cell julia id=fz22 output=none show=code
//using CairoMakie
// 
// fig = Figure(size = (560, 500))
// ax = Axis(fig[1, 1]; xlabel = "x", ylabel = "y",
//           aspect = DataAspect(), title = "Orthogonal projection")
// 
// # The span of v = (1, 1) is the line y = x.
// lines!(ax, [-0.4, 3.6], [-0.4, 3.6];
//        color = :steelblue, linewidth = 2, label = "span(v): y = x")
// 
// # Draw u from the origin and the perpendicular segment from P to u.
// lines!(ax, [0, 3], [0, 1]; color = :gray, linewidth = 2)
// lines!(ax, [2, 3], [2, 1];
//        color = :darkorange, linestyle = :dash, linewidth = 2)
// 
// # Right-angle marker at P.
// s = 0.15
// lines!(ax, [2-s, 2, 2+s], [2-s, 2-2s, 2-s];
//        color = :black, linewidth = 1.5)
// 
// scatter!(ax, [2, 3], [2, 1]; color = [:steelblue, :darkorange],
//          markersize = 12)
// text!(ax, 1.9, 2.1; text = "P = (2, 2)", align = (:right, :bottom))
// text!(ax, 3.1, 1.0; text = "u = (3, 1)", align = (:left, :center))
// 
// xlims!(ax, -0.4, 4.3)
// ylims!(ax, -0.4, 3.6)
// axislegend(ax; position = :lt)
// 
// display(fig)
// # save("orthogonal_projection.svg", fig)
// ziya:end
+ What are the eigenvalues of $mat(3, 2; 2, 3)$?
  #proof[
    Let $A$ be the given matrix, then 
    $
      det(A - lambda I) = &det mat(3-lambda, 2; 2, 3-lambda) = 4 - (3-lambda)^2 \
                        = & 4 - (9 - 6lambda + lambda^2) = -5 +6lambda -lambda^2
    $
  ]  
// ziya:cell julia id=qaeb output=none
//using LinearAlgebra
// 
// A = [3 2; 2 3];
// eigvals(Symmetric(A))
// ziya:end
+ Which statement describes $A = mat(2, 0; 0, 0)$? Positive definite, Positive semidefinite and singular, Indefinite, or Negative definite.
  #proof[
    For a real symmetric matrix $A$, these terms describe the sign of the quadratic form $q(x) = x^top A x$. We can classify $A$ by looking at its eigenvalues:
    #table(
      columns: 2,
      stroke: none,
      table.hline(),
      table.header([*Matrix Type*], [*Eigenvalues*]),
      table.hline(),
      [Positive definite], [All positive],
      [Positive semidefinite and singular],
      [All nonnegative; at least one zero],
      [Indefinite], [At least one positive and one negative],
      [Negative definite], [All negative],
      table.hline(),
    )
    Therefore, the eigenvalues of the matrix $A$ is
    $
      det(A - lambda I) = & det [lr(mat(2, 0; 0, 0) - lambda mat(1, 0; 0, 1))] \
                        = & det [lr(mat(2, 0; 0, 0) - mat(lambda, 0; 0, lambda))] \
                        = & det [lr(mat(2 - lambda, 0; 0, -lambda))],
    $
    and since $det mat(a, b; c, d) = a d - b c$, then we have
    $
      det(A - lambda I) = (2 - lambda)(-lambda).
    $
    Therefore, the eigenvalues are $lambda=2$ or $lambda=0$. Since both are nonnegative and one is zero, then the matrix $A$ is positive semidefinite and singular.
  ]

+ Find the gradient of $f(x, y) = x y^2 + e^x$ at (0, 2).
  #proof[
    $frac(partial, partial x) f(x, y) = y^2 + e^x$, and $frac(partial, partial y) f(x, y) = 2x y$
  ]
+ Evaluate $integral_0^2 3 x^2 dif x$.
  #proof[
    $
      integral_0^2 3x^2 dif x = lr(frac(3x^3, 3) |)_0^2 = 2^3 = 8.
    $
  ]

+ Classify the stationary point $(0, 0)$ of $f(x, y) = x^2 - y^2$. Strict local minimum, strict local maximum, saddle point, or flat local minimum? \
  #h(2em) Answer: saddle point.
  #align(center)[
    #image("notes-julia-plot.jpg", width: 80%)
  ]
// ziya:cell julia id=0dvy output=none show=code
//using CairoMakie
//
// x = range(-3, 3; length=100)
// y = range(-3, 3; length=100)
// z = [xi^2 - yj^2 for xi in x, yj in y]
//
// fig = Figure()
// ax = Axis3(fig[1, 1]; xlabel="x", ylabel="y", zlabel="z")
// surface!(ax, x, y, z)
//
// fig
// ziya:end

== Statistics
+ What is the sample variance of 2, 4, 6, using the unbiased variance formula?
  #proof[
    The unbiased variance formula is given by:
    $
      v(bold(x); accent(x, macron)) = frac(1, n-1) sum_(i=1)^(n-1) (x_i - overline(x))^2, quad accent(x, macron)=frac(1, n)sum_(i=1)^n x_i,
    $
    So that,
    $
      v([2, 4, 6]) = 4
    $
  ]
// ziya:cell julia id=x1lt output=none
//using Statistics
// 
// var([2, 4, 6]; corrected=true)
// 
// ziya:end
+ A sample of 100 independent observations has SD 6. What is the estimated standard error of the sample mean?
  #proof[
    $hat("SE")(accent(x, macron)) = frac(s, sqrt(n)) = frac(6, sqrt(100)) = 0.6$
  ]
// ziya:cell julia id=x2ie output=none
//6/sqrt(100)
// ziya:end
+ Seven of ten i.i.d. Bernoulli trials succeed. What is the MLE of the success probability?
  #proof[
    The MLE is the observed proportion of successes: $hat(p) = frac(7, 10)$.
  ]
+ A normal sample has $n = 16, accent(x, macron) = 12,$ and $s=4$. What is the one-sample t statistic for $H_0: mu = 10$? \
  #h(2em) Answer: 
  $
    t = frac(accent(x, macron) - mu_0, s / sqrt(n)) = frac(12 - 10, 4/sqrt(16)) = 2.
  $
  
+ Blood pressure is measured before and after treatment in the same 20 participants. Assuming normal differences, which mean comparison is appropriate? Paired t-test, Welch's two-sample t-test, Two-proportion z-test, or Pearson chi-square test of independence? \
  #h(2em) Answer: Paired t-test
  
+ A valid preregistered test returns $p=0.03$ and uses significance level of 0.05. Which conclusion follows? The probability of the null is 3%, the effect is large, the evidence falls short of the chosen level, or reject the null at the chosen level. \ 
  #h(2em) Answer: reject the null at the chosen level

+ Which interpretation of a 95% frequentist confidence procedure is correct? 95% of individual observations fall in its interval; 95% of sample means equal the population mean; over repeated sampling 95% of its intervals cover the fixed parameter, under its assumptions; or, after observing the data, every computed interval contains 95% of the parameter distribution. \
  #h(2em) Answer: over repeated sampling 95% of its intervals cover the fixed parameter, under its assumptions.

+ What is a Type II error? Rejecting a true null, failing to reject a false null, rejecting a false null, or failing to reject a true null. \
  #h(2em) Answer: Failing to reject a false null
  
== Machine Learning
+ What probability does binary logistic regression assign to class 1 when the logit is zero? \
  #h(2em) Answer: When the logit is zero, then 
  $
    sigma(z) = &frac(1, 1 + e^(-z)) \ 
    sigma(0) = &frac(1, 1 + e^(0)) = 0.5
  $
// ziya:cell julia id=apte output=none
//using CairoMakie
// 
// sigmoid(z) = 1 / (1 + exp(-z))
// z = range(-6, 6; length = 400)
// 
// fig = Figure(size = (600, 400))
// ax = Axis(fig[1, 1];
//     xlabel = "Logit",
//     ylabel = "Probability of class 1",
//     title = "Binary logistic regression",
//     yticks = 0:0.25:1,
// )
// 
// lines!(ax, z, sigmoid.(z); color = :steelblue, linewidth = 3)
// 
// # Dashed guides from the axes to (0, 0.5).
// lines!(ax, [-6, 0], [0.5, 0.5]; color = :gray, linestyle = :dash)
// lines!(ax, [0, 0], [0, 0.5]; color = :gray, linestyle = :dash)
// scatter!(ax, [0], [0.5]; color = :darkorange, markersize = 14)
// text!(ax, 0.25, 0.45; text = "(0, 0.5)", align = (:left, :top))
// 
// xlims!(ax, -6, 6)
// ylims!(ax, 0, 1)
// 
// print(1 / (1 + exp(0)))
// display(fig)
// 
// ziya:end
// ziya:cell julia id=evd0 output=none
//1 / (1+exp(0))
// ziya:end

+ A model assigns probability 0.25 to class 1 and the true label is 1. What is its binary cross-entropy loss? \

  #h(2em) Answer: The formula is 
  $
    L = &-[y ln(p) + (1 - y)ln(1-p)] \
      = &-[y ln(0.25) + (1 - y) ln(0.75)] \       
  $
  Since the true label is 1, then
  $
    L = -ln(0.25) = -ln(frac(1, 4))
  $
+ A classifier has 24 true positives, 8 false positives, and 16 false negatives. What are the precision and recall, in that order? \
  Answer: The following are the formulas: \ 
  $
    "Precision" = &frac("TP", "TP" + "FP") = frac(24, 24 + 8) = 0.75 \
    "Recall" = &frac("TP", "TP" + "FN") = frac(24, 24 + 16) = 0.6
  $
+ When evaluating a scaled model with $k$-fold cross-validation, how should the scaler be fitted for a given fold? \
  Answer: Fit it on the training and reuse the scaler on the validation.
  
+ Which penalty most directly encourages exact zero coefficients in standard regularized linear regression? \ 
  Answer: L1 penalty.
// ziya:cell julia id=kzm6 output=none show=code
//using CairoMakie
// 
// β = range(-1.2, 1.8; length = 601)
// β₀ = 0.7
// λ = 1.0
// 
// fit_loss(b) = 0.5 * (b - β₀)^2
// lasso(b) = fit_loss(b) + λ * abs(b)
// ridge(b) = fit_loss(b) + (λ / 2) * b^2
// 
// β_lasso = sign(β₀) * max(abs(β₀) - λ, 0)
// β_ridge = β₀ / (1 + λ)
// 
// fig = Figure(size = (700, 420))
// ax = Axis(fig[1, 1];
//     xlabel = "Coefficient β",
//     ylabel = "Objective (lower is better)",
//     title = "Lasso sets the coefficient to zero; ridge shrinks it",
// )
// 
// lines!(ax, β, fit_loss.(β); color = :gray, linestyle = :dash,
//        label = "No penalty")
// lines!(ax, β, lasso.(β); color = :darkorange, linewidth = 3,
//        label = "Lasso (L₁)")
// lines!(ax, β, ridge.(β); color = :steelblue, linewidth = 3,
//        label = "Ridge (L₂)")
// 
// scatter!(ax, [β_lasso], [lasso(β_lasso)]; color = :darkorange, markersize = 12)
// scatter!(ax, [β_ridge], [ridge(β_ridge)]; color = :steelblue, markersize = 12)
// scatter!(ax, [β₀], [fit_loss(β₀)]; color = :gray, markersize = 10)
// 
// ax.xticks = ([-1.0, 0.0, 0.35, 0.7, 1.5], ["−1", "0", "0.35", "0.7", "1.5"])
// axislegend(ax; position = :rt)
// display(fig)
// ziya:end
+ 