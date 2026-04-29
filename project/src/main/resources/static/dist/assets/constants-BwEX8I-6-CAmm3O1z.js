import{bn as n,H as s,c4 as a,c5 as i,a1 as u,R as c,e as m}from"./index-CxciHEii.js";const r={prefix:Math.floor(Math.random()*1e4),current:0},d=Symbol("elIdInjection"),p=()=>u()?c(d,r):r,b=o=>{const e=p();!n&&e===r&&s("IdInjection",`Looks like you are using server rendering, you must provide a id provider to ensure the hydration process to be succeed
usage: app.provide(ID_INJECTION_KEY, {
  prefix: number,
  current: number,
})`);const t=a();return i(()=>m(o)||`${t.value}-id-${e.prefix}-${e.current++}`)},f=Symbol("formContextKey"),l=Symbol("formItemContextKey");export{f as b,b as f,l,p as m};
