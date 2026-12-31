"""Small independent 6502 instruction-subset checker for these demos only.
Checks encoding and executes selected instruction effects; not a C64 emulator."""
from pathlib import Path
import re, hashlib, json
OPS={
 ('cld','imp'):0xd8,('clc','imp'):0x18,('rts','imp'):0x60,('inx','imp'):0xe8,('dex','imp'):0xca,('lsr','imp'):0x4a,('pha','imp'):0x48,('pla','imp'):0x68,
 ('lda','imm'):0xa9,('lda','abs'):0xad,('lda','absx'):0xbd,('ldx','imm'):0xa2,('adc','imm'):0x69,('adc','abs'):0x6d,('and','imm'):0x29,('eor','imm'):0x49,('ora','imm'):0x09,('cpx','imm'):0xe0,('cmp','imm'):0xc9,
 ('sta','abs'):0x8d,('sta','absx'):0x9d,('bne','rel'):0xd0,('beq','rel'):0xf0,('bmi','rel'):0x30,
}
LEN={'imp':1,'imm':2,'abs':3,'absx':3,'rel':2}
def number(s):return int(s[1:],16) if s.startswith('$') else int(s)
def assemble(p):
 pc=0xc000;labels={};src=[]
 for line in p.read_text().splitlines():
  line=line.split('//')[0].strip()
  if not line:continue
  if line.startswith('*'):assert number(line.split('=')[1].strip())==pc;continue
  if line.endswith(':'):assert line[:-1] not in labels;labels[line[:-1]]=pc;continue
  op,*args=line.split(maxsplit=1);arg=args[0] if args else ''
  mode='imp' if not arg else 'rel' if op in ('bne','beq','bmi') else 'imm' if arg.startswith('#') else 'absx' if arg.endswith(',x') else 'abs'
  assert (op,mode) in OPS,(p,line)
  src.append((pc,op,mode,arg));pc+=LEN[mode]
 output=bytearray()
 for pc,op,mode,arg in src:
  output.append(OPS[op,mode])
  if mode=='imp':continue
  if mode=='rel':
   v=labels[arg]-pc-2;assert -128<=v<=127;output.append(v&255)
  elif mode=='imm':
   v=number(arg[1:]);assert 0<=v<=255;output.append(v)
  else:
   v=number(arg.split(',')[0]);assert 0<=v<=65535;output.extend(v.to_bytes(2,'little'))
 return output
def run(code,initial=None,raster=False):
 mem=bytearray(65536);mem[0xc000:0xc000+len(code)]=code
 for addr,v in (initial or {}).items():mem[addr]=v
 pc=0xc000;a=x=c=z=n=0;stack=[];steps=0;reads=0;reverse={v:k for k,v in OPS.items()}
 def val(addr):
  nonlocal reads
  if raster and addr==0xd012:
   reads+=1;return [0x5f,0x60,0x60,0x61][min(reads-1,3)]
  return mem[addr]
 def flags(v):return int(v==0),int((v&128)!=0)
 while steps<10000:
  steps+=1;op,mode=reverse[mem[pc]];pc+=1
  if mode in ('imm','rel'):v=mem[pc];pc+=1
  elif mode in ('abs','absx'):
   addr=(mem[pc]|mem[pc+1]<<8)+(x if mode=='absx' else 0);pc+=2;v=val(addr)
  if op=='rts':return mem,steps
  if op=='cld':pass # all arithmetic in this test is binary
  elif op=='clc':c=0
  elif op=='lda':a=v;z,n=flags(a)
  elif op=='ldx':x=v;z,n=flags(x)
  elif op=='sta':mem[addr]=a
  elif op=='adc':a+=v+c;c=int(a>255);a&=255;z,n=flags(a)
  elif op=='and':a&=v;z,n=flags(a)
  elif op=='ora':a|=v;z,n=flags(a)
  elif op=='eor':a^=v;z,n=flags(a)
  elif op=='lsr':c=a&1;a>>=1;z,n=flags(a)
  elif op in ('inx','dex'):x=(x+(1 if op=='inx' else -1))&255;z,n=flags(x)
  elif op in ('cpx','cmp'):t=x if op=='cpx' else a;c=int(t>=v);z,n=flags((t-v)&255)
  elif op=='pha':stack.append(a)
  elif op=='pla':a=stack.pop();z,n=flags(a)
  elif op in ('bne','beq','bmi'):
   if (op=='bne' and not z) or (op=='beq' and z) or (op=='bmi' and n):pc+=v-256 if v>=128 else v
  else:raise AssertionError(op)
 raise AssertionError('non-terminating test')
root=Path(__file__).parent
verified=[]
for p in sorted(root.glob('B*/*DEMO*.asm')):
 code=assemble(p);name=p.stem
 if 'JOYSTICK' in name:
  m,k=run(code,{0xdc00:0xed});assert m[0xc100]==0x12
 elif 'HEX_NIBBLE' in name:
  for q in range(256):
   m,k=run(code,{0xc100:q});assert m[0xc101]==ord(format(q&15,'X'))
 elif 'COPY_TEXT_ROW' in name:
  for seed in range(256):
   src=bytes((seed+13*x)&255 for x in range(40))
   m,k=run(code,{**{0xc100+i:b for i,b in enumerate(src)},0xc13f:0x5a,0xc168:0xa5})
   assert m[0xc140:0xc168]==src and m[0xc100:0xc128]==src and m[0xc13f]==0x5a and m[0xc168]==0xa5
 elif 'ADD16' in name:
  m,k=run(code);assert list(m[0xc100:0xc103])==[0x69,0x49,0]
 elif 'MASK' in name:
  m,k=run(code);assert list(m[0xc100:0xc103])==[0xb2,0xa0,0xb6]
 elif 'VISIBLE_SCREEN' in name:
  m,k=run(code,{a:0xa5 for a in range(0x400,0x800)});assert m[0x400:0x7e8]==bytes([32])*1000 and m[0x7e8:0x800]==bytes([0xa5])*24
 elif 'BIT_FIELDS' in name:
  m,k=run(code);assert list(m[0xc100:0xc102])==[10,11]
 elif 'MULTIPLY' in name:
  m,k=run(code);assert list(m[0xc100:0xc102])==[221,0]
 elif 'SPRITE' in name:
  m,k=run(code,{0xd015:0x80,0xd010:0xff,0xd01c:0xff,0x203f:0x55});assert m[0x2000:0x203f]==bytes([255])*63 and m[0x203f]==0x55 and m[0x7f8]==128 and m[0xd015]==0x81 and m[0xd010]==0xfe and m[0xd01c]==0xfe
 elif 'RASTER' in name:
  m,k=run(code,{0xd020:14},True);assert m[0xd020]==14
 else:raise AssertionError(name)
 verified.append({'path':str(p.relative_to(root)),'encoded_bytes':len(code),'steps':k,'sha256':hashlib.sha256(code).hexdigest()})
bas=(root/'B1/DEMO_SID_SINGLE_TONE.bas').read_text().splitlines()
assert [int(re.match(r'^\d+',x)[0]) for x in bas]==list(range(10,110,10))
assert 'POKE S+24,0:POKE S+4,0' in bas[-2]
print(json.dumps(verified,indent=2));print('BASIC: line numbers and mute-at-end checked; no audio synthesis or emulator test.')
