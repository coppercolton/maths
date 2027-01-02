"use strict";
// Exact integer enumeration: no floating point is used.
const assert=(v,msg)=>{if(!v)throw Error(msg)};
function verify(m, shared, residual){
  const N=1<<m;
  // Independent Rademacher B and R_i; F_i = shared*B + residual*R_i.
  // Sum of squares for m*mean and Gram/centered Gram use integer scales.
  let sumSquared=0n, diag=0n, off=0n, cdiag=0n, coff=0n;
  for(let b of [-1n,1n]) for(let z=0;z<N;z++){
    const f=Array.from({length:m},(_,i)=>shared*b+residual*((z>>i)&1?1n:-1n));
    const sum=f.reduce((x,y)=>x+y,0n);
    const g=f.map(x=>BigInt(m)*x-sum);
    sumSquared+=sum*sum;diag+=f[0]*f[0];off+=f[0]*f[1];
    cdiag+=g[0]*g[0];coff+=g[0]*g[1];
  }
  const count=2n*BigInt(N), M=BigInt(m);
  const A=residual*residual,C=shared*shared;
  assert(diag===count*(A+C),"diagonal");
  assert(off===count*C,"off diagonal");
  assert(sumSquared===count*(M*A+M*M*C),"replica average");
  assert(cdiag===count*M*(M-1n)*A,"centered diagonal");
  assert(coff===-count*M*A,"centered off diagonal");
  return {meanNumerator:M*A+M*M*C,meanDenominator:M*M};
}
for(let m=2;m<=10;m++){
  for(const [b,c] of [[1n,2n],[2n,1n],[1n,0n],[0n,1n]]) verify(m,b,c);
  const a=verify(m,1n,2n), b=verify(m,2n,1n), M=BigInt(m);
  assert(a.meanNumerator-b.meanNumerator===-3n*M*(M-1n),"cross-separator difference");
  const same=verify(m,1n,0n);
  assert(same.meanNumerator===same.meanDenominator,"shared boundary signal must survive");
}
console.log("36 exact Gram/mean/contrast cases and 9 two-separator differences passed (m=2..10).");
console.log("Averages preserve the shared boundary mode; centering has off-diagonal -A/m.");
