// Play the instrument as a musician would and report what every voice does.
// usage: play fx.jsfx out.f32 srate seconds events.txt [slider=value ...]
// events.txt: one event per line, "time_seconds status data1 data2" (decimal).
// A status of 128 or more is MIDI. Two more are the window's:
//   0 = move a slider (data1 = slider, data2 = value), 1 = press Play C4.
// Prints a line per block of 128 samples: the time, then for each voice
// on,gate,held,note,released,cents (V_ON V_GATE V_HELD V_NOTE V_REL V_DETC).
#include "ysfx.h"
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cmath>
#include <algorithm>
struct Ev { double t; int a, b, c; };
static void logr(intptr_t, ysfx_log_level l, const char *m){ fprintf(stderr,"[%s] %s\n", ysfx_log_level_string(l), m); }
int main(int argc,char**argv){
  if(argc<6){fprintf(stderr,"usage: play fx out srate seconds events [k=v...]\n");return 1;}
  ysfx_config_t*c=ysfx_config_new(); ysfx_set_log_reporter(c,&logr);
  ysfx_guess_file_roots(c, argv[1]);
  ysfx_t*fx=ysfx_new(c); ysfx_config_free(c);
  if(!ysfx_load_file(fx,argv[1],0)){fprintf(stderr,"load failed\n");return 2;}
  if(!ysfx_compile(fx,ysfx_compile_no_gfx)){fprintf(stderr,"compile failed\n");return 3;}
  double sr=atof(argv[3]), secs=atof(argv[4]);
  const int B=128;
  ysfx_set_sample_rate(fx,sr); ysfx_set_block_size(fx,B); ysfx_init(fx);
  for(int i=6;i<argc;i++){ int k; double v; if(sscanf(argv[i],"%d=%lf",&k,&v)==2) ysfx_slider_set_value(fx,k-1,v,true); }
  std::vector<Ev> evs; FILE*fe=fopen(argv[5],"r");
  if(!fe){fprintf(stderr,"no events file\n");return 4;}
  Ev e; while(fscanf(fe,"%lf %d %d %d",&e.t,&e.a,&e.b,&e.c)==4) evs.push_back(e);
  fclose(fe);
  std::stable_sort(evs.begin(),evs.end(),[](const Ev&x,const Ev&y){return x.t<y.t;});
  ysfx_real*req=ysfx_find_var(fx,"aud_req"),*an=ysfx_find_var(fx,"aud_note");
  int stride=(int)ysfx_read_var(fx,"VOICE_STRIDE"), nv=(int)ysfx_read_var(fx,"VOICES_MAX"), base=(int)ysfx_read_var(fx,"VOICE_BASE");
  if(!nv||!stride){fprintf(stderr,"no voices found\n");return 6;}
  size_t frames=(size_t)(secs*sr), ei=0, bad=0; std::vector<float> out(frames*2);
  float z[B]={0}, l[B], r[B]; std::vector<ysfx_real> v(57);
  for(size_t p=0;p<frames;p+=B){ int m=(int)std::min((size_t)B,frames-p);
    while(ei<evs.size() && evs[ei].t*sr < p+m){ const Ev&x=evs[ei++];
      if(x.a==0) ysfx_slider_set_value(fx,x.b-1,x.c,true);
      else if(x.a==1){ if(!req||!an){fprintf(stderr,"no Play C4\n");return 6;} *an=60; *req=1; }
      else { uint8_t d[3]={(uint8_t)x.a,(uint8_t)x.b,(uint8_t)x.c}; ysfx_midi_event_t me; me.bus=0;
        me.offset=(uint32_t)std::max(0.0,x.t*sr-p); me.size=3; me.data=d; ysfx_send_midi(fx,&me); } }
    const float*ins[2]={z,z}; float*outs[2]={l,r};
    ysfx_process_float(fx,ins,outs,2,2,m);
    ysfx_midi_event_t mo; while(ysfx_receive_midi(fx,&mo)){}
    for(int k=0;k<m;k++){ if(!std::isfinite(l[k])||!std::isfinite(r[k])) bad++; out[2*(p+k)]=l[k]; out[2*(p+k)+1]=r[k]; }
    printf("%.5f",(p+m)/sr);
    for(int i=0;i<nv;i++){ ysfx_read_vmem(fx,base+i*stride,v.data(),57); printf(" %g,%g,%g,%g,%d,%.4f",v[0],v[3],v[4],v[1],v[11]>=0,v[56]); }
    printf("\n");
  }
  FILE*fo=fopen(argv[2],"wb"); if(!fo) return 7; fwrite(out.data(),sizeof(float),out.size(),fo); fclose(fo);
  ysfx_free(fx); return bad?5:0;
}
