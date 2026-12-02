
document.addEventListener('keydown',e=>{
  if(e.key==='ArrowRight'){const n=document.querySelector('nav a.next');if(n)location=n.href}
  if(e.key==='ArrowLeft'){const n=document.querySelector('nav a.prev');if(n)location=n.href}
  if(e.key==='o'||e.key==='O'||e.key==='Escape')document.getElementById('toc').classList.toggle('on')
})
