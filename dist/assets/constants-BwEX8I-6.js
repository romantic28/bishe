import{bj as r,N as s,bk as a,bl as u,Q as c,a3 as i,u as d}from"./index-BXnLz_p0.js";const t={prefix:Math.floor(Math.random()*1e4),current:0},I=Symbol("elIdInjection"),m=()=>c()?i(I,t):t,f=n=>{const e=m();!r&&e===t&&s("IdInjection",`Looks like you are using server rendering, you must provide a id provider to ensure the hydration process to be succeed
usage: app.provide(ID_INJECTION_KEY, {
  prefix: number,
  current: number,
})`);const o=a();return u(()=>d(n)||`${o.value}-id-${e.prefix}-${e.current++}`)},b=Symbol("formContextKey"),l=Symbol("formItemContextKey");export{l as a,m as b,b as f,f as u};
