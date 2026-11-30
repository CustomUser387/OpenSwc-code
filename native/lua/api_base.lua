-- PocketMine-style conveniences for MegaCraft Lua mods. Loaded only on require.
local g = assert(game, "PocketMine API: �������������� API ������ ���� ����������������������")
local pm = { API_VERSION = "1.6.0", TICKS_PER_SECOND = 20 }
local moduleRoot = "pocketmine"
local function loadModule(name) return require(moduleRoot .. "." .. name) end
local function copy(value)
    if type(value) ~= "table" then return value end
    local result = {}; for k, v in pairs(value) do result[k] = copy(v) end; return result
end
local function number(value, name)
    assert(type(value) == "number" and value == value and math.abs(value) < math.huge, name .. ": ������������������ ����������")
    return value
end
local function ticks(value)
    number(value, "��������"); assert(value >= 1 and value <= 1728000 and value % 1 == 0, "�������������� ���������� ���������� ����������: 20 = 1 ��������������")
    return value / 20
end
local function class(methods, factory)
    methods.__index = methods; return setmetatable(methods, { __call = function(_, ...) return factory(...) end })
end

local Vector = {}
pm.Vector3 = class(Vector, function(x, y, z)
    if type(x) == "table" then x, y, z = x.x or x[1], x.y or x[2], x.z or x[3] end
    return setmetatable({ x = number(x or 0, "X"), y = number(y or 0, "Y"), z = number(z or 0, "Z") }, Vector)
end)
function Vector:getX() return self.x end
function Vector:getY() return self.y end
function Vector:getZ() return self.z end
function Vector:add(x, y, z) local v = pm.Vector3(x, y, z); return pm.Vector3(self.x + v.x, self.y + v.y, self.z + v.z) end
function Vector:subtract(x, y, z) local v = pm.Vector3(x, y, z); return pm.Vector3(self.x - v.x, self.y - v.y, self.z - v.z) end
function Vector:distance(v) return math.sqrt((self.x-v.x)^2 + (self.y-v.y)^2 + (self.z-v.z)^2) end
function Vector:floor() return pm.Vector3(math.floor(self.x), math.floor(self.y), math.floor(self.z)) end
function Vector:clone() return pm.Vector3(self) end
local function position(v) v = pm.Vector3(v); return { x=v.x, y=v.y, z=v.z } end

local Item = {}; Item.__index = Item
local function item(raw) return setmetatable({ _data = copy(raw or {id="0",count=0,damage=0}) }, Item) end
pm.Item = Item
function Item.get(id, damage, count)
    assert(type(id)=="number" or type(id)=="string", "Item.get: ���������� ���������������� ID ������ ������������������ ID ���������������� ����������������")
    return item({ id=tostring(id), damage=damage or 0, count=count or 1 })
end
function Item:getId() return tonumber(self._data.id) or self._data.id end
function Item:getDamage() return self._data.damage or 0 end
function Item:getCount() return self._data.count or 0 end
function Item:getName() return self._data.custom_name ~= "" and self._data.custom_name or self._data.name or tostring(self:getId()) end
function Item:setCount(n) self._data.count=number(n,"��������������������"); return self end
function Item:setDamage(n) self._data.damage=number(n,"����������/��������������"); return self end
function Item:setCustomName(name) self._data.custom_name=tostring(name); return self end
function Item:hasCustomName() return self._data.custom_name ~= nil and self._data.custom_name ~= "" end
function Item:isNull() return self:getCount() <= 0 or self:getId() == 0 end
function Item:clone() return item(self._data) end
local ids={AIR=0,STONE=1,GRASS=2,DIRT=3,COBBLESTONE=4,PLANKS=5,WOOD=5,BEDROCK=7,LOG=17,GLASS=20,TORCH=50,CHEST=54,DIAMOND_BLOCK=57,CRAFTING_TABLE=58,FURNACE=61,IRON_PICKAXE=257,DIAMOND=264,DIAMOND_PICKAXE=278,STICK=280}
for name,id in pairs(ids) do Item[name]=id end

local Block = {}; Block.__index = Block; pm.Block = Block
function Block.get(id, damage) return setmetatable({ id=id, damage=damage or 0 },Block) end
function Block:getId() return tonumber(self.id) or self.id end
function Block:getDamage() return self.damage end
function Block:getPosition() return self._position and self._position:clone() end
function Block:getLevel() return self._level end
for name,id in pairs(ids) do if id<256 then Block[name]=id end end

local Player, Level, Inventory, Plugin = {}, {}, {}, {}
Player.__index=Player;Level.__index=Level;Inventory.__index=Inventory;Plugin.__index=Plugin
local function editAllowed(ctx, localPlayer)
    if localPlayer==false then return false,"���������������� �������������� ������������ ���������� �������������������� ������ ������������" end
    local dim=g.world.getDimension()
    if not dim.in_world then return false,"�������������� �������������� �� ������" end
    if dim.online then return false,"������ ������������������ ���������������� �� ������������������ ��������; ���� �������������� ������������������ ������������ ������������" end
    return true
end
local function level(ctx,id) return setmetatable({_ctx=ctx,_id=id or g.world.getDimension().id},Level) end
local function player(ctx,raw)
    return setmetatable({_ctx=ctx,_id=raw and raw.id or "local",_snapshot=raw},Player)
end
function Player:_read()
    local data=self._id=="local" and g.player.get() or g.players.get(self._id)
    if data then self._snapshot=data end; return data or self._snapshot or {}
end
function Player:getName() return self:_read().name or "Steve" end
function Player:getId() return self._id end
function Player:getEntityId() return self:_read().entity_id end
function Player:isLocalPlayer() return self._id=="local" end
function Player:isOnline() return self._ctx._joined and (self:isLocalPlayer() or g.players.get(self._id)~=nil) end
function Player:getPosition() return pm.Vector3(self:_read().position) end
function Player:getX() return self:getPosition().x end
function Player:getY() return self:getPosition().y end
function Player:getZ() return self:getPosition().z end
function Player:getLevel() return level(self._ctx) end
function Player:getHealth() return self:_read().health end
function Player:getMaxHealth() return self:_read().max_health end
function Player:getFood() return self:_read().food end
function Player:getGamemode() return self:_read().creative and 1 or 0 end
function Player:getAllowFlight() return self:_read().allow_flying==true end
function Player:isFlying() return self:_read().flying==true end
function Player:sendMessage(text) return g.chat.print(tostring(text)) end
function Player:sendPopup(text) return g.ui.toast(tostring(text)) end
function Player:chat(text) return g.chat.send(tostring(text)) end
function Player:getInventory() return setmetatable({_ctx=self._ctx,_player=self},Inventory) end
local function changePlayer(self,operation,value)
    local ok,why=editAllowed(self._ctx,self:isLocalPlayer());if not ok then return false,why end
    return g.player[operation](value)
end
function Player:teleport(v) return changePlayer(self,"setPosition",position(v)) end
function Player:setHealth(n) return changePlayer(self,"setHealth",number(n,"����������������")) end
function Player:setFood(n) return changePlayer(self,"setFood",number(n,"������")) end
function Player:setAllowFlight(enabled) return changePlayer(self,"setAllowFlying",not not enabled) end
function Player:setFlying(enabled) return changePlayer(self,"setFlying",not not enabled) end
function Player:setGamemode(mode)
    assert(mode==0 or mode==1,"���������������������������� ������������ 0 (������������������) �� 1 (��������������������)")
    return changePlayer(self,"setGameMode",mode==1 and "creative" or "survival")
end
local function inventoryAllowed(self) return editAllowed(self._ctx,self._player:isLocalPlayer()) end
function Inventory:getItem(slot)
    if not self._player:isLocalPlayer() then return nil,"������������������ �������������� ������������ ��������������������" end
    return item(g.inventory.get(slot))
end
function Inventory:getItemInHand()
    if not self._player:isLocalPlayer() then return item(self._player:_read().held) end
    return item(g.inventory.held())
end
function Inventory:getContents()
    if not self._player:isLocalPlayer() then return nil,"������������������ �������������� ������������ ��������������������" end
    local result={};for i,v in ipairs(g.inventory.get()) do result[i-1]=item(v) end;return result
end
function Inventory:setItem(slot,value)
    local ok,why=inventoryAllowed(self);if not ok then return false,why end
    assert(getmetatable(value)==Item,"setItem: ������������������ Item.get(...)")
    return g.inventory.set(slot,copy(value._data))
end
function Inventory:addItem(...)
    local ok,why=inventoryAllowed(self);if not ok then return nil,why end
    local leftovers={};for _,value in ipairs({...}) do
        assert(getmetatable(value)==Item,"addItem: ������������������ Item.get(...)")
        local rest=item(g.inventory.give(copy(value._data)));if not rest:isNull() then leftovers[#leftovers+1]=rest end
    end;return leftovers
end
function Level:getName() return self._ctx._worldNames[self._id] or tostring(self._id) end
function Level:getFolderName() return tostring(self._id) end
function Level:getTime() return g.world.getTime() end
function Level:isNetworkWorld() return g.world.getDimension().online==true end
function Level:setTime(value)
    local ok,why=editAllowed(self._ctx);if not ok then return false,why end
    return g.world.setTime(number(value,"����������"),false)
end
function Level:setRaining(value)
    local ok,why=editAllowed(self._ctx);if not ok then return false,why end;return g.world.setWeather(not not value)
end
function Level:getBlock(v)
    local p=pm.Vector3(v):floor();local raw=g.world.getBlock(position(p));local b=Block.get(raw.id,raw.data)
    b._position=p;b._level=self;b.loaded=raw.loaded;return b
end
function Level:setBlock(v,b)
    local ok,why=editAllowed(self._ctx);if not ok then return false,why end
    assert(getmetatable(b)==Block,"setBlock: ������������������ Block.get(...)")
    return g.world.setBlock(position(pm.Vector3(v):floor()),b.id,b.damage)
end
function Level:open()
    if not self._ctx._worldNames[self._id] then return false,"������������������ ���������� ��������, ������������������������������������ �������� ����������" end
    return g.worlds.enter(self._id)
end

local Handler={};Handler.__index=Handler
function Handler:getTaskId() return self._id end
function Handler:isCancelled() return not self._alive end
function Handler:cancel()
    if not self._alive then return end;self._alive=false
    if self._native then self._native:cancel();self._native=nil end
    self._scheduler._tasks[self._id]=nil
end
local Scheduler={};Scheduler.__index=Scheduler
function Scheduler:getCurrentTick() return math.floor(self._clock+1e-7) end
function Scheduler:_arm(task)
    if not task._alive or not self._ctx._joined then return end
    local epoch=self._epoch
    local function run()
        if not task._alive or epoch~=self._epoch or not self._ctx._joined then return end
        if type(task._callback)=="function" then task._callback(self:getCurrentTick())
        else task._callback:onRun(self:getCurrentTick()) end
        if not task._repeat then task:cancel() end
    end
    if task._delay then
        task._native=g.timers.after(task._delay,function()
            run();if task._alive and task._repeat and epoch==self._epoch then task._native=g.timers.every(task._period,run) end
        end)
    else task._native=g.timers.every(task._period,run) end
end
function Scheduler:_create(callback,period,delay,repeating)
    assert(type(callback)=="function" or (type(callback)=="table" and type(callback.onRun)=="function"),"������������: ������������������ function() ... end ������ �������������� �� onRun")
    if not self._clockHandle then self._clockHandle=g.events.on("tick",function(e) if self._ctx._joined then self._clock=self._clock+e.dt*20 end end,{interval=.05}) end
    self._next=self._next+1
    local task=setmetatable({_id=self._next,_scheduler=self,_callback=callback,_period=period and ticks(period),_delay=delay and ticks(delay),_repeat=repeating,_alive=true},Handler)
    self._tasks[task._id]=task;self:_arm(task);return task
end
function Scheduler:scheduleRepeatingTask(callback,period) return self:_create(callback,period,nil,true) end
function Scheduler:scheduleDelayedTask(callback,delay) return self:_create(callback,nil,delay,false) end
function Scheduler:scheduleDelayedRepeatingTask(callback,delay,period) return self:_create(callback,period,delay,true) end
function Scheduler:cancelTask(id) local task=type(id)=="table" and id or self._tasks[id];if task then task:cancel() end end
function Scheduler:cancelAllTasks() local tasks={};for _,task in pairs(self._tasks) do tasks[#tasks+1]=task end;for _,task in ipairs(tasks) do task:cancel() end end
function Scheduler:_pause()
    self._epoch=self._epoch+1;for _,task in pairs(self._tasks) do if task._native then task._native:cancel();task._native=nil end end
end
function Scheduler:_resume() self:_pause();for _,task in pairs(self._tasks) do self:_arm(task) end end

local Event={};Event.__index=Event
function Event:getPlayer() return self._ctx:getPlayer() end
function Event:getMessage() return self._raw.text or "" end
function Event:getEventName() return self._name end
function Event:isCancelled() return self._cancelled end
function Event:setCancelled(value)
    assert(self._cancellable,"������ �������������� ���������������� ������������������������ �� ���� ������������������������ ������������")
    self._cancelled=value~=false
end
local function eventBlock(ctx, raw)
    local state, at = raw.block or raw, raw.position or raw
    local b = Block.get(state.id or 0, state.data)
    b._position = pm.Vector3(at); b._level = level(ctx)
    return b
end
function Event:getBlock() return eventBlock(self._ctx, self._raw) end
function Event:getItem()
    local actor=self:getPlayer()
    return actor and actor:getInventory():getItemInHand() or item()
end
function Event:getFrom() return self._from and self._from:clone() end
function Event:getTo() return self._to and self._to:clone() end
local function event(ctx,name,raw,cancellable)
    return setmetatable({_ctx=ctx,_name=name,_raw=raw or {},_cancellable=cancellable or false,_cancelled=false},Event)
end
local eventMap={onBlockBreak={"block_break",true},onBlockPlace={"block_place",true},onPlayerInteract={"block_interact",true},onMessageReceived={"chat_receive",true},onPlayerMove={"player_move",false},onPlayerDeath={"player_death",false},onPlayerRespawn={"player_respawn",false}}
local Manager={};Manager.__index=Manager
function Manager:registerEvents(listener,owner)
    assert(type(listener)=="table" and (owner==nil or owner==self._ctx),"registerEvents: ���������� listener �� �������������� plugin")
    if self._listeners[listener] then return listener end;self._listeners[listener]=true;self._order[#self._order+1]=listener
    for method,route in pairs(eventMap) do
        if type(listener[method])=="function" and not self._wired[method] then
            self._wired[method]=g.events.on(route[1],function(raw)
                local e=event(self._ctx,method,raw,route[2] and (not raw or raw.cancellable~=false))
                if method=="onPlayerMove" then e._from=self._ctx._lastPosition or pm.Vector3(raw.position);e._to=pm.Vector3(raw.position);self._ctx._lastPosition=e._to end
                self:_dispatch(method,e);return not e._cancelled
            end)
        end
    end
    if type(listener.onPlayerChat)=="function" then self._ctx:_wireChat() end
    return listener
end
function Manager:_dispatch(method,e)
    local listeners={};for _,listener in ipairs(self._order) do listeners[#listeners+1]=listener end
    for _,listener in ipairs(listeners) do if type(listener[method])=="function" then listener[method](listener,e) end end
end

local Server={};Server.__index=Server
function Server:getScheduler() return self._ctx:getScheduler() end
function Server:getPluginManager() return self._ctx._manager end
function Server:isNetworkGame() return g.world.getDimension().online==true end
function Server:getOnlinePlayers()
    if not g.world.getDimension().in_world then return {} end
    local result={};for _,raw in ipairs(g.players.list()) do result[#result+1]=player(self._ctx,raw) end;return result
end
function Server:getPlayer(name)
    for _,p in ipairs(self:getOnlinePlayers()) do if p:getName():lower()==tostring(name):lower() then return p end end
end
function Server:getDefaultLevel() return level(self._ctx) end
local Config={};Config.__index=Config
function Config:get(key,fallback) local v=self._values[key];if v==nil then return copy(fallback) end;return copy(v) end
function Config:set(key,value) assert(type(key)=="string","�������� �������������� ������������ �������� ��������������");self._values[key]=copy(value);return self end
function Config:exists(key) return self._values[key]~=nil end
function Config:getAll() return copy(self._values) end
function Config:save() return g.storage.set("pocketmine.config",self._values) end
local Settings={};Settings.__index=Settings
function Settings:toggle(id,name,default) return g.settings.toggle{id=id,name=name,default=default} end
function Settings:text(id,name,default) return g.settings.text{id=id,name=name,default=default} end
function Settings:slider(id,name,options) local v=copy(options);v.id=id;v.name=name;return g.settings.slider(v) end

function Plugin:getServer() return self._server end
function Plugin:getScheduler() return self._scheduler end
function Plugin:getPlayer() return self._player end
function Plugin:getLevel() return level(self) end
function Plugin:getGame() return g end
function Plugin:getName() return self._name end
function Plugin:isEnabled() return self._enabled end
function Plugin:getSettings() return self._settings end
function Plugin:getConfig()
    if not self._config then self._config=setmetatable({_values=g.storage.get("pocketmine.config",{})},Config) end
    return self._config
end
function Plugin:saveDefaultConfig(defaults)
    local config=self:getConfig();local changed=false
    for key,value in pairs(defaults or {}) do if not config:exists(key) then config:set(key,value);changed=true end end
    if changed then config:save() end;return config
end
function Plugin:saveConfig() return self:getConfig():save() end
function Plugin:getLogger()
    local function log(_,text) return self:getPlayer():sendMessage("��7["..self:getName().."] ��r"..tostring(text)) end
    return {info=log,warning=log,error=log}
end
function Plugin:registerCommand(name,callback)
    name=tostring(name):gsub("^/",""):lower();assert(name:match("^[a-z0-9_%-]+$") and type(callback)=="function","��������������: ������������������ ������ ������ ���������������� �� function(player, args)")
    assert(not self._commands[name],"�������������� ������ ��������������������������������: /"..name);self._commands[name]=callback;self:_wireChat()
end
function Plugin:_wireChat()
    if self._chatHandle then return end
    self._chatHandle=g.events.on("chat_send",function(raw)
        local text=raw.text or "";local name,tail=text:match("^/([^%s]+)%s*(.*)$");local callback=name and self._commands[name:lower()]
        if callback then local args={};for word in tail:gmatch("%S+") do args[#args+1]=word end;callback(self:getPlayer(),args);return false end
        local e=event(self,"onPlayerChat",raw,true);self._manager:_dispatch("onPlayerChat",e);return not e._cancelled
    end)
end
function Plugin:createFlatWorld(id,name)
    local full=g.worlds.register{id=id,name=name or id,generator="flat",spawn={.5,5,.5},mode="creative",allow_flying=true,time=6000,time_running=false}
    self._worldNames[full]=name or id;return level(self,full)
end
function Plugin:registerBlock(definition) return g.blocks.register(definition) end
function Plugin:registerItem(definition) return g.items.register(definition) end
function Plugin:addButton(id,label,callback)
    return g.ui.gameButton{id=id,label=label,onPress=function() callback(self:getPlayer()) end}
end
function Plugin:_join(raw)
    if self._joined then return end;self._joined=true;self._lastPosition=self:getPlayer():getPosition();self._scheduler:_resume()
    if self._ui then self._ui:_enter() end
    self._manager:_dispatch("onPlayerJoin",event(self,"onPlayerJoin",raw))
end
function Plugin:_leave(raw)
    if not self._joined then return end;self._joined=false;self._scheduler:_pause()
    if self._ui then self._ui:_leave() end
    self._manager:_dispatch("onPlayerQuit",event(self,"onPlayerQuit",raw))
end
function Plugin:__megacraft_bootstrap()
    assert(not self._booted,"�������� ������������ PluginBase ���������������������� �������� ������");self._booted=true;self._enabled=false
    self._manager:registerEvents(self,self)
    g.events.on("world_enter",function(raw) self:_join(raw) end)
    g.events.on("world_leave",function(raw) self:_leave(raw) end)
    g.lifecycle.onWorldLeave(function() self:_leave() end)
    g.lifecycle.onDisable(function()
        self._enabled=false;self._scheduler:cancelAllTasks()
        if self.onDisable then self:onDisable() end
    end)
    if self.onLoad then self:onLoad() end
    self._enabled=true
    if self.onEnable then self:onEnable() end
    if g.world.getDimension().in_world then self:_join() end
end
function pm.PluginBase(name)
    local self=setmetatable({_name=name or g.runtime.info().id,_enabled=false,_joined=false,_commands={},_worldNames={}},Plugin)
    self._player=player(self);self._server=setmetatable({_ctx=self},Server);self._settings=setmetatable({},Settings)
    self._scheduler=setmetatable({_ctx=self,_tasks={},_next=0,_epoch=0,_clock=0},Scheduler)
    self._manager=setmetatable({_ctx=self,_listeners={},_order={},_wired={}},Manager);return self
end
pm.TextFormat={BLACK="��0",DARK_BLUE="��1",DARK_GREEN="��2",DARK_AQUA="��3",DARK_RED="��4",DARK_PURPLE="��5",GOLD="��6",GRAY="��7",DARK_GRAY="��8",BLUE="��9",GREEN="��a",AQUA="��b",RED="��c",LIGHT_PURPLE="��d",YELLOW="��e",WHITE="��f",OBFUSCATED="��k",BOLD="��l",STRIKETHROUGH="��m",UNDERLINE="��n",ITALIC="��o",RESET="��r",EOL="\n"}
pm.Player={SURVIVAL=0,CREATIVE=1}
local extensions={
    Plugin=Plugin, Player=Player, Level=Level, Inventory=Inventory, Event=Event, eventMap=eventMap,
    copy=copy, position=position, editAllowed=editAllowed, item=item, player=player, block=eventBlock,
    loadModule=loadModule
}
loadModule("content")(pm,g,extensions)
loadModule("ui")(pm,g,extensions)
loadModule("camera")(pm,g,extensions)
loadModule("gameplay")(pm,g,extensions)
local NetworkStatus={connected=false,host=nil,port=nil,server_id="",detail="",latency=0}
g.events.on("network_status",function(e)
    if type(e)~="table" then return end
    NetworkStatus.connected=e.online==true
    NetworkStatus.host=e.host
    NetworkStatus.port=e.port
    NetworkStatus.server_id=e.server_id or ""
    NetworkStatus.detail=e.detail or ""
    NetworkStatus.latency=e.latency or 0
end)
pm.NetworkStatus=NetworkStatus
return pm
