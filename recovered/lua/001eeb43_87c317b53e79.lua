-- Small declarative builders; native widgets/windows handle drawing and gestures.
return function(pm,g,base)
local raw,copy=base.raw,base.copy
local Element={};Element.__index=Element
local UI={};UI.__index=UI
local Handle={};Handle.__index=Handle
local WindowDefinition={};WindowDefinition.__index=WindowDefinition
local Window={};Window.__index=Window
local Inventory={};Inventory.__index=Inventory
local function id(value)
    assert(type(value)=="string" and #value<=80 and value:match("^[a-z0-9_.%-]+$"),"UI: ID ��� ������������������ ������������������ ����������, ����������, ����������, ���������� ������ ��������������������������")
    return value
end
local types={Button="button",Label="label",Image="image",Panel="panel",ProgressBar="progress",Toggle="toggle",Slider="slider",Slot="slot",SlotGrid="grid",PlayerInventory="player_inventory"}
for name,kind in pairs(types) do
    pm[name]=function(key,text) return setmetatable({_data={id=id(key),type=kind,text=text or ""}},Element) end
end
local setters={setText="text",setTexture="texture",setPressedTexture="pressed_texture",setStyle="style",setFontSize="font_size",setColor="color",setBackground="background",setValue="value",setVisible="visible",setEnabled="enabled",setSelected="selected",setAlign="align",setSlot="slot",setOutput="output",setOrder="order"}
for method,field in pairs(setters) do Element[method]=function(self,value) self._data[field]=value;return self end end
function Element:setPosition(x,y) self._data.x=x;self._data.y=y;return self end
function Element:setSize(w,h) self._data.width=w;self._data.height=h;return self end
function Element:setRange(min,max,step) self._data.min=min;self._data.max=max;self._data.step=step or 1;return self end
function Element:setGrid(first,count,columns,cell) self._data.slot=first;self._data.count=count;self._data.columns=columns;self._data.cell=cell or 18;return self end
function Element:setFilter(values)
    self._data.accepts={};for _,v in ipairs(values) do self._data.accepts[#self._data.accepts+1]=type(v)=="table" and v:getId() or v end;return self
end
function Element:onClick(callback) assert(type(callback)=="function","onClick: ���������� ��������������");self._click=callback;return self end
function Element:onChange(callback) assert(type(callback)=="function","onChange: ���������� ��������������");self._change=callback;return self end
function pm.WindowDefinition(key,title,width,height)
    width=width or 320;height=height or 220
    local elements={}
    if title and title~="" then elements[1]=pm.Label("window_title",title):setPosition(8,2):setSize(width-32,18) end
    return setmetatable({_id=id(key),_title=title or "",_width=width,_height=height,_elements=elements},WindowDefinition)
end
function WindowDefinition:add(element)
    assert(getmetatable(element)==Element,"�� �������� ���������������������� pm.Button, Label, Slider ������ ������������ UI-��������������")
    self._elements[#self._elements+1]=element;return self
end
function WindowDefinition:setSlotCount(count) self._slots=count;return self end
function WindowDefinition:setPortrait(layout) assert(getmetatable(layout)==WindowDefinition,"�������������������� �������������������� ��� WindowDefinition");self._portrait=layout;return self end
function WindowDefinition:onClose(callback) self._close=callback;return self end
function base.Plugin:getUi()
    if not self._ui then self._ui=setmetatable({_ctx=self,_windows={},_instances={},_screen={}},UI) end;return self._ui
end
function base.Plugin:getHud() return self:getUi() end
function UI:showToast(text) return g.ui.toast(text) end
local function live(handle) assert(not handle._removed,"UI-�������������� ������ ������������") end
function Handle:_patch(patch)
    live(self);local data=raw(patch)
    if self._button then
        local methods={text="setLabel",visible="setVisible",enabled="setEnabled",texture="setTexture",pressed_texture="setPressedTexture",style="setStyle",font_size="setFontSize",selected="setSelected"}
        for field in pairs(data) do assert(methods[field] or field=="x" or field=="y" or field=="width" or field=="height","�������� ���������������� ���� ���������������� �� ���������������� ������������") end
        if data.x~=nil then self._button:setPosition(data.x,data.y or self._data.y) end
        if data.width~=nil then self._button:setSize(data.width,data.height or self._data.height) end
        for field,value in pairs(data) do if methods[field] then self._button[methods[field]](self._button,value) end end
    elseif self._widget then
        if data.enabled~=nil or data.selected~=nil or data.style~=nil or data.pressed_texture~=nil then error("�������� ���������������� ������������������ �� ������������") end
        if data.visible~=nil then data.visible=data.visible and self._ctx._joined end
        if self._data.type=="rect" and data.background then data.color=data.background;data.background=nil end
        g.hud.updateWidget(self._widget,data)
    elseif self._window then
        for key in pairs(data) do assert(key=="text" or key=="value" or key=="visible" or key=="enabled" or key=="color","�� �������� ������������������������ �� ���������������� ���������������� ���� ����������������������") end
        if self._window._ready then g.windows.update(self._window._instance,{[self._data.id]=data}) end
    end
    for key,value in pairs(patch) do self._data[key]=value end;return self
end
for method,field in pairs(setters) do Handle[method]=function(self,value) return self:_patch({[field]=value}) end end
function Handle:setPosition(x,y) return self:_patch({x=x,y=y}) end
function Handle:setSize(w,h) return self:_patch({width=w,height=h}) end
function Handle:getText() return self._data.text or "" end
function Handle:getValue() if self._data.value==nil then return 0 end;return self._data.value end
function Handle:isVisible() return not self._removed and self._data.visible~=false end
function Handle:onClick(callback) assert(type(callback)=="function");self._click=callback;return self end
function Handle:onChange(callback) assert(type(callback)=="function");self._change=callback;return self end
function Handle:remove()
    if self._removed then return false end
    assert(not self._window,"�������������� �������� �������������������� ���������� setVisible(false)")
    if self._widget then g.hud.removeWidget(self._widget) else self._button:setVisible(false);self._button:setEnabled(false) end
    self._removed=true;return true
end
function UI:_enter()
    for _,h in ipairs(self._screen) do if h._widget and not h._removed then g.hud.updateWidget(h._widget,{visible=h._data.visible~=false}) end end
end
function UI:_leave()
    for _,h in ipairs(self._screen) do if h._widget and not h._removed then g.hud.updateWidget(h._widget,{visible=false}) end end
    for _,w in pairs(self._windows) do w._ready=false;w._open=false end
end
function UI:addButton(element)
    assert(getmetatable(element)==Element and element._data.type=="button","addButton: ������������������ pm.Button(...)")
    local data=raw(element._data);data.x=data.x or .85;data.y=data.y or .4;data.width=data.width or .12;data.height=data.height or .08
    local h=setmetatable({_ctx=self._ctx,_data=copy(data),_click=element._click},Handle)
    data.label=data.text;data.onPress=function() if not h._removed and h._click then h._click(self._ctx:getPlayer(),h) end end
    h._button=g.ui.button(data);self._screen[#self._screen+1]=h;return h
end
function UI:add(element)
    assert(getmetatable(element)==Element,"add: ������������������ UI-��������������")
    if element._data.type=="button" then return self:addButton(element) end
    local kinds={label="text",image="image",panel="rect",progress="bar"};local kind=kinds[element._data.type]
    assert(kind,"��������������������������, ���������������� �� ������������ ���������������������� �� ��������")
    local data=raw(element._data);data.type=kind;local h=setmetatable({_ctx=self._ctx,_data=copy(data)},Handle)
    data.visible=data.visible~=false and self._ctx._joined
    if kind=="rect" and data.background then data.color=data.background;h._data.color=h._data.background;h._data.background=nil end
    h._widget=g.hud.widget(data);self._screen[#self._screen+1]=h;return h
end
UI.addLabel=UI.add;UI.addImage=UI.add;UI.addProgressBar=UI.add;UI.addPanel=UI.add
local function layout(def)
    local result={width=def._width,height=def._height,title=def._title,elements={}}
    for _,element in ipairs(def._elements) do result.elements[#result.elements+1]=raw(element._data) end
    return result
end
function UI:_windowEvents()
    if self._windowWired then return end;self._windowWired=true
    g.events.on("window_action",function(event)
        local w=self._instances[event.id];if not w then return end
        local e=w._elements[event.element];if not e then return end
        local value=e._data.type=="toggle" and event.value>.5 or event.value
        if e._data.type=="toggle" then value=event.value>.5 end
        e._data.value=value
        if e._data.type=="button" then if e._click then e._click(self._ctx:getPlayer(),e,w) end
        elseif e._change then e._change(self._ctx:getPlayer(),value,e,w) end
    end)
    g.events.on("container_close",function(event)
        local w=self._instances[event.id];if w then w._open=false;if w._close then w._close(self._ctx:getPlayer(),w) end end
    end)
end
function UI:createWindow(def)
    assert(getmetatable(def)==WindowDefinition,"createWindow: ������������������ pm.WindowDefinition(...)")
    assert(not self._windows[def._id],"���������� �������� ������ ��������������")
    local source=layout(def);source.id=def._id;if def._portrait then source.portrait=layout(def._portrait) end
    local w=setmetatable({_ctx=self._ctx,_ui=self,_title=def._title,_elements={},_slots=def._slots or 1,_inventory=false,_initial={},_ready=false,_open=false,_close=def._close},Window)
    for _,definition in ipairs(def._portrait and {def,def._portrait} or {def}) do
        for _,e in ipairs(definition._elements) do
            local d=e._data
            if d.type=="slot" or d.type=="grid" or d.type=="player_inventory" then w._inventory=true end
            if d.type=="slot" or d.type=="grid" then w._slots=math.max(w._slots,(d.slot or 0)+(d.type=="slot" and 1 or d.count or 1)) end
            if not w._elements[d.id] then w._elements[d.id]=setmetatable({_ctx=self._ctx,_window=w,_data=raw(d),_click=e._click,_change=e._change},Handle) end
        end
    end
    w._definition=g.windows.register(source);w._instance=w._definition.."_instance"
    self._windows[def._id]=w;self._instances[w._instance]=w;self:_windowEvents();return w
end
function Window:getElement(key) return assert(self._elements[key],"������ UI-����������������: "..tostring(key)) end
function Window:open(at)
    local dimension=g.world.getDimension();if not dimension.in_world then return false,"�������������� �������������� �� ������" end
    if self._inventory and dimension.online then return false,"�������� �� �������������������� ���������������� �� ������������������ ��������" end
    if not self._ready then
        local source={id=self._instance,kind="custom",window=self._definition,title=self._title,size=self._slots,position=base.position(at or self._ctx:getPlayer():getPosition()),ui_only=not self._inventory}
        if self._inventory then source.items={};for i=0,self._slots-1 do source.items[i+1]=raw(self._initial[i] or pm.Item.get(0,0,0)) end end
        g.containers.register(source);self._ready=true
        local patch={};for key,e in pairs(self._elements) do local d=e._data;patch[key]={text=d.text or "",value=d.value or 0,visible=d.visible~=false,enabled=d.enabled~=false};if d.color then patch[key].color=raw(d.color) end end
        g.windows.update(self._instance,patch)
    end
    local ok=g.containers.open(self._instance);self._open=not not ok;return ok
end
function Window:close() if not self._ready then return false end;return g.containers.close(self._instance) end
function Window:isOpen() return self._ready and g.containers.get(self._instance).open==true end
function Window:onClose(callback) self._close=callback;return self end
function Window:getInventory() assert(self._inventory,"�� ���������� �������� ������ ������������������");return setmetatable({_window=self},Inventory) end
function Inventory:_slot(slot) assert(type(slot)=="number" and slot%1==0 and slot>=0 and slot<self._window._slots,"���������� ������������ ������ ��������") end
function Inventory:getItem(slot)
    self:_slot(slot);local w=self._window
    if not w._ready then return (w._initial[slot] or pm.Item.get(0,0,0)):clone() end
    return base.item(g.containers.get(w._instance).items[slot+1])
end
function Inventory:setItem(slot,item)
    self:_slot(slot);assert(getmetatable(item)==pm.Item,"setItem: ���������� pm.Item.get(...)");local w=self._window
    if not w._ready then w._initial[slot]=item:clone();return true end
    local ok,why=base.editAllowed(w._ctx);if not ok then return false,why end
    local contents=g.containers.get(w._instance).items;contents[slot+1]=raw(item);return g.containers.set(w._instance,contents)
end
function Inventory:takeItem(slot,count)
    self:_slot(slot);local w=self._window;if not w._ready then return 0 end
    local ok,why=base.editAllowed(w._ctx);if not ok then return 0,why end
    return g.containers.take(w._instance,slot,count or 64)
end
end
