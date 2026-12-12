# The quadratic signed area loss is sharp

The residual after the parity correction in the [eventual rigidity theorem](EventualRigidity.md) has exact order $R^2$. With that note's notation there are constants $c,C>0$ such that, for every sufficiently large $R$,

$$ cR^2\ \le\ U(R)-\tfrac12\epsilon W_R((1,1))-D(R)\ \le\ CR^2. $$

Only the lower bound is additional. Take any area maximizer and list its upper primitive representatives by increasing angle. The rigidity theorem gives the full magnitude on every slope except for a possible one-step diagonal correction. Consider the primitive representatives $v_i$ of length in $(R/2,R]$ and angle in $(\pi/4,\pi/3)$. There are at least $c_1R^2$ of them. For example, subtract the weighted primitive-sector asymptotics at $R$ and $R/2$ in the [lattice counting argument](lattice-dido.md); dividing by the largest individual length $R$ gives the assertion. These directions all have magnitude one and avoid the corrected diagonal. Each therefore changes the vertical prefix sum by $|Y_i-Y_{i-1}|=y_i\ge R/(2\sqrt2)$, so $Y_{i-1}^2+Y_i^2\ge R^2/16$.

The angular gap weight between consecutive nonhorizontal representatives is

$$ \cot\theta_j-\cot\theta_{j+1}=\frac{\det(v_j,v_{j+1})}{y_jy_{j+1}}\ge\frac1{R^2}, $$

since the numerator is a positive integer. All selected indices are away from the first and last representatives. Charging their two adjacent prefix squares to the signed-loss identity counts each weighted square at most twice. It follows that $2(U(\ell)-D(R))\ge c_1R^2/32$. The magnitude classification gives $U(\ell)=U(R)-\epsilon W_R((1,1))/2$, proving the result.
