// Read frames.py's JSON lines from stdin. Recalculate all positions on each frame.
const fs = require('node:fs');
const {createCanvas} = require('@napi-rs/canvas');
const {GIFEncoder, applyPalette, quantize} = require('gifenc');
const frames = fs.readFileSync(0,'utf8').trim().split('\n').map(JSON.parse);
if (frames.length !== 132) throw Error('Run frames.py first');
const W=1000, H=426, full=createCanvas(W*2,H*2), c=full.getContext('2d');
const small=createCanvas(W,H), dst=small.getContext('2d');
const ink='#102f3d', dim='#43636d', rule='#c7d6d8', bg='#f7f9f7';
const colors=['#104760','#07756e','#147c86','#227994','#1e8097',
              '#298378','#36898d','#437d93','#ae582e','#ba5625'];
c.scale(2,2);
function line(x,y,u,v,color=rule,width=1){
  c.strokeStyle=color;c.lineWidth=width;
  c.beginPath();c.moveTo(x,y);c.lineTo(u,v);c.stroke();
}
function label(s,x,y,style,color=ink,align='left'){
  c.fillStyle=color;c.font=style;c.textAlign=align;c.textBaseline='middle';c.fillText(s,x,y);
}
function draw({apex:[xp,yp],circles,sides},n=10){
  c.fillStyle=bg;c.fillRect(0,0,W,H);
  const scale=115, X=45, Y=H/2+yp*scale/2, top=Y-yp*scale;
  const triangle=[[X,Y],[X+scale*5,Y],[X+scale*xp,top]];
  c.lineJoin='round';c.beginPath();
  for(const [x,y] of triangle) c.lineTo(x,y);
  c.closePath();c.fillStyle='#ffffff';c.fill();c.lineWidth=2.7;c.strokeStyle=ink;c.stroke();
  let a=0;
  const serif='Georgia, "DejaVu Serif", serif', sans='Arial, "DejaVu Sans", sans-serif';
  for(let i=0;i<n;i++){
    const [x0,y0,r0]=circles[i], x=X+x0*scale, y=Y-y0*scale, r=r0*scale;
    a+=Math.PI*r0*r0;
    c.beginPath();c.arc(x,y,r-.74,0,Math.PI*2);
    c.fillStyle=colors[i];c.fill();
    label(String(i+1),x,y+.4,'bold '+Math.min(31,r*(i===9?.83:1.01))+'px '+sans,'#ffffff','center');
  }
  for(const [i,[x,y]] of triangle.entries()){
    label('ABC'[i],x+(i===0?-8:i===1?8:0),y+(i===2?-22:22),'italic 22px '+serif,ink,'center');
  }
  line(658,43,658,383);
  label('AREA COVERED',697,57,'bold 16px '+sans,dim);
  label((a*100/(2.5*yp)).toFixed(2)+'%',692,111,'59px '+serif);
  label('Sides   '+sides.map(v=>v.toFixed(3)).join('   /   '),697,167,'17px '+sans,dim);
  line(697,198,965,198);
  label('RADIUS BY STEP',697,229,'bold 16px '+sans,dim);
  const r=circles[0][2], bottom=352;
  for(let i=0;i<10;i++){
    const x=698+i*27;
    if(i<n){
      const h=93*circles[i][2]/r;
      c.fillStyle=colors[i];c.fillRect(x,bottom-h,19,h);
    }
    label(String(i+1),x+9.5,374,'16px '+sans,i<n?ink:rule,'center');
  }
  dst.drawImage(full,0,0,W,H);
  return dst.getImageData(0,0,W,H).data;
}
const gif=GIFEncoder(), palette=quantize(draw(frames[0]),192,{format:'rgb565'});
let first=true;
function add(frame,n,ms,preview=null){
  const raw=draw(frame,n), index=applyPalette(raw,palette);
  gif.writeFrame(index,W,H,{palette:first?palette:undefined,delay:ms,repeat:0});
  if(preview && process.env.PREVIEW)
    fs.writeFileSync(process.env.PREVIEW+'/'+preview+'.png',small.toBuffer('image/png'));
  first=false;
}
add(frames[0],10,1700,'check');
for (let i=1;i<frames.length;i++)
  add(frames[i],10,i%22===0?320:70,i%22===0?'check'+i:null);
for(let n=1;n<10;n++) add(frames[0],n,n===1?700:280);
gif.finish();
fs.writeFileSync(process.argv[2] || 'media/packing.gif',gif.bytes());
