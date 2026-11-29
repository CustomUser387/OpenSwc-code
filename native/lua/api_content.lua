-- Object-oriented content API. Extends the base API; never installs a render loop.
return function(pm, g, base)
local copy, position = base.copy, base.position
local function finite(n, label)
    assert(type(n)=="number" and n==n and math.abs(n)<math.huge, label..": ������������������ ���������������� ����������")
    return n
end
local Color={};Color.__index=Color
pm.Color=setmetatable(Color,{__call=function(_,r,g,b,a)
    local values={r,g,b,a==nil and 1 or a}
    for i=1,4 do local v=finite(values[i],"��������");assert(v>=0 and v<=1,"��������: �������������������� ���� 0 ���� 1; ������ 0..255 ���������������������� Color.rgb") end
    return setmetatable({r=values[1],g=values[2],b=values[3],a=values[4]},Color)
end})
function Color.rgb(r,g,b,a) return pm.Color(r/255,g/255,b/255,(a or 255)/255) end
function Color:withAlpha(a) return pm.Color(self.r,self.g,self.b,a) end
local Asset={};Asset.__index=Asset
local Glyph={};Glyph.__index=Glyph
local Actor={};Actor.__index=Actor
base.Actor=Actor
function base.actor(ctx,id)
    if not g.entities.get(id) then return nil end
    return setmetatable({_ctx=ctx,_id=id},Actor)
end
local Definition={};Definition.__index=Definition
local function raw(v)
    if type(v)~="table" then return v end
    local mt=getmetatable(v)
    if mt==Color then return {v.r,v.g,v.b,v.a} end
    if mt==pm.Vector3 then return {v.x,v.y,v.z} end
    if mt==Asset or mt==Actor then return v._id end
    if mt==pm.Item then return copy(v._data) end
    if mt==pm.Block then return {id=v.id,damage=v.damage} end
    if mt==Definition then return raw(v._data) end
    local result={};for k,value in pairs(v) do result[k]=raw(value) end;return result
end
local function reference(value)
    if getmetatable(value)==Asset or getmetatable(value)==Actor then return value._id end
    return value
end
base.raw=raw
local function definition(kind,id,name)
    assert(type(id)=="string" and id~="","����������������������: �������������� ������������������ ID, ���������������� purple_torch")
    return setmetatable({_kind=kind,_data={id=id,name=name or id}},Definition)
end
for _,entry in ipairs({{"ItemDefinition","items"},{"BlockDefinition","blocks"},{"ArmorDefinition","armor"},{"ModelDefinition","models"},{"AnimationDefinition","animations"},{"TextureAnimationDefinition","textureAnimations"},{"EntityDefinition","entities"},{"ParticleDefinition","particles"},{"SoundDefinition","audio"},{"ShaderDefinition","shaders"},{"RecipeDefinition","recipes"}}) do
    local kind=entry[2];pm[entry[1]]=function(id,name) return definition(kind,id,name) end
end
-- These setters expose engine fields without forcing beginners to learn JSON tables.
local setters={setTexture="texture",setTextures="textures",setStackSize="max_stack",setDurability="durability",setHardness="hardness",setSolid="solid",setOpaque="opaque",setFullBright="full_bright",setShape="shape",setRotationMode="rotation",setNumericId="numeric_id",setCategory="category",setSlot="slot",setDefense="defense",setFile="path",setGeometry="geometry",setModel="model",setHealth="health",setScale="scale",setInteractive="interactive",setInvulnerable="invulnerable",setLength="animation_length",setLoop="loop",setColor="color",setLifetime="lifetime",setSize="size",setEndSize="size_end",setFadeIn="fade_in",setVelocity="velocity",setSpread="spread",setFilter="filter",setTarget="target",setFragment="fragment",setVertex="vertex",setResolutionScale="resolution_scale"}
for method,field in pairs(setters) do
    Definition[method]=function(self,value) self._data[field]=value;return self end
end
function Definition:setOptions(values)
    assert(type(values)=="table","setOptions: ������������������ ��������������")
    for k,v in pairs(values) do self._data[k]=v end;return self
end
-- A single PNG (or atlas region) replaces this one Unicode character everywhere.
pm.GlyphDefinition=function(id,character)
    local value=definition("fonts",id);value._data.character=character;return value
end
function Definition:setCharacter(character) self._data.character=character;return self end
function Definition:setAdvance(pixels) self._data.advance=pixels;return self end
function Definition:setOffset(x,y) self._data.offset={x,y};return self end
function Definition:setRegion(x,y,width,height) self._data.region={x,y,width,height};return self end
function Definition:setFrameSize(width,height) self._data.frame_width=width;self._data.frame_height=height or width;return self end
function Definition:setFrames(frames) self._data.frames=frames;return self end
function Definition:setFrameRate(fps) self._data.fps=fps;return self end
function Definition:setPingPong(value) self._data.ping_pong=not not value;return self end
function Definition:setAutoPlay(value) self._data.autoplay=not not value;return self end
function Definition:setTextureAnimation(value) self._data.texture_animation=value;return self end
pm.Font={character=function(value) return g.fonts.character(value) end,
    codepoint=function(value) return g.fonts.codepoint(value) end}
function Glyph:getId() return self._id end
function Glyph:getText() return self._character end
function Glyph:getCodepoint() return self._codepoint end
function Glyph:remove() return g.fonts.remove(self._id) end
Glyph.__tostring=Glyph.getText
function Definition:setLight(level,color)
    self._data.light=level;self._data.light_color=color or pm.Color(1,1,1);return self
end
function Definition:setTool(tool,tier,speed)
    self._data.tool=tool;self._data.tier=tier or 0;self._data.tool_speed=speed or 1;return self
end
function Definition:addBox(from,to)
    self._data.boxes=self._data.boxes or {};table.insert(self._data.boxes,{from=from,to=to});return self
end
function Definition:setLayers(layer1,layer2) self._data.layer1=layer1;self._data.layer2=layer2 or layer1;return self end
function Definition:setCollisionSize(width,height) self._data.width=width;self._data.height=height;return self end
function Definition:setAnimation(name) self._data.animation=name;return self end
function Definition:setBone(name,channels)
    self._data.bones=self._data.bones or {};self._data.bones[name]=channels;return self
end
function Definition:setHandTransform(at,rotation,scale)
    self._data.hand={position=at,rotation=rotation,scale=scale};return self
end
function Definition:setUse(holdSeconds,tickSeconds,tap)
    self._data.use={hold_seconds=holdSeconds or .18,tick_interval=tickSeconds or .05,tap=not not tap};return self
end
function Definition:setIngredients(ingredients,width,height,shapeless)
    self._data.ingredients=ingredients;self._data.width=width or 2;self._data.height=height or 2;self._data.shapeless=not not shapeless;return self
end
function Definition:setResult(stack) self._data.output=stack;return self end
function Definition:toTable() return raw(self._data) end
local Content={};Content.__index=Content
local function asset(ctx,kind,id) return setmetatable({_ctx=ctx,_kind=kind,_id=id},Asset) end
function Content:_register(kind,value)
    assert(getmetatable(value)==Definition and value._kind==kind,"����������������������: ������������������ �������������������� ����������������������, ���������������� pm.BlockDefinition(...)")
    local data=raw(value._data);local result=g[kind].register(data)
    if kind=="items" or kind=="armor" then
        return pm.Item.get(result.id):setCustomName(data.name)
    elseif kind=="blocks" then
        local b=pm.Block.get(result.id);b.name=data.name;return b
    elseif kind=="fonts" then
        return setmetatable({_id=result.id,_character=result.character,_codepoint=result.codepoint},Glyph)
    end
    return asset(self._ctx,kind,result)
end
for _,entry in ipairs({{"registerItem","items"},{"registerBlock","blocks"},{"registerArmor","armor"},{"registerModel","models"},{"registerAnimation","animations"},{"registerTextureAnimation","textureAnimations"},{"registerEntity","entities"},{"registerParticle","particles"},{"registerSound","audio"},{"registerShader","shaders"},{"registerRecipe","recipes"},{"registerGlyph","fonts"}}) do
    local kind=entry[2];Content[entry[1]]=function(self,value) return self:_register(kind,value) end
end
function base.Plugin:getContent()
    if not self._content then self._content=setmetatable({_ctx=self},Content) end;return self._content
end
function base.Plugin:registerArmor(value) return g.armor.register(value) end
function pm.Block:asItem(count) return pm.Item.get(self:getId(),self:getDamage(),count or 1) end
function pm.Item:withCount(count) return self:clone():setCount(count) end
function pm.Item:playAnimation(animation,options) return g.items.playAnimation(self:getId(),reference(animation),raw(options or {})) end
function pm.Item:stopAnimation() return g.items.stopAnimation(self:getId()) end
function pm.Item:handPose(options) return g.items.handPose(self:getId(),raw(options)) end
function pm.Item:setTextureAnimation(animation) return g.textureAnimations.bindItem(self:getId(),reference(animation)) end
function pm.Item:clearTextureAnimation() return g.textureAnimations.bindItem(self:getId(),nil) end
function pm.Block:setTextureAnimation(animation) return g.textureAnimations.bindBlock(self:getId(),self:getDamage(),raw(animation)) end
function pm.Block:clearTextureAnimation() return g.textureAnimations.bindBlock(self:getId(),self:getDamage(),nil) end
function Asset:getId() return self._id end
function Asset:spawn(at,options)
    assert(self._kind=="entities","spawn �������������������� �� �������� ����������������")
    local data=raw(options or {});data.type=self._id;data.position=position(at)
    return setmetatable({_ctx=self._ctx,_id=g.entities.spawn(data)},Actor)
end
function Asset:emit(at,count,options)
    assert(self._kind=="particles","emit �������������������� �� ������������")
    local data=raw(options or {});data.position=position(at);data.count=count or 1
    return g.particles.emit(self._id,data)
end
function Asset:play(at,options)
    if self._kind=="textureAnimations" then return g.textureAnimations.play(self._id,raw(at or {})) end
    assert(self._kind=="audio","play �������������������� �� ����������")
    local data=raw(options or {});if at then data.position=position(at) end
    return g.audio.play(self._id,data)
end
function Asset:stop() if self._kind=="textureAnimations" then return g.textureAnimations.stop(self._id) end;assert(self._kind=="audio","stop �������������������� �� ����������");return g.audio.stop(self._id) end
function Asset:pause() assert(self._kind=="textureAnimations","pause: ���������� ���������������� ����������������");return g.textureAnimations.pause(self._id) end
function Asset:setFrame(frame) assert(self._kind=="textureAnimations","setFrame: ���������� ���������������� ����������������");return g.textureAnimations.setFrame(self._id,frame) end
function Asset:getState() assert(self._kind=="textureAnimations","getState: ���������� ���������������� ����������������");return g.textureAnimations.state(self._id) end
function Asset:getFrame() return self:getState().frame end
function Asset:remove() assert(self._kind=="textureAnimations","remove: ���������� ���������������� ����������������");return g.textureAnimations.remove(self._id) end
function Asset:use(options) assert(self._kind=="shaders","use �������������������� �� ��������������");return g.shaders.use(self._id,raw(options or {})) end
function Asset:setUniform(name,value) assert(self._kind=="shaders","uniform ������������������ �� ��������������");return g.shaders.setUniform(self._id,name,raw(value)) end
function Asset:setUniforms(values) assert(self._kind=="shaders","uniform ������������������ �� ��������������");return g.shaders.setUniforms(self._id,raw(values)) end
function Asset:clear()
    assert(self._kind=="shaders","clear �������������������� �� ��������������")
    -- Native clear is target-wide and only clears this mod's active shader.
    return g.shaders.clear(self._target)
end
local originalRegister=Content._register
function Content:_register(kind,value)
    local result=originalRegister(self,kind,value)
    if kind=="shaders" then result._target=value._data.target or "postprocess" end
    return result
end
function Actor:getId() return self._id end
function Actor:exists() return g.entities.get(self._id)~=nil end
function Actor:getPosition() local data=g.entities.get(self._id);return data and pm.Vector3(data.position) end
function Actor:getHealth() local data=g.entities.get(self._id);return data and data.health end
function Actor:teleport(at,smoothingSeconds) return g.entities.setPosition(self._id,position(at),{smoothing_seconds=smoothingSeconds or 0}) end
function Actor:setRotation(rotation) return g.entities.setRotation(self._id,raw(rotation)) end
function Actor:setScale(scale,smoothingSeconds) return g.entities.setScale(self._id,raw(scale),{smoothing_seconds=smoothingSeconds or 0}) end
function Actor:setNameTag(text) return g.entities.setName(self._id,text) end
function Actor:setVisible(value) return g.entities.setVisible(self._id,value) end
function Actor:setPose(values) return g.entities.setPose(self._id,raw(values)) end
function Actor:playAnimation(animation,options) return g.entities.playAnimation(self._id,reference(animation),raw(options or {})) end
function Actor:stopAnimation(reset) return g.entities.stopAnimation(self._id,not not reset) end
function Actor:setMaterial(shader,options)
    local data=raw(options or {});data.shader=reference(shader);return g.entities.setMaterial(self._id,data)
end
function Actor:setUniform(name,value) return g.entities.setUniform(self._id,name,raw(value)) end
function Actor:attachToCamera(options) return g.entities.attachCamera(self._id,raw(options)) end
function Actor:detachFromCamera() return g.entities.detachCamera(self._id) end
function Actor:damage(amount) return g.entities.damage(self._id,amount) end
function Actor:remove() if not self:exists() then return false end;return g.entities.remove(self._id) end
function base.Level:spawnEntity(entityType,at,options) return entityType:spawn(at,options) end
function base.Level:addParticle(at,particle,count,options) return particle:emit(at,count,options) end
function base.Level:addSound(at,sound,options) return sound:play(at,options) end

local Resources={};Resources.__index=Resources;base.Resources=Resources
function base.Plugin:getResources()
    if not self._resources then self._resources=setmetatable({_ctx=self},Resources) end;return self._resources
end
function Resources:exists(path) return g.resources.exists(path) end
function Resources:readText(path) return g.resources.readText(path) end
function Resources:readJson(path) return g.resources.readJson(path) end
function Resources:replaceTexture(target,path)
    assert(type(target)=="string" and target:sub(1,6)=="image/","����������������: ���������� �������� image/...; ������ ���������� ���������������������� replaceBlockTexture")
    return g.resources.override(target,path)
end
function Resources:replaceSound(target,path)
    assert(type(target)=="string" and target:sub(1,6)=="sound/","��������: ���������� �������� sound/... ������ ������������������ pm.Sounds")
    return g.resources.override(target,path)
end
function Resources:replaceGlyph(character,path,options)
    local value=pm.GlyphDefinition("glyph_"..string.format("%d",pm.Font.codepoint(character)),character)
        :setTexture(path):setOptions(options or {})
    return self._ctx:getContent():registerGlyph(value)
end
function Resources:restoreGlyph(character) return g.fonts.remove("glyph_"..string.format("%d",pm.Font.codepoint(character))) end
function Resources:replaceAllBlockTextures(path) return g.resources.overrideBlocks(path) end
function Resources:replaceBlockTexture(id,path,metadata)
    if getmetatable(id)==pm.Block then metadata=metadata or id:getDamage();id=id:getId() end
    local textures=base.loadModule("textures")
    local faces=textures[tostring(id)..":"..tostring(metadata or 0)]
    if not faces then return false,"������ ���������� ���������������� ������ ������������������ PNG �� ���������������� 0.14; ���������������������� replaceTexture �� ���������� ��������������" end
    -- Validate every source before changing anything; shared source tiles are replaced once.
    local overrides={}
    for face,target in pairs(faces) do
        local resource=type(path)=="string" and path or path[face] or path.all or path.side
        if resource then
            if overrides[target] and overrides[target]~=resource then return false,"������ ���������� �������������������� �������� PNG: �������������� ���� �������������������� ����������������" end
            if not g.resources.exists(resource) then return false,"������ �������������� ��������: "..resource end
            overrides[target]=resource
        end
    end
    for target,resource in pairs(overrides) do g.resources.override(target,resource) end
    return true
end
pm.Sounds={CLICK="sound/click.wav",STONE_STEP_1="sound/step/stone1.wav",WOOD_STEP_1="sound/step/wood1.wav"}

local Visuals={};Visuals.__index=Visuals
function base.Plugin:getVisuals()
    if not self._visuals then self._visuals=setmetatable({},Visuals) end;return self._visuals
end
function Visuals:lightWave(at,options) local data=raw(options or {});data.position=position(at);return g.particles.lightWave(data) end
function Visuals:beam(from,to,options) local data=raw(options or {});data.from=position(from);data.to=position(to);return g.particles.beam(data) end
function Visuals:shakeCamera(options) return g.camera.shake(raw(options or {})) end
function Visuals:setEnvironment(options) return g.world.setEnvironment(raw(options)) end

local Effect={};Effect.__index=Effect;pm.Effect=Effect
local effectIds={SPEED=1,SLOWNESS=2,HASTE=3,MINING_FATIGUE=4,STRENGTH=5,INSTANT_HEALTH=6,INSTANT_DAMAGE=7,JUMP_BOOST=8,NAUSEA=9,REGENERATION=10,RESISTANCE=11,FIRE_RESISTANCE=12,WATER_BREATHING=13,INVISIBILITY=14,BLINDNESS=15,NIGHT_VISION=16,HUNGER=17,WEAKNESS=18,POISON=19,WITHER=20,HEALTH_BOOST=21,ABSORPTION=22,SATURATION=23}
for k,v in pairs(effectIds) do Effect[k]=v end
function Effect.get(id) return setmetatable({_id=id,_duration=600,_level=1,_particles=false},Effect) end
function Effect:getId() return self._id end
function Effect:setDuration(ticks) self._duration=finite(ticks,"������������������������");return self end
function Effect:getDuration() return self._duration end
function Effect:setAmplifier(amplifier) self._level=amplifier+1;return self end
function Effect:getAmplifier() return self._level-1 end
function Effect:setVisible(value) self._particles=not not value;return self end
function Effect:clone() return Effect.get(self._id):setDuration(self._duration):setAmplifier(self._level-1):setVisible(self._particles) end
function base.Player:addEffect(value)
    assert(getmetatable(value)==Effect,"addEffect: ������������������ pm.Effect.get(...)")
    local ok,why=base.editAllowed(self._ctx,self:isLocalPlayer());if not ok then return false,why end
    return g.effects.apply{id=value._id,level=value._level,duration=value._duration/20,particles=value._particles}
end
function base.Player:removeEffect(id)
    local ok,why=base.editAllowed(self._ctx,self:isLocalPlayer());if not ok then return false,why end
    return g.effects.remove(id)
end
function base.Player:hasEffect(id) return g.world.getDimension().in_world and g.effects.get(id).active==true end
function base.Player:getEffects() return g.world.getDimension().in_world and g.effects.get() or {} end

for method,route in pairs({onItemUse="item_use",onItemUseBegin="item_use_begin",onItemUseTick="item_use_tick",onItemUseEnd="item_use_end",onItemUseCancel="item_use_cancel",onItemUseTap="item_use_tap",onEntityInteract="entity_interact",onEntityHurt="entity_hurt",onEntityDeath="entity_death",onUpdate="tick",onRender="render"}) do
    base.eventMap[method]={route,method=="onItemUse" or method=="onEntityInteract" or method=="onEntityHurt"}
end
function base.Event:getPosition() return pm.Vector3(self._raw.position or self._raw) end
function base.Event:getDeltaTime() return self._raw.dt or 0 end
function base.Event:getHeldSeconds() return self._raw.elapsed or 0 end
function base.Event:getOrigin() return self._raw.origin and pm.Vector3(self._raw.origin) end
function base.Event:getDirection() return self._raw.direction and pm.Vector3(self._raw.direction) end
end
