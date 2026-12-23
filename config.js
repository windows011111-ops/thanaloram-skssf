const CFG={
 url:'https://vxolrbknllfjkcyofebc.supabase.co', key:'sb_publishable_2MotgyHYgQZFuEgyqvmhTg_-vhG-8m9',
 title:'തണലോരം', org:'SKSSF KARATHODE UNIT', date:'25 December 2026', day:'Friday', time:'7:30 PM', place:'KARATHODE',
 start:'2026-12-25T19:30:00+05:30',
 roles:['President','Vice President','General Secretary','Working Secretary','Joint Secretary','Treasurer'],
 // poster pixels (1080x1350). shape: 'circle' | 'rect'; fit: 'cover' | 'contain'
 photo:{x:420,y:900,w:240,h:240,shape:'circle',border:8,borderColor:'#E9DD13',fit:'cover'},
 name:{show:true,y:1170,size:36}, role:{show:true,y:1204,size:24}, textColor:'#FFFFFF'
};
const db=window.supabase.createClient(CFG.url,CFG.key);
const $=s=>document.querySelector(s);
