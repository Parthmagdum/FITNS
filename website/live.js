(function dartProgram(){function copyProperties(a,b){var t=Object.keys(a)
for(var s=0;s<t.length;s++){var r=t[s]
b[r]=a[r]}}function mixinPropertiesHard(a,b){var t=Object.keys(a)
for(var s=0;s<t.length;s++){var r=t[s]
if(!b.hasOwnProperty(r)){b[r]=a[r]}}}function mixinPropertiesEasy(a,b){Object.assign(b,a)}var z=function(){var t=function(){}
t.prototype={p:{}}
var s=new t()
if(!(Object.getPrototypeOf(s)&&Object.getPrototypeOf(s).p===t.prototype.p))return false
try{if(typeof navigator!="undefined"&&typeof navigator.userAgent=="string"&&navigator.userAgent.indexOf("Chrome/")>=0)return true
if(typeof version=="function"&&version.length==0){var r=version()
if(/^\d+\.\d+\.\d+\.\d+$/.test(r))return true}}catch(q){}return false}()
function inherit(a,b){a.prototype.constructor=a
a.prototype["$i"+a.name]=a
if(b!=null){if(z){Object.setPrototypeOf(a.prototype,b.prototype)
return}var t=Object.create(b.prototype)
copyProperties(a.prototype,t)
a.prototype=t}}function inheritMany(a,b){for(var t=0;t<b.length;t++){inherit(b[t],a)}}function mixinEasy(a,b){mixinPropertiesEasy(b.prototype,a.prototype)
a.prototype.constructor=a}function mixinHard(a,b){mixinPropertiesHard(b.prototype,a.prototype)
a.prototype.constructor=a}function lazy(a,b,c,d){var t=a
a[b]=t
a[c]=function(){if(a[b]===t){a[b]=d()}a[c]=function(){return this[b]}
return a[b]}}function lazyFinal(a,b,c,d){var t=a
a[b]=t
a[c]=function(){if(a[b]===t){var s=d()
if(a[b]!==t){A.fX(b)}a[b]=s}var r=a[b]
a[c]=function(){return r}
return r}}function makeConstList(a,b){if(b!=null)A.n(a,b)
a.$flags=7
return a}function convertToFastObject(a){function t(){}t.prototype=a
new t()
return a}function convertAllToFastObject(a){for(var t=0;t<a.length;++t){convertToFastObject(a[t])}}var y=0
function instanceTearOffGetter(a,b){var t=null
return a?function(c){if(t===null)t=A.cC(b)
return new t(c,this)}:function(){if(t===null)t=A.cC(b)
return new t(this,null)}}function staticTearOffGetter(a){var t=null
return function(){if(t===null)t=A.cC(a).prototype
return t}}var x=0
function tearOffParameters(a,b,c,d,e,f,g,h,i,j){if(typeof h=="number"){h+=x}return{co:a,iS:b,iI:c,rC:d,dV:e,cs:f,fs:g,fT:h,aI:i||0,nDA:j}}function installStaticTearOff(a,b,c,d,e,f,g,h){var t=tearOffParameters(a,true,false,c,d,e,f,g,h,false)
var s=staticTearOffGetter(t)
a[b]=s}function installInstanceTearOff(a,b,c,d,e,f,g,h,i,j){c=!!c
var t=tearOffParameters(a,false,c,d,e,f,g,h,i,!!j)
var s=instanceTearOffGetter(c,t)
a[b]=s}function setOrUpdateInterceptorsByTag(a){var t=v.interceptorsByTag
if(!t){v.interceptorsByTag=a
return}copyProperties(a,t)}function setOrUpdateLeafTags(a){var t=v.leafTags
if(!t){v.leafTags=a
return}copyProperties(a,t)}function updateTypes(a){var t=v.types
var s=t.length
t.push.apply(t,a)
return s}function updateHolder(a,b){copyProperties(b,a)
return a}var hunkHelpers=function(){var t=function(a,b,c,d,e){return function(f,g,h,i){return installInstanceTearOff(f,g,a,b,c,d,[h],i,e,false)}},s=function(a,b,c,d){return function(e,f,g,h){return installStaticTearOff(e,f,a,b,c,[g],h,d)}}
return{inherit:inherit,inheritMany:inheritMany,mixin:mixinEasy,mixinHard:mixinHard,installStaticTearOff:installStaticTearOff,installInstanceTearOff:installInstanceTearOff,_instance_0u:t(0,0,null,["$0"],0),_instance_1u:t(0,1,null,["$1"],0),_instance_2u:t(0,2,null,["$2"],0),_instance_0i:t(1,0,null,["$0"],0),_instance_1i:t(1,1,null,["$1"],0),_instance_2i:t(1,2,null,["$2"],0),_static_0:s(0,null,["$0"],0),_static_1:s(1,null,["$1"],0),_static_2:s(2,null,["$2"],0),makeConstList:makeConstList,lazy:lazy,lazyFinal:lazyFinal,updateHolder:updateHolder,convertToFastObject:convertToFastObject,updateTypes:updateTypes,setOrUpdateInterceptorsByTag:setOrUpdateInterceptorsByTag,setOrUpdateLeafTags:setOrUpdateLeafTags}}()
function initializeDeferredHunk(a){x=v.types.length
a(hunkHelpers,v,w,$)}var J={
cH(a,b,c,d){return{i:a,p:b,e:c,x:d}},
cE(a){var t,s,r,q,p,o="_$dart_js",n=a[v.dispatchPropertyName]
if(n==null)if($.cF==null){A.fF()
n=a[v.dispatchPropertyName]}if(n!=null){t=n.p
if(!1===t)return n.i
if(!0===t)return a
s=Object.getPrototypeOf(a)
if(t===s)return n.i
if(n.e===s)throw A.c(A.d4("Return interceptor for "+A.h(t(a,n))))}r=a.constructor
if(r==null)q=null
else{p=$.c2
if(p==null)p=$.c2=A.cg(o)
q=r[p]}if(q!=null)return q
q=A.fL(a)
if(q!=null)return q
if(typeof a=="function")return B.T
t=Object.getPrototypeOf(a)
if(t==null)return B.D
if(t===Object.prototype)return B.D
if(typeof r=="function"){p=$.c2
if(p==null)p=$.c2=A.cg(o)
Object.defineProperty(r,p,{value:B.n,enumerable:false,writable:true,configurable:true})
return B.n}return B.n},
e1(a,b){if(a<0||a>4294967295)throw A.c(A.M(a,0,4294967295,"length",null))
return J.e2(new Array(a),b)},
cU(a,b){if(a<0)throw A.c(A.bC("Length must be a non-negative integer: "+a))
return A.n(new Array(a),b.m("j<0>"))},
e2(a,b){var t=A.n(a,b.m("j<0>"))
t.$flags=1
return t},
cV(a){if(a<256)switch(a){case 9:case 10:case 11:case 12:case 13:case 32:case 133:case 160:return!0
default:return!1}switch(a){case 5760:case 8192:case 8193:case 8194:case 8195:case 8196:case 8197:case 8198:case 8199:case 8200:case 8201:case 8202:case 8232:case 8233:case 8239:case 8287:case 12288:case 65279:return!0
default:return!1}},
e3(a,b){var t,s
for(t=a.length;b<t;){s=a.charCodeAt(b)
if(s!==32&&s!==13&&!J.cV(s))break;++b}return b},
e4(a,b){var t,s
for(;b>0;b=t){t=b-1
s=a.charCodeAt(t)
if(s!==32&&s!==13&&!J.cV(s))break}return b},
X(a){if(typeof a=="number"){if(Math.floor(a)==a)return J.ak.prototype
return J.b4.prototype}if(typeof a=="string")return J.D.prototype
if(a==null)return J.al.prototype
if(typeof a=="boolean")return J.b3.prototype
if(Array.isArray(a))return J.j.prototype
if(typeof a!="object"){if(typeof a=="function")return J.K.prototype
if(typeof a=="symbol")return J.ao.prototype
if(typeof a=="bigint")return J.am.prototype
return a}if(a instanceof A.k)return a
return J.cE(a)},
fz(a){if(typeof a=="string")return J.D.prototype
if(a==null)return a
if(Array.isArray(a))return J.j.prototype
if(typeof a!="object"){if(typeof a=="function")return J.K.prototype
if(typeof a=="symbol")return J.ao.prototype
if(typeof a=="bigint")return J.am.prototype
return a}if(a instanceof A.k)return a
return J.cE(a)},
cD(a){if(a==null)return a
if(Array.isArray(a))return J.j.prototype
if(typeof a!="object"){if(typeof a=="function")return J.K.prototype
if(typeof a=="symbol")return J.ao.prototype
if(typeof a=="bigint")return J.am.prototype
return a}if(a instanceof A.k)return a
return J.cE(a)},
fA(a){if(typeof a=="number")return J.a2.prototype
if(typeof a=="string")return J.D.prototype
if(a==null)return a
if(!(a instanceof A.k))return J.R.prototype
return a},
fB(a){if(typeof a=="string")return J.D.prototype
if(a==null)return a
if(!(a instanceof A.k))return J.R.prototype
return a},
B(a,b){if(a==null)return b==null
if(typeof a!="object")return b!=null&&a===b
return J.X(a).v(a,b)},
cL(a,b){return J.fB(a).Y(a,b)},
dH(a,b){return J.fA(a).L(a,b)},
dI(a,b){return J.cD(a).E(a,b)},
y(a){return J.X(a).gi(a)},
cn(a){return J.cD(a).gp(a)},
dJ(a){return J.X(a).gk(a)},
aU(a){return J.X(a).h(a)},
b1:function b1(){},
b3:function b3(){},
al:function al(){},
an:function an(){},
L:function L(){},
be:function be(){},
R:function R(){},
K:function K(){},
am:function am(){},
ao:function ao(){},
j:function j(a){this.$ti=a},
b2:function b2(){},
bN:function bN(a){this.$ti=a},
aV:function aV(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
a2:function a2(){},
ak:function ak(){},
b4:function b4(){},
D:function D(){}},A={cp:function cp(){},
F(a,b){a=a+b&536870911
a=a+((a&524287)<<10)&536870911
return a^a>>>6},
bW(a){a=a+((a&67108863)<<3)&536870911
a^=a>>>11
return a+((a&16383)<<15)&536870911},
dv(a,b,c){return a},
cG(a){var t,s
for(t=$.V.length,s=0;s<t;++s)if(a===$.V[s])return!0
return!1},
eh(a,b,c,d){A.d0(b,"start")
A.d0(c,"end")
if(b>c)A.Z(A.M(b,0,c,"start",null))
return new A.aG(a,b,c,d.m("aG<0>"))},
e_(){return new A.bi("No element")},
bO:function bO(a){this.a=a},
bU:function bU(){},
ai:function ai(){},
ar:function ar(){},
aG:function aG(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.$ti=d},
a4:function a4(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
S:function S(a,b,c){this.a=a
this.b=b
this.$ti=c},
bm:function bm(a,b){this.a=a
this.b=b},
aj:function aj(){},
dE(a){var t=A.dD(a)
if(t!=null)return t
return"minified:"+a},
ha(a,b){var t
if(b!=null){t=b.x
if(t!=null)return t}return u.p.b(a)},
h(a){var t
if(typeof a=="string")return a
if(typeof a=="number"){if(a!==0)return""+a}else if(!0===a)return"true"
else if(!1===a)return"false"
else if(a==null)return"null"
t=J.aU(a)
return t},
aA(a){var t,s=$.cY
if(s==null)s=$.cY=Symbol("identityHashCode")
t=a[s]
if(t==null){t=Math.random()*0x3fffffff|0
a[s]=t}return t},
cZ(a){var t,s
if(!/^\s*[+-]?(?:Infinity|NaN|(?:\.\d+|\d+(?:\.\d*)?)(?:[eE][+-]?\d+)?)\s*$/.test(a))return null
t=parseFloat(a)
if(isNaN(t)){s=B.a.ag(a)
if(s==="NaN"||s==="+NaN"||s==="-NaN")return t
return null}return t},
bf(a){var t,s,r,q
if(a instanceof A.k)return A.v(A.aT(a),null)
t=J.X(a)
if(t===B.S||t===B.U||u.o.b(a)){s=B.r(a)
if(s!=="Object"&&s!=="")return s
r=a.constructor
if(typeof r=="function"){q=r.name
if(typeof q=="string"&&q!=="Object"&&q!=="")return q}}return A.v(A.aT(a),null)},
d_(a){var t,s,r
if(a==null||typeof a=="number"||A.cA(a))return J.aU(a)
if(typeof a=="string")return JSON.stringify(a)
if(a instanceof A.O)return a.h(0)
if(a instanceof A.aa)return a.a9(!0)
t=$.dG()
for(s=0;s<1;++s){r=t[s].aI(a)
if(r!=null)return r}return"Instance of '"+A.bf(a)+"'"},
ed(a,b,c,d,e,f,g,h,i){var t,s,r,q=b-1
if(a<100){a+=400
q-=4800}t=B.b.H(h,1000)
s=new Date(a,q,c,d,e,f,g+B.b.n(h-t,1000)).valueOf()
r=!0
if(!isNaN(s))if(!(s<-864e13))if(!(s>864e13))r=s===864e13&&t!==0
if(r)return null
return s},
a8(a){if(a.date===void 0)a.date=new Date(a.a)
return a.date},
ec(a){var t=A.a8(a).getFullYear()+0
return t},
ea(a){var t=A.a8(a).getMonth()+1
return t},
ct(a){var t=A.a8(a).getDate()+0
return t},
cu(a){var t=A.a8(a).getHours()+0
return t},
e9(a){var t=A.a8(a).getMinutes()+0
return t},
eb(a){var t=A.a8(a).getSeconds()+0
return t},
e8(a){var t=A.a8(a).getMilliseconds()+0
return t},
fp(a){return new A.a_(!0,a,null,null)},
c(a){return A.o(a,new Error())},
o(a,b){var t
if(a==null)a=new A.bY()
b.dartException=a
t=A.fZ
if("defineProperty" in Object){Object.defineProperty(b,"message",{get:t})
b.name=""}else b.toString=t
return b},
fZ(){return J.aU(this.dartException)},
Z(a,b){throw A.o(a,b==null?new Error():b)},
fY(a,b,c){var t
if(b==null)b=0
if(c==null)c=0
t=Error()
A.Z(A.eU(a,b,c),t)},
eU(a,b,c){var t,s,r,q,p,o,n,m,l
if(typeof b=="string")t=b
else{s="[]=;add;removeWhere;retainWhere;removeRange;setRange;setInt8;setInt16;setInt32;setUint8;setUint16;setUint32;setFloat32;setFloat64".split(";")
r=s.length
q=b
if(q>r){c=q/r|0
q%=r}t=s[q]}p=typeof c=="string"?c:"modify;remove from;add to".split(";")[c]
o=u._.b(a)?"list":"ByteData"
n=a.$flags|0
m="a "
if((n&4)!==0)l="constant "
else if((n&2)!==0){l="unmodifiable "
m="an "}else l=(n&1)!==0?"fixed-length ":""
return new A.bl("'"+t+"': Cannot "+p+" "+m+l+o)},
H(a){throw A.c(A.af(a))},
cI(a){if(a==null)return J.y(a)
if(typeof a=="object")return A.aA(a)
return J.y(a)},
fr(a){if(typeof a=="number")return B.c.gi(a)
if(a instanceof A.by)return A.aA(a)
if(a instanceof A.aa)return a.gi(a)
return A.cI(a)},
fx(a,b){var t,s,r,q=a.length
for(t=0;t<q;t=r){s=t+1
r=s+1
b.ah(0,a[t],a[s])}return b},
f3(a,b,c,d,e,f){switch(b){case 0:return a.$0()
case 1:return a.$1(c)
case 2:return a.$2(c,d)
case 3:return a.$3(c,d,e)
case 4:return a.$4(c,d,e,f)}throw A.c(new A.c1("Unsupported number of arguments for wrapped closure"))},
fs(a,b){var t=a.$identity
if(!!t)return t
t=A.ft(a,b)
a.$identity=t
return t},
ft(a,b){var t
switch(b){case 0:t=a.$0
break
case 1:t=a.$1
break
case 2:t=a.$2
break
case 3:t=a.$3
break
case 4:t=a.$4
break
default:t=null}if(t!=null)return t.bind(a)
return function(c,d,e){return function(f,g,h,i){return e(c,d,f,g,h,i)}}(a,b,A.f3)},
dR(a1){var t,s,r,q,p,o,n,m,l,k,j=a1.co,i=a1.iS,h=a1.iI,g=a1.nDA,f=a1.aI,e=a1.fs,d=a1.cs,c=e[0],b=d[0],a=j[c],a0=a1.fT
a0.toString
t=i?Object.create(new A.bV().constructor.prototype):Object.create(new A.ae(null,null).constructor.prototype)
t.$initialize=t.constructor
s=i?function static_tear_off(){this.$initialize()}:function tear_off(a2,a3){this.$initialize(a2,a3)}
t.constructor=s
s.prototype=t
t.$_name=c
t.$_target=a
r=!i
if(r)q=A.cQ(c,a,h,g)
else{t.$static_name=c
q=a}t.$S=A.dN(a0,i,h)
t[b]=q
for(p=q,o=1;o<e.length;++o){n=e[o]
if(typeof n=="string"){m=j[n]
l=n
n=m}else l=""
k=d[o]
if(k!=null){if(r)n=A.cQ(l,n,h,g)
t[k]=n}if(o===f)p=n}t.$C=p
t.$R=a1.rC
t.$D=a1.dV
return s},
dN(a,b,c){if(typeof a=="number")return a
if(typeof a=="string"){if(b)throw A.c("Cannot compute signature for static tearoff.")
return function(d,e){return function(){return e(this,d)}}(a,A.dL)}throw A.c("Error in functionType of tearoff")},
dO(a,b,c,d){var t=A.cP
switch(b?-1:a){case 0:return function(e,f){return function(){return f(this)[e]()}}(c,t)
case 1:return function(e,f){return function(g){return f(this)[e](g)}}(c,t)
case 2:return function(e,f){return function(g,h){return f(this)[e](g,h)}}(c,t)
case 3:return function(e,f){return function(g,h,i){return f(this)[e](g,h,i)}}(c,t)
case 4:return function(e,f){return function(g,h,i,j){return f(this)[e](g,h,i,j)}}(c,t)
case 5:return function(e,f){return function(g,h,i,j,k){return f(this)[e](g,h,i,j,k)}}(c,t)
default:return function(e,f){return function(){return e.apply(f(this),arguments)}}(d,t)}},
cQ(a,b,c,d){if(c)return A.dQ(a,b,d)
return A.dO(b.length,d,a,b)},
dP(a,b,c,d){var t=A.cP,s=A.dM
switch(b?-1:a){case 0:throw A.c(new A.bT("Intercepted function with no arguments."))
case 1:return function(e,f,g){return function(){return f(this)[e](g(this))}}(c,s,t)
case 2:return function(e,f,g){return function(h){return f(this)[e](g(this),h)}}(c,s,t)
case 3:return function(e,f,g){return function(h,i){return f(this)[e](g(this),h,i)}}(c,s,t)
case 4:return function(e,f,g){return function(h,i,j){return f(this)[e](g(this),h,i,j)}}(c,s,t)
case 5:return function(e,f,g){return function(h,i,j,k){return f(this)[e](g(this),h,i,j,k)}}(c,s,t)
case 6:return function(e,f,g){return function(h,i,j,k,l){return f(this)[e](g(this),h,i,j,k,l)}}(c,s,t)
default:return function(e,f,g){return function(){var r=[g(this)]
Array.prototype.push.apply(r,arguments)
return e.apply(f(this),r)}}(d,s,t)}},
dQ(a,b,c){var t,s
if($.cN==null)$.cN=A.cM("interceptor")
if($.cO==null)$.cO=A.cM("receiver")
t=b.length
s=A.dP(t,c,a,b)
return s},
cC(a){return A.dR(a)},
dL(a,b){return A.aQ(v.typeUniverse,A.aT(a.a),b)},
cP(a){return a.a},
dM(a){return a.b},
cM(a){var t,s,r,q=new A.ae("receiver","interceptor"),p=Object.getOwnPropertyNames(q)
p.$flags=1
t=p
for(p=t.length,s=0;s<p;++s){r=t[s]
if(q[r]===a)return r}throw A.c(A.bC("Field name "+a+" not found."))},
cg(a){return v.getIsolateTag(a)},
fL(a){var t,s,r,q,p,o=$.dy.$1(a),n=$.cd[o]
if(n!=null){Object.defineProperty(a,v.dispatchPropertyName,{value:n,enumerable:false,writable:true,configurable:true})
return n.i}t=$.ck[o]
if(t!=null)return t
s=v.interceptorsByTag[o]
if(s==null){r=$.du.$2(a,o)
if(r!=null){n=$.cd[r]
if(n!=null){Object.defineProperty(a,v.dispatchPropertyName,{value:n,enumerable:false,writable:true,configurable:true})
return n.i}t=$.ck[r]
if(t!=null)return t
s=v.interceptorsByTag[r]
o=r}}if(s==null)return null
t=s.prototype
q=o[0]
if(q==="!"){n=A.cl(t)
$.cd[o]=n
Object.defineProperty(a,v.dispatchPropertyName,{value:n,enumerable:false,writable:true,configurable:true})
return n.i}if(q==="~"){$.ck[o]=t
return t}if(q==="-"){p=A.cl(t)
Object.defineProperty(Object.getPrototypeOf(a),v.dispatchPropertyName,{value:p,enumerable:false,writable:true,configurable:true})
return p.i}if(q==="+")return A.dA(a,t)
if(q==="*")throw A.c(A.d4(o))
if(v.leafTags[o]===true){p=A.cl(t)
Object.defineProperty(Object.getPrototypeOf(a),v.dispatchPropertyName,{value:p,enumerable:false,writable:true,configurable:true})
return p.i}else return A.dA(a,t)},
dA(a,b){var t=Object.getPrototypeOf(a)
Object.defineProperty(t,v.dispatchPropertyName,{value:J.cH(b,t,null,null),enumerable:false,writable:true,configurable:true})
return b},
cl(a){return J.cH(a,!1,null,!!a.$iu)},
fN(a,b,c){var t=b.prototype
if(v.leafTags[a]===true)return A.cl(t)
else return J.cH(t,c,null,null)},
fF(){if(!0===$.cF)return
$.cF=!0
A.fG()},
fG(){var t,s,r,q,p,o,n,m
$.cd=Object.create(null)
$.ck=Object.create(null)
A.fE()
t=v.interceptorsByTag
s=Object.getOwnPropertyNames(t)
if(typeof window!="undefined"){window
r=function(){}
for(q=0;q<s.length;++q){p=s[q]
o=$.dB.$1(p)
if(o!=null){n=A.fN(p,t[p],o)
if(n!=null){Object.defineProperty(o,v.dispatchPropertyName,{value:n,enumerable:false,writable:true,configurable:true})
r.prototype=o}}}}for(q=0;q<s.length;++q){p=s[q]
if(/^[A-Za-z_]/.test(p)){m=t[p]
t["!"+p]=m
t["~"+p]=m
t["-"+p]=m
t["+"+p]=m
t["*"+p]=m}}},
fE(){var t,s,r,q,p,o,n=B.G()
n=A.ac(B.H,A.ac(B.I,A.ac(B.t,A.ac(B.t,A.ac(B.J,A.ac(B.K,A.ac(B.L(B.r),n)))))))
if(typeof dartNativeDispatchHooksTransformer!="undefined"){t=dartNativeDispatchHooksTransformer
if(typeof t=="function")t=[t]
if(Array.isArray(t))for(s=0;s<t.length;++s){r=t[s]
if(typeof r=="function")n=r(n)||n}}q=n.getTag
p=n.getUnknownTag
o=n.prototypeForTag
$.dy=new A.ch(q)
$.du=new A.ci(p)
$.dB=new A.cj(o)},
ac(a,b){return a(b)||b},
eu(a,b){var t
for(t=0;t<a.length;++t)if(!J.B(a[t],b[t]))return!1
return!0},
fu(a,b){var t=b.length,s=v.rttc[""+t+";"+a]
if(s==null)return null
if(t===0)return s
if(t===s.length)return s.apply(null,b)
return s(b)},
cW(a,b,c,d,e,f){var t=b?"m":"",s=c?"":"i",r=d?"u":"",q=e?"s":"",p=function(g,h){try{return new RegExp(g,h)}catch(o){return o}}(a,t+s+r+q+f)
if(p instanceof RegExp)return p
throw A.c(A.cS("Illegal RegExp pattern ("+String(p)+")",a))},
fS(a,b,c){var t
if(typeof b=="string")return a.indexOf(b,c)>=0
else if(b instanceof A.a3){t=B.a.C(a,c)
return b.b.test(t)}else return!J.cL(b,B.a.C(a,c)).gaE(0)},
dx(a){if(a.indexOf("$",0)>=0)return a.replace(/\$/g,"$$$$")
return a},
fU(a,b,c,d){var t=b.a6(a,d)
if(t==null)return a
return A.fW(a,t.b.index,t.gN(),c)},
dC(a,b,c){var t,s=b.ga8()
s.lastIndex=0
t=a.replace(s,A.dx(c))
return t},
dt(a){return a},
fT(a,b,c,d){var t,s,r,q,p,o,n
for(t=b.Y(0,a),t=new A.bo(t.a,t.b,t.c),s=u.F,r=0,q="";t.j();){p=t.d
if(p==null)p=s.a(p)
o=p.b
n=o.index
q=q+A.h(A.dt(B.a.D(a,r,n)))+A.h(c.$1(p))
r=n+o[0].length}t=q+A.h(A.dt(B.a.C(a,r)))
return t.charCodeAt(0)==0?t:t},
fV(a,b,c,d){return d===0?a.replace(b.b,A.dx(c)):A.fU(a,b,c,d)},
fW(a,b,c,d){return a.substring(0,b)+d+a.substring(c)},
bv:function bv(a,b){this.a=a
this.b=b},
w:function w(a,b,c){this.a=a
this.b=b
this.c=c},
bw:function bw(a){this.a=a},
aX:function aX(){},
J:function J(a,b,c){this.a=a
this.b=b
this.$ti=c},
bq:function bq(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
b0:function b0(a,b){this.a=a
this.$ti=b},
ag:function ag(){},
ah:function ah(a,b,c){this.a=a
this.b=b
this.$ti=c},
aF:function aF(){},
O:function O(){},
bE:function bE(){},
bF:function bF(){},
bX:function bX(){},
bV:function bV(){},
ae:function ae(a,b){this.a=a
this.b=b},
bT:function bT(a){this.a=a},
aq:function aq(){},
bP:function bP(a,b){this.a=a
this.b=b
this.c=null},
ap:function ap(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
ch:function ch(a){this.a=a},
ci:function ci(a){this.a=a},
cj:function cj(a){this.a=a},
aa:function aa(){},
bs:function bs(){},
bt:function bt(){},
bu:function bu(){},
a3:function a3(a,b){var _=this
_.a=a
_.b=b
_.e=_.d=_.c=null},
aH:function aH(a){this.b=a},
bn:function bn(a,b,c){this.a=a
this.b=b
this.c=c},
bo:function bo(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=null},
bk:function bk(a,b){this.a=a
this.c=b},
bx:function bx(a,b,c){this.a=a
this.b=b
this.c=c},
c5:function c5(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=null},
a6:function a6(){},
aw:function aw(){},
b5:function b5(){},
a7:function a7(){},
au:function au(){},
av:function av(){},
b6:function b6(){},
b7:function b7(){},
b8:function b8(){},
b9:function b9(){},
ba:function ba(){},
bb:function bb(){},
bc:function bc(){},
ax:function ax(){},
bd:function bd(){},
aI:function aI(){},
aJ:function aJ(){},
aK:function aK(){},
aL:function aL(){},
cv(a,b){var t=b.c
return t==null?b.c=A.aO(a,"cT",[b.x]):t},
d1(a){var t=a.w
if(t===6||t===7)return A.d1(a.x)
return t===11||t===12},
eg(a){return a.as},
fP(a,b){var t,s=b.length
for(t=0;t<s;++t)if(!a[t].b(b[t]))return!1
return!0},
G(a){return A.c6(v.typeUniverse,a,!1)},
U(a0,a1,a2,a3){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=a1.w
switch(a){case 5:case 1:case 2:case 3:case 4:return a1
case 6:t=a1.x
s=A.U(a0,t,a2,a3)
if(s===t)return a1
return A.dc(a0,s,!0)
case 7:t=a1.x
s=A.U(a0,t,a2,a3)
if(s===t)return a1
return A.db(a0,s,!0)
case 8:r=a1.y
q=A.ab(a0,r,a2,a3)
if(q===r)return a1
return A.aO(a0,a1.x,q)
case 9:p=a1.x
o=A.U(a0,p,a2,a3)
n=a1.y
m=A.ab(a0,n,a2,a3)
if(o===p&&m===n)return a1
return A.cx(a0,o,m)
case 10:l=a1.x
k=a1.y
j=A.ab(a0,k,a2,a3)
if(j===k)return a1
return A.dd(a0,l,j)
case 11:i=a1.x
h=A.U(a0,i,a2,a3)
g=a1.y
f=A.fm(a0,g,a2,a3)
if(h===i&&f===g)return a1
return A.da(a0,h,f)
case 12:e=a1.y
a3+=e.length
d=A.ab(a0,e,a2,a3)
p=a1.x
o=A.U(a0,p,a2,a3)
if(d===e&&o===p)return a1
return A.cy(a0,o,d,!0)
case 13:c=a1.x
if(c<a3)return a1
b=a2[c-a3]
if(b==null)return a1
return b
default:throw A.c(A.aW("Attempted to substitute unexpected RTI kind "+a))}},
ab(a,b,c,d){var t,s,r,q,p=b.length,o=A.c7(p)
for(t=!1,s=0;s<p;++s){r=b[s]
q=A.U(a,r,c,d)
if(q!==r)t=!0
o[s]=q}return t?o:b},
fn(a,b,c,d){var t,s,r,q,p,o,n=b.length,m=A.c7(n)
for(t=!1,s=0;s<n;s+=3){r=b[s]
q=b[s+1]
p=b[s+2]
o=A.U(a,p,c,d)
if(o!==p)t=!0
m.splice(s,3,r,q,o)}return t?m:b},
fm(a,b,c,d){var t,s=b.a,r=A.ab(a,s,c,d),q=b.b,p=A.ab(a,q,c,d),o=b.c,n=A.fn(a,o,c,d)
if(r===s&&p===q&&n===o)return b
t=new A.bp()
t.a=r
t.b=p
t.c=n
return t},
n(a,b){a[v.arrayRti]=b
return a},
dw(a){var t=a.$S
if(t!=null){if(typeof t=="number")return A.fD(t)
return a.$S()}return null},
fH(a,b){var t
if(A.d1(b))if(a instanceof A.O){t=A.dw(a)
if(t!=null)return t}return A.aT(a)},
aT(a){if(a instanceof A.k)return A.dm(a)
if(Array.isArray(a))return A.bA(a)
return A.cz(J.X(a))},
bA(a){var t=a[v.arrayRti],s=u.b
if(t==null)return s
if(t.constructor!==s.constructor)return s
return t},
dm(a){var t=a.$ti
return t!=null?t:A.cz(a)},
cz(a){var t=a.constructor,s=t.$ccache
if(s!=null)return s
return A.f2(a,t)},
f2(a,b){var t=a instanceof A.O?Object.getPrototypeOf(Object.getPrototypeOf(a)).constructor:b,s=A.eC(v.typeUniverse,t.name)
b.$ccache=s
return s},
fD(a){var t,s=v.types,r=s[a]
if(typeof r=="string"){t=A.c6(v.typeUniverse,r,!1)
s[a]=t
return t}return r},
fC(a){return A.W(A.dm(a))},
cB(a){var t
if(a instanceof A.aa)return A.fw(a.$r,a.K())
t=a instanceof A.O?A.dw(a):null
if(t!=null)return t
if(u.R.b(a))return J.dJ(a).a
if(Array.isArray(a))return A.bA(a)
return A.aT(a)},
W(a){var t=a.r
return t==null?a.r=new A.by(a):t},
fw(a,b){var t,s,r=b,q=r.length
if(q===0)return u.e
t=A.aQ(v.typeUniverse,A.cB(r[0]),"@<0>")
for(s=1;s<q;++s)t=A.df(v.typeUniverse,t,A.cB(r[s]))
return A.aQ(v.typeUniverse,t,a)},
A(a){return A.W(A.c6(v.typeUniverse,a,!1))},
f1(a){var t=this
t.b=A.fl(t)
return t.b(a)},
fl(a){var t,s,r,q
if(a===u.K)return A.fa
if(A.Y(a))return A.fe
t=a.w
if(t===6)return A.f_
if(t===1)return A.dq
if(t===7)return A.f4
s=A.fk(a)
if(s!=null)return s
if(t===8){r=a.x
if(a.y.every(A.Y)){a.f="$i"+r
if(r==="f")return A.f8
if(a===u.m)return A.f7
return A.fd}}else if(t===10){q=A.fu(a.x,a.y)
return q==null?A.dq:q}return A.eY},
fk(a){if(a.w===8){if(a===u.S)return A.f5
if(a===u.i||a===u.H)return A.f9
if(a===u.N)return A.fc
if(a===u.y)return A.cA}return null},
f0(a){var t=this,s=A.eX
if(A.Y(t))s=A.eR
else if(t===u.K)s=A.eO
else if(A.ad(t)){s=A.eZ
if(t===u.t)s=A.eJ
else if(t===u.v)s=A.eQ
else if(t===u.u)s=A.eF
else if(t===u.n)s=A.eN
else if(t===u.I)s=A.eH
else if(t===u.z)s=A.eL}else if(t===u.S)s=A.eI
else if(t===u.N)s=A.eP
else if(t===u.y)s=A.eE
else if(t===u.H)s=A.eM
else if(t===u.i)s=A.eG
else if(t===u.m)s=A.eK
t.a=s
return t.a(a)},
eY(a){var t=this
if(a==null)return A.ad(t)
return A.fI(v.typeUniverse,A.fH(a,t),t)},
f_(a){if(a==null)return!0
return this.x.b(a)},
fd(a){var t,s=this
if(a==null)return A.ad(s)
t=s.f
if(a instanceof A.k)return!!a[t]
return!!J.X(a)[t]},
f8(a){var t,s=this
if(a==null)return A.ad(s)
if(typeof a!="object")return!1
if(Array.isArray(a))return!0
t=s.f
if(a instanceof A.k)return!!a[t]
return!!J.X(a)[t]},
f7(a){var t=this
if(a==null)return!1
if(typeof a=="object"){if(a instanceof A.k)return!!a[t.f]
return!0}if(typeof a=="function")return!0
return!1},
dp(a){if(typeof a=="object"){if(a instanceof A.k)return u.m.b(a)
return!0}if(typeof a=="function")return!0
return!1},
eX(a){var t=this
if(a==null){if(A.ad(t))return a}else if(t.b(a))return a
throw A.o(A.dj(a,t),new Error())},
eZ(a){var t=this
if(a==null||t.b(a))return a
throw A.o(A.dj(a,t),new Error())},
dj(a,b){return new A.bz("TypeError: "+A.d6(a,A.v(b,null)))},
d6(a,b){return A.bK(a)+": type '"+A.v(A.cB(a),null)+"' is not a subtype of type '"+b+"'"},
x(a,b){return new A.bz("TypeError: "+A.d6(a,b))},
f4(a){var t=this
return t.x.b(a)||A.cv(v.typeUniverse,t).b(a)},
fa(a){return a!=null},
eO(a){if(a!=null)return a
throw A.o(A.x(a,"Object"),new Error())},
fe(a){return!0},
eR(a){return a},
dq(a){return!1},
cA(a){return!0===a||!1===a},
eE(a){if(!0===a)return!0
if(!1===a)return!1
throw A.o(A.x(a,"bool"),new Error())},
eF(a){if(!0===a)return!0
if(!1===a)return!1
if(a==null)return a
throw A.o(A.x(a,"bool?"),new Error())},
eG(a){if(typeof a=="number")return a
throw A.o(A.x(a,"double"),new Error())},
eH(a){if(typeof a=="number")return a
if(a==null)return a
throw A.o(A.x(a,"double?"),new Error())},
f5(a){return typeof a=="number"&&Math.floor(a)===a},
eI(a){if(typeof a=="number"&&Math.floor(a)===a)return a
throw A.o(A.x(a,"int"),new Error())},
eJ(a){if(typeof a=="number"&&Math.floor(a)===a)return a
if(a==null)return a
throw A.o(A.x(a,"int?"),new Error())},
f9(a){return typeof a=="number"},
eM(a){if(typeof a=="number")return a
throw A.o(A.x(a,"num"),new Error())},
eN(a){if(typeof a=="number")return a
if(a==null)return a
throw A.o(A.x(a,"num?"),new Error())},
fc(a){return typeof a=="string"},
eP(a){if(typeof a=="string")return a
throw A.o(A.x(a,"String"),new Error())},
eQ(a){if(typeof a=="string")return a
if(a==null)return a
throw A.o(A.x(a,"String?"),new Error())},
eK(a){if(A.dp(a))return a
throw A.o(A.x(a,"JSObject"),new Error())},
eL(a){if(a==null)return a
if(A.dp(a))return a
throw A.o(A.x(a,"JSObject?"),new Error())},
ds(a,b){var t,s,r
for(t="",s="",r=0;r<a.length;++r,s=", ")t+=s+A.v(a[r],b)
return t},
fh(a,b){var t,s,r,q,p,o,n=a.x,m=a.y
if(""===n)return"("+A.ds(m,b)+")"
t=m.length
s=n.split(",")
r=s.length-t
for(q="(",p="",o=0;o<t;++o,p=", "){q+=p
if(r===0)q+="{"
q+=A.v(m[o],b)
if(r>=0)q+=" "+s[r];++r}return q+"})"},
dk(a0,a1,a2){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b=", ",a=null
if(a2!=null){t=a2.length
if(a1==null)a1=A.n([],u.s)
else a=a1.length
s=a1.length
for(r=t;r>0;--r)a1.push("T"+(s+r))
for(q=u.X,p="<",o="",r=0;r<t;++r,o=b){p=p+o+a1[a1.length-1-r]
n=a2[r]
m=n.w
if(!(m===2||m===3||m===4||m===5||n===q))p+=" extends "+A.v(n,a1)}p+=">"}else p=""
q=a0.x
l=a0.y
k=l.a
j=k.length
i=l.b
h=i.length
g=l.c
f=g.length
e=A.v(q,a1)
for(d="",c="",r=0;r<j;++r,c=b)d+=c+A.v(k[r],a1)
if(h>0){d+=c+"["
for(c="",r=0;r<h;++r,c=b)d+=c+A.v(i[r],a1)
d+="]"}if(f>0){d+=c+"{"
for(c="",r=0;r<f;r+=3,c=b){d+=c
if(g[r+1])d+="required "
d+=A.v(g[r+2],a1)+" "+g[r]}d+="}"}if(a!=null){a1.toString
a1.length=a}return p+"("+d+") => "+e},
v(a,b){var t,s,r,q,p,o,n=a.w
if(n===5)return"erased"
if(n===2)return"dynamic"
if(n===3)return"void"
if(n===1)return"Never"
if(n===4)return"any"
if(n===6){t=a.x
s=A.v(t,b)
r=t.w
return(r===11||r===12?"("+s+")":s)+"?"}if(n===7)return"FutureOr<"+A.v(a.x,b)+">"
if(n===8){q=A.fo(a.x)
p=a.y
return p.length>0?q+("<"+A.ds(p,b)+">"):q}if(n===10)return A.fh(a,b)
if(n===11)return A.dk(a,b,null)
if(n===12)return A.dk(a.x,b,a.y)
if(n===13){o=a.x
return b[b.length-1-o]}return"?"},
fo(a){var t=A.dD(a)
if(t!=null)return t
return"minified:"+a},
eD(a,b){var t=a.tR[b]
while(typeof t=="string")t=a.tR[t]
return t},
eC(a,b){var t,s,r,q,p,o=a.eT,n=o[b]
if(n==null)return A.c6(a,b,!1)
else if(typeof n=="number"){t=n
s=A.aP(a,5,"#")
r=A.c7(t)
for(q=0;q<t;++q)r[q]=s
p=A.aO(a,b,r)
o[b]=p
return p}else return n},
eB(a,b){return A.dg(a.tR,b)},
eA(a,b){return A.dg(a.eT,b)},
c6(a,b,c){var t,s=a.eC,r=s.get(b)
if(r!=null)return r
t=A.de(a,null,b,!1)
s.set(b,t)
return t},
aQ(a,b,c){var t,s,r=b.z
if(r==null)r=b.z=new Map()
t=r.get(c)
if(t!=null)return t
s=A.de(a,b,c,!0)
r.set(c,s)
return s},
df(a,b,c){var t,s,r,q=b.Q
if(q==null)q=b.Q=new Map()
t=c.as
s=q.get(t)
if(s!=null)return s
r=A.cx(a,b,c.w===9?c.y:[c])
q.set(t,r)
return r},
de(a,b,c,d){return A.es(A.em(a,b,c,d))},
N(a,b){b.a=A.f0
b.b=A.f1
return b},
aP(a,b,c){var t,s,r=a.eC.get(c)
if(r!=null)return r
t=new A.z(null,null)
t.w=b
t.as=c
s=A.N(a,t)
a.eC.set(c,s)
return s},
dc(a,b,c){var t,s=b.as+"?",r=a.eC.get(s)
if(r!=null)return r
t=A.ey(a,b,s,c)
a.eC.set(s,t)
return t},
ey(a,b,c,d){var t,s,r
if(d){t=b.w
s=!0
if(!A.Y(b))if(!(b===u.P||b===u.T))if(t!==6)s=t===7&&A.ad(b.x)
if(s)return b
else if(t===1)return u.P}r=new A.z(null,null)
r.w=6
r.x=b
r.as=c
return A.N(a,r)},
db(a,b,c){var t,s=b.as+"/",r=a.eC.get(s)
if(r!=null)return r
t=A.ew(a,b,s,c)
a.eC.set(s,t)
return t},
ew(a,b,c,d){var t,s
if(d){t=b.w
if(A.Y(b)||b===u.K)return b
else if(t===1)return A.aO(a,"cT",[b])
else if(b===u.P||b===u.T)return u.Q}s=new A.z(null,null)
s.w=7
s.x=b
s.as=c
return A.N(a,s)},
ez(a,b){var t,s,r=""+b+"^",q=a.eC.get(r)
if(q!=null)return q
t=new A.z(null,null)
t.w=13
t.x=b
t.as=r
s=A.N(a,t)
a.eC.set(r,s)
return s},
aN(a){var t,s,r,q=a.length
for(t="",s="",r=0;r<q;++r,s=",")t+=s+a[r].as
return t},
ev(a){var t,s,r,q,p,o=a.length
for(t="",s="",r=0;r<o;r+=3,s=","){q=a[r]
p=a[r+1]?"!":":"
t+=s+q+p+a[r+2].as}return t},
aO(a,b,c){var t,s,r,q=b
if(c.length>0)q+="<"+A.aN(c)+">"
t=a.eC.get(q)
if(t!=null)return t
s=new A.z(null,null)
s.w=8
s.x=b
s.y=c
if(c.length>0)s.c=c[0]
s.as=q
r=A.N(a,s)
a.eC.set(q,r)
return r},
cx(a,b,c){var t,s,r,q,p,o
if(b.w===9){t=b.x
s=b.y.concat(c)}else{s=c
t=b}r=t.as+(";<"+A.aN(s)+">")
q=a.eC.get(r)
if(q!=null)return q
p=new A.z(null,null)
p.w=9
p.x=t
p.y=s
p.as=r
o=A.N(a,p)
a.eC.set(r,o)
return o},
dd(a,b,c){var t,s,r="+"+(b+"("+A.aN(c)+")"),q=a.eC.get(r)
if(q!=null)return q
t=new A.z(null,null)
t.w=10
t.x=b
t.y=c
t.as=r
s=A.N(a,t)
a.eC.set(r,s)
return s},
da(a,b,c){var t,s,r,q,p,o=b.as,n=c.a,m=n.length,l=c.b,k=l.length,j=c.c,i=j.length,h="("+A.aN(n)
if(k>0){t=m>0?",":""
h+=t+"["+A.aN(l)+"]"}if(i>0){t=m>0?",":""
h+=t+"{"+A.ev(j)+"}"}s=o+(h+")")
r=a.eC.get(s)
if(r!=null)return r
q=new A.z(null,null)
q.w=11
q.x=b
q.y=c
q.as=s
p=A.N(a,q)
a.eC.set(s,p)
return p},
cy(a,b,c,d){var t,s=b.as+("<"+A.aN(c)+">"),r=a.eC.get(s)
if(r!=null)return r
t=A.ex(a,b,c,s,d)
a.eC.set(s,t)
return t},
ex(a,b,c,d,e){var t,s,r,q,p,o,n,m
if(e){t=c.length
s=A.c7(t)
for(r=0,q=0;q<t;++q){p=c[q]
if(p.w===1){s[q]=p;++r}}if(r>0){o=A.U(a,b,s,0)
n=A.ab(a,c,s,0)
return A.cy(a,o,n,c!==n)}}m=new A.z(null,null)
m.w=12
m.x=b
m.y=c
m.as=d
return A.N(a,m)},
em(a,b,c,d){return{u:a,e:b,r:c,s:[],p:0,n:d}},
es(a){var t,s,r,q,p,o,n,m=a.r,l=a.s
for(t=m.length,s=0;s<t;){r=m.charCodeAt(s)
if(r>=48&&r<=57)s=A.eo(s+1,r,m,l)
else if((((r|32)>>>0)-97&65535)<26||r===95||r===36||r===124)s=A.d8(a,s,m,l,!1)
else if(r===46)s=A.d8(a,s,m,l,!0)
else{++s
switch(r){case 44:break
case 58:l.push(!1)
break
case 33:l.push(!0)
break
case 59:l.push(A.T(a.u,a.e,l.pop()))
break
case 94:l.push(A.ez(a.u,l.pop()))
break
case 35:l.push(A.aP(a.u,5,"#"))
break
case 64:l.push(A.aP(a.u,2,"@"))
break
case 126:l.push(A.aP(a.u,3,"~"))
break
case 60:l.push(a.p)
a.p=l.length
break
case 62:A.eq(a,l)
break
case 38:A.ep(a,l)
break
case 63:q=a.u
l.push(A.dc(q,A.T(q,a.e,l.pop()),a.n))
break
case 47:q=a.u
l.push(A.db(q,A.T(q,a.e,l.pop()),a.n))
break
case 40:l.push(-3)
l.push(a.p)
a.p=l.length
break
case 41:A.en(a,l)
break
case 91:l.push(a.p)
a.p=l.length
break
case 93:p=l.splice(a.p)
A.d9(a.u,a.e,p)
a.p=l.pop()
l.push(p)
l.push(-1)
break
case 123:l.push(a.p)
a.p=l.length
break
case 125:p=l.splice(a.p)
A.et(a.u,a.e,p)
a.p=l.pop()
l.push(p)
l.push(-2)
break
case 43:o=m.indexOf("(",s)
l.push(m.substring(s,o))
l.push(-4)
l.push(a.p)
a.p=l.length
s=o+1
break
default:throw"Bad character "+r}}}n=l.pop()
return A.T(a.u,a.e,n)},
eo(a,b,c,d){var t,s,r=b-48
for(t=c.length;a<t;++a){s=c.charCodeAt(a)
if(!(s>=48&&s<=57))break
r=r*10+(s-48)}d.push(r)
return a},
d8(a,b,c,d,e){var t,s,r,q,p,o,n=b+1
for(t=c.length;n<t;++n){s=c.charCodeAt(n)
if(s===46){if(e)break
e=!0}else{if(!((((s|32)>>>0)-97&65535)<26||s===95||s===36||s===124))r=s>=48&&s<=57
else r=!0
if(!r)break}}q=c.substring(b,n)
if(e){t=a.u
p=a.e
if(p.w===9)p=p.x
o=A.eD(t,p.x)[q]
if(o==null)A.Z('No "'+q+'" in "'+A.eg(p)+'"')
d.push(A.aQ(t,p,o))}else d.push(q)
return n},
eq(a,b){var t,s=a.u,r=A.d7(a,b),q=b.pop()
if(typeof q=="string")b.push(A.aO(s,q,r))
else{t=A.T(s,a.e,q)
switch(t.w){case 11:b.push(A.cy(s,t,r,a.n))
break
default:b.push(A.cx(s,t,r))
break}}},
en(a,b){var t,s,r,q=a.u,p=b.pop(),o=null,n=null
if(typeof p=="number")switch(p){case-1:o=b.pop()
break
case-2:n=b.pop()
break
default:b.push(p)
break}else b.push(p)
t=A.d7(a,b)
p=b.pop()
switch(p){case-3:p=b.pop()
if(o==null)o=q.sEA
if(n==null)n=q.sEA
s=A.T(q,a.e,p)
r=new A.bp()
r.a=t
r.b=o
r.c=n
b.push(A.da(q,s,r))
return
case-4:b.push(A.dd(q,b.pop(),t))
return
default:throw A.c(A.aW("Unexpected state under `()`: "+A.h(p)))}},
ep(a,b){var t=b.pop()
if(0===t){b.push(A.aP(a.u,1,"0&"))
return}if(1===t){b.push(A.aP(a.u,4,"1&"))
return}throw A.c(A.aW("Unexpected extended operation "+A.h(t)))},
d7(a,b){var t=b.splice(a.p)
A.d9(a.u,a.e,t)
a.p=b.pop()
return t},
T(a,b,c){if(typeof c=="string")return A.aO(a,c,a.sEA)
else if(typeof c=="number"){b.toString
return A.er(a,b,c)}else return c},
d9(a,b,c){var t,s=c.length
for(t=0;t<s;++t)c[t]=A.T(a,b,c[t])},
et(a,b,c){var t,s=c.length
for(t=2;t<s;t+=3)c[t]=A.T(a,b,c[t])},
er(a,b,c){var t,s,r=b.w
if(r===9){if(c===0)return b.x
t=b.y
s=t.length
if(c<=s)return t[c-1]
c-=s
b=b.x
r=b.w}else if(c===0)return b
if(r!==8)throw A.c(A.aW("Indexed base must be an interface type"))
t=b.y
if(c<=t.length)return t[c-1]
throw A.c(A.aW("Bad index "+c+" for "+b.h(0)))},
fI(a,b,c){var t,s=b.d
if(s==null)s=b.d=new Map()
t=s.get(c)
if(t==null){t=A.l(a,b,null,c,null)
s.set(c,t)}return t},
l(a,b,c,d,e){var t,s,r,q,p,o,n,m,l,k,j
if(b===d)return!0
if(A.Y(d))return!0
t=b.w
if(t===4)return!0
if(A.Y(b))return!1
if(b.w===1)return!0
s=t===13
if(s)if(A.l(a,c[b.x],c,d,e))return!0
r=d.w
q=u.P
if(b===q||b===u.T){if(r===7)return A.l(a,b,c,d.x,e)
return d===q||d===u.T||r===6}if(d===u.K){if(t===7)return A.l(a,b.x,c,d,e)
return t!==6}if(t===7){if(!A.l(a,b.x,c,d,e))return!1
return A.l(a,A.cv(a,b),c,d,e)}if(t===6)return A.l(a,q,c,d,e)&&A.l(a,b.x,c,d,e)
if(r===7){if(A.l(a,b,c,d.x,e))return!0
return A.l(a,b,c,A.cv(a,d),e)}if(r===6)return A.l(a,b,c,q,e)||A.l(a,b,c,d.x,e)
if(s)return!1
q=t!==11
if((!q||t===12)&&d===u.Z)return!0
p=t===10
if(p&&d===u.L)return!0
if(r===12){if(b===u.g)return!0
if(t!==12)return!1
o=b.y
n=d.y
m=o.length
if(m!==n.length)return!1
c=c==null?o:o.concat(c)
e=e==null?n:n.concat(e)
for(l=0;l<m;++l){k=o[l]
j=n[l]
if(!A.l(a,k,c,j,e)||!A.l(a,j,e,k,c))return!1}return A.dn(a,b.x,c,d.x,e)}if(r===11){if(b===u.g)return!0
if(q)return!1
return A.dn(a,b,c,d,e)}if(t===8){if(r!==8)return!1
return A.f6(a,b,c,d,e)}if(p&&r===10)return A.fb(a,b,c,d,e)
return!1},
dn(a2,a3,a4,a5,a6){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1
if(!A.l(a2,a3.x,a4,a5.x,a6))return!1
t=a3.y
s=a5.y
r=t.a
q=s.a
p=r.length
o=q.length
if(p>o)return!1
n=o-p
m=t.b
l=s.b
k=m.length
j=l.length
if(p+k<o+j)return!1
for(i=0;i<p;++i){h=r[i]
if(!A.l(a2,q[i],a6,h,a4))return!1}for(i=0;i<n;++i){h=m[i]
if(!A.l(a2,q[p+i],a6,h,a4))return!1}for(i=0;i<j;++i){h=m[n+i]
if(!A.l(a2,l[i],a6,h,a4))return!1}g=t.c
f=s.c
e=g.length
d=f.length
for(c=0,b=0;b<d;b+=3){a=f[b]
for(;;){if(c>=e)return!1
a0=g[c]
c+=3
if(a<a0)return!1
a1=g[c-2]
if(a0<a){if(a1)return!1
continue}h=f[b+1]
if(a1&&!h)return!1
h=g[c-1]
if(!A.l(a2,f[b+2],a6,h,a4))return!1
break}}while(c<e){if(g[c+1])return!1
c+=3}return!0},
f6(a,b,c,d,e){var t,s,r,q,p,o=b.x,n=d.x
while(o!==n){t=a.tR[o]
if(t==null)return!1
if(typeof t=="string"){o=t
continue}s=t[n]
if(s==null)return!1
r=s.length
q=r>0?new Array(r):v.typeUniverse.sEA
for(p=0;p<r;++p)q[p]=A.aQ(a,b,s[p])
return A.dh(a,q,null,c,d.y,e)}return A.dh(a,b.y,null,c,d.y,e)},
dh(a,b,c,d,e,f){var t,s=b.length
for(t=0;t<s;++t)if(!A.l(a,b[t],d,e[t],f))return!1
return!0},
fb(a,b,c,d,e){var t,s=b.y,r=d.y,q=s.length
if(q!==r.length)return!1
if(b.x!==d.x)return!1
for(t=0;t<q;++t)if(!A.l(a,s[t],c,r[t],e))return!1
return!0},
ad(a){var t=a.w,s=!0
if(!(a===u.P||a===u.T))if(!A.Y(a))if(t!==6)s=t===7&&A.ad(a.x)
return s},
Y(a){var t=a.w
return t===2||t===3||t===4||t===5||a===u.X},
dg(a,b){var t,s,r=Object.keys(b),q=r.length
for(t=0;t<q;++t){s=r[t]
a[s]=b[s]}},
c7(a){return a>0?new Array(a):v.typeUniverse.sEA},
z:function z(a,b){var _=this
_.a=a
_.b=b
_.r=_.f=_.d=_.c=null
_.w=0
_.as=_.Q=_.z=_.y=_.x=null},
bp:function bp(){this.c=this.b=this.a=null},
by:function by(a){this.a=a},
c0:function c0(){},
bz:function bz(a){this.a=a},
cq(a){return new A.a9(a.m("a9<0>"))},
cw(){var t=Object.create(null)
t["<non-identifier-key>"]=t
delete t["<non-identifier-key>"]
return t},
cs(a){var t,s
if(A.cG(a))return"{...}"
t=new A.bj("")
try{s={}
$.V.push(a)
t.a+="{"
s.a=!0
a.O(0,new A.bQ(s,t))
t.a+="}"}finally{$.V.pop()}s=t.a
return s.charCodeAt(0)==0?s:s},
a9:function a9(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
c3:function c3(a){this.a=a
this.b=null},
br:function br(a,b,c){var _=this
_.a=a
_.b=b
_.d=_.c=null
_.$ti=c},
i:function i(){},
as:function as(){},
bQ:function bQ(a,b){this.a=a
this.b=b},
Q:function Q(){},
aM:function aM(){},
aS(a){var t=A.cZ(a)
if(t!=null)return t
throw A.c(A.cS("Invalid double",a))},
cX(a,b,c,d){var t,s=c?J.cU(a,d):J.e1(a,d)
if(a!==0&&b!=null)for(t=0;t<s.length;++t)s[t]=b
return s},
e5(a,b,c){var t,s,r=A.n([],c.m("j<0>"))
for(t=a.length,s=0;s<a.length;a.length===t||(0,A.H)(a),++s)r.push(a[s])
r.$flags=1
return r},
cr(a,b){var t,s
if(Array.isArray(a))return A.n(a.slice(0),b.m("j<0>"))
t=A.n([],b.m("j<0>"))
for(s=J.cn(a);s.j();)t.push(s.gl())
return t},
p(a,b){return new A.a3(a,A.cW(a,!1,b,!1,!1,""))},
d3(a,b,c){var t=J.cn(b)
if(!t.j())return a
if(c.length===0){do a+=A.h(t.gl())
while(t.j())}else{a+=A.h(t.gl())
while(t.j())a=a+c+A.h(t.gl())}return a},
dS(a,b,c,d){var t=A.ed(a,b,c,d,0,0,0,0,!1)
return new A.a0(t==null?new A.bI(a,b,c,d,0,0,0,0).$0():t,0,!1)},
dT(a){var t=Math.abs(a),s=a<0?"-":""
if(t>=1000)return""+a
if(t>=100)return s+"0"+t
if(t>=10)return s+"00"+t
return s+"000"+t},
cR(a){if(a>=100)return""+a
if(a>=10)return"0"+a
return"00"+a},
aY(a){if(a>=10)return""+a
return"0"+a},
b_(a,b,c){return new A.aZ(a+1000*b+6e7*c)},
bK(a){if(typeof a=="number"||A.cA(a)||a==null)return J.aU(a)
if(typeof a=="string")return JSON.stringify(a)
return A.d_(a)},
aW(a){return new A.bD(a)},
bC(a){return new A.a_(!1,null,null,a)},
dK(a,b,c){return new A.a_(!0,a,b,c)},
ee(a,b){return new A.bg(null,null,!0,a,b,"Value not in range")},
M(a,b,c,d,e){return new A.bg(b,c,!0,a,d,"Invalid value")},
ef(a,b,c){if(0>a||a>c)throw A.c(A.M(a,0,c,"start",null))
if(b!=null){if(a>b||b>c)throw A.c(A.M(b,a,c,"end",null))
return b}return c},
d0(a,b){return a},
dW(a,b,c,d){return new A.bM(b,!0,a,d,"Index out of range")},
d5(a){return new A.bl(a)},
d4(a){return new A.bZ(a)},
d2(a){return new A.bi(a)},
af(a){return new A.bH(a)},
cS(a,b){return new A.bL(a,b)},
e0(a,b,c){var t,s
if(A.cG(a)){if(b==="("&&c===")")return"(...)"
return b+"..."+c}t=A.n([],u.s)
$.V.push(a)
try{A.ff(a,t)}finally{$.V.pop()}s=A.d3(b,t,", ")+c
return s.charCodeAt(0)==0?s:s},
co(a,b,c){var t,s
if(A.cG(a))return b+"..."+c
t=new A.bj(b)
$.V.push(a)
try{s=t
s.a=A.d3(s.a,a,", ")}finally{$.V.pop()}t.a+=c
s=t.a
return s.charCodeAt(0)==0?s:s},
ff(a,b){var t,s,r,q,p,o,n,m=a.gp(a),l=0,k=0
for(;;){if(!(l<80||k<3))break
if(!m.j())return
t=A.h(m.gl())
b.push(t)
l+=t.length+2;++k}if(!m.j()){if(k<=5)return
s=b.pop()
r=b.pop()}else{q=m.gl();++k
if(!m.j()){if(k<=4){b.push(A.h(q))
return}s=A.h(q)
r=b.pop()
l+=s.length+2}else{p=m.gl();++k
for(;m.j();q=p,p=o){o=m.gl();++k
if(k>100){for(;;){if(!(l>75&&k>3))break
l-=b.pop().length+2;--k}b.push("...")
return}}r=A.h(q)
s=A.h(p)
l+=s.length+r.length+4}}if(k>b.length+2){l+=5
n="..."}else n=null
for(;;){if(!(l>80&&b.length>3))break
l-=b.pop().length+2
if(n==null){l+=5
n="..."}}if(n!=null)b.push(n)
b.push(r)
b.push(s)},
bR(a,b,c,d){var t
if(B.f===c){t=B.b.gi(a)
b=J.y(b)
return A.bW(A.F(A.F($.bB(),t),b))}if(B.f===d){t=B.b.gi(a)
b=J.y(b)
c=J.y(c)
return A.bW(A.F(A.F(A.F($.bB(),t),b),c))}t=B.b.gi(a)
b=J.y(b)
c=J.y(c)
d=J.y(d)
d=A.bW(A.F(A.F(A.F(A.F($.bB(),t),b),c),d))
return d},
e7(a){var t,s,r=$.bB()
for(t=a.length,s=0;s<a.length;a.length===t||(0,A.H)(a),++s)r=A.F(r,J.y(a[s]))
return A.bW(r)},
bI:function bI(a,b,c,d,e,f,g,h){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h},
a0:function a0(a,b,c){this.a=a
this.b=b
this.c=c},
aZ:function aZ(a){this.a=a},
c_:function c_(){},
bJ:function bJ(){},
bD:function bD(a){this.a=a},
bY:function bY(){},
a_:function a_(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
bg:function bg(a,b,c,d,e,f){var _=this
_.e=a
_.f=b
_.a=c
_.b=d
_.c=e
_.d=f},
bM:function bM(a,b,c,d,e){var _=this
_.f=a
_.a=b
_.b=c
_.c=d
_.d=e},
bl:function bl(a){this.a=a},
bZ:function bZ(a){this.a=a},
bi:function bi(a){this.a=a},
bH:function bH(a){this.a=a},
bS:function bS(){},
c1:function c1(a){this.a=a},
bL:function bL(a,b){this.a=a
this.b=b},
t:function t(){},
ay:function ay(){},
k:function k(){},
bj:function bj(a){this.a=a},
fR(a,b,c,d){var t,s=A.n([],u.s),r=B.b.n(c.a,6e7)/60
if(r>=7.5){s.push("Slept well")
t=90}else{t=80-Math.min(40,(7.5-r)*10)
if(r<6.5)s.push("Short night")}if(a>=4){t-=25
s.push(""+a+" days of training in a row")}else if(a===3){t-=15
s.push("Three days of training in a row")}else if(a===2)t-=5
else if(b>=2){t+=8
s.push("Rested for "+b+" days")}return new A.bv(s,B.b.aa(B.c.q(t),5,100))},
fq(a){var t,s,r,q,p,o,n,m,l,k=a.a,j=A.cu(k)
if(j>=22||j<5)return new A.w(B.Q,"Time to sleep",a.c?"You trained today. Muscles grow while you sleep.":"A good night does more for tomorrow than a late session.")
t=a.Q-a.z>150
s=a.y
r=s==null
q=r?null:k.ac(s)
p=a.d
o=p==null?null:k.ac(p)
k=!1
if(t)if(o!=null)if(o.a<72e8)if(!r){k=s.a
r=p.a
if(k>=r)k=k===r&&s.b<p.b
else k=!0}else k=!0
if(k)return B.c3
if(t){k=q==null
if(k&&j>=8)return new A.w(B.k,j<11?"Start with breakfast":"Eat something","Nothing logged yet today.")
if(!k&&q.a>=18e9)return new A.w(B.k,"Time to eat","Your last meal was "+B.b.n(q.a,36e8)+" hours ago.")}k=a.r
n=k==null?null:k.b
s=a.c
if(!s){if(n!=null&&n<50)return new A.w(B.P,"Go easy today",B.d.aF(k.a,". ")+". A walk or some stretching beats a hard session.")
k=a.e
if(k<3){m=3-k
if(q!=null&&q.a<27e8)k="Give your last meal an hour to settle first."
else k=m===1?"One more session and your week is done.":""+m+" more sessions to go this week."
return new A.w(B.N,"Time to train",k)}}l=a.at-a.as
if(t&&l>=25&&j>=17)return new A.w(B.k,"Get your protein in",""+l+" g to go today.")
k=a.cx
if(k>0&&a.CW<k)return new A.w(B.O,"Go for a walk",s?"Training's done. A walk helps you recover.":"Your training week is done. Steps still count.")
return B.c4},
fv(a){var t=B.a.gM(a.a.toLowerCase())
if(B.d.F(B.bT,t))return B.w
if(B.d.F(B.bU,t))return B.v
return B.u},
fy(a,b,c,d){var t,s,r,q,p,o,n,m=Math.max(120,b),l=A.n([],u.j)
for(t=a.a,s=0;s<123;++s){r=B.x[s]
q=r.c
p=!1
if(q<=m)if(q>=60)q=A.fv(r).a<=t&&!B.d.F(B.bS,B.a.gM((r.a+" "+r.b).toLowerCase()))
else q=p
else q=p
if(q)l.push(r)}B.d.aj(l,new A.ce(new A.cf(m,c>10)))
t=u.U
o=A.eh(l,0,A.dv(9,"count",u.S),t).aH(0)
if(o.length<=3)return o
l=A.cq(t)
for(n=0;n<3;++n)l.X(0,o[B.b.H(d+n*2,o.length)])
l=A.cr(l,l.$ti.c)
return l},
I:function I(a,b){this.a=a
this.b=b},
bG:function bG(a,b,c,d,e,f,g,h,i,j,k,l,m){var _=this
_.a=a
_.c=b
_.d=c
_.e=d
_.r=e
_.x=f
_.y=g
_.z=h
_.Q=i
_.as=j
_.at=k
_.CW=l
_.cx=m},
cf:function cf(a,b){this.a=a
this.b=b},
ce:function ce(a){this.a=a},
fO(a){var t,s=$.cK().A(a)
if(s==null)t=null
else{s=s.b[1]
t=s==null?null:s.toLowerCase()}A:{if("breakfast"===t||"nashta"===t){s=B.z
break A}if("lunch"===t){s=B.B
break A}if("dinner"===t){s=B.A
break A}if("snack"===t||"snacks"===t){s=B.C
break A}s=null
break A}return s},
fQ(a){var t,s,r,q,p,o,n=A.cr(B.bW,u.Y)
for(t=0;t<123;++t){s=B.x[t]
n.push(new A.bw([s.c,s.a,null,s.b]))}r=$.cK()
q=B.a.I(A.fT(A.dC(a,r," "),A.p("(\\d),(\\d{3})\\b",!0),new A.cm(),null),A.p("[,;\\n+&]+|\\s(?:and|with|aur|then|plus)\\s",!1))
r=A.n([],u.d)
for(p=q.length,t=0;t<q.length;q.length===p||(0,A.H)(q),++t){o=B.a.ag(q[t])
if(o.length!==0)r.push(A.eV(o,n))}return r},
eV(a1,a2){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b=null,a=A.p("\\s+",!0),a0=A.dC(a1.toLowerCase(),a," ")
a=B.a.I(a0,A.p("[^a-z]+",!0))
t=A.bA(a).m("S<1>")
s=A.cr(new A.S(a,new A.c8(),t),t.m("t.E"))
r=new A.cc(a0)
q=new A.cb(r.$1("h|hr|hrs|hour|hours"),r.$1("m|min|mins|minute|minutes"))
if(B.d.F(s,new A.c9())){p=A.p("(\\d+(?:\\.\\d+)?)",!0).A(a0)
o=q.$0()
if(o==null)if(p==null)o=b
else{a=p.b[1]
a.toString
a=A.b_(0,0,B.c.q(A.aS(a)*60))
o=a}if(o!=null){a=o.a
a=B.b.n(a,6e7)>=30&&B.b.n(a,36e8)<=16}else a=!1
return a?new A.aC(o,a1):new A.E(a1)}n=r.$1("kg|kgs|kilo|kilos")
if(!B.d.F(s,new A.ca()))a=n!=null&&n>=30&&s.length===1
else a=!0
if(a){if(n==null){a=A.p("\\d+(\\.\\d+)?",!0).al(a0)
m=A.cZ(a==null?"":a)}else m=n
return m!=null&&m>=25&&m<=350?new A.aE(B.c.q(m*1000),a1):new A.E(a1)}if(B.d.u(s,"water")&&!B.d.u(s,"coconut")||B.d.u(s,"pani")){l=r.$1("ml")
k=r.$1("l|litre|litres|liter|liters")
j=A.di(a0)
if(l==null)i=k==null?b:k*1000
else i=l
if(i==null){a=j==null?1:j
h=a*(B.a.u(a0,"bottle")?500:250)}else h=i
return h>=10&&h<=6000?new A.aD(B.c.q(h),a1):new A.E(a1)}for(a=s.length,g=0;g<s.length;s.length===a||(0,A.H)(s),++g){f=B.bY.t(0,s[g])
if(f==null)continue
e=r.$1("km|kms|kilometer|kilometers|kilometre|kilometres")
d=B.bX.t(0,f)
a=q.$0()
c=a==null?b:B.b.n(a.a,6e7)
if(c==null)c=e==null||d==null?b:B.c.q(e*d)
if(c==null||c<1||c>1440)return new A.E(a1)
return new A.aB(f,c,e==null?b:B.c.q(e*1000),a1)}a=A.eW(a1,a0,s,a2)
return a==null?new A.E(a1):a},
di(a){var t,s,r,q,p=A.p("(\\d+(?:\\.\\d+)?)(?!\\s*(?:g|gm|gms|grams?|ml|l)\\b)",!0).A(a)
if(p!=null){t=p.b[1]
t.toString
return A.aS(t)}for(t=a.split(" "),s=t.length,r=0;r<s;++r){q=B.y.t(0,t[r])
if(q!=null)return q}return null},
dr(a){var t,s,r,q,p,o=A.cq(u.N)
for(t=B.a.I(a.toLowerCase(),A.p("[^a-z]+",!0)),s=t.length,r=0;r<t.length;t.length===s||(0,A.H)(t),++r){q=t[r]
p=q.length
if(p!==0)o.X(0,p>3&&B.a.ad(q,"s")?B.a.D(q,0,p-1):q)}return o},
eW(a5,a6,a7,a8){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2=null,a3="No elements",a4=A.cq(u.N)
for(t=a7.length,s=0;s<a7.length;a7.length===t||(0,A.H)(a7),++s){r=a7[s]
if(!B.c5.u(0,r)&&!B.y.G(r)){q=B.bZ.t(0,r)
q=(q==null?r:q).split(" ")
p=q.length
o=0
for(;o<p;++o){n=q[o]
m=n.length
a4.X(0,m>3&&B.a.ad(n,"s")?B.a.D(n,0,m-1):n)}}}if(a4.a===0)return a2
for(t=a8.length,q=a4.$ti.m("S<1>"),l=a2,k=0,s=0;s<a8.length;a8.length===t||(0,A.H)(a8),++s){j=a8[s]
p=j.a
i=A.dr(p[1])
h=new A.S(a4,i.gM(i),q).gB(0)
if(h<a4.a)continue
g=i.e
if(g==null)A.Z(A.d2(a3))
m=g.a
g=a4.e
if(g==null)A.Z(A.d2(a3))
g=J.B(m,g.a)?0.5:0
f=A.dr(B.d.gaC(B.a.I(p[1],A.p("[(,]",!0)))).a
m=f===0?i.a:f
p=p[2]!=null?1:0
e=h/m+g+p
if(e>k){k=e
l=j}}if(l==null)return a2
d=A.p("(\\d+(?:\\.\\d+)?)\\s*(g|gm|gms|grams?|ml)\\b",!0).A(a6)
a4=A.p("(\\d+(?:\\.\\d+)?)\\s*(?:g|ml)\\b",!0)
t=l.a
c=a4.A(t[3])
if(d!=null){if(c==null)return new A.P(l,1,a5)
a4=d.b[1]
a4.toString
a4=A.aS(a4)
t=c.b[1]
t.toString
return new A.P(l,a4/A.aS(t),a5)}b=A.di(a6)
if(b==null)b=1
a=A.p("^(\\d+) (?!g\\b|ml\\b)",!0).A(t[3])
if(a!=null){a4=A.p("\\d",!0)
a4=!a4.b.test(a6)}else a4=!0
if(a4)a0=1
else{a4=a.b[1]
a4.toString
a0=A.aS(a4)}a1=b/a0
if(a1<=0||a1>30)return a2
return new A.P(l,a1,a5)},
C:function C(){},
P:function P(a,b,c){this.b=a
this.c=b
this.a=c},
aD:function aD(a,b){this.b=a
this.a=b},
aE:function aE(a,b){this.b=a
this.a=b},
aC:function aC(a,b){this.b=a
this.a=b},
aB:function aB(a,b,c,d){var _=this
_.b=a
_.c=b
_.d=c
_.a=d},
E:function E(a){this.a=a},
cm:function cm(){},
c8:function c8(){},
cc:function cc(a){this.a=a},
cb:function cb(a,b){this.a=a
this.b=b},
c9:function c9(){},
ca:function ca(){},
a:function a(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.f=e},
e6(a){var t=A.cu(a)
if(t>=4&&t<11)return B.z
if(t>=11&&t<16)return B.B
if(t>=18&&t<23)return B.A
return B.C},
a5:function a5(a,b,c){this.c=a
this.a=b
this.b=c},
a1:function a1(a,b){this.a=a
this.b=b},
r:function r(a,b,c){this.c=a
this.a=b
this.b=c},
dD(a){return v.mangledGlobalNames[a]},
fX(a){throw A.o(new A.bO("Field '"+a+"' has been assigned during initialization."),new Error())},
dl(a){var t
if(typeof a=="function")throw A.c(A.bC("Attempting to rewrap a JS function."))
t=function(b,c){return function(d){return b(c,d,arguments.length)}}(A.eS,a)
t[$.cJ()]=a
return t},
eS(a,b,c){if(c>=1)return a.$1(b)
return a.$0()},
fj(a){var t,s=a.b.a[3],r=a.c
if(r===1)return s
t=B.a.ak(s,"1 ")?B.a.C(s,2):s
return B.a.ae(B.c.af(r,2),A.p("\\.?0+$",!0),"")+" \xd7 "+t},
fi(a){var t,s
A:{if(a instanceof A.P){t=a.b.a
t={kind:"food",name:t[1],detail:A.fj(a),amount:B.c.q(t[0]*a.c),unit:"kcal"}
break A}if(a instanceof A.aD){t={kind:"water",name:"Water",detail:"",amount:a.b,unit:"ml"}
break A}if(a instanceof A.aE){t={kind:"weight",name:"Weight",detail:"",amount:a.b/1000,unit:"kg"}
break A}if(a instanceof A.aC){t={kind:"sleep",name:"Sleep",detail:"last night",amount:B.b.n(a.b.a,6e7),unit:"min"}
break A}if(a instanceof A.aB){s=a.d
t=s==null?"":B.a.ae(B.c.af(s/1000,2),A.p("\\.?0+$",!0),"")+" km"
t={kind:"activity",name:a.b.c,detail:t,amount:a.c,unit:"min"}
break A}if(a instanceof A.E){t={kind:"unknown",name:a.a,detail:"",amount:0,unit:""}
break A}t=null}return t},
fg(a){var t,s,r,q,p=A.fO(a)
if(p==null)p=A.e6(new A.a0(Date.now(),0,!1))
t=A.n([],u.O)
for(s=A.fQ(a),r=s.length,q=0;q<s.length;s.length===r||(0,A.H)(s),++q)t.push(A.fi(s[q]))
return{meal:p.c.toLowerCase(),rows:t}},
eT(a){var t,s,r,q=null,p=A.dS(2026,1,1,a.hour),o=p.a5(0-A.b_(0,0,B.c.q(a.lastMeal*60)).a),n=B.c.aa((a.hour-6)/16,0,1),m=A.fR(1,1,A.b_(0,0,B.c.q(a.slept*60)),q),l=B.c.q(2200*(1-n*0.85)),k=B.c.q(120*(1-n*0.8)),j=a.trained,i=a.trained?p.a5(-36e8):q,h=a.trained?3:2,g=A.ct(o)===A.ct(p)?o:q,f=A.fq(new A.bG(p,j,i,h,m,!0,g,2200-l,2200,120-k,120,6200,8000))
j=m==null
i=j?q:m.b
if(i==null)i=0
j=j?q:m.b
if(j==null)j=0
if(j>=75)j="Ready to go hard"
else j=j>=50?"Good for a steady session":"Take it easy"
h=A.n([],u.O)
for(g=A.fy(B.bV[a.diet],l,k,a.hour),t=g.length,s=0;s<g.length;g.length===t||(0,A.H)(g),++s){r=g[s]
h.push({name:r.a,serving:r.b,kcal:r.c,protein:r.d})}return{move:f.a.b,title:f.b,why:f.c,ready:i,readyWord:j,ideas:h}},
fM(){return v.G.fitns={log:A.dl(A.fK()),coach:A.dl(A.fJ())}}},B={}
var w=[A,J,B]
var $={}
A.cp.prototype={}
J.b1.prototype={
v(a,b){return a===b},
gi(a){return A.aA(a)},
h(a){return"Instance of '"+A.bf(a)+"'"},
gk(a){return A.W(A.cz(this))}}
J.b3.prototype={
h(a){return String(a)},
gi(a){return a?519018:218159},
gk(a){return A.W(u.y)},
$id:1}
J.al.prototype={
v(a,b){return null==b},
h(a){return"null"},
gi(a){return 0},
$id:1}
J.an.prototype={$ie:1}
J.L.prototype={
gi(a){return 0},
h(a){return String(a)}}
J.be.prototype={}
J.R.prototype={}
J.K.prototype={
h(a){var t=a[$.dF()]
if(t==null)t=a[$.cJ()]
if(t==null)return this.am(a)
return"JavaScript function for "+J.aU(t)}}
J.am.prototype={
gi(a){return 0},
h(a){return String(a)}}
J.ao.prototype={
gi(a){return 0},
h(a){return String(a)}}
J.j.prototype={
aF(a,b){var t,s=A.cX(a.length,"",!1,u.N)
for(t=0;t<a.length;++t)s[t]=A.h(a[t])
return s.join(b)},
E(a,b){return a[b]},
gaC(a){if(a.length>0)return a[0]
throw A.c(A.e_())},
F(a,b){var t,s=a.length
for(t=0;t<s;++t){if(b.$1(a[t]))return!0
if(a.length!==s)throw A.c(A.af(a))}return!1},
aj(a,b){var t,s,r,q,p
a.$flags&2&&A.fY(a,"sort")
t=a.length
if(t<2)return
if(t===2){s=a[0]
r=a[1]
if(b.$2(s,r)>0){a[0]=r
a[1]=s}return}q=0
if(A.bA(a).c.b(null))for(p=0;p<a.length;++p)if(a[p]===void 0){a[p]=null;++q}a.sort(A.fs(b,2))
if(q>0)this.az(a,q)},
az(a,b){var t,s=a.length
for(;t=s-1,s>0;s=t)if(a[t]===null){a[t]=void 0;--b
if(b===0)break}},
u(a,b){var t
for(t=0;t<a.length;++t)if(J.B(a[t],b))return!0
return!1},
h(a){return A.co(a,"[","]")},
gp(a){return new J.aV(a,a.length,A.bA(a).m("aV<1>"))},
gi(a){return A.aA(a)},
$if:1}
J.b2.prototype={
aI(a){var t,s,r
if(!Array.isArray(a))return null
t=a.$flags|0
if((t&4)!==0)s="const, "
else if((t&2)!==0)s="unmodifiable, "
else s=(t&1)!==0?"fixed, ":""
r="Instance of '"+A.bf(a)+"'"
if(s==="")return r
return r+" ("+s+"length: "+a.length+")"}}
J.bN.prototype={}
J.aV.prototype={
gl(){var t=this.d
return t==null?this.$ti.c.a(t):t},
j(){var t,s=this,r=s.a,q=r.length
if(s.b!==q)throw A.c(A.H(r))
t=s.c
if(t>=q){s.d=null
return!1}s.d=r[t]
s.c=t+1
return!0}}
J.a2.prototype={
L(a,b){var t
if(a<b)return-1
else if(a>b)return 1
else if(a===b){if(a===0){t=this.gP(b)
if(this.gP(a)===t)return 0
if(this.gP(a))return-1
return 1}return 0}else if(isNaN(a)){if(isNaN(b))return 0
return 1}else return-1},
gP(a){return a===0?1/a<0:a<0},
q(a){if(a>0){if(a!==1/0)return Math.round(a)}else if(a>-1/0)return 0-Math.round(0-a)
throw A.c(A.d5(""+a+".round()"))},
aa(a,b,c){if(B.b.L(b,c)>0)throw A.c(A.fp(b))
if(this.L(a,b)<0)return b
if(this.L(a,c)>0)return c
return a},
af(a,b){var t
if(b>20)throw A.c(A.M(b,0,20,"fractionDigits",null))
t=a.toFixed(b)
if(a===0&&this.gP(a))return"-"+t
return t},
h(a){if(a===0&&1/a<0)return"-0.0"
else return""+a},
gi(a){var t,s,r,q,p=a|0
if(a===p)return p&536870911
t=Math.abs(a)
s=Math.log(t)/0.6931471805599453|0
r=Math.pow(2,s)
q=t<1?t/r:r/t
return((q*9007199254740992|0)+(q*3542243181176521|0))*599197+s*1259&536870911},
H(a,b){var t=a%b
if(t===0)return 0
if(t>0)return t
return t+b},
n(a,b){return(a|0)===a?a/b|0:this.aB(a,b)},
aB(a,b){var t=a/b
if(t>=-2147483648&&t<=2147483647)return t|0
if(t>0){if(t!==1/0)return Math.floor(t)}else if(t>-1/0)return Math.ceil(t)
throw A.c(A.d5("Result of truncating division is "+A.h(t)+": "+A.h(a)+" ~/ "+b))},
gk(a){return A.W(u.H)},
$im:1}
J.ak.prototype={
gk(a){return A.W(u.S)},
$id:1,
$ib:1}
J.b4.prototype={
gk(a){return A.W(u.i)},
$id:1}
J.D.prototype={
Z(a,b,c){var t=b.length
if(c>t)throw A.c(A.M(c,0,t,null,null))
return new A.bx(b,a,c)},
Y(a,b){return this.Z(a,b,0)},
ad(a,b){var t=b.length,s=a.length
if(t>s)return!1
return b===this.C(a,s-t)},
ae(a,b,c){return A.fV(a,b,c,0)},
I(a,b){var t
if(typeof b=="string")return A.n(a.split(b),u.s)
else{if(b instanceof A.a3){t=b.e
t=!(t==null?b.e=b.ap():t)}else t=!1
if(t)return A.n(a.split(b.b),u.s)
else return this.ar(a,b)}},
ar(a,b){var t,s,r,q,p,o,n=A.n([],u.s)
for(t=J.cL(b,a),t=t.gp(t),s=0,r=1;t.j();){q=t.gl()
p=q.ga2()
o=q.gN()
r=o-p
if(r===0&&s===p)continue
n.push(this.D(a,s,p))
s=o}if(s<a.length||r>0)n.push(this.C(a,s))
return n},
ak(a,b){var t=b.length
if(t>a.length)return!1
return b===a.substring(0,t)},
D(a,b,c){return a.substring(b,A.ef(b,c,a.length))},
C(a,b){return this.D(a,b,null)},
ag(a){var t,s,r,q=a.trim(),p=q.length
if(p===0)return q
if(q.charCodeAt(0)===133){t=J.e3(q,1)
if(t===p)return""}else t=0
s=p-1
r=q.charCodeAt(s)===133?J.e4(q,s):p
if(t===0&&r===p)return q
return q.substring(t,r)},
ai(a,b){var t,s
if(0>=b)return""
if(b===1||a.length===0)return a
if(b!==b>>>0)throw A.c(B.M)
for(t=a,s="";;){if((b&1)===1)s=t+s
b=b>>>1
if(b===0)break
t+=t}return s},
aG(a,b,c){var t=b-a.length
if(t<=0)return a
return this.ai(c,t)+a},
ab(a,b,c){var t=a.length
if(c>t)throw A.c(A.M(c,0,t,null,null))
return A.fS(a,b,c)},
u(a,b){return this.ab(a,b,0)},
h(a){return a},
gi(a){var t,s,r
for(t=a.length,s=0,r=0;r<t;++r){s=s+a.charCodeAt(r)&536870911
s=s+((s&524287)<<10)&536870911
s^=s>>6}s=s+((s&67108863)<<3)&536870911
s^=s>>11
return s+((s&16383)<<15)&536870911},
gk(a){return A.W(u.N)},
$id:1,
$iaz:1,
$iq:1}
A.bO.prototype={
h(a){return"LateInitializationError: "+this.a}}
A.bU.prototype={}
A.ai.prototype={}
A.ar.prototype={
gp(a){return new A.a4(this,this.gB(0),this.$ti.m("a4<1>"))}}
A.aG.prototype={
gau(){var t=this.a.length,s=this.c
if(s>t)return t
return s},
gaA(){var t=this.a.length,s=this.b
if(s>t)return t
return s},
gB(a){var t,s=this.a.length,r=this.b
if(r>=s)return 0
t=this.c
if(t>=s)return s-r
return t-r},
E(a,b){var t=this,s=t.gaA()+b,r=t.gau()
if(s>=r)throw A.c(A.dW(b,t.gB(0),t,"index"))
return J.dI(t.a,s)},
aH(a){var t,s,r,q,p=this,o=p.b,n=p.a,m=n.length,l=p.c
if(l<m)m=l
t=m-o
if(t<=0){n=J.cU(0,p.$ti.c)
return n}s=J.cD(n)
r=A.cX(t,s.E(n,o),!0,p.$ti.c)
for(q=1;q<t;++q){r[q]=s.E(n,o+q)
if(n.length<m)throw A.c(A.af(p))}return r}}
A.a4.prototype={
gl(){var t=this.d
return t==null?this.$ti.c.a(t):t},
j(){var t,s=this,r=s.a,q=J.fz(r),p=q.gB(r)
if(s.b!==p)throw A.c(A.af(r))
t=s.c
if(t>=p){s.d=null
return!1}s.d=q.E(r,t);++s.c
return!0}}
A.S.prototype={
gp(a){return new A.bm(J.cn(this.a),this.b)}}
A.bm.prototype={
j(){var t,s
for(t=this.a,s=this.b;t.j();)if(s.$1(t.gl()))return!0
return!1},
gl(){return this.a.gl()}}
A.aj.prototype={}
A.bv.prototype={$r:"+reasons,score(1,2)",$s:1}
A.w.prototype={$r:"+move,title,why(1,2,3)",$s:2}
A.bw.prototype={$r:"+kcal,name,savedId,serving(1,2,3,4)",$s:3}
A.aX.prototype={
h(a){return A.cs(this)}}
A.J.prototype={
G(a){if(typeof a!="string")return!1
if("__proto__"===a)return!1
return this.a.hasOwnProperty(a)},
t(a,b){if(!this.G(b))return null
return this.b[this.a[b]]},
O(a,b){var t,s,r,q=this,p=q.$keys
if(p==null){p=Object.keys(q.a)
q.$keys=p}p=p
t=q.b
for(s=p.length,r=0;r<s;++r)b.$2(p[r],t[r])}}
A.bq.prototype={
gl(){var t=this.d
return t==null?this.$ti.c.a(t):t},
j(){var t=this,s=t.c
if(s>=t.b){t.d=null
return!1}t.d=t.a[s]
t.c=s+1
return!0}}
A.b0.prototype={
U(){var t=this,s=t.$map
if(s==null){s=new A.ap(t.$ti.m("ap<1,2>"))
A.fx(t.a,s)
t.$map=s}return s},
G(a){return this.U().G(a)},
t(a,b){return this.U().t(0,b)},
O(a,b){this.U().O(0,b)}}
A.ag.prototype={}
A.ah.prototype={
gp(a){var t,s=this,r=s.$keys
if(r==null){r=Object.keys(s.a)
s.$keys=r}t=r
return new A.bq(t,t.length,s.$ti.m("bq<1>"))},
u(a,b){if("__proto__"===b)return!1
return this.a.hasOwnProperty(b)}}
A.aF.prototype={}
A.O.prototype={
h(a){var t=this.constructor,s=t==null?null:t.name
return"Closure '"+A.dE(s==null?"unknown":s)+"'"},
gaJ(){return this},
$C:"$1",
$R:1,
$D:null}
A.bE.prototype={$C:"$0",$R:0}
A.bF.prototype={$C:"$2",$R:2}
A.bX.prototype={}
A.bV.prototype={
h(a){var t=this.$static_name
if(t==null)return"Closure of unknown static method"
return"Closure '"+A.dE(t)+"'"}}
A.ae.prototype={
v(a,b){if(b==null)return!1
if(this===b)return!0
if(!(b instanceof A.ae))return!1
return this.$_target===b.$_target&&this.a===b.a},
gi(a){return(A.cI(this.a)^A.aA(this.$_target))>>>0},
h(a){return"Closure '"+this.$_name+"' of "+("Instance of '"+A.bf(this.a)+"'")}}
A.bT.prototype={
h(a){return"RuntimeError: "+this.a}}
A.aq.prototype={
G(a){var t=this.b
if(t==null)return!1
return t[a]!=null},
t(a,b){var t,s,r,q,p=null
if(typeof b=="string"){t=this.b
if(t==null)return p
s=t[b]
r=s==null?p:s.b
return r}else if(typeof b=="number"&&(b&0x3fffffff)===b){q=this.c
if(q==null)return p
s=q[b]
r=s==null?p:s.b
return r}else return this.aD(b)},
aD(a){var t,s,r=this.d
if(r==null)return null
t=this.aw(r,a)
s=this.a0(t,a)
if(s<0)return null
return t[s].b},
ah(a,b,c){var t,s,r,q,p,o,n=this
if(typeof b=="string"){t=n.b
n.a3(t==null?n.b=n.V():t,b,c)}else if(typeof b=="number"&&(b&0x3fffffff)===b){s=n.c
n.a3(s==null?n.c=n.V():s,b,c)}else{r=n.d
if(r==null)r=n.d=n.V()
q=n.a_(b)
p=r[q]
if(p==null)r[q]=[n.R(b,c)]
else{o=n.a0(p,b)
if(o>=0)p[o].b=c
else p.push(n.R(b,c))}}},
O(a,b){var t=this,s=t.e,r=t.r
while(s!=null){b.$2(s.a,s.b)
if(r!==t.r)throw A.c(A.af(t))
s=s.c}},
a3(a,b,c){var t=a[b]
if(t==null)a[b]=this.R(b,c)
else t.b=c},
R(a,b){var t=this,s=new A.bP(a,b)
if(t.e==null)t.e=t.f=s
else t.f=t.f.c=s;++t.a
t.r=t.r+1&1073741823
return s},
a_(a){return J.y(a)&1073741823},
aw(a,b){return a[this.a_(b)]},
a0(a,b){var t,s
if(a==null)return-1
t=a.length
for(s=0;s<t;++s)if(J.B(a[s].a,b))return s
return-1},
h(a){return A.cs(this)},
V(){var t=Object.create(null)
t["<non-identifier-key>"]=t
delete t["<non-identifier-key>"]
return t}}
A.bP.prototype={}
A.ap.prototype={
a_(a){return A.fr(a)&1073741823},
a0(a,b){var t,s
if(a==null)return-1
t=a.length
for(s=0;s<t;++s)if(J.B(a[s].a,b))return s
return-1}}
A.ch.prototype={
$1(a){return this.a(a)}}
A.ci.prototype={
$2(a,b){return this.a(a,b)}}
A.cj.prototype={
$1(a){return this.a(a)}}
A.aa.prototype={
h(a){return this.a9(!1)},
a9(a){var t,s,r,q,p,o=this.av(),n=this.K(),m=(a?"Record ":"")+"("
for(t=o.length,s="",r=0;r<t;++r,s=", "){m+=s
q=o[r]
if(typeof q=="string")m=m+q+": "
p=n[r]
m=a?m+A.d_(p):m+A.h(p)}m+=")"
return m.charCodeAt(0)==0?m:m},
av(){var t,s=this.$s
while($.c4.length<=s)$.c4.push(null)
t=$.c4[s]
if(t==null){t=this.ao()
$.c4[s]=t}return t},
ao(){var t,s,r,q=this.$r,p=q.indexOf("("),o=q.substring(1,p),n=q.substring(p),m=n==="()"?0:n.replace(/[^,]/g,"").length+1,l=A.n(new Array(m),u.f)
for(t=0;t<m;++t)l[t]=t
if(o!==""){s=o.split(",")
t=s.length
for(r=m;t>0;){--r;--t
l[r]=s[t]}}l=A.e5(l,!1,u.K)
l.$flags=3
return l}}
A.bs.prototype={
K(){return[this.a,this.b]},
v(a,b){if(b==null)return!1
return b instanceof A.bs&&this.$s===b.$s&&J.B(this.a,b.a)&&J.B(this.b,b.b)},
gi(a){return A.bR(this.$s,this.a,this.b,B.f)}}
A.bt.prototype={
K(){return[this.a,this.b,this.c]},
v(a,b){var t=this
if(b==null)return!1
return b instanceof A.bt&&t.$s===b.$s&&J.B(t.a,b.a)&&J.B(t.b,b.b)&&J.B(t.c,b.c)},
gi(a){var t=this
return A.bR(t.$s,t.a,t.b,t.c)}}
A.bu.prototype={
K(){return this.a},
v(a,b){if(b==null)return!1
return b instanceof A.bu&&this.$s===b.$s&&A.eu(this.a,b.a)},
gi(a){return A.bR(this.$s,A.e7(this.a),B.f,B.f)}}
A.a3.prototype={
h(a){return"RegExp/"+this.a+"/"+this.b.flags},
ga8(){var t=this,s=t.c
if(s!=null)return s
s=t.b
return t.c=A.cW(t.a,s.multiline,!s.ignoreCase,s.unicode,s.dotAll,"g")},
ap(){var t,s=this.a
if(!B.a.u(s,"("))return!1
t=this.b.unicode?"u":""
return new RegExp("(?:)|"+s,t).exec("").length>1},
A(a){var t=this.b.exec(a)
if(t==null)return null
return new A.aH(t)},
al(a){var t=this.A(a)
if(t!=null)return t.b[0]
return null},
Z(a,b,c){var t=b.length
if(c>t)throw A.c(A.M(c,0,t,null,null))
return new A.bn(this,b,c)},
Y(a,b){return this.Z(0,b,0)},
a6(a,b){var t,s=this.ga8()
s.lastIndex=b
t=s.exec(a)
if(t==null)return null
return new A.aH(t)},
$iaz:1}
A.aH.prototype={
ga2(){return this.b.index},
gN(){var t=this.b
return t.index+t[0].length},
t(a,b){return this.b[b]},
$iat:1,
$ibh:1}
A.bn.prototype={
gp(a){return new A.bo(this.a,this.b,this.c)}}
A.bo.prototype={
gl(){var t=this.d
return t==null?u.F.a(t):t},
j(){var t,s,r,q,p,o,n=this,m=n.b
if(m==null)return!1
t=n.c
s=m.length
if(t<=s){r=n.a
q=r.a6(m,t)
if(q!=null){n.d=q
p=q.gN()
if(q.b.index===p){t=!1
if(r.b.unicode){r=n.c
o=r+1
if(o<s){s=m.charCodeAt(r)
if(s>=55296&&s<=56319){t=m.charCodeAt(o)
t=t>=56320&&t<=57343}}}p=(t?p+1:p)+1}n.c=p
return!0}}n.b=n.d=null
return!1}}
A.bk.prototype={
gN(){return this.a+this.c.length},
t(a,b){if(b!==0)throw A.c(A.ee(b,null))
return this.c},
$iat:1,
ga2(){return this.a}}
A.bx.prototype={
gp(a){return new A.c5(this.a,this.b,this.c)}}
A.c5.prototype={
j(){var t,s,r=this,q=r.c,p=r.b,o=p.length,n=r.a,m=n.length
if(q+o>m){r.d=null
return!1}t=n.indexOf(p,q)
if(t<0){r.c=m+1
r.d=null
return!1}s=t+o
r.d=new A.bk(t,p)
r.c=s===r.c?s+1:s
return!0},
gl(){var t=this.d
t.toString
return t}}
A.a6.prototype={
gk(a){return B.c6},
$id:1}
A.aw.prototype={}
A.b5.prototype={
gk(a){return B.c7},
$id:1}
A.a7.prototype={
gB(a){return a.length},
$iu:1}
A.au.prototype={$if:1}
A.av.prototype={$if:1}
A.b6.prototype={
gk(a){return B.c8},
$id:1}
A.b7.prototype={
gk(a){return B.c9},
$id:1}
A.b8.prototype={
gk(a){return B.ca},
$id:1}
A.b9.prototype={
gk(a){return B.cb},
$id:1}
A.ba.prototype={
gk(a){return B.cc},
$id:1}
A.bb.prototype={
gk(a){return B.ce},
$id:1}
A.bc.prototype={
gk(a){return B.cf},
$id:1}
A.ax.prototype={
gk(a){return B.cg},
gB(a){return a.length},
$id:1}
A.bd.prototype={
gk(a){return B.ch},
gB(a){return a.length},
$id:1}
A.aI.prototype={}
A.aJ.prototype={}
A.aK.prototype={}
A.aL.prototype={}
A.z.prototype={
m(a){return A.aQ(v.typeUniverse,this,a)},
aK(a){return A.df(v.typeUniverse,this,a)}}
A.bp.prototype={}
A.by.prototype={
h(a){return A.v(this.a,null)}}
A.c0.prototype={
h(a){return this.a}}
A.bz.prototype={}
A.a9.prototype={
gp(a){var t=this,s=new A.br(t,t.r,t.$ti.m("br<1>"))
s.c=t.e
return s},
u(a,b){var t,s
if(typeof b=="string"&&b!=="__proto__"){t=this.b
if(t==null)return!1
return t[b]!=null}else if(typeof b=="number"&&(b&1073741823)===b){s=this.c
if(s==null)return!1
return s[b]!=null}else return this.aq(b)},
aq(a){var t=this.d
if(t==null)return!1
return this.a7(t[J.y(a)&1073741823],a)>=0},
X(a,b){var t,s,r=this
if(typeof b=="string"&&b!=="__proto__"){t=r.b
return r.a4(t==null?r.b=A.cw():t,b)}else if(typeof b=="number"&&(b&1073741823)===b){s=r.c
return r.a4(s==null?r.c=A.cw():s,b)}else return r.an(b)},
an(a){var t,s,r=this,q=r.d
if(q==null)q=r.d=A.cw()
t=J.y(a)&1073741823
s=q[t]
if(s==null)q[t]=[r.W(a)]
else{if(r.a7(s,a)>=0)return!1
s.push(r.W(a))}return!0},
a4(a,b){if(a[b]!=null)return!1
a[b]=this.W(b)
return!0},
W(a){var t=this,s=new A.c3(a)
if(t.e==null)t.e=t.f=s
else t.f=t.f.b=s;++t.a
t.r=t.r+1&1073741823
return s},
a7(a,b){var t,s
if(a==null)return-1
t=a.length
for(s=0;s<t;++s)if(J.B(a[s].a,b))return s
return-1}}
A.c3.prototype={}
A.br.prototype={
gl(){var t=this.d
return t==null?this.$ti.c.a(t):t},
j(){var t=this,s=t.c,r=t.a
if(t.b!==r.r)throw A.c(A.af(r))
else if(s==null){t.d=null
return!1}else{t.d=s.a
t.c=s.b
return!0}}}
A.i.prototype={
gp(a){return new A.a4(a,a.length,A.aT(a).m("a4<i.E>"))},
E(a,b){return a[b]},
h(a){return A.co(a,"[","]")}}
A.as.prototype={
h(a){return A.cs(this)}}
A.bQ.prototype={
$2(a,b){var t,s=this.a
if(!s.a)this.b.a+=", "
s.a=!1
s=this.b
t=A.h(a)
s.a=(s.a+=t)+": "
t=A.h(b)
s.a+=t}}
A.Q.prototype={
h(a){return A.co(this,"{","}")}}
A.aM.prototype={}
A.bI.prototype={
$0(){var t=this
return A.Z(A.bC("("+t.a+", "+t.b+", "+t.c+", "+t.d+", "+t.e+", "+t.f+", "+t.r+", "+t.w+")"))}}
A.a0.prototype={
a5(a){var t=1000,s=B.b.H(a,t),r=B.b.n(a-s,t),q=this.b+s,p=B.b.H(q,t),o=this.a+B.b.n(q-p,t)+r
if(o<-864e13||o>864e13)A.Z(A.M(o,-864e13,864e13,"millisecondsSinceEpoch",null))
if(o===864e13&&p!==0)A.Z(A.dK(p,"microsecond","Time including microseconds is outside valid range"))
A.dv(!1,"isUtc",u.y)
return new A.a0(o,p,!1)},
ac(a){return A.b_(this.b-a.b,this.a-a.a,0)},
v(a,b){var t
if(b==null)return!1
t=!1
if(b instanceof A.a0)if(this.a===b.a)t=this.b===b.b
return t},
gi(a){return A.bR(this.a,this.b,B.f,B.f)},
h(a){var t=this,s=A.dT(A.ec(t)),r=A.aY(A.ea(t)),q=A.aY(A.ct(t)),p=A.aY(A.cu(t)),o=A.aY(A.e9(t)),n=A.aY(A.eb(t)),m=A.cR(A.e8(t)),l=t.b,k=l===0?"":A.cR(l)
return s+"-"+r+"-"+q+" "+p+":"+o+":"+n+"."+m+k}}
A.aZ.prototype={
v(a,b){if(b==null)return!1
return b instanceof A.aZ&&this.a===b.a},
gi(a){return B.b.gi(this.a)},
h(a){var t,s,r,q,p,o=this.a,n=B.b.n(o,36e8),m=o%36e8
if(o<0){n=0-n
o=0-m
t="-"}else{o=m
t=""}s=B.b.n(o,6e7)
o%=6e7
r=s<10?"0":""
q=B.b.n(o,1e6)
p=q<10?"0":""
return t+n+":"+r+s+":"+p+q+"."+B.a.aG(B.b.h(o%1e6),6,"0")}}
A.c_.prototype={
h(a){return this.J()}}
A.bJ.prototype={}
A.bD.prototype={
h(a){var t=this.a
if(t!=null)return"Assertion failed: "+A.bK(t)
return"Assertion failed"}}
A.bY.prototype={}
A.a_.prototype={
gT(){return"Invalid argument"+(!this.a?"(s)":"")},
gS(){return""},
h(a){var t=this,s=t.c,r=s==null?"":" ("+s+")",q=t.d,p=q==null?"":": "+q,o=t.gT()+r+p
if(!t.a)return o
return o+t.gS()+": "+A.bK(t.ga1())},
ga1(){return this.b}}
A.bg.prototype={
ga1(){return this.b},
gT(){return"RangeError"},
gS(){var t,s=this.e,r=this.f
if(s==null)t=r!=null?": Not less than or equal to "+A.h(r):""
else if(r==null)t=": Not greater than or equal to "+A.h(s)
else if(r>s)t=": Not in inclusive range "+A.h(s)+".."+A.h(r)
else t=r<s?": Valid value range is empty":": Only valid value is "+A.h(s)
return t}}
A.bM.prototype={
ga1(){return this.b},
gT(){return"RangeError"},
gS(){if(this.b<0)return": index must not be negative"
var t=this.f
if(t===0)return": no indices are valid"
return": index should be less than "+t}}
A.bl.prototype={
h(a){return"Unsupported operation: "+this.a}}
A.bZ.prototype={
h(a){return"UnimplementedError: "+this.a}}
A.bi.prototype={
h(a){return"Bad state: "+this.a}}
A.bH.prototype={
h(a){var t=this.a
if(t==null)return"Concurrent modification during iteration."
return"Concurrent modification during iteration: "+A.bK(t)+"."}}
A.bS.prototype={
h(a){return"Out of Memory"}}
A.c1.prototype={
h(a){return"Exception: "+this.a}}
A.bL.prototype={
h(a){var t=this.a,s=""!==t?"FormatException: "+t:"FormatException",r=this.b
if(r.length>78)r=B.a.D(r,0,75)+"..."
return s+"\n"+r}}
A.t.prototype={
gB(a){var t,s=this.gp(this)
for(t=0;s.j();)++t
return t},
gaE(a){return!this.gp(this).j()},
h(a){return A.e0(this,"(",")")}}
A.ay.prototype={
gi(a){return A.k.prototype.gi.call(this,0)},
h(a){return"null"}}
A.k.prototype={$ik:1,
v(a,b){return this===b},
gi(a){return A.aA(this)},
h(a){return"Instance of '"+A.bf(this)+"'"},
gk(a){return A.fC(this)},
toString(){return this.h(this)}}
A.bj.prototype={
h(a){var t=this.a
return t.charCodeAt(0)==0?t:t}}
A.I.prototype={
J(){return"CoachMove."+this.b}}
A.bG.prototype={}
A.cf.prototype={
$1(a){var t=a.c,s=Math.max(t,1),r=Math.min(t,Math.min(this.a,400))
t=this.b?a.d*4/s*1.6:0.4-a.f*9/t
return t+r/400}}
A.ce.prototype={
$2(a,b){var t=this.a
return J.dH(t.$1(b),t.$1(a))}}
A.C.prototype={}
A.P.prototype={}
A.aD.prototype={}
A.aE.prototype={}
A.aC.prototype={}
A.aB.prototype={}
A.E.prototype={}
A.cm.prototype={
$1(a){return A.h(a.t(0,1))+A.h(a.t(0,2))}}
A.c8.prototype={
$1(a){return a.length!==0}}
A.cc.prototype={
$1(a){var t,s=A.p("(\\d+(?:\\.\\d+)?)\\s*(?:"+a+")\\b",!0).A(this.a)
if(s==null)t=null
else{t=s.b[1]
t.toString
t=A.aS(t)}return t}}
A.cb.prototype={
$0(){var t=this.a,s=t==null
if(s&&this.b==null)t=null
else{if(s)t=0
s=this.b
if(s==null)s=0
s=A.b_(0,0,B.c.q(t*60+s))
t=s}return t}}
A.c9.prototype={
$1(a){return a==="slept"||a==="sleep"}}
A.ca.prototype={
$1(a){return a==="weight"||a==="weigh"||a==="weighed"}}
A.a.prototype={}
A.a5.prototype={
J(){return"Meal."+this.b}}
A.a1.prototype={
J(){return"DietType."+this.b}}
A.r.prototype={
J(){return"ActivityKind."+this.b}};(function aliases(){var t=J.L.prototype
t.am=t.h})();(function installTearOffs(){var t=hunkHelpers.installInstanceTearOff,s=hunkHelpers._instance_1i,r=hunkHelpers._static_1
t(J.D.prototype,"gM",1,1,null,["$2","$1"],["ab","u"],0,0,0)
s(A.a9.prototype,"gM","u",1)
r(A,"fK","fg",2)
r(A,"fJ","eT",3)})();(function inheritance(){var t=hunkHelpers.mixin,s=hunkHelpers.inherit,r=hunkHelpers.inheritMany
s(A.k,null)
r(A.k,[A.cp,J.b1,A.aF,J.aV,A.bJ,A.bU,A.t,A.a4,A.bm,A.aj,A.aa,A.aX,A.bq,A.Q,A.O,A.as,A.bP,A.a3,A.aH,A.bo,A.bk,A.c5,A.z,A.bp,A.by,A.c3,A.br,A.i,A.a0,A.aZ,A.c_,A.bS,A.c1,A.bL,A.ay,A.bj,A.bG,A.C,A.a])
r(J.b1,[J.b3,J.al,J.an,J.am,J.ao,J.a2,J.D])
r(J.an,[J.L,J.j,A.a6,A.aw])
r(J.L,[J.be,J.R,J.K])
s(J.b2,A.aF)
s(J.bN,J.j)
r(J.a2,[J.ak,J.b4])
r(A.bJ,[A.bO,A.bT,A.c0,A.bD,A.bY,A.a_,A.bl,A.bZ,A.bi,A.bH])
r(A.t,[A.ai,A.S,A.bn,A.bx])
s(A.ar,A.ai)
s(A.aG,A.ar)
r(A.aa,[A.bs,A.bt,A.bu])
s(A.bv,A.bs)
s(A.w,A.bt)
s(A.bw,A.bu)
r(A.aX,[A.J,A.b0])
r(A.Q,[A.ag,A.aM])
s(A.ah,A.ag)
r(A.O,[A.bE,A.bF,A.bX,A.ch,A.cj,A.cf,A.cm,A.c8,A.cc,A.c9,A.ca])
r(A.bX,[A.bV,A.ae])
s(A.aq,A.as)
s(A.ap,A.aq)
r(A.bF,[A.ci,A.bQ,A.ce])
r(A.aw,[A.b5,A.a7])
r(A.a7,[A.aI,A.aK])
s(A.aJ,A.aI)
s(A.au,A.aJ)
s(A.aL,A.aK)
s(A.av,A.aL)
r(A.au,[A.b6,A.b7])
r(A.av,[A.b8,A.b9,A.ba,A.bb,A.bc,A.ax,A.bd])
s(A.bz,A.c0)
s(A.a9,A.aM)
r(A.bE,[A.bI,A.cb])
r(A.a_,[A.bg,A.bM])
r(A.c_,[A.I,A.a5,A.a1,A.r])
r(A.C,[A.P,A.aD,A.aE,A.aC,A.aB,A.E])
t(A.aI,A.i)
t(A.aJ,A.aj)
t(A.aK,A.i)
t(A.aL,A.aj)})()
var v={G:typeof self!="undefined"?self:globalThis,typeUniverse:{eC:new Map(),tR:{},eT:{},tPV:{},sEA:[]},mangledGlobalNames:{b:"int",m:"double",dz:"num",q:"String",aR:"bool",ay:"Null",f:"List",k:"Object",h4:"Map",e:"JSObject"},mangledNames:{},types:["aR(az[b])","aR(k?)","e(q)","e(e)"],interceptorsByTag:null,leafTags:null,arrayRti:Symbol("$ti"),rttc:{"2;reasons,score":(a,b)=>c=>c instanceof A.bv&&a.b(c.a)&&b.b(c.b),"3;move,title,why":(a,b,c)=>d=>d instanceof A.w&&a.b(d.a)&&b.b(d.b)&&c.b(d.c),"4;kcal,name,savedId,serving":a=>b=>b instanceof A.bw&&A.fP(a,b.a)}}
A.eB(v.typeUniverse,JSON.parse('{"be":"L","R":"L","K":"L","h5":"a6","b3":{"d":[]},"al":{"d":[]},"an":{"e":[]},"L":{"e":[]},"j":{"f":["1"],"e":[]},"b2":{"aF":[]},"bN":{"j":["1"],"f":["1"],"e":[]},"a2":{"m":[]},"ak":{"m":[],"b":[],"d":[]},"b4":{"m":[],"d":[]},"D":{"q":[],"az":[],"d":[]},"ai":{"t":["1"]},"ar":{"t":["1"]},"aG":{"ar":["1"],"t":["1"],"t.E":"1"},"S":{"t":["1"],"t.E":"1"},"ag":{"Q":["1"]},"ah":{"Q":["1"]},"aq":{"as":["1","2"]},"ap":{"aq":["1","2"],"as":["1","2"]},"a3":{"az":[]},"aH":{"bh":[],"at":[]},"bn":{"t":["bh"],"t.E":"bh"},"bk":{"at":[]},"bx":{"t":["at"],"t.E":"at"},"a6":{"e":[],"d":[]},"aw":{"e":[]},"b5":{"e":[],"d":[]},"a7":{"u":["1"],"e":[]},"au":{"i":["m"],"f":["m"],"u":["m"],"e":[]},"av":{"i":["b"],"f":["b"],"u":["b"],"e":[]},"b6":{"i":["m"],"f":["m"],"u":["m"],"e":[],"d":[],"i.E":"m"},"b7":{"i":["m"],"f":["m"],"u":["m"],"e":[],"d":[],"i.E":"m"},"b8":{"i":["b"],"f":["b"],"u":["b"],"e":[],"d":[],"i.E":"b"},"b9":{"i":["b"],"f":["b"],"u":["b"],"e":[],"d":[],"i.E":"b"},"ba":{"i":["b"],"f":["b"],"u":["b"],"e":[],"d":[],"i.E":"b"},"bb":{"i":["b"],"f":["b"],"u":["b"],"e":[],"d":[],"i.E":"b"},"bc":{"i":["b"],"f":["b"],"u":["b"],"e":[],"d":[],"i.E":"b"},"ax":{"i":["b"],"f":["b"],"u":["b"],"e":[],"d":[],"i.E":"b"},"bd":{"i":["b"],"f":["b"],"u":["b"],"e":[],"d":[],"i.E":"b"},"a9":{"Q":["1"]},"aM":{"Q":["1"]},"bh":{"at":[]},"q":{"az":[]},"P":{"C":[]},"aD":{"C":[]},"aE":{"C":[]},"aC":{"C":[]},"aB":{"C":[]},"E":{"C":[]},"dZ":{"f":["b"]},"el":{"f":["b"]},"ek":{"f":["b"]},"dX":{"f":["b"]},"ei":{"f":["b"]},"dY":{"f":["b"]},"ej":{"f":["b"]},"dU":{"f":["m"]},"dV":{"f":["m"]}}'))
A.eA(v.typeUniverse,JSON.parse('{"ai":1,"bm":1,"aj":1,"aX":2,"ag":1,"a7":1,"aM":1}'))
var u=(function rtii(){var t=A.G
return{Z:t("h3"),O:t("j<e>"),j:t("j<a>"),f:t("j<k>"),d:t("j<C>"),s:t("j<q>"),b:t("j<@>"),T:t("al"),m:t("e"),g:t("K"),p:t("u<@>"),U:t("a"),_:t("f<@>"),P:t("ay"),K:t("k"),L:t("h6"),e:t("+()"),Y:t("+kcal,name,savedId,serving(b,q,b?,q)"),F:t("bh"),N:t("q"),R:t("d"),o:t("R"),y:t("aR"),i:t("m"),S:t("b"),Q:t("cT<ay>?"),z:t("e?"),X:t("k?"),v:t("q?"),u:t("aR?"),I:t("m?"),t:t("b?"),n:t("dz?"),H:t("dz")}})();(function constants(){var t=hunkHelpers.makeConstList
B.S=J.b1.prototype
B.d=J.j.prototype
B.b=J.ak.prototype
B.c=J.a2.prototype
B.a=J.D.prototype
B.T=J.K.prototype
B.U=J.an.prototype
B.D=J.be.prototype
B.n=J.R.prototype
B.r=function getTagFallback(o) {
  var s = Object.prototype.toString.call(o);
  return s.substring(8, s.length - 1);
}
B.G=function() {
  var toStringFunction = Object.prototype.toString;
  function getTag(o) {
    var s = toStringFunction.call(o);
    return s.substring(8, s.length - 1);
  }
  function getUnknownTag(object, tag) {
    if (/^HTML[A-Z].*Element$/.test(tag)) {
      var name = toStringFunction.call(object);
      if (name == "[object Object]") return null;
      return "HTMLElement";
    }
  }
  function getUnknownTagGenericBrowser(object, tag) {
    if (object instanceof HTMLElement) return "HTMLElement";
    return getUnknownTag(object, tag);
  }
  function prototypeForTag(tag) {
    if (typeof window == "undefined") return null;
    if (typeof window[tag] == "undefined") return null;
    var constructor = window[tag];
    if (typeof constructor != "function") return null;
    return constructor.prototype;
  }
  function discriminator(tag) { return null; }
  var isBrowser = typeof HTMLElement == "function";
  return {
    getTag: getTag,
    getUnknownTag: isBrowser ? getUnknownTagGenericBrowser : getUnknownTag,
    prototypeForTag: prototypeForTag,
    discriminator: discriminator };
}
B.L=function(getTagFallback) {
  return function(hooks) {
    if (typeof navigator != "object") return hooks;
    var userAgent = navigator.userAgent;
    if (typeof userAgent != "string") return hooks;
    if (userAgent.indexOf("DumpRenderTree") >= 0) return hooks;
    if (userAgent.indexOf("Chrome") >= 0) {
      function confirm(p) {
        return typeof window == "object" && window[p] && window[p].name == p;
      }
      if (confirm("Window") && confirm("HTMLElement")) return hooks;
    }
    hooks.getTag = getTagFallback;
  };
}
B.H=function(hooks) {
  if (typeof dartExperimentalFixupGetTag != "function") return hooks;
  hooks.getTag = dartExperimentalFixupGetTag(hooks.getTag);
}
B.K=function(hooks) {
  if (typeof navigator != "object") return hooks;
  var userAgent = navigator.userAgent;
  if (typeof userAgent != "string") return hooks;
  if (userAgent.indexOf("Firefox") == -1) return hooks;
  var getTag = hooks.getTag;
  var quickMap = {
    "BeforeUnloadEvent": "Event",
    "DataTransfer": "Clipboard",
    "GeoGeolocation": "Geolocation",
    "Location": "!Location",
    "WorkerMessageEvent": "MessageEvent",
    "XMLDocument": "!Document"};
  function getTagFirefox(o) {
    var tag = getTag(o);
    return quickMap[tag] || tag;
  }
  hooks.getTag = getTagFirefox;
}
B.J=function(hooks) {
  if (typeof navigator != "object") return hooks;
  var userAgent = navigator.userAgent;
  if (typeof userAgent != "string") return hooks;
  if (userAgent.indexOf("Trident/") == -1) return hooks;
  var getTag = hooks.getTag;
  var quickMap = {
    "BeforeUnloadEvent": "Event",
    "DataTransfer": "Clipboard",
    "HTMLDDElement": "HTMLElement",
    "HTMLDTElement": "HTMLElement",
    "HTMLPhraseElement": "HTMLElement",
    "Position": "Geoposition"
  };
  function getTagIE(o) {
    var tag = getTag(o);
    var newTag = quickMap[tag];
    if (newTag) return newTag;
    if (tag == "Object") {
      if (window.DataView && (o instanceof window.DataView)) return "DataView";
    }
    return tag;
  }
  function prototypeForTagIE(tag) {
    var constructor = window[tag];
    if (constructor == null) return null;
    return constructor.prototype;
  }
  hooks.getTag = getTagIE;
  hooks.prototypeForTag = prototypeForTagIE;
}
B.I=function(hooks) {
  var getTag = hooks.getTag;
  var prototypeForTag = hooks.prototypeForTag;
  function getTagFixed(o) {
    var tag = getTag(o);
    if (tag == "Document") {
      if (!!o.xmlVersion) return "!Document";
      return "!HTMLDocument";
    }
    return tag;
  }
  function prototypeForTagFixed(tag) {
    if (tag == "Document") return null;
    return prototypeForTag(tag);
  }
  hooks.getTag = getTagFixed;
  hooks.prototypeForTag = prototypeForTagFixed;
}
B.t=function(hooks) { return hooks; }

B.M=new A.bS()
B.f=new A.bU()
B.N=new A.I(1,"train")
B.k=new A.I(2,"eat")
B.O=new A.I(3,"walk")
B.P=new A.I(4,"easy")
B.Q=new A.I(5,"sleep")
B.u=new A.a1(0,"vegetarian")
B.v=new A.a1(1,"eggetarian")
B.w=new A.a1(2,"nonVegetarian")
B.au=new A.a("Roti / chapati","1 roti (40 g)",120,3.5,3)
B.ai=new A.a("Phulka","1 phulka (30 g)",80,2.5,0.5)
B.aj=new A.a("Paratha, plain","1 paratha",220,4,9)
B.b1=new A.a("Aloo paratha","1 paratha",290,6,12)
B.ao=new A.a("Naan","1 naan",260,8,5)
B.aC=new A.a("Puri","1 puri",100,1.5,5.5)
B.al=new A.a("Bhakri (jowar)","1 bhakri",150,4.5,1.5)
B.a3=new A.a("Rice, white, cooked","1 cup (160 g)",205,4.3,0.4)
B.bA=new A.a("Rice, brown, cooked","1 cup (160 g)",215,5,1.8)
B.Y=new A.a("Jeera rice","1 cup",250,4.5,5)
B.ap=new A.a("Veg biryani","1 plate (250 g)",380,8,12)
B.aB=new A.a("Chicken biryani","1 plate (300 g)",500,25,17)
B.bJ=new A.a("Poha","1 plate (150 g)",250,5,7)
B.be=new A.a("Upma","1 plate (180 g)",260,6,9)
B.aQ=new A.a("Idli","1 idli",40,1.5,0.2)
B.bk=new A.a("Dosa, plain","1 dosa",170,4,4.5)
B.bG=new A.a("Masala dosa","1 dosa",330,6,13)
B.ah=new A.a("Uttapam","1 uttapam",210,6,5)
B.aI=new A.a("Oats, dry","40 g",150,5.3,2.7)
B.bO=new A.a("Muesli","50 g",190,5,4)
B.aY=new A.a("Cornflakes","30 g",110,2,0.2)
B.ba=new A.a("Bread, white","1 slice",75,2.5,1)
B.bD=new A.a("Bread, brown / wholewheat","1 slice",70,3.5,1)
B.b6=new A.a("Pasta, cooked","1 cup (140 g)",220,8,1.3)
B.ag=new A.a("Maggi noodles","1 pack (70 g)",310,7,12)
B.bn=new A.a("Quinoa, cooked","1 cup (185 g)",220,8,3.5)
B.aD=new A.a("Dalia (broken wheat), cooked","1 bowl",180,6,1.5)
B.aK=new A.a("Dal (toor / moong), cooked","1 bowl (200 g)",200,12,4)
B.bQ=new A.a("Dal tadka","1 bowl",230,11,8)
B.bo=new A.a("Dal makhani","1 bowl",330,12,18)
B.bF=new A.a("Rajma curry","1 bowl",240,12,6)
B.bv=new A.a("Chole / chana masala","1 bowl",270,12,9)
B.by=new A.a("Sambar","1 bowl",140,6,4)
B.bw=new A.a("Moong sprouts","1 cup (100 g)",30,3,0.2)
B.bN=new A.a("Chickpeas, boiled","1 cup (160 g)",270,14.5,4)
B.bd=new A.a("Roasted chana","30 g",110,6,2)
B.W=new A.a("Soya chunks, dry","50 g",170,26,0.3)
B.a9=new A.a("Paneer","100 g",265,18,20)
B.aS=new A.a("Paneer butter masala","1 bowl",400,15,32)
B.a2=new A.a("Palak paneer","1 bowl",280,13,21)
B.bp=new A.a("Tofu","100 g",145,15,9)
B.aZ=new A.a("Mixed veg sabzi","1 bowl",150,4,8)
B.aw=new A.a("Aloo sabzi","1 bowl",190,3,9)
B.aa=new A.a("Bhindi sabzi","1 bowl",140,3,9)
B.aM=new A.a("Baingan bharta","1 bowl",150,3,10)
B.aE=new A.a("Khichdi","1 bowl (250 g)",280,10,6)
B.aU=new A.a("Kadhi","1 bowl",160,6,10)
B.V=new A.a("Pav bhaji","1 plate (2 pav)",400,10,16)
B.aL=new A.a("Vada pav","1 vada pav",290,6,12)
B.aT=new A.a("Misal pav","1 plate",450,15,18)
B.X=new A.a("Samosa","1 samosa",260,4,14)
B.b4=new A.a("Pakora","5 pieces",250,5,16)
B.bx=new A.a("Dhokla","2 pieces",160,6,5)
B.bz=new A.a("Egg, boiled","1 large",78,6.3,5.3)
B.bL=new A.a("Egg white","1 large",17,3.6,0.1)
B.bt=new A.a("Omelette (2 eggs)","1 omelette",190,13,15)
B.bf=new A.a("Egg bhurji (2 eggs)","1 serving",220,13,17)
B.ad=new A.a("Chicken breast, cooked","100 g",165,31,3.6)
B.b0=new A.a("Chicken thigh, cooked","100 g",210,26,11)
B.br=new A.a("Chicken curry","1 bowl",300,25,19)
B.bP=new A.a("Butter chicken","1 bowl",440,28,31)
B.a1=new A.a("Tandoori chicken","2 pieces (200 g)",290,44,11)
B.bl=new A.a("Chicken tikka","6 pieces (150 g)",230,35,8)
B.bh=new A.a("Mutton curry","1 bowl",380,28,26)
B.aO=new A.a("Fish, grilled","100 g",130,26,2.5)
B.af=new A.a("Fish curry","1 bowl",260,22,16)
B.bb=new A.a("Prawns, cooked","100 g",100,24,0.3)
B.at=new A.a("Tuna, canned in water","100 g",115,26,1)
B.aN=new A.a("Milk, full fat","1 glass (250 ml)",155,8,8.5)
B.a6=new A.a("Milk, toned","1 glass (250 ml)",120,8,4)
B.ar=new A.a("Milk, skimmed","1 glass (250 ml)",85,8.5,0.3)
B.aA=new A.a("Curd / dahi","1 bowl (150 g)",90,5,5)
B.aR=new A.a("Greek yogurt","150 g",145,15,6)
B.aJ=new A.a("Buttermilk / chaas","1 glass",40,2.5,1.5)
B.b_=new A.a("Lassi, sweet","1 glass",220,6,6)
B.ak=new A.a("Cheese slice","1 slice",60,3.5,4.5)
B.Z=new A.a("Butter","1 tbsp (14 g)",100,0.1,11.5)
B.a5=new A.a("Ghee","1 tsp (5 g)",45,0,5)
B.bH=new A.a("Whey protein","1 scoop (30 g)",120,24,1.5)
B.az=new A.a("Tea with milk & sugar","1 cup",70,2,2)
B.b9=new A.a("Coffee with milk & sugar","1 cup",80,2.5,2.5)
B.b8=new A.a("Black coffee","1 cup",2,0.3,0)
B.bu=new A.a("Coconut water","1 glass",45,1.5,0.5)
B.bC=new A.a("Orange juice","1 glass (250 ml)",110,2,0.5)
B.a4=new A.a("Soft drink / cola","1 can (330 ml)",140,0,0)
B.ay=new A.a("Banana","1 medium",105,1.3,0.4)
B.aG=new A.a("Apple","1 medium",95,0.5,0.3)
B.as=new A.a("Orange","1 medium",62,1.2,0.2)
B.ax=new A.a("Mango","1 cup (165 g)",100,1.4,0.6)
B.a8=new A.a("Papaya","1 cup (145 g)",62,0.7,0.4)
B.ab=new A.a("Watermelon","1 cup (150 g)",46,0.9,0.2)
B.b2=new A.a("Grapes","1 cup (150 g)",105,1.1,0.2)
B.bE=new A.a("Pomegranate","1 cup (175 g)",145,3,2)
B.bR=new A.a("Guava","1 medium",37,1.4,0.5)
B.bM=new A.a("Chikoo","1 medium",95,0.5,1.3)
B.a_=new A.a("Dates","3 dates",70,0.6,0)
B.bI=new A.a("Green salad","1 bowl",30,1.5,0.2)
B.b7=new A.a("Cucumber","1 medium",30,1.3,0.2)
B.bB=new A.a("Carrot","1 medium",25,0.6,0.1)
B.bK=new A.a("Broccoli, cooked","1 cup",55,3.7,0.6)
B.aH=new A.a("Sweet potato, boiled","1 medium (130 g)",115,2,0.2)
B.bq=new A.a("Potato, boiled","1 medium (150 g)",130,3,0.2)
B.bc=new A.a("Almonds","10 almonds (12 g)",70,2.5,6)
B.aV=new A.a("Peanuts, roasted","30 g",170,7,14.5)
B.an=new A.a("Cashews","10 cashews (15 g)",85,2.7,6.5)
B.av=new A.a("Walnuts","7 halves (14 g)",90,2,9)
B.aq=new A.a("Peanut butter","1 tbsp (16 g)",95,3.5,8)
B.aP=new A.a("Chia seeds","1 tbsp (12 g)",60,2,3.7)
B.aW=new A.a("Flax seeds","1 tbsp (10 g)",55,1.9,4.3)
B.bg=new A.a("Makhana, roasted","30 g",105,3,0.2)
B.b3=new A.a("Biscuits (Marie)","4 biscuits",120,2,3)
B.aX=new A.a("Potato chips","1 small pack (30 g)",160,2,10)
B.bs=new A.a("Namkeen / bhujia","30 g",160,4,10)
B.bm=new A.a("Dark chocolate","2 squares (20 g)",110,1.5,8)
B.b5=new A.a("Gulab jamun","1 piece",150,2,6)
B.am=new A.a("Rasgulla","1 piece",120,2.5,1)
B.ae=new A.a("Kheer","1 bowl",230,6,8)
B.bi=new A.a("Jalebi","2 pieces (50 g)",190,1,7)
B.ac=new A.a("Ice cream","1 scoop (65 g)",140,2.5,7)
B.aF=new A.a("Pizza, cheese","1 slice",285,12,10)
B.a0=new A.a("Burger, veg","1 burger",400,11,17)
B.bj=new A.a("French fries","medium (115 g)",365,4,17)
B.a7=new A.a("Sandwich, veg grilled","1 sandwich",280,8,11)
B.x=t([B.au,B.ai,B.aj,B.b1,B.ao,B.aC,B.al,B.a3,B.bA,B.Y,B.ap,B.aB,B.bJ,B.be,B.aQ,B.bk,B.bG,B.ah,B.aI,B.bO,B.aY,B.ba,B.bD,B.b6,B.ag,B.bn,B.aD,B.aK,B.bQ,B.bo,B.bF,B.bv,B.by,B.bw,B.bN,B.bd,B.W,B.a9,B.aS,B.a2,B.bp,B.aZ,B.aw,B.aa,B.aM,B.aE,B.aU,B.V,B.aL,B.aT,B.X,B.b4,B.bx,B.bz,B.bL,B.bt,B.bf,B.ad,B.b0,B.br,B.bP,B.a1,B.bl,B.bh,B.aO,B.af,B.bb,B.at,B.aN,B.a6,B.ar,B.aA,B.aR,B.aJ,B.b_,B.ak,B.Z,B.a5,B.bH,B.az,B.b9,B.b8,B.bu,B.bC,B.a4,B.ay,B.aG,B.as,B.ax,B.a8,B.ab,B.b2,B.bE,B.bR,B.bM,B.a_,B.bI,B.b7,B.bB,B.bK,B.aH,B.bq,B.bc,B.aV,B.an,B.av,B.aq,B.aP,B.aW,B.bg,B.b3,B.aX,B.bs,B.bm,B.b5,B.am,B.ae,B.bi,B.ac,B.aF,B.a0,B.bj,B.a7],u.j)
B.bS=t(["dry","butter,","ghee","cola","chips","jalebi","gulab","rasgulla","biscuits","namkeen","fries","pizza","burger","ice cream","black coffee"],u.s)
B.bT=t(["chicken","mutton","fish","prawn","tuna"],u.s)
B.bU=t(["egg","omelette"],u.s)
B.bV=t([B.u,B.v,B.w],A.G("j<a1>"))
B.bW=t([],A.G("j<+kcal,name,savedId,serving(b,q,b?,q)>"))
B.e=new A.r("Running",0,"running")
B.h=new A.r("Brisk walk",1,"walking")
B.j=new A.r("Cycling",2,"cycling")
B.i=new A.r("Hiking / trekking",9,"hiking")
B.bX=new A.b0([B.e,6.5,B.h,12,B.j,4,B.i,15],A.G("b0<r,m>"))
B.c_={ran:0,run:1,running:2,jog:3,jogged:4,jogging:5,walk:6,walked:7,walking:8,cycled:9,cycling:10,cycle:11,swim:12,swam:13,swimming:14,skipping:15,yoga:16,stretching:17,badminton:18,tennis:19,cricket:20,football:21,dance:22,danced:23,zumba:24,hike:25,hiked:26,trek:27,hiit:28}
B.m=new A.r("Swimming",3,"swimming")
B.E=new A.r("Skipping rope",4,"skipping")
B.p=new A.r("Yoga / stretching",10,"yoga")
B.q=new A.r("Badminton / tennis",7,"badminton")
B.o=new A.r("Sports (football, cricket\u2026)",6,"sports")
B.l=new A.r("Dancing / Zumba",8,"dancing")
B.F=new A.r("HIIT / circuit",5,"hiit")
B.bY=new A.J(B.c_,[B.e,B.e,B.e,B.e,B.e,B.e,B.h,B.h,B.h,B.j,B.j,B.j,B.m,B.m,B.m,B.E,B.p,B.p,B.q,B.q,B.o,B.o,B.l,B.l,B.l,B.i,B.i,B.i,B.F],A.G("J<q,r>"))
B.c1={chawal:0,anda:1,ande:2,doodh:3,dahi:4,curd:5,chai:6,kela:7,seb:8,aam:9,chapati:10,chapatti:11,icecream:12,chaas:13,badam:14,kaju:15,murgh:16,protein:17,shake:18,coke:19,pepsi:20,yoghurt:21}
B.bZ=new A.J(B.c1,["rice","egg","egg","milk","curd","curd","tea","banana","apple","mango","roti","roti","ice cream","buttermilk","almonds","cashews","chicken","whey","whey","cola","cola","yogurt"],A.G("J<q,q>"))
B.c0={a:0,an:1,one:2,two:3,three:4,four:5,five:6,six:7,seven:8,eight:9,nine:10,ten:11,half:12,ek:13,do:14,teen:15,char:16,paanch:17,aadha:18}
B.y=new A.J(B.c0,[1,1,1,2,3,4,5,6,7,8,9,10,0.5,1,2,3,4,5,0.5],A.G("J<q,m>"))
B.z=new A.a5("Breakfast",0,"breakfast")
B.A=new A.a5("Dinner",2,"dinner")
B.B=new A.a5("Lunch",1,"lunch")
B.C=new A.a5("Snacks",3,"snacks")
B.c3=new A.w(B.k,"Eat something with protein","You've just trained and haven't eaten since.")
B.R=new A.I(6,"done")
B.c4=new A.w(B.R,"You're all set","Training and steps are done. Enjoy the rest of the day.")
B.c2={of:0,the:1,some:2,i:3,ate:4,had:5,eat:6,drank:7,my:8,for:9,g:10,gm:11,gms:12,gram:13,grams:14,ml:15,l:16,bowl:17,bowls:18,plate:19,plates:20,cup:21,cups:22,glass:23,glasses:24,piece:25,pieces:26,slice:27,slices:28,scoop:29,scoops:30,katori:31,small:32,large:33,medium:34,cooked:35}
B.c5=new A.ah(B.c2,36,A.G("ah<q>"))
B.c6=A.A("h_")
B.c7=A.A("h0")
B.c8=A.A("dU")
B.c9=A.A("dV")
B.ca=A.A("dX")
B.cb=A.A("dY")
B.cc=A.A("dZ")
B.cd=A.A("k")
B.ce=A.A("ei")
B.cf=A.A("ej")
B.cg=A.A("ek")
B.ch=A.A("el")})();(function staticFields(){$.c2=null
$.V=A.n([],u.f)
$.cY=null
$.cO=null
$.cN=null
$.dy=null
$.du=null
$.dB=null
$.cd=null
$.ck=null
$.cF=null
$.c4=A.n([],A.G("j<f<k>?>"))})();(function lazyInitializers(){var t=hunkHelpers.lazyFinal
t($,"h2","dF",()=>A.cg("_$dart_dartClosure"))
t($,"h1","cJ",()=>A.cg("_$dart_dartClosure_dartJSInterop"))
t($,"h9","dG",()=>A.n([new J.b2()],A.G("j<aF>")))
t($,"h7","bB",()=>A.cI(B.cd))
t($,"h8","cK",()=>A.p("\\b(?:(?:for|at|in|as)\\s+(?:my\\s+)?)?(breakfast|nashta|lunch|dinner|snacks?)\\b",!1))})();(function nativeSupport(){!function(){var t=function(a){var n={}
n[a]=1
return Object.keys(hunkHelpers.convertToFastObject(n))[0]}
v.getIsolateTag=function(a){return t("___dart_"+a+v.isolateTag)}
var s="___dart_isolate_tags_"
var r=Object[s]||(Object[s]=Object.create(null))
var q="_ZxYxX"
for(var p=0;;p++){var o=t(q+"_"+p+"_")
if(!(o in r)){r[o]=1
v.isolateTag=o
break}}v.dispatchPropertyName=v.getIsolateTag("dispatch_record")}()
hunkHelpers.setOrUpdateInterceptorsByTag({ArrayBuffer:A.a6,SharedArrayBuffer:A.a6,ArrayBufferView:A.aw,DataView:A.b5,Float32Array:A.b6,Float64Array:A.b7,Int16Array:A.b8,Int32Array:A.b9,Int8Array:A.ba,Uint16Array:A.bb,Uint32Array:A.bc,Uint8ClampedArray:A.ax,CanvasPixelArray:A.ax,Uint8Array:A.bd})
hunkHelpers.setOrUpdateLeafTags({ArrayBuffer:true,SharedArrayBuffer:true,ArrayBufferView:false,DataView:true,Float32Array:true,Float64Array:true,Int16Array:true,Int32Array:true,Int8Array:true,Uint16Array:true,Uint32Array:true,Uint8ClampedArray:true,CanvasPixelArray:true,Uint8Array:false})
A.a7.$nativeSuperclassTag="ArrayBufferView"
A.aI.$nativeSuperclassTag="ArrayBufferView"
A.aJ.$nativeSuperclassTag="ArrayBufferView"
A.au.$nativeSuperclassTag="ArrayBufferView"
A.aK.$nativeSuperclassTag="ArrayBufferView"
A.aL.$nativeSuperclassTag="ArrayBufferView"
A.av.$nativeSuperclassTag="ArrayBufferView"})()
Function.prototype.$0=function(){return this()}
Function.prototype.$1=function(a){return this(a)}
Function.prototype.$2=function(a,b){return this(a,b)}
Function.prototype.$3=function(a,b,c){return this(a,b,c)}
Function.prototype.$4=function(a,b,c,d){return this(a,b,c,d)}
convertAllToFastObject(w)
convertToFastObject($);(function(a){if(typeof document==="undefined"){a(null)
return}if(typeof document.currentScript!="undefined"){a(document.currentScript)
return}var t=document.scripts
function onLoad(b){for(var r=0;r<t.length;++r){t[r].removeEventListener("load",onLoad,false)}a(b.target)}for(var s=0;s<t.length;++s){t[s].addEventListener("load",onLoad,false)}})(function(a){v.currentScript=a
var t=A.fM
if(typeof dartMainRunner==="function"){dartMainRunner(t,[])}else{t([])}})})()