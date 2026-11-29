-- Thin readable camera/appearance objects; all paths and model animation run natively.
return function(pm,g,base)
local Path={};Path.__index=Path
pm.CameraPath={}
function pm.CameraPath.orbit(center)
    return setmetatable({_data={type="orbit",center=base.position(center),look_at=base.position(center),radius=8,height=3,duration=10,turns=1,start_angle_deg="current"},_transition=.6},Path)
end
local function target(player)
    assert(player and player.isLocalPlayer and player:isLocalPlayer(),"���������������� ������������ �������� ������������������������ ������������������ ��������������; ������ ���������� ���������������������� orbit")
    return {entity=g.player.localPlayer(),offset={x=0,y=1.2,z=0}}
end
function pm.CameraPath.follow(player)
    return setmetatable({_data={type="follow",target=target(player),distance=8,height=3,smoothing_seconds=.35,relative_to="target_yaw"},_transition=.6},Path)
end
function pm.CameraPath.pullback(player)
    return setmetatable({_data={type="pullback",target=target(player),from_distance=4,to_distance=16,height=3,duration=10,relative_to="target_yaw_at_start"},_transition=.6},Path)
end
local setters={setRadius="radius",setDistance="distance",setHeight="height",setDuration="duration",setTurns="turns",setLoop="loop",setLoopMode="loop_mode",setSmoothing="smoothing_seconds",setStartAngle="start_angle_deg",setRelativeTo="relative_to"}
for method,field in pairs(setters) do Path[method]=function(self,value) self._data[field]=value;return self end end
function Path:setLookAt(at) self._data.look_at=base.position(at);return self end
function Path:setOffset(at) assert(self._data.target,"Offset ������������������ �� follow/pullback");self._data.target.offset=base.position(at);return self end
function Path:setDistances(from,to) self._data.from_distance=from;self._data.to_distance=to;return self end
function Path:setTransition(seconds) self._transition=seconds;return self end
function Path:setFov(fov) self._fov=fov;return self end
function Path:hideInterface(value) self._hide=value~=false;return self end
local Camera={};Camera.__index=Camera
local Session={};Session.__index=Session
function base.Plugin:getCamera()
    if not self._camera then self._camera=setmetatable({_ctx=self},Camera) end;return self._camera
end
function Camera:stop() local active=self._active;self._active=nil;if active then active:close() end end
function Camera:_open(mode,priority)
    assert(g.world.getDimension().in_world,"�������������� �������������� �� ������")
    local previous=self._active
    local s=setmetatable({_camera=self,_raw=g.camera.openSession{mode=mode,priority=priority or 20},_closed=false},Session);self._active=s
    s._raw:onClosed(function()
        s._closed=true;if self._active==s then self._active=nil end
        if s._onClosed then s._onClosed(self._ctx:getPlayer(),s) end
    end)
    if previous then previous:close() end
    return s
end
function Camera:play(path)
    assert(getmetatable(path)==Path,"play: ������������������ pm.CameraPath.orbit/follow/pullback")
    local s=self:_open("scripted");if path._fov then s:setFov(path._fov) end
    s._raw:play(path._data,{enter_seconds=path._transition or 0});if path._hide then s:hideInterface(true) end
    return s
end
function Camera:freeFly(speed,smoothing)
    local s=self:_open("free",10);s._raw:enableTouchFlight{speed=speed or 12,smoothing_seconds=smoothing or .25};return s
end
function Session:close() if self._closed then return false end;self._raw:close();return true end
function Session:isOpen() return not self._closed end
function Session:getPosition() assert(not self._closed,"������������ ��������������");return pm.Vector3(self._raw:getPose().position) end
function Session:getTarget() assert(not self._closed,"������������ ��������������");return pm.Vector3(self._raw:getPose().target) end
function Session:setFov(value) self._raw:setFov(value);return self end
function Session:hideInterface(value)
    self._raw:hideInterface{hud=value~=false,chat=value~=false,mod_panels=value~=false,nametags=value~=false}
    if value~=false then self._raw:bindStopGesture("two_finger_double_tap") end
    return self
end
function Session:onClosed(callback) self._onClosed=callback;return self end
function Session:onCompleted(callback)
    self._raw:onCompleted(function() if callback then callback(self._camera._ctx:getPlayer(),self) end end);return self
end
local function available(player)
    if not g.world.getDimension().in_world then return false,"�������������� �������������� �� ������" end
    if not player:isLocalPlayer() and not g.players.get(player:getId()) then return false,"���������� ������ �������������� ������" end
    return true
end
function base.Player:setScale(value)
    local ok,why=available(self);if not ok then return false,why end
    return g.players.setScale(self:getId(),value)
end
function base.Player:getScale()
    local ok,why=available(self);if not ok then return nil,why end
    local data=g.players.appearance(self:getId());return data and data.scale
end
function base.Player:resetScale() local ok,why=available(self);if not ok then return false,why end;return g.players.resetScale(self:getId()) end
function base.Player:setModel(model,options)
    local ok,why=available(self);if not ok then return false,why end
    assert(type(model)=="table" and type(model.getId)=="function","setModel: ���������� ������������������������������������ ModelDefinition")
    return g.players.setModel(self:getId(),model:getId(),base.raw(options or {}))
end
function base.Player:resetModel() local ok,why=available(self);if not ok then return false,why end;return g.players.resetModel(self:getId()) end
function base.Player:playAnimation(clip,options)
    local ok,why=available(self);if not ok then return false,why end
    return g.players.playAnimation(self:getId(),type(clip)=="table" and clip:getId() or clip,base.raw(options or {}))
end
function base.Player:stopAnimation() local ok,why=available(self);if not ok then return false,why end;return g.players.stopAnimation(self:getId()) end
function base.Player:resetAppearance() local ok,why=self:resetModel();if not ok then return false,why end;return self:resetScale() end
end
