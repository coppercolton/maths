from fractions import Fraction as Q
from math import floor, ceil
from random import Random


def choose(n, delta, d, m, s, lq, ll, lc, x):
    j = floor((1-delta/8)*x/n/lq)
    t = ceil(4*(s+4)*x/ll)
    return j, t


def constraints(n, delta, d, m, s, lq, ll, lc, x, j, t):
    return (j >= 0 and j*lq*n <= (1-delta/8)*x,
            t >= 0 and 4*(s+4)*x <= t*ll,
            lc+ll*d*t/m-j*lq < -(1-delta/4)*x/n)


def main():
    rng=Random(20270102)
    for _ in range(5000):
        n=Q(rng.randint(1,8)); delta=Q(rng.randint(1,16),16)
        d=Q(rng.randint(0,8)); s=Q(rng.randint(0,8)); lq=Q(rng.randint(1,9),rng.randint(1,9)); ll=Q(rng.randint(1,9),rng.randint(1,9)); lc=Q(rng.randint(-10,10),rng.randint(1,9))
        w=delta/(16*n); m=max(Q(1),4*d*(s+4)/w+Q(rng.randint(0,12)))
        x0=abs(lc+ll*d/m+lq)/w
        x=x0+Q(rng.randint(0,1000),rng.randint(1,9))
        j,t=choose(n,delta,d,m,s,lq,ll,lc,x)
        assert all(constraints(n,delta,d,m,s,lq,ll,lc,x,j,t))
    print('5000 deterministic exact-rational admissible cases passed')
    n,delta,d,s,lq,ll,lc,x=map(Q,[2,Q(1,8),1,0,1,1,0,512])
    for m in [Q(8192),Q(128)]:
        j,t=choose(n,delta,d,m,s,lq,ll,lc,x)
        a=lc+ll*d*t/m-j*lq; b=-(1-delta/4)*x/n
        print(f'm={m}, j={j}, t={t}, lhs={a}, upper={b}, all_pass={all(constraints(n,delta,d,m,s,lq,ll,lc,x,j,t))}')
        if m==128:
            # For d>=0, maximal j and minimal t give the smallest possible lhs.
            # Since even this pair fails, no feasible pair can satisfy all inequalities.
            assert a>=b
    print('Small-rank counterexample confirmed: no feasible integer pair at m=128.')

if __name__=='__main__': main()
