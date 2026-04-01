-   Given a number of successes $k$ and a probability of success $p$,
    what is the distribution of the number of trials $N$?

-   ## PMF

    -   Taking the PMF of the binomial distribution,
        $$p(N, k, p) = {N \choose k} p^k (1 - p)^{N - k}$$ we can drop
        any terms that don't involve $N$
        $$p(N; k, p) \propto {N \choose k} (1 - p)^N.$$ The
        normalization constant is then ([via
        WolframAlpha](https://www.wolframalpha.com/input?i=sum+n+from+k+to+infinity+of+%28n%21+%2F+%28k%21+*+%28n+-+k%29%21%29+*+%281+-+p%29%5En%29))
        $$\sum_{N = k}^\infty {N \choose k} (1 - p)^N = (1 - p)^k p^{-k-1}$$
        for $|1 - p| < 1$. Inverting this gives a normalized PMF of
        $$p(N; k, p) = \frac{p^{k + 1}}{(1 - p)^k} {N \choose k} (1 - p)^N,$$
        or in a form closer to the original binomial PMF,
        $$p(N; k, p) = {N \choose k} p^{k + 1} (1 - p)^{N - k}$$
    -   The [expected value of this
        distribution](%5Bsum%20N%20from%20k%20to%20infinity%20of%20N%20*%20(N%20choose%20k)%20*%20p%5E(k%20+%201)%20*%20(1%20-%20p)%5E(N%20-%20k)%20-%20Wolfram%7CAlpha%20(wolframalpha.com)%5D(https://www.wolframalpha.com/input?i=sum+N+from+k+to+infinity+of+N+*+%28N+choose+k%29+*+p%5E%28k+%2B+1%29+*+%281+-+p%29%5E%28N+-+k%29))
        is
        $$\sum_{N = k}^\infty N {N \choose k} p^{k + 1} (1 - p)^{N - k} = \frac{k - p + 1}{p}$$
        This can also be written as
        $\mathbb{E}(N) = \frac{k}{p} + \frac{1 - p}{p}$. The second term
        in the sum acts as a correction for the skew of the
        distribution, particularly at low success probabilities.
    -   The [second moment
        is](%5Bsum%20N%20from%20k%20to%20infinity%20of%20N%5E2%20*%20(N%20choose%20k)%20*%20p%5E(k%20+%201)%20*%20(1%20-%20p)%5E(N%20-%20k)%20-%20Wolfram%7CAlpha%20(wolframalpha.com)%5D(https://www.wolframalpha.com/input?i=sum+N+from+k+to+infinity+of+N%5E2+*+%28N+choose+k%29+*+p%5E%28k+%2B+1%29+*+%281+-+p%29%5E%28N+-+k%29))
        $$\sum_{N = k}^\infty N^2 {N \choose k} p^{k + 1} (1 - p)^{N - k} = \frac{k^2 - 3kp + 3k + p^2 - 3p + 2}{p^2}$$
    -   And thus
        [variance](%5B(k%20%5E2%20-%203%20k%20p%20+%203%20k%20+%20p%5E2%20-%203%20p%20+%202)%20/%20(p%5E2)%20-%20((k%20-%20p%20+%201)%20/%20p)%5E2%20-%20Wolfram%7CAlpha%20(wolframalpha.com)%5D(https://www.wolframalpha.com/input?i=%28k+%5E2+-+3+k+p+%2B+3+k+%2B+p%5E2+-+3+p+%2B+2%29+%2F+%28p%5E2%29+-+%28%28k+-+p+%2B+1%29+%2F+p%29%5E2))
        $$\begin{aligned}
        \operatorname{Var}(N) &= \frac{k^2 - 3kp + 3k + p^2 - 3p + 2}{p^2} - \left(\frac{k - p + 1}{p}\right)^2\\
         &= \frac{(k + 1)(1 - p)}{p^2}
        \end{aligned}$$
    -   The CDF of the distribution can be written in terms of the
        hypergeometric function.
