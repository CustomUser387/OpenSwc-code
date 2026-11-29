// Expanded by ShaderMine::LoadRenderLightShader at MEGACRAFT_RENDER_LIGHTS.
// GLES2: eight stable slots, a float count for Lua model uniform compatibility.
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
const float mcLightEndpoint=0.999999;
#else
// Mediump can round a brick exit at t=1 down by one half-float ULP. The
// resulting .015-block maximum margin at radius 15 is below receiver bias.
const float mcLightEndpoint=0.999;
#endif
uniform float mcLightCount;
// A bit per built-in emitter: skip its own source cell, not a wall beyond it.
uniform float mcLightSourceMask;
uniform vec4 mcLightPositionRadius[8];
uniform vec4 mcLightColorIntensity[8];
uniform vec3 mcLightGridOrigins[8];
uniform sampler2D mcLightOcclusion;
uniform vec3 mcLightCameraFraction;

// Terrain intentionally omits normal VBOs. Derivatives recover the true
// surface direction; GLES2 without derivatives retains a full-voxel fallback.
#ifdef MC_LIGHT_TERRAIN
vec3 mcTerrainNormal(vec3 p) {
#ifdef MC_DERIVATIVE_LOD
    vec3 n=cross(dFdx(p),dFdy(p));
    n=n/max(length(n),0.0001);
    return n; // Derivative orientation already faces the visible side.
#else
    vec3 edge=min(fract(p+mcLightCameraFraction),1.0-fract(p+mcLightCameraFraction));
    vec3 n=edge.x<=edge.y&&edge.x<=edge.z?vec3(1.0,0.0,0.0):edge.y<=edge.z?vec3(0.0,1.0,0.0):vec3(0.0,0.0,1.0);
    return dot(n,-p)>=0.0?n:-n;
#endif
}
#endif

float mcVoxelSolid(vec3 cell, float slot) {
    if(min(min(cell.x,cell.y),cell.z)<0.0 || max(max(cell.x,cell.y),cell.z)>31.0)return 1.0;
    vec2 tile=vec2(mod(slot,4.0),floor(slot/4.0))*32.0;
    vec4 bytes=floor(texture2D(mcLightOcclusion,(tile+cell.yz+0.5)/vec2(128.0,72.0))*255.0+0.5);
    float b=cell.x<8.0?bytes.r:cell.x<16.0?bytes.g:cell.x<24.0?bytes.b:bytes.a;
    return mod(floor(b/exp2(mod(cell.x,8.0))),2.0);
}
float mcBrickSolid(vec3 brick,float slot) {
    float bits=floor(texture2D(mcLightOcclusion,(vec2(slot*8.0,64.0)+brick.yz+0.5)/vec2(128.0,72.0)).r*255.0+0.5);
    return mod(floor(bits/exp2(brick.x)),2.0);
}
float mcLightVisibilityFrom(vec3 from,vec3 to,float slot,float emitting) {
    vec3 delta=to-from;
    if(dot(delta,delta)<0.000001)return 1.0;
    vec3 first=floor(from),cell=first,last=floor(to);
    vec3 stride=sign(delta),positive=step(vec3(0.0),delta);
    // Keep even zero-axis reciprocals and 4-cell exits inside mediump range.
    vec3 inverse=1.0/max(abs(delta),vec3(0.0001));
    vec3 next=mix(fract(from),1.0-fract(from),positive)*inverse;
    vec3 cachedBrick=vec3(-1.0);float occupied=1.0;
    // A radius <=15 crosses at most ceil(15*sqrt(3))+3 cells. The
    // receiver offset is .035. Thirty visits cover every such segment.
    // Empty 4-cubed bricks skip several exact cell crossings in one visit.
    // No ray normalization/sqrt or extra sampler is needed for visibility.
    for(int hop=0;hop<30;++hop){
        if(min(min(cell.x,cell.y),cell.z)<0.0 || max(max(cell.x,cell.y),cell.z)>31.0)return 0.0;
        vec3 brick=floor(cell*0.25);
        if(any(notEqual(brick,cachedBrick))){occupied=mcBrickSolid(brick,slot);cachedBrick=brick;}
        if(occupied<0.5){
            vec3 exitTime=next+mix(mod(cell,4.0),3.0-mod(cell,4.0),positive)*inverse;
            float exit=min(exitTime.x,min(exitTime.y,exitTime.z));
            if(exit>=mcLightEndpoint)return 1.0;
            // Count exact fine-cell crossings on *every* axis. floor(rayPoint)
            // selects the wrong side of negative fine boundaries coincident
            // with a brick exit and can invent a blocker at a diagonal corner.
            vec3 crossings=max(vec3(0.0),floor((vec3(exit)-next)/inverse+1.00001));
            cell+=stride*crossings;next+=inverse*crossings;
            continue;
        }
        if(mcVoxelSolid(cell,slot)>0.5&&(emitting<.5||any(notEqual(cell,first))))return 0.0;
        if(max(max(abs(cell.x-last.x),abs(cell.y-last.y)),abs(cell.z-last.z))<0.5)return 1.0;
        float nearest=min(next.x,min(next.y,next.z));
        // Stop at the segment endpoint, including a receiver exactly on a
        // negative-facing cell boundary. Stepping all tied axes there can
        // otherwise skip "last" and trace beyond the receiver into a wall.
        if(nearest>=mcLightEndpoint)return 1.0;
        vec3 crossAxis=step(next,vec3(nearest+0.000001));
        cell+=stride*crossAxis;next+=inverse*crossAxis;
    }
    return 0.0;
}
// Existing custom shader calls retain the original exact occlusion contract.
float mcLightVisibility(vec3 from,vec3 to,float slot){return mcLightVisibilityFrom(from,to,slot,0.0);}
vec3 mcApplyLights(vec3 base,vec3 albedo,vec3 relativePosition,vec3 normal) {
    if(mcLightCount<0.5)return base;
    normal=normal/max(length(normal),0.001);
    vec3 local=vec3(0.0);
    for(int i=0;i<8;++i){
        if(float(i)>=mcLightCount)break;
        vec4 source=mcLightPositionRadius[i];
        vec3 toLight=source.xyz-relativePosition;
        float distanceSquared=dot(toLight,toLight);
        if(source.w<0.25 || distanceSquared>=source.w*source.w || mcLightColorIntensity[i].w<=0.0)continue;
        float facing=max(0.0,dot(normal,toLight/max(sqrt(distanceSquared),0.001)));
        if(facing<=0.0)continue;
        float q=distanceSquared/(source.w*source.w);
        float attenuation=(1.0-q)*(1.0-q)/(1.0+2.0*q);
        vec3 origin=mcLightGridOrigins[i];
        float emitting=mod(floor(mcLightSourceMask/exp2(float(i))),2.0);
        float visibility=mcLightVisibilityFrom(source.xyz-origin,relativePosition+normal*0.035-origin,float(i),emitting);
        local+=mcLightColorIntensity[i].rgb*(mcLightColorIntensity[i].w*attenuation*facing*visibility);
    }
    if(max(local.r,max(local.g,local.b))<=0.0)return base;
    // Compress irradiance before multiplying the material. A shoulder on
    // final pixels would flatten a checker/stone texture under many lamps.
    vec3 irradiance=base/max(albedo,vec3(0.01))+local;
    float peak=max(irradiance.r,max(irradiance.g,irradiance.b));
    float shoulder=peak<=0.85?peak:0.85+0.15*(1.0-exp(-(peak-0.85)/0.15));
    return albedo*irradiance*(shoulder/max(peak,0.001));
}
