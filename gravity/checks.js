// Run with node gravity/checks.js from the repository root.
// x = r/r0, flow in H*r0, acceleration in H^2*r0.
const flow = x => (x - 1) * Math.sqrt(1 + 2 / x)
for (const x of [0.1, 0.5, 1, 2, 10]) {
  const h = x * 1e-5
  const derivative = (flow(x+h) - flow(x-h)) / (2*h)
  const target = x - 1 / x**2
  for (const sign of [-1, 1]) {
    const acceleration = (sign * flow(x)) * (sign * derivative)
    if (!(Math.abs(acceleration-target) < 1e-8 * Math.max(1, Math.abs(target)))) {
      throw Error('Mismatch at x=' + x)
    }
  }
  console.log({x, flow: flow(x), acceleration: flow(x)*derivative, target})
}
// Illustrative SI inputs. H0 includes matter, HLambda is vacuum only.
const H0 = 2.2e-18, HLambda = 1.8e-18
console.log('Earth scale H0^2 R (m/s^2)', H0**2 * 6.371e6)
console.log('Galaxy vacuum term / circular acceleration',
  (HLambda * 26 * 3.086e19 / 180000)**2)
