document.querySelectorAll('.command-toggle').forEach((button)=>{
  button.addEventListener('click',()=>{
    const panel=document.getElementById(button.getAttribute('aria-controls'));
    const open=button.getAttribute('aria-expanded')==='true';
    button.setAttribute('aria-expanded',String(!open));
    panel.hidden=open;
    button.lastElementChild.textContent=open?'＋':'−';
  });
});
document.querySelectorAll('[data-copy]').forEach((button)=>{
  button.addEventListener('click',async()=>{
    try{
      await navigator.clipboard.writeText(button.dataset.copy);
      button.textContent='Đã sao chép';
      window.setTimeout(()=>button.textContent='Sao chép',1600);
    }catch{
      button.textContent='Không sao chép được';
      window.setTimeout(()=>button.textContent='Sao chép',1800);
    }
  });
});
