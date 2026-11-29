-- Gameplay adapters for the native MegaCraft API introduced in build 388.
return function(pm, g, base)
local Level, Player, Inventory, Event = base.Level, base.Player, base.Inventory, base.Event
local position, copy, stack = base.position, base.copy, base.item

local function localCall(ctx, operation, ...)
    local allowed, why = base.editAllowed(ctx)
    if not allowed then return false, why end
    return operation(...)
end

local function itemData(value)
    assert(getmetatable(value) == pm.Item, "������������������ ��������������, ������������������ ���������� pm.Item.get")
    return copy(value._data)
end

local function entityId(value)
    if type(value) == "table" then
        local get = value.getEntityId or value.getId
        assert(type(get) == "function", "������������������ ������������ ���������������� ������ ���� ID")
        value = get(value)
    end
    if value == nil then return nil end
    assert(type(value) == "string" or type(value) == "number", "������������������ ID ����������������")
    return tostring(value)
end

local Entity = {}; Entity.__index = Entity

local function entity(ctx, id, snapshot)
    if id == nil then return nil end
    id = entityId(id)
    if id == "local" or id == ctx:getPlayer():getEntityId() then return ctx:getPlayer() end
    if not id:match("^%d+$") then return base.actor(ctx, id) end
    return setmetatable({ _ctx = ctx, _id = id, _snapshot = snapshot or {} }, Entity)
end

function Entity:getId() return self._id end
function Entity:getType() return self._snapshot.type end
function Entity:getPosition()
    local p = self._snapshot.position
    return p and pm.Vector3(p)
end
function Entity:getName() return self._snapshot.name end
function Entity:getItem()
    local item = self._snapshot.item
    return item and stack(item)
end
function Entity:setFire(seconds)
    return localCall(self._ctx, g.entity.setFire, self._id, seconds)
end
function Entity:mount(target)
    return localCall(self._ctx, g.entity.mount, self._id, entityId(target))
end

function Player:getEntityId()
    local snapshot = self:_read()
    return self:isLocalPlayer() and snapshot.entity_id or self._id ~= "local" and self._id or nil
end

local Skin = {}; Skin.__index = Skin; pm.Skin = Skin
local function skinValue(data) return data and setmetatable({_data = copy(data)}, Skin) or nil end
function Skin.fromTexture(path, slim)
    assert(type(path) == "string" and path ~= "", "�������������� �������� �� PNG ������������ ��������")
    return skinValue({path = path, slim = not not slim})
end
function Skin:getWidth() return self._data.width end
function Skin:getHeight() return self._data.height end
function Skin:isSlim() return self._data.slim == true end
function Skin:getRGBAHex() return self._data.rgba_hex end
function Skin:toTable() return copy(self._data) end

function Player:getSkin()
    if self:isLocalPlayer() then return skinValue(g.player.getSkin()) end
    return skinValue(g.players.getSkin(self._id))
end
function Player:setSkin(value, options)
    local definition = getmetatable(value) == Skin and value:toTable() or copy(value)
    if options and options.share_on_join ~= nil then
        if type(definition) == "string" then definition = {path = definition} end
        assert(type(definition) == "table", "������ ���������������� ���������� �������������� PNG ������ ������������")
        definition.share_on_join = not not options.share_on_join
    end
    if self:isLocalPlayer() then return g.player.setSkin(definition) end
    return g.players.setSkin(self._id, definition)
end
function Player:resetSkin()
    if self:isLocalPlayer() then return g.player.resetSkin() end
    return g.players.resetSkin(self._id)
end

local function playerExperience(self, operation, value)
    if not self:isLocalPlayer() then return nil, "�������� ���������������� ������ ������������ ������������" end
    if not g.world.getDimension().in_world then return nil, "�������������� �������������� �� ������" end
    if value == nil then return operation() end
    assert(type(value) == "number" and value >= 0 and value < math.huge, "������������������ ������������������������������ ����������")
    return localCall(self._ctx, operation, value)
end

function Player:getExp() return playerExperience(self, g.player.getExp) end
function Player:setExp(points)
    assert(points ~= nil, "�������������� ���������� ����������")
    return playerExperience(self, g.player.setExp, points)
end
function Player:getXpLevel() return playerExperience(self, g.player.getLevel) end
function Player:setXpLevel(level)
    assert(level ~= nil, "�������������� �������������� ����������")
    return playerExperience(self, g.player.setLevel, level)
end
function Player:setFire(seconds)
    return localCall(self._ctx, g.entity.setFire, self:getEntityId(), seconds)
end
function Player:mount(target)
    return localCall(self._ctx, g.entity.mount, self:getEntityId(), entityId(target))
end

function Inventory:getOpenContainer()
    if not self._player:isLocalPlayer() then return nil, "������������������ �������� ����������" end
    local open = g.inventory.getOpenContainer()
    if not open then return nil end
    local slots = {}
    for index, value in ipairs(open.slots) do slots[index - 1] = stack(value) end
    open.slots = slots
    return open
end

function Inventory:getEnchantments(slot)
    if not self._player:isLocalPlayer() then return nil, "������������������ ��������������������" end
    return g.inventory.getEnchantments(slot)
end
function Inventory:enchant(slot, id, enchantmentLevel)
    local allowed, why = base.editAllowed(self._ctx, self._player:isLocalPlayer())
    if not allowed then return false, why end
    return g.inventory.enchant(slot, id, enchantmentLevel)
end

function Level:getLight(at) return g.world.getLight(position(at)) end
function Level:canSeeSky(at) return g.world.canSeeSky(position(at)) end
function Level:getBiome(at) return g.world.getBiome(position(at)) end
function Level:getBiomeId(at) return g.world.getBiomeId(position(at)) end
function Level:trace(from, to, ignore)
    local hit = g.world.trace {
        from = position(from), to = position(to), ignore = entityId(ignore)
    }
    for _, key in ipairs({"position", "cell", "adjacent_position", "normal"}) do
        if hit[key] then hit[key] = pm.Vector3(hit[key]) end
    end
    return hit
end
function Level:dropItem(at, value, options)
    local config = copy(options or {})
    if config.velocity then config.velocity = position(config.velocity) end
    local id, reason = localCall(self._ctx, g.world.dropItem, position(at), itemData(value), config)
    if not id then return id, reason end
    return entity(self._ctx, id, { type = "item", position = position(at), item = itemData(value) })
end
function Level:destroyBlock(at, options)
    local config = copy(options or {})
    if config.tool and getmetatable(options.tool) == pm.Item then config.tool = itemData(options.tool) end
    return localCall(self._ctx, g.world.destroyBlock, position(at), config)
end
function Level:explode(at, power, options)
    return localCall(self._ctx, g.world.explode, position(at), power, options)
end
function Level:spawnMob(mob, at, options)
    local id, reason = localCall(self._ctx, g.world.spawnMob, mob, position(at), options)
    if not id then return id, reason end
    return entity(self._ctx, id, { type = mob, position = position(at) })
end
function Level:getEntities(options)
    local config = copy(options or {})
    if config.position then config.position = position(config.position) end
    if config.center then config.center = position(config.center) end
    local results = {}
    for _, snapshot in ipairs(g.world.getEntities(config)) do
        results[#results + 1] = entity(self._ctx, snapshot.id, snapshot)
    end
    return results
end
function Level:getBlockEntity(at) return g.world.getBlockEntity(position(at)) end
function Level:getSignText(at) return g.world.getSignText(position(at)) end
function Level:setSignText(at, lines)
    return localCall(self._ctx, g.world.setSignText, position(at), lines)
end

local Container = {}; Container.__index = Container

local function containerInWorld(self)
    local current = g.world.getDimension()
    if not current.in_world or current.online or current.id ~= self._world then
        return false, "������������������ ���������������� �� ���������������� ������������������ ��������"
    end
    return true
end

function Level:getContainer(at)
    local allowed, why = base.editAllowed(self._ctx)
    if not allowed then return nil, why end
    local point = position(pm.Vector3(at):floor())
    local current = g.world.getContainer(point)
    if not current then return nil end
    return setmetatable({ _level = self, _at = point, _world = g.world.getDimension().id, _type = current.type }, Container)
end
function Container:getSnapshot()
    if not containerInWorld(self) then return nil end
    local snapshot = g.world.getContainer(self._at)
    if snapshot and snapshot.type == self._type then return snapshot end
end
function Container:getType() return self._type end
function Container:getPosition() return pm.Vector3(self._at) end
function Container:getSize()
    local data = self:getSnapshot()
    return data and data.size or 0
end
function Container:getItem(slot)
    local data = self:getSnapshot()
    local value = data and data.slots[slot + 1]
    return value and stack(value)
end
function Container:getContents()
    local data = self:getSnapshot()
    local result = {}
    for i, value in ipairs(data and data.slots or {}) do result[i-1] = stack(value) end
    return result
end
function Container:addItem(value)
    if not self:getSnapshot() then return nil, "������������������ ��������������������" end
    local left = g.world.insertContainerItem(self._at, itemData(value))
    return left and stack(left)
end
function Container:takeItem(slot, count)
    if not self:getSnapshot() then return nil, "������������������ ��������������������" end
    local removed = g.world.takeContainerItem(self._at, slot, count)
    return removed and stack(removed)
end

local oldPlayer, oldItem = Event.getPlayer, Event.getItem
function Event:getPlayer()
    local id = self._raw.player
    if id == nil or entityId(id) == self._ctx:getPlayer():getEntityId() then return oldPlayer(self) end
    local data = g.players.get(entityId(id))
    return data and base.player(self._ctx, data)
end
function Event:getItem()
    if self._raw.item then return stack(self._raw.item) end
    if self._raw.count ~= nil then return stack(self._raw) end
    return oldItem(self)
end
function Event:getFace() return self._raw.face or self._raw.side end
function Event:getTargetBlock()
    local hit = self._raw.target_block
    return hit and base.block(self._ctx, hit)
end
function Event:getTargetEntity() return entity(self._ctx, self._raw.target_entity) end
function Event:getVictim() return entity(self._ctx, self._raw.victim or self._raw.entity) end
function Event:getAttacker() return entity(self._ctx, self._raw.attacker) end
function Event:getKiller() return entity(self._ctx, self._raw.killer) end
function Event:getEntity()
    local id = self._raw.entity or self._raw.victim or self._raw.target_entity
    if id ~= nil then return entity(self._ctx, id) end
    if type(self._raw.id) == "string" then return base.actor(self._ctx, self._raw.id) end
end
function Event:getDamage() return self._raw.damage end
function Event:getCause() return self._raw.cause end
function Event:getSender() return self._raw.sender or "" end
function Event:isSystemMessage() return self._raw.system == true end
function Event:isCancellable() return self._cancellable end

function base.Resources:applyPack(specification)
    return g.resources.applyPack(base.raw(specification))
end
function base.Actor:setCollision(boxes)
    return g.entities.setCollision(self._id, base.raw(boxes))
end
end
