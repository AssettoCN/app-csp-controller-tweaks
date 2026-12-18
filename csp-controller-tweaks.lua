local settings = ac.storage({
  showHidden = false,
  showDisclaimer = true,
  higherPrecision = false
})

local car = ac.getCar(0) or error()
local ignoreChangesUntil = 0
local onConfigChange

---@class MappedConfig
---@field filename string
---@field ini ac.INIConfig
---@field data table
---@field original table
---@field map table
local MappedConfig = class('MappedConfig', function(filename, map)
  local ini = ac.INIConfig.load(filename)
  local data = ini:mapConfig(map)
  local key = 'app.ControllerTweaks:'..filename
  -- local original = stringify.tryParse(ac.load(key))
  local original = nil -- TODO: REMOVE THIS LINE
  if not original then
    ac.store(key, stringify(data))
    original = stringify.parse(stringify(data))
  end
  return {filename = filename, ini = ini, map = map, data = data, original = original}
end, class.NoInitialize)

function MappedConfig:reload()
  self.ini = ac.INIConfig.load(self.filename) or self.ini
  self.data = self.ini:mapConfig(self.map)
end

---@param section string
---@param key string
---@param value number|boolean
---@param triggerControlReload boolean?
function MappedConfig:set(section, key, value, triggerControlReload, hexFormat)
  if not self.data[section] then self.data[section] = {} end
  if type(value) == 'number' and not (value > -1e9 and value < 1e9) then error('Sanity check failed: '..tostring(value)) end
  if self.data[section][key] == value then return end
  self.data[section][key] = value
  setTimeout(function ()
    ac.log('Saving updated value: '..tostring(value))
    if onConfigChange then onConfigChange() end
    self.ini:setAndSave(section, key, hexFormat and string.format('0x%x', self.data[section][key]) or self.data[section][key])
    if triggerControlReload ~= false then
      setTimeout(function ()
        ac.log('Reloading control settings now')
        ac.reloadControlSettings()
      end, 0.02, 'reload')
    end
    ignoreChangesUntil = ui.time() + 4
  end, 0.02, section..key)
end

-- Actual configs:

local cfgControls = MappedConfig(ac.getFolder(ac.FolderID.Cfg)..'/controls.ini', {
  HEADER = { INPUT_METHOD = ac.INIConfig.OptionalString },
  KEYBOARD = { 
    MOUSE_STEER = false, MOUSE_ACCELERATOR_BRAKE = false, STEERING_SPEED = 1.75, STEERING_OPPOSITE_DIRECTION_SPEED = 2.5, STEER_RESET_SPEED = 1.8, MOUSE_SPEED = 0.1,
    GAS = 0, BRAKE = 0, RIGHT = 0, LEFT = 0, GEAR_UP = 0, GEAR_DOWN = 0, HANDBRAKE = 0
  },
  __EXT_KEYBOARD = { SHIFT_WITH_WHEEL = false, SHIFT_WITH_XBUTTONS = false },
  __EXT_KEYBOARD_GAS_RAW = { OVERRIDE = 0, LAG_UP = 0.5, LAG_DOWN = 0.2, KEY_MODIFICATOR = -1, KEY = -1, MOUSE = 0, MOUSE_MODIFICATOR = 0 },
  X360 = {
    STEER_GAMMA = 2, STEER_FILTER = 0.7, SPEED_SENSITIVITY = 0.1, STEER_DEADZONE = 0, RUMBLE_INTENSITY = 0.5, STEER_SPEED = 0.2, STEER_THUMB = 'LEFT',
    JOYPAD_INDEX = 0, AXIS_REMAP_THROTTLE = 1, AXIS_REMAP_BRAKES = 0
  },
  STEER = { JOY = 0, AXLE = -1, LOCK = 1080, FF_GAIN = 0.8, FILTER_FF = 0, STEER_GAMMA = 1, SPEED_SENSITIVITY = 0, DEBOUNCING_MS = 50 },
  FF_TWEAKS = { MIN_FF = 0.03, CENTER_BOOST_GAIN = 0, CENTER_BOOST_RANGE = 0.1 },
  FF_ENHANCEMENT = { CURBS = 0.3, ROAD = 0.3, SLIPS = 0.15, ABS = 0.2 },
  FF_ENHANCEMENT_2 = { UNDERSTEER = 0 },
  FF_SKIP_STEPS = { VALUE = 1 },
  THROTTLE = { JOY = 0, AXLE = -1, MIN = -1, MAX = 1, GAMMA = 1 },
  BRAKES = { JOY = 0, AXLE = -1, MIN = 1, MAX = -1, GAMMA = 2.8 },
  CLUTCH = { JOY = 0, AXLE = -1, MIN = 1, MAX = -1, GAMMA = 1 },

  -- Gamepad buttons:
  ABS = { XBOXBUTTON = '' },
  ABSDN = { XBOXBUTTON = '' },
  ABSUP = { XBOXBUTTON = '' },
  ACTION_CELEBRATE = { XBOXBUTTON = '' },
  ACTION_CHANGE_CAMERA = { XBOXBUTTON = '' },
  ACTION_CLAIM = { XBOXBUTTON = '' },
  ACTION_HEADLIGHTS = { XBOXBUTTON = '' },
  ACTION_HEADLIGHTS_FLASH = { XBOXBUTTON = '' },
  ACTION_HORN = { XBOXBUTTON = '' },
  ACTIVATE_AI = { XBOXBUTTON = '' },
  AUTO_SHIFTER = { XBOXBUTTON = '' },
  BALANCEDN = { XBOXBUTTON = '' },
  BALANCEUP = { XBOXBUTTON = '' },
  DRIVER_NAMES = { XBOXBUTTON = '' },
  DRS = { XBOXBUTTON = '' },
  ENGINE_BRAKE_DN = { XBOXBUTTON = '' },
  ENGINE_BRAKE_UP = { XBOXBUTTON = '' },
  FFWD = { XBOXBUTTON = '' },
  GEARDN = { XBOXBUTTON = '' },
  GEARUP = { XBOXBUTTON = '' },
  GLANCEBACK = { XBOXBUTTON = '' },
  GLANCELEFT = { XBOXBUTTON = '' },
  GLANCERIGHT = { XBOXBUTTON = '' },
  HANDBRAKE = { XBOXBUTTON = '', JOY = 0, AXLE = -1, MIN = 1, MAX = -1, GAMMA = 1 },
  HIDE_APPS = { XBOXBUTTON = '' },
  HIDE_DAMAGE = { XBOXBUTTON = '' },
  IDEAL_LINE = { XBOXBUTTON = '' },
  KERS = { XBOXBUTTON = '' },
  MGUH_MODE = { XBOXBUTTON = '' },
  MGUK_DELIVERY_DN = { XBOXBUTTON = '' },
  MGUK_DELIVERY_UP = { XBOXBUTTON = '' },
  MGUK_RECOVERY_DN = { XBOXBUTTON = '' },
  MGUK_RECOVERY_UP = { XBOXBUTTON = '' },
  MOUSE_STEERING = { XBOXBUTTON = '' },
  NEXT_CAR = { XBOXBUTTON = '' },
  NEXT_LAP = { XBOXBUTTON = '' },
  PAUSE_REPLAY = { XBOXBUTTON = '' },
  PLAYER_CAR = { XBOXBUTTON = '' },
  PREVIOUS_CAR = { XBOXBUTTON = '' },
  PREVIOUS_LAP = { XBOXBUTTON = '' },
  RESET_RACE = { XBOXBUTTON = '' },
  REV = { XBOXBUTTON = '' },
  SHOW_DAMAGE = { XBOXBUTTON = '' },
  SLOWMO = { XBOXBUTTON = '' },
  STARTER = { XBOXBUTTON = '' },
  START_REPLAY = { XBOXBUTTON = '' },
  TCDN = { XBOXBUTTON = '' },
  TCUP = { XBOXBUTTON = '' },
  TRACTION_CONTROL = { XBOXBUTTON = '' },
  TURBODN = { XBOXBUTTON = '' },
  TURBOUP = { XBOXBUTTON = '' },
  __EXT_KEYBOARD_CLUTCH = { XBOXBUTTON = '' },
  __EXT_SIM_PAUSE = { XBOXBUTTON = '' },
  __CM_TO_PITS = { XBOXBUTTON = '' },
  __EXT_WIPERS_LESS = { XBOXBUTTON = '' },
  __EXT_WIPERS_MORE = { XBOXBUTTON = '' },
})

local cfgFFPostProcess = MappedConfig(ac.getFolder(ac.FolderID.Cfg)..'/ff_post_process.ini', {
  HEADER = { TYPE = ac.INIConfig.OptionalString, ENABLED = false },
  GAMMA = { VALUE = 1 },
  LUT = { CURVE = ac.INIConfig.OptionalString }
})

local cfgSystem = MappedConfig(ac.getFolder(ac.FolderID.Root)..'/system/cfg/assetto_corsa.ini', {
  FF_EXPERIMENTAL = { ENABLE_GYRO = false, DAMPER_MIN_LEVEL = 0, DAMPER_GAIN = 1 },
  LOW_SPEED_FF = { SPEED_KMH = 3, MIN_VALUE = 0.01 }
})

local cfgCSPGeneral = MappedConfig(ac.getFolder(ac.FolderID.ExtCfgUser)..'/general.ini', {
  CONTROL = { NO_MOUSE_STEERING_FOR_INACTIVE = false }
})

local cfgFFBTweaks = MappedConfig(ac.getFolder(ac.FolderID.ExtCfgUser)..'/ffb_tweaks.ini', {
  BASIC = { ENABLED = true },
  GYRO2 = { ENABLED = false, STRENGTH = 0.25 },
  POSTPROCESSING = { RANGE_COMPRESSION = 1, RANGE_COMPRESSION_ASSIST = false },
})

-- Listen to changes in files:

local curves = {}
local curvesCache = {}

local function reloadCurves()
  curves = io.scanDir(ac.getFolder(ac.FolderID.Cfg), '*.lut')
  if cfgFFPostProcess.data.LUT.CURVE and not table.indexOf(curves, cfgFFPostProcess.data.LUT.CURVE) then
    table.insert(curves, cfgFFPostProcess.data.LUT.CURVE)
  end
  if cfgFFPostProcess.original.LUT.CURVE and not table.indexOf(curves, cfgFFPostProcess.original.LUT.CURVE) then
    table.insert(curves, cfgFFPostProcess.original.LUT.CURVE)
  end
  table.sort(curves, function (a, b) return a < b end)
  table.clear(curvesCache)
end
reloadCurves()

-- ac.onCSPConfigChanged(ac.CSPModuleID.FFBTweaks, function ()
--   ac.log('FFB tweaks module changed!')
-- end)

ac.onFolderChanged(ac.getFolder(ac.FolderID.ACDocuments)..'/cfg', '{ ?controls.ini | ?ff_post_process.ini | ?.lut }', false, function (files)
  if ui.time() < ignoreChangesUntil then return end
  if table.some(files, function (file) return string.lower(file):match('%.lut') end) then
    reloadCurves()
  elseif table.some(files, function (file) return file:match('controls%.ini') or file:match('ff_post_process%.ini') end) then
    ac.log('Reload controls settings')
    cfgControls:reload()
    cfgFFPostProcess:reload()
    ac.reloadControlSettings()
  end
end)

ac.onFolderChanged(ac.getFolder(ac.FolderID.Root)..'/system/config', '?assetto_corsa.ini`', false, function ()
  if ui.time() < ignoreChangesUntil then return end
  ac.log('Reload system controls settings')
  cfgSystem:reload()
  ac.reloadControlSettings()
end)

ac.onFolderChanged(ac.getFolder(ac.FolderID.ExtCfgUser), '{ ?ffb_tweaks.ini | ?general.ini }', false, function ()
  if ui.time() < ignoreChangesUntil then return end
  ac.log('Reload CSP controls settings')
  cfgFFBTweaks:reload()
  cfgCSPGeneral:reload()
end)

-- Drawing curves:

---@param size vec2
---@return vec2
---@return vec2
local function drawCurveBase(size)
  ui.offsetCursorY(4)
  local from, range = ui.getCursor(), size:clone()
  ui.dummy(range)
  ui.pushFont(ui.Font.Tiny)
  ui.offsetCursorX(4)
  ui.text('0%')
  ui.sameLine(0, (range.x - 20) / 2 - 10)
  ui.text('输入')
  ui.sameLine(0, (range.x - 20) / 2 - 24)
  ui.text('100%')
  local c = ui.getCursor()
  from.x = from.x + 20
  range.x = range.x - 20
  ui.drawRectFilled(from, from + range, rgbm(0, 0, 0, 0.5))
  ui.setCursor(from + vec2(-20, range.y / 2))
  ui.beginRotation()
  ui.text('输出')
  ui.endRotation(180)
  ui.setCursor(from + vec2(-21, 0))
  ui.text('100%')
  ui.popFont()
  from.y, range.y = from.y + range.y, -range.y
  ui.setCursor(c)
  ui.offsetCursorY(8)
  return from, range
end

local function loadCurve(curve)
  local r = {}
  local c = io.load(ac.getFolder(ac.FolderID.Cfg)..'/'..curve)
  if not c then return {} end
  for _, line in ipairs(io.load(ac.getFolder(ac.FolderID.Cfg)..'/'..curve):split('\n')) do
    local m = line:match('^[^;#/]+')
    if m then
      local p = m:split('|')
      local k, v = tonumber(p[1]), tonumber(p[2])
      if k and v then
        table.insert(r, vec2(k, v))
      end
    end
  end
  return r
end

local function drawCurve(curve, label, size)
  local c = table.getOrCreate(curvesCache, curve, loadCurve, curve)
  ui.text(label or '曲线')
  if not c or #c < 2 then
    ui.text('曲线缺失或已损坏')
    return
  end
  local f, s = drawCurveBase(size or vec2(300, 120))
  for i = 1, #c do
    ui.pathLineTo(f + c[i] * s)
  end
  ui.pathStroke(ac.getUI().accentColor)
end

local function drawGammaCurve(value, label)
  ui.textWrapped(label or '曲线', 300)
  value = value or cfgFFPostProcess.data.GAMMA.VALUE
  local f, s = drawCurveBase(vec2(300, 120))
  for i = 0, 30 do
    local x = (i / 30) ^ 2
    ui.pathLineTo(f + vec2(x, x ^ value) * s)
  end
  ui.pathStroke(ac.getUI().accentColor)
end

-- Few helper functions:

---@param key string
local function axleValue(key)
  local s = cfgControls.data[key]
  if not s.MIN then return ac.getJoystickAxisValue(s.JOY, s.AXLE) end
  return math.abs(math.lerpInvSat(ac.getJoystickAxisValue(s.JOY, s.AXLE), s.MIN, s.MAX))
end

---Converts CSV file from WheelCheck to a LUT file.
---@param csvFile string|string[] @Filename.
---@return vec2[]
local function convertCurveFromCSV(csvFile, smoothingSteps, intensity)
  local t = table.map(io.load(type(csvFile) == 'string' and csvFile or csvFile[1]):split('\n'), function (l)
    local k, v = l:match('([-%d.]+), [-%d.]+, [-%d.]+, ([-%d.]+)') 
    k, v = tonumber(k), tonumber(v)
    return k and v and { tonumber(v), 1 }, tonumber(k)
  end)
  if type(csvFile) == 'table' then
    for i = 2, #csvFile do
      for _, l in ipairs(io.load(csvFile[i]):split('\n')) do
        local k, v = l:match('([-%d.]+), [-%d.]+, [-%d.]+, ([-%d.]+)')
        k, v = tonumber(k), tonumber(v)
        if t[k] then t[k][1], t[k][2] = t[k][1] + v, t[k][2] + 1 end
      end
    end
  end
  t = table.map(t, function (v, k) return {k, v[1] / v[2]} end)
  table.sort(t, function (a, b) return a[1] < b[1] end)
  local mf = table.maxEntry(t, function (i) return i[1] end)[1]
  local mo = table.maxEntry(t, function (i) return i[2] end)[2]
  local r = table.map(t, function (v) return #v > 0 and vec2(v[2] / mo, v[1] / mf) or nil end) ---@type vec2
  for _ = 1, smoothingSteps do
    for i = 2, #r do r[i - 1].x, r[i].x = math.lerp(r[i - 1].x, r[i].x, 0.4), math.lerp(r[i - 1].x, r[i].x, 0.6) end
    r[1].x, r[#r].x = 0, 1
  end
  table.sort(r, function (a, b) return a.x < b.x end)
  if intensity then
    for i = 1, #r do r[i].y = math.lerp(r[i].x, r[i].y, intensity) end
  end
  return r
end

---@param curve vec2[]
---@return string
local function curveToLUT(curve)
  return table.join(curve, '\n', function (i) return i.x..'|'..i.y end)
end

local function importNewCurve()
  os.openFileDialog({
    defaultFolder = ac.getFolder(ac.FolderID.Cfg),
    fileTypes = { { name = 'LUT 文件', mask = '*.lut' }, { name = 'WheelCheck CSV 数据表', mask = '*.csv' } },
  }, function (err, filename)
    if not err and filename and io.exists(filename) then
      local contents, fileName = io.load(filename)
      if not contents or #contents == 0 then
        ui.toast(ui.Icons.Warning, '文件为空，无法设置曲线')
        return
      end

      fileName = filename:gsub('.*[/\\\\]', '')
      if fileName:lower():match('%.csv$') then
        fileName = fileName:gsub('%.csv$', '.lut')
        contents = curveToLUT(convertCurveFromCSV(filename, 10))
        if not contents or #contents == 0 then
          ui.toast(ui.Icons.Warning, '无法将曲线转换为 LUT 格式')
          return
        end
      end

      local newDestination = ac.getFolder(ac.FolderID.Cfg)..'/'..fileName
      if io.exists(newDestination) then
        if contents == io.load(newDestination) then
          cfgFFPostProcess:set('LUT', 'CURVE', fileName)
          ui.toast(ui.Icons.Confirm, '所选文件与现有文件同名且内容相同')
          return
        end
        newDestination = nil
        for i = 1, 1000 do
          local candidate = string.format('%s/%s-%d.lut', ac.getFolder(ac.FolderID.Cfg), fileName:gsub('%.lut$', ''), i)
          if not io.exists(candidate) then
            newDestination = candidate
            break
          end
        end
        if not newDestination then
          ui.toast(ui.Icons.Warning, '无法为曲线找到可用的新文件名')
          return
        end
      end
      ignoreChangesUntil = ui.time() + 5
      if io.save(newDestination, contents) then
        cfgFFPostProcess:set('LUT', 'CURVE', fileName)
        ui.toast(ui.Icons.Confirm, '曲线文件已复制到 AC 配置目录')
        reloadCurves()
      else
        ui.toast(ui.Icons.Warning, '无法将曲线文件复制到 AC 配置目录')
      end
    end
  end)
end

local createLUTData ---@type {csv: string[], selected: table, smoothingSteps: integer, intensity: number, demoApplied: boolean}

local function resetCreateLUTDataTest(withControlReload)
  if createLUTData and createLUTData.demoApplied then    
    local cfg = ac.INIConfig.load(ac.getFolder(ac.FolderID.Cfg)..'/ff_post_process.ini')
    cfg:setAndSave('HEADER', 'ENABLED', cfgFFPostProcess.data.HEADER.ENABLED)
    cfg:setAndSave('HEADER', 'TYPE', cfgFFPostProcess.data.HEADER.TYPE)
    cfg:setAndSave('LUT', 'CURVE', cfgFFPostProcess.data.LUT.CURVE)
    if withControlReload then ac.reloadControlSettings() end
    createLUTData.demoApplied = false
  end
end

onConfigChange = function()
  resetCreateLUTDataTest()
end

function script.windowEndLUTCreation()
  resetCreateLUTDataTest(true)
end

function script.windowCreateLUT()
  if not createLUTData then
    createLUTData = {
      csv = io.scanDir(ac.getFolder(ac.FolderID.Documents), 'log2 *.csv'),
      selected = {},
      smoothingSteps = 10,
      intensity = 1,
      demoApplied = false
    }
    table.sort(createLUTData.csv, function (a, b) return a > b end)
  end

  ui.pushFont(ui.Font.Small)
  ui.header('找到的数据表（最新优先）')
  local selected = {}
  ui.childWindow('tablesList', vec2(0, 120), function ()
    for _, v in ipairs(createLUTData.csv) do
      if ui.checkbox(v, createLUTData.selected[v] or false) then
        createLUTData.selected[v] = not createLUTData.selected[v]
        createLUTData.generatedCurve = nil
      end
      if createLUTData.selected[v] then
        selected[#selected + 1] = v
      end
    end
  end)

  ui.setNextItemWidth(ui.availableSpaceX())
  createLUTData.smoothingSteps = ui.slider('##smoothing', createLUTData.smoothingSteps, 1, 20, '平滑次数 %.0f')
  if ui.itemEdited() then
    createLUTData.generatedCurve = nil
  end

  ui.setNextItemWidth(ui.availableSpaceX())
  createLUTData.intensity = ui.slider('##intensity', createLUTData.intensity * 100, 0, 200, '强度 %.0f%%') / 100
  if ui.itemEdited() then
    createLUTData.generatedCurve = nil
  end

  local updateTest
  if createLUTData.generatedCurve == nil then
    updateTest = createLUTData.demoApplied
    if #selected == 0 then
      createLUTData.generatedCurve = false
    else
      createLUTData.generatedCurve = convertCurveFromCSV(table.map(selected, function (item)
        return ac.getFolder(ac.FolderID.Documents)..'/'..item
      end), createLUTData.smoothingSteps, createLUTData.intensity)
    end
  end

  local c = createLUTData.generatedCurve or error() -- to stop Lua extension from complaining about possible nil
  if createLUTData.generatedCurve then
    local f, s = drawCurveBase(vec2(300, 280))
    for i = 1, #c do
      ui.pathLineTo(f + c[i] * s)
    end
    ui.pathStroke(ac.getUI().accentColor)
    if ui.button('测试当前曲线', vec2(ui.availableSpaceX() / 2 - 2, 0), createLUTData.demoApplied and ui.ButtonFlags.Active or 0) then
      createLUTData.demoApplied = not createLUTData.demoApplied
      updateTest = true
    end
    ui.sameLine(0, 4)
    ui.button('保存并应用曲线', vec2(ui.availableSpaceX(), 0))
  else
    ui.textWrapped('• 请选择已生成的数据表。选择多张表时会取平均值。')
    ui.textWrapped('• 可使用 WheelCheck 生成数据表。')
    ui.offsetCursorX(20)
    if ui.button('查找 WheelCheck') then
      os.openURL('https://www.racedepartment.com/downloads/lut-generator-for-ac.9740/')
    end
    ui.textWrapped('• 启动后，在 Spring Force 下拉菜单中选择 Step Log 2。等方向盘停止转动后，列表中会出现新的数据表。')
    ui.textWrapped('• 如果 WheelCheck 无法运行，请关闭 Content Manager。AC 运行时它会最小化到 Windows 系统托盘。')
    ui.textWrapped('• 也可试试 RaceDepartment 上的 LUT Generator for AC，结果可能更准确。')
  end

  if updateTest then
    setTimeout(function ()
      ignoreChangesUntil = ui.time() + 5
      local cfg = ac.INIConfig.load(ac.getFolder(ac.FolderID.Cfg)..'/ff_post_process.ini')
      if not createLUTData.demoApplied then
        io.deleteFile(ac.getFolder(ac.FolderID.Cfg)..'/_curve_tmp.lut')
        cfg:setAndSave('HEADER', 'ENABLED', cfgFFPostProcess.data.HEADER.ENABLED)
        cfg:setAndSave('HEADER', 'TYPE', cfgFFPostProcess.data.HEADER.TYPE)
        cfg:setAndSave('LUT', 'CURVE', cfgFFPostProcess.data.LUT.CURVE)
      else
        if c then
          io.save(ac.getFolder(ac.FolderID.Cfg)..'/_curve_tmp.lut', curveToLUT(c))
        else
          io.deleteFile(ac.getFolder(ac.FolderID.Cfg)..'/_curve_tmp.lut')
        end
        cfg:setAndSave('HEADER', 'ENABLED', not not c)
        cfg:setAndSave('HEADER', 'TYPE', 'LUT')
        cfg:setAndSave('LUT', 'CURVE', c and '_curve_tmp.lut' or '')
      end
      ac.reloadControlSettings()
    end, 0.04, 'curveTest')
  end

  ui.popFont()
end

-- Editing controls:

---@param cfg MappedConfig
---@param section string
---@param key string
---@param from number
---@param to number
---@param mult number
---@param format string
---@param tooltip string|function|nil
local function slider(cfg, section, key, from, to, mult, format, tooltip, preprocess)
  if not cfg.data[section] then error('No such section: '..section, 2) end
  if not cfg.data[section][key] then error('No such key: '..key, 2) end
  if settings.higherPrecision then format = format:gsub('%.0f%%', '%.1f%%') end
  local curValue = ui.slider('##'..section..key, mult < 0 and -mult / cfg.data[section][key] or cfg.data[section][key] * mult, from, to, format)
  if tooltip and (ui.itemHovered() or ui.itemActive()) then
    (type(tooltip) == 'function' and ui.tooltip or ui.setTooltip)(tooltip)
  end
  if preprocess then
    curValue = preprocess(curValue)
  end
  ui.sameLine(0, 4)
  local changed = math.abs(cfg.original[section][key] - (mult < 0 and -mult / curValue or curValue / mult)) > 0.0001
  if ui.button('##r'..section..key, vec2(20, 20), changed and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then
    curValue = mult < 0 and -mult / cfg.original[section][key] or cfg.original[section][key] * mult
  end
  ui.addIcon(ui.Icons.Restart, 10, 0.5, nil, 0)
  if ui.itemHovered() then
    local v = string.format(format:match('%%.+'), mult < 0 and -mult / cfg.original[section][key] or cfg.original[section][key] * mult)
    ui.setTooltip(string.format(changed and '点击恢复原值 %s' or '原值 %s', v))
  end
  local rounded = settings.higherPrecision and math.floor(curValue * 10) / 10 or math.floor(curValue)
  cfg:set(section, key, mult < 0 and -mult / curValue or rounded / mult, true)
end

---@param cfg MappedConfig
---@param section string
---@param key string
---@param label string
---@param tooltip string?
local function checkbox(cfg, section, key, label, tooltip)
  if cfg.data[section] == nil then error('No such section: '..section, 2) end
  if cfg.data[section][key] == nil then error('No such key: '..key, 2) end
  local curValue = cfg.data[section][key]
  if ui.checkbox(label, curValue) then curValue = not curValue end
  if tooltip and ui.itemHovered() then
    (type(tooltip) == 'function' and ui.tooltip or ui.setTooltip)(tooltip)
  end
  ui.sameLine(0, 0)
  ui.offsetCursorX(ui.availableSpaceX() - 20)
  local changed = cfg.original[section][key] ~= curValue
  if ui.button('##r'..section..key, vec2(20, 20), changed and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then
    curValue = cfg.original[section][key]
  end
  ui.addIcon(ui.Icons.Restart, 10, 0.5, nil, 0)
  if ui.itemHovered() then
    ui.setTooltip(string.format(changed and '点击恢复原值 %s' or '原值 %s', cfg.original[section][key] and '是' or '否'))
  end
  cfg:set(section, key, curValue, true)
end

local function combo(cfg, section, key, label, previewCallback, contentCallback, tooltip, widthOpt)
  ui.alignTextToFramePadding()
  ui.text(label..':')
  ui.sameLine(widthOpt or 68, 0)
  local current = cfgControls.data[section][key]
  local id = section..'/'..key
  ui.setNextItemWidth(ui.availableSpaceX() - 24)
  ui.combo('##r'..section..key, previewCallback(current), ui.ComboFlags.None, contentCallback)
  if tooltip and ui.itemHovered() then
    (type(tooltip) == 'function' and ui.tooltip or ui.setTooltip)(tooltip)
  end
  ui.sameLine(0, 4)
  local changed = cfgControls.original[section][key] ~= current
  if ui.button('##r'..id, vec2(20, 20), changed and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then
    cfgControls:set(section, key, cfgControls.original[section][key], true, true)
  end
  ui.addIcon(ui.Icons.Restart, 10, 0.5, nil, 0)
  if ui.itemHovered() then
    ui.setTooltip(string.format(changed and '点击恢复原值 %s' or '原值 %s', previewCallback(cfgControls.original[section][key])))
  end
end

local keyNames = require('keys')
local keyWaiting

local function keyboardButton(section, key, label, tooltip)
  ui.alignTextToFramePadding()
  ui.text(label..':')
  ui.sameLine(120, 0)
  local current = cfgControls.data[section][key]
  local id = section..'/'..key
  if ui.button(string.format('%s###%s', keyNames[current] or current < 1 and '无' or current, id), vec2(ui.availableSpaceX() - 24, 0), keyWaiting == id and ui.ButtonFlags.Active or 0) then
    keyWaiting = keyWaiting ~= id and id or nil
  end
  if tooltip and ui.itemHovered() then
    (type(tooltip) == 'function' and ui.tooltip or ui.setTooltip)(tooltip)
  end
  ui.sameLine(0, 4)
  local changed = cfgControls.original[section][key] ~= current
  if ui.button('##r'..id, vec2(20, 20), changed and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then
    cfgControls:set(section, key, cfgControls.original[section][key], true, true)
    keyWaiting = nil
  end
  ui.addIcon(ui.Icons.Restart, 10, 0.5, nil, 0)
  if ui.itemHovered() then
    local v = keyNames[cfgControls.original[section][key]] or cfgControls.original[section][key] < 1 and '无' or current
    ui.setTooltip(string.format(changed and '点击恢复原值 %s' or '原值 %s', v))
  end
  if keyWaiting == id then
    if ui.keyboardButtonDown(ui.KeyIndex.Escape) or ui.keyboardButtonDown(ui.KeyIndex.Back) then
      keyWaiting = nil
    else
      for k, _ in pairs(keyNames) do
        if ui.keyboardButtonDown(k) then
          cfgControls:set(section, key, k, true, true)
          keyWaiting = nil
        end
      end
    end
  end
end

local gamepadNames = { 
  ['DPAD_LEFT'] = { ac.GamepadButton.DPadLeft, '方向键左' },
  ['DPAD_RIGHT'] = { ac.GamepadButton.DPadRight, '方向键右' },
  ['DPAD_UP'] = { ac.GamepadButton.DPadUp, '方向键上' },
  ['DPAD_DOWN'] = { ac.GamepadButton.DpadLeft, '方向键下' },
  ['A'] = { ac.GamepadButton.A, 'A' },
  ['B'] = { ac.GamepadButton.B, 'B' },
  ['X'] = { ac.GamepadButton.X, 'X' },
  ['Y'] = { ac.GamepadButton.Y, 'Y' },
  ['LSHOULDER'] = { ac.GamepadButton.LeftShoulder, '左肩键' },
  ['RSHOULDER'] = { ac.GamepadButton.RightShoulder, '右肩键' },
  ['LTHUMB_PRESS'] = { ac.GamepadButton.LeftThumb, '左摇杆按下' },
  ['RTHUMB_PRESS'] = { ac.GamepadButton.RightThumb, '右摇杆按下' },
  ['START'] = { ac.GamepadButton.Start, '开始' },
  ['BACK'] = { ac.GamepadButton.Back, '返回' },
}
local gamepadWaiting

local function gamepadButton(section, label, tooltip)
  ui.alignTextToFramePadding()
  ui.text(label..':')
  ui.sameLine(120, 0)
  local key = 'XBOXBUTTON'
  local current = cfgControls.data[section][key]
  local id = section..'/'..key
  if ui.button(string.format('%s###%s', gamepadNames[current] and gamepadNames[current][2] or '无', id), vec2(ui.availableSpaceX() - 24, 0), gamepadWaiting == id and ui.ButtonFlags.Active or 0) then
    gamepadWaiting = gamepadWaiting ~= id and id or nil
  end
  if tooltip and ui.itemHovered() then
    (type(tooltip) == 'function' and ui.tooltip or ui.setTooltip)(tooltip)
  end
  ui.sameLine(0, 4)
  local changed = cfgControls.original[section][key] ~= current
  if ui.button('##r'..id, vec2(20, 20), changed and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then
    cfgControls:set(section, key, cfgControls.original[section][key], true)
    gamepadWaiting = nil
  end
  ui.addIcon(ui.Icons.Restart, 10, 0.5, nil, 0)
  if ui.itemHovered() then
    local v = gamepadNames[cfgControls.original[section][key]] and gamepadNames[cfgControls.original[section][key]][2] or '无'
    ui.setTooltip(string.format(changed and '点击恢复原值 %s' or '原值 %s', v))
  end
  if gamepadWaiting == id then
    if ac.blockEscapeButton then ac.blockEscapeButton() end
    if ui.keyboardButtonDown(ui.KeyIndex.Escape) or ui.keyboardButtonDown(ui.KeyIndex.Back) then
      gamepadWaiting = nil
    elseif ui.keyboardButtonDown(ui.KeyIndex.Delete) then
      cfgControls:set(section, key, '', true)
      gamepadWaiting = nil
    else
      for k, _ in pairs(gamepadNames) do
        if ac.isGamepadButtonPressed(cfgControls.data.X360.JOYPAD_INDEX, _[1]) then
          cfgControls:set(section, key, k, true)
          gamepadWaiting = nil
        end
      end
    end
  end
end

local function mouseButton(section, key, label, tooltip)
  ui.alignTextToFramePadding()
  ui.text(label..':')
  ui.sameLine(120, 0)
  local current = cfgControls.data[section][key]
  local keys = { [0] = '无', '左键', '右键', '中键', '第四键', '第五键' }
  local id = section..'/'..key
  ui.setNextItemWidth(ui.availableSpaceX() - 24)
  ui.combo(string.format('##%s', id), keys[current] or '无', ui.ComboFlags.None, function ()
    for i = 0, #keys do
      local v = keys[i]
      if ui.selectable(v, i == 0 and current < 1 or i == current) then
        cfgControls:set(section, key, i == 0 and -1 or i, true)
      end
    end
  end)
  if tooltip and ui.itemHovered() then
    (type(tooltip) == 'function' and ui.tooltip or ui.setTooltip)(tooltip)
  end
  ui.sameLine(0, 4)
  local changed = cfgControls.original[section][key] ~= current
  if ui.button('##r'..id, vec2(20, 20), changed and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then
    cfgControls:set(section, key, cfgControls.original[section][key], true, true)
    keyWaiting = nil
  end
  ui.addIcon(ui.Icons.Restart, 10, 0.5, nil, 0)
  if ui.itemHovered() then
    ui.setTooltip(string.format(changed and '点击恢复原值 %s' or '原值 %s', keys[cfgControls.original[section][key]] or '无'))
  end
end

-- Specialized controls:

local originalFFBGain = tonumber(ac.load('app.ControllerTweaks:originalFFBGain')) or car.ffbMultiplier
ac.store('app.ControllerTweaks:originalFFBGain', originalFFBGain)

local function userFFBGainSlider()
  ui.setNextItemWidth(ui.availableSpaceX() - 48)
  local curValue = ui.slider('##ffb', car.ffbMultiplier * 100, 0, 200, '车辆力反馈增益 %.0f%%') / 100
  ui.sameLine(0, 4)
  local changed = 1 ~= curValue
  if ui.button('##ffbResetTo100', vec2(20, 20), changed and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then curValue = 1 end
  ui.addIcon(ui.Icons.Cancel, 10, 0.5, nil, 0)
  if ui.itemHovered() then ui.setTooltip(changed and '点击将力反馈增益设为 100%' or '基准值 100%') end
  ui.sameLine(0, 4)
  changed = originalFFBGain ~= curValue
  if ui.button('##ffbReset', vec2(20, 20), changed and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then curValue = originalFFBGain end
  ui.addIcon(ui.Icons.Restart, 10, 0.5, nil, 0)
  if ui.itemHovered() then ui.setTooltip(string.format(changed and '点击恢复原力反馈增益 %.0f%%' or '原值 %.0f%%', originalFFBGain * 100)) end
  if curValue ~= car.ffbMultiplier then
    ac.setFFBMultiplier(curValue)
  end
end

local function getGyroMode()
  return cfgFFBTweaks.data.BASIC.ENABLED and cfgFFBTweaks.data.GYRO2.ENABLED and 3 or cfgSystem.data.FF_EXPERIMENTAL.ENABLE_GYRO and 2 or 1
end

local originalGyroMode = tonumber(ac.load('app.ControllerTweaks:originalGyroMode')) or getGyroMode()
ac.store('app.ControllerTweaks:originalGyroMode', originalGyroMode)

local function gyroModeCombo()
  ui.alignTextToFramePadding()
  ui.text('模式')
  ui.sameLine(68)
  ui.setNextItemWidth(ui.availableSpaceX() - 24)
  local currentGyroMode, changed = getGyroMode(), nil
  currentGyroMode, changed = ui.combo('##gyro', currentGyroMode, ui.ComboFlags.None, cfgFFBTweaks.data.BASIC.ENABLED and { '无', '标准', '力反馈增强' } or { '无', '标准' })
  ui.sameLine(0, 4)
  local changedFromOriginal = originalGyroMode ~= currentGyroMode
  if ui.button('##gyroReset', vec2(20, 20), changedFromOriginal and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then
    currentGyroMode, changed = originalGyroMode, true
  end
  ui.addIcon(ui.Icons.Restart, 10, 0.5, nil, 0)
  if ui.itemHovered() then
    ui.setTooltip(string.format(changedFromOriginal and '点击恢复原陀螺效应模式 %s' or '原陀螺效应模式 %s', 
      originalGyroMode == 3 and '力反馈增强' or originalGyroMode == 2 and '标准' or '无'))
  end

  if changed then
    cfgSystem:set('FF_EXPERIMENTAL', 'ENABLE_GYRO', currentGyroMode == 2)
    cfgFFBTweaks:set('GYRO2', 'ENABLED', currentGyroMode == 3, false)
  end
  -- if currentGyroMode == 3 then
  --   slider(cfgFFBTweaks, 'GYRO2', 'STRENGTH', 0, 100, 100, 'Gyro strength: %.0f%%', 'Effect strength')
  -- end
end

local function getPPMode()
  return cfgFFPostProcess.data.HEADER.ENABLED and (cfgFFPostProcess.data.HEADER.TYPE == 'GAMMA' and 2 or 3) or 1
end

local originalPPMode = tonumber(ac.load('app.ControllerTweaks:originalPPMode')) or getPPMode()
ac.store('app.ControllerTweaks:originalPPMode', originalPPMode)

local originalCurve = tonumber(ac.load('app.ControllerTweaks:originalCurve')) or cfgFFPostProcess.original.LUT.CURVE
ac.store('app.ControllerTweaks:originalCurve', originalCurve)

local function ppModeCombo()
  ui.alignTextToFramePadding()
  ui.text('模式')
  ui.sameLine(68)
  ui.setNextItemWidth(ui.availableSpaceX() - 24)
  local currentPPMode, changed = getPPMode(), false
  ui.combo('##pp', currentPPMode == 3 and 'LUT' or currentPPMode == 2 and '伽马' or '已禁用', ui.ComboFlags.None, function ()
    if ui.selectable('已禁用') then currentPPMode, changed = 1, true end
    if ui.itemHovered() then ui.tooltip(function () drawGammaCurve(1) end) end
    if ui.selectable('伽马') then currentPPMode, changed = 2, true end
    if ui.itemHovered() then ui.tooltip(function () drawGammaCurve() end) end
    if ui.selectable('LUT') then currentPPMode, changed = 3, true end
    if ui.itemHovered() then ui.tooltip(function () drawCurve(cfgFFPostProcess.data.LUT.CURVE) end) end
  end)
  ui.sameLine(0, 4)
  local changedFromOriginal = originalPPMode ~= currentPPMode
  if ui.button('##ppReset', vec2(20, 20), changedFromOriginal and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then
    currentPPMode, changed = originalPPMode, true
  end
  ui.addIcon(ui.Icons.Restart, 10, 0.5, nil, 0)
  if ui.itemHovered() then
    ui.setTooltip(string.format(changedFromOriginal and '点击恢复原后处理模式 %s' or '原后处理模式 %s', 
      originalPPMode == 3 and 'LUT' or originalPPMode == 2 and '伽马' or '无'))
  end
  if changed then
    cfgFFPostProcess:set('HEADER', 'ENABLED', currentPPMode ~= 1)
    if currentPPMode ~= 1 then cfgFFPostProcess:set('HEADER', 'TYPE', currentPPMode == 2 and 'GAMMA' or 'LUT') end
  end
  if currentPPMode == 2 then
    slider(cfgFFPostProcess, 'GAMMA', 'VALUE', 30, 300, 100, '伽马值 %.0f%%', 
      function () ui.tooltip(function () drawGammaCurve(nil, '以 100% 为基准，调低可增强微弱的力，调高到 100% 以上可减弱微弱的力。') end) end,
      function (v) return math.max(v, 30) end)
  elseif currentPPMode == 3 then
    ui.alignTextToFramePadding()
    ui.text('曲线')
    ui.sameLine(68)
    ui.setNextItemWidth(ui.availableSpaceX() - 24)
    ui.combo('##ppFile', cfgFFPostProcess.data.LUT.CURVE or '无', function ()
      for i = 1, #curves do
        if ui.selectable(curves[i], curves[i] == cfgFFPostProcess.data.LUT.CURVE) then
          cfgFFPostProcess:set('LUT', 'CURVE', curves[i])
        end
        if ui.itemHovered() then
          ui.tooltip(function () drawCurve(curves[i]) end)
        end
      end
      ui.separator()
      if ui.selectable('从 LUT 导入新曲线…') then
        importNewCurve()
      end
      if ui.itemHovered() then
        ui.setTooltip('选择 LUT 文件后，会将它复制到 Documents/Assetto Corsa/cfg 并选用')
      end
      if ui.selectable('用 WheelCheck 创建曲线…') then
        ac.setWindowOpen('createLUT', true)
      end
      if ui.itemHovered() then
        ui.setTooltip('使用 WheelCheck 为你的方向盘创建新曲线')
      end
    end)
    if ui.itemHovered() and cfgFFPostProcess.data.LUT.CURVE then
      ui.tooltip(function () drawCurve(cfgFFPostProcess.data.LUT.CURVE) end)
    end

    ui.sameLine(0, 4)
    if ui.button('##curveReset', vec2(20, 20), originalCurve ~= cfgFFPostProcess.data.LUT.CURVE and ui.ButtonFlags.None or ui.ButtonFlags.Disabled) then
      cfgFFPostProcess:set('LUT', 'CURVE', originalCurve)
    end
    ui.addIcon(ui.Icons.Restart, 10, 0.5, nil, 0)
    if ui.itemHovered() then
      ui.setTooltip(string.format(originalCurve ~= cfgFFPostProcess.data.LUT.CURVE and '点击恢复原曲线 %s' or '原曲线 %s', originalCurve))
    end
  end
end

-- UI for different input modes:

local configurators = {}

function configurators.KEYBOARD()
  ui.header('键盘转向')
  slider(cfgControls, 'KEYBOARD', 'STEERING_SPEED', 0, 400, 100, '速度 %.0f%%')
  slider(cfgControls, 'KEYBOARD', 'STEERING_OPPOSITE_DIRECTION_SPEED', 0, 400, 100, '反向转向速度 %.0f%%', '反向操作使方向盘回正的速度')
  slider(cfgControls, 'KEYBOARD', 'STEER_RESET_SPEED', 0, 400, 100, '回正速度 %.0f%%', '自动回正的速度')

  ui.offsetCursorY(16)
  ui.header('鼠标转向')
  checkbox(cfgControls, 'KEYBOARD', 'MOUSE_STEER', '鼠标转向', '按 Ctrl+M 恢复鼠标指针')
  checkbox(cfgControls, 'KEYBOARD', 'MOUSE_ACCELERATOR_BRAKE', '鼠标加速和制动', '用鼠标按键控制加速和制动')
  checkbox(cfgCSPGeneral, 'CONTROL', 'NO_MOUSE_STEERING_FOR_INACTIVE', '后台禁用鼠标转向', '当神力科莎不在前台时，停止鼠标转向并释放鼠标指针')
  slider(cfgControls, 'KEYBOARD', 'MOUSE_SPEED', 0, 300, -10, '速度 %.0f%%', nil, function (v) return math.max(v, 0.01) end)

  checkbox(cfgControls, '__EXT_KEYBOARD', 'SHIFT_WITH_WHEEL', '滚轮换挡', '使用鼠标滚轮切换挡位')
  checkbox(cfgControls, '__EXT_KEYBOARD', 'SHIFT_WITH_XBUTTONS', '侧键换挡', '使用鼠标第四、第五键切换挡位')

  ui.offsetCursorY(16)
  ui.header('按键')
  keyboardButton('KEYBOARD', 'GAS', '油门')
  keyboardButton('KEYBOARD', 'BRAKE', '制动')
  keyboardButton('KEYBOARD', 'RIGHT', '向右')
  keyboardButton('KEYBOARD', 'LEFT', '向左')
  keyboardButton('KEYBOARD', 'GEAR_UP', '升挡')
  keyboardButton('KEYBOARD', 'GEAR_DOWN', '降挡')
  keyboardButton('KEYBOARD', 'HANDBRAKE', '手刹')

  ui.offsetCursorY(16)
  ui.header('强制油门')
  checkbox(cfgControls, '__EXT_KEYBOARD_GAS_RAW', 'OVERRIDE', '启用强制油门', '使用 CSP 的备用油门按键绕过内置牵引力控制')
  keyboardButton('__EXT_KEYBOARD_GAS_RAW', 'KEY', '全油门', '按下此键时施加全油门')
  keyboardButton('__EXT_KEYBOARD_GAS_RAW', 'KEY_MODIFICATOR', '油门组合键', '同时按住油门键和此键时施加全油门')
  mouseButton('__EXT_KEYBOARD_GAS_RAW', 'MOUSE', '全油门', '按下此鼠标键时施加全油门')
  mouseButton('__EXT_KEYBOARD_GAS_RAW', 'MOUSE_MODIFICATOR', '油门组合键', '同时按住油门键和此鼠标键时施加全油门')
  slider(cfgControls, '__EXT_KEYBOARD_GAS_RAW', 'LAG_UP', 0, 99, 100, '踩下滤波 %.0f%%', '强制油门开始生效时的滤波')
  slider(cfgControls, '__EXT_KEYBOARD_GAS_RAW', 'LAG_DOWN', 0, 99, 100, '松开滤波 %.0f%%', '强制油门停止生效时的滤波')

  ui.offsetCursorY(16)
  ui.header('踏板状态')
  ui.pushStyleColor(ui.StyleColor.PlotHistogram, rgbm(0, 0.4, 0, 1))
  ui.progressBar(car.gas, vec2(ui.availableSpaceX(), 0), '油门')
  ui.popStyleColor()
  ui.pushStyleColor(ui.StyleColor.PlotHistogram, rgbm(0.4, 0, 0, 1))
  ui.progressBar(car.brake, vec2(ui.availableSpaceX(), 0), '制动')
  ui.popStyleColor()
end

local gamepadButtonsOrdered = {
  { 'GEARUP', '升挡' },
  { 'GEARDN', '降挡' },
  { 'HANDBRAKE', '手刹' },
  { '__EXT_KEYBOARD_CLUTCH', '离合器' },
  { 'ACTION_HEADLIGHTS', '前灯' },

  '其他按键',
  { 'ACTION_HORN', '喇叭' },  
  { 'GLANCEBACK', '向后看' },
  { 'GLANCELEFT', '向左看' },
  { 'GLANCERIGHT', '向右看' },
  { 'ACTION_CHANGE_CAMERA', '切换视角' },
  { 'DRIVER_NAMES', '车手姓名' },
  { '__EXT_SIM_PAUSE', '暂停' },
  { '__CM_TO_PITS', '返回维修区' },

  '车辆控制',
  { 'ABSDN', '降低 ABS' },
  { 'ABSUP', '提高 ABS' },
  { 'TCDN', '降低 TC' },
  { 'TCUP', '提高 TC' },
  { 'TURBODN', '降低增压' },
  { 'TURBOUP', '提高增压' },
  { 'KERS', 'KERS' },
  { 'DRS', 'DRS' },

  '车辆附加功能',
  { '__EXT_WIPERS_LESS', '雨刷减速' },
  { '__EXT_WIPERS_MORE', '雨刷加速' },

  -- { 'ABS', 'ABS' },
  -- { 'TRACTION_CONTROL', 'Traction control' },
  -- { 'ACTION_HEADLIGHTS_FLASH', 'Headlights (flash)' },
  -- { 'BALANCEDN', 'BALANCEDN' },
  -- { 'BALANCEUP', 'BALANCEUP' },
  -- { 'ENGINE_BRAKE_DN', 'ENGINE_BRAKE_DN' },
  -- { 'ENGINE_BRAKE_UP', 'ENGINE_BRAKE_UP' },
  -- { 'MGUH_MODE', 'MGUH_MODE' },
  -- { 'MGUK_DELIVERY_DN', 'MGUK_DELIVERY_DN' },
  -- { 'MGUK_DELIVERY_UP', 'MGUK_DELIVERY_UP' },
  -- { 'MGUK_RECOVERY_DN', 'MGUK_RECOVERY_DN' },
  -- { 'MGUK_RECOVERY_UP', 'MGUK_RECOVERY_UP' },
  
  -- { 'ACTION_CELEBRATE', 'ACTION_CELEBRATE' },
  -- { 'ACTION_CLAIM', 'ACTION_CLAIM' },

  -- { 'ACTIVATE_AI', 'ACTIVATE_AI' },
  -- { 'AUTO_SHIFTER', 'AUTO_SHIFTER' },

  -- { 'HIDE_APPS', 'HIDE_APPS' },
  -- { 'HIDE_DAMAGE', 'HIDE_DAMAGE' },
  -- { 'SHOW_DAMAGE', 'SHOW_DAMAGE' },
  -- { 'IDEAL_LINE', 'IDEAL_LINE' },
  -- { 'MOUSE_STEERING', 'MOUSE_STEERING' },
  -- { 'FFWD', 'Fast forward' },
  -- { 'NEXT_CAR', 'NEXT_CAR' },
  -- { 'NEXT_LAP', 'NEXT_LAP' },
  -- { 'PAUSE_REPLAY', 'PAUSE_REPLAY' },
  -- { 'PLAYER_CAR', 'PLAYER_CAR' },
  -- { 'PREVIOUS_CAR', 'PREVIOUS_CAR' },
  -- { 'PREVIOUS_LAP', 'PREVIOUS_LAP' },
  -- { 'SLOWMO', 'SLOWMO' },
  -- { 'STARTER', 'STARTER' },
  -- { 'START_REPLAY', 'START_REPLAY' },
  -- { 'REV', 'REV' },
  -- { 'RESET_RACE', 'RESET_RACE' },
}

local gamepadAxisList = {
  [0] = 'L2',
  [1] = 'R2',
  [2] = '左摇杆 (Y+)',
  [3] = '左摇杆 (Y−)',
  [4] = '右摇杆 (Y+)',
  [5] = '右摇杆 (Y−)',
  [6] = '左摇杆 (X+)',
  [7] = '左摇杆 (X−)',
  [8] = '右摇杆 (X+)',
  [9] = '右摇杆 (X−)',
}

local function comboGamepadAxis(key, label)
  combo(cfgControls, 'X360', key, label, function (v)
    return gamepadAxisList[v] or '?'
  end, function ()
    for k, v in pairs(gamepadAxisList) do
      if ui.selectable(v) then cfgControls:set('X360', key, k, true) end
    end
  end)
end

function configurators.X360()
  --[[ local index = cfgControls.data.X360.JOYPAD_INDEX % 4
  local useDualSense = cfgControls.data.X360.JOYPAD_INDEX > 3
  index = ui.slider('##gamepad', index + 1, 1, 4, 'Gamepad: %.0f') - 1
  local changed = ui.itemEdited()
  if ui.checkbox('Use PS 5 DualSense gamepad', useDualSense) then useDualSense, changed = not useDualSense, true end
  if changed then
    cfgControls:set('X360', 'JOYPAD_INDEX', index + (useDualSense and 4 or 0), true)
  end
  ui.offsetCursorY(16) ]]

  ui.header('转向')
  combo(cfgControls, 'X360', 'STEER_THUMB', '摇杆', function (v) return v == 'LEFT' and '左' or '右' end, function ()
    if ui.selectable('左') then cfgControls:set('X360', 'STEER_THUMB', 'LEFT', true) end
    if ui.selectable('右') then cfgControls:set('X360', 'STEER_THUMB', 'RIGHT', true) end
  end, '使用 Neck FX 时，可能还需在其设置中更换用于环顾四周的摇杆')
  slider(cfgControls, 'X360', 'STEER_SPEED', 0, 200, 100, '速度 %.0f%%', '方向盘的基础转动速度')
  slider(cfgControls, 'X360', 'STEER_GAMMA', 100, 500, 100, '伽马 %.0f%%', function ()
    ui.text('曲线（拨动转向摇杆可预览）')
    local f, s = drawCurveBase(vec2(300, 120))
    local b = ac.getGamepadAxisValue(0, cfgControls.data.X360.STEER_THUMB == 'LEFT' and ac.GamepadAxis.LeftThumbX or ac.GamepadAxis.RightThumbX)
    if math.abs(b) > 0.01 then
      local relSteer = car.steer / 396
      ui.drawLine(f + vec2(0, (0.5 + 0.5 * relSteer) * s.y), f + vec2(s.x, (0.5 + 0.5 * relSteer) * s.y), rgbm.colors.gray)
      ui.drawLine(f + vec2((0.5 + 0.5 * b) * s.x, 0), f + vec2((0.5 + 0.5 * b) * s.x, s.y), rgbm.colors.gray)
    end
    local v = cfgControls.data.X360.STEER_GAMMA
    if v == 0 then v = 1 end
    for i0 = 0, 1 do
      for i = 0, 30 do
        local x = (i / 30) ^ 2
        if i0 == 1 then ui.pathLineTo(f + vec2(0.5 + 0.5 * x, 0.5 + 0.5 * x ^ v) * s)
        else ui.pathLineTo(f + vec2(0.5 - 0.5 * x, 0.5 - 0.5 * x ^ v) * s) end
      end
      ui.pathStroke(ac.getUI().accentColor)
    end
  end)
  slider(cfgControls, 'X360', 'STEER_FILTER', 0, 100, 100, '滤波 %.0f%%', '让转向角变化更平滑')
  slider(cfgControls, 'X360', 'SPEED_SENSITIVITY', 0, 100, 100, '速度灵敏度 %.0f%%', '调高后会缩小高速时的转向范围')
  slider(cfgControls, 'X360', 'STEER_DEADZONE', 0, 100, 100, '死区 %.0f%%', '忽略此范围内的转向输入')
  slider(cfgControls, 'X360', 'RUMBLE_INTENSITY', 0, 100, 100, '振动强度 %.0f%%', '调节手柄振动幅度（需手柄支持）')

  ui.offsetCursorY(16)
  ui.header('按键')
  for i = 1, #gamepadButtonsOrdered do
    local v = gamepadButtonsOrdered[i]
    if type(v) == 'string' then
      ui.offsetCursorY(16)
      ui.header(v..':')
    else
      gamepadButton(v[1], v[2])
    end
  end

  ui.offsetCursorY(16)
  ui.header('调整')
  comboGamepadAxis('AXIS_REMAP_THROTTLE', '油门')
  comboGamepadAxis('AXIS_REMAP_BRAKES', '制动')
end

local function axisGammaSlider(section, format, tooltip)
  slider(cfgControls, section, 'GAMMA', 1, 500, 100, format, function ()
    ui.text(string.format('曲线（操作%s可预览）', tooltip))
    local f, s = drawCurveBase(vec2(300, 120))
    local b = axleValue(section)
    if b > 0.001 then
      ui.drawLine(f + vec2(0, car.brake * s.y), f + vec2(s.x, car.brake * s.y), rgbm.colors.gray)
      ui.drawLine(f + vec2(b * s.x, 0), f + vec2(b * s.x, s.y), rgbm.colors.gray)
    end
    local v = cfgControls.data[section].GAMMA
    if v == 0 then v = 1 end
    for i = 0, 30 do
      local x = (i / 30) ^ 2
      ui.pathLineTo(f + vec2(x, x ^ v) * s)
    end
    ui.pathStroke(ac.getUI().accentColor)
  end)
end

function configurators.WHEEL()
  userFFBGainSlider()

  ui.offsetCursorY(16)
  ui.header('转向')
  slider(cfgControls, 'STEER', 'STEER_GAMMA', 20, 400, 100, '伽马 %.0f%%', function ()
    ui.text('曲线（转动方向盘可预览）')
    local f, s = drawCurveBase(vec2(300, 120))
    local b = axleValue('STEER')
    ui.pushClipRect(f + vec2(0, s.y), f + vec2(s.x, 0))
    if math.abs(b) > 0.003 then
      local relSteer = car.steer / (cfgControls.data.STEER.LOCK / 2)
      ui.drawLine(f + vec2(0, (0.5 + 0.5 * relSteer) * s.y), f + vec2(s.x, (0.5 + 0.5 * relSteer) * s.y), rgbm.colors.gray)
      ui.drawLine(f + vec2((0.5 + 0.5 * b) * s.x, 0), f + vec2((0.5 + 0.5 * b) * s.x, s.y), rgbm.colors.gray)
    end
    local v = cfgControls.data.STEER.STEER_GAMMA
    if v == 0 then v = 1 end
    for i0 = 0, 1 do
      for i = 0, 30 do
        local x = (i / 30) ^ 2
        if i0 == 1 then ui.pathLineTo(f + vec2(0.5 + 0.5 * x, 0.5 + 0.5 * x ^ v) * s)
        else ui.pathLineTo(f + vec2(0.5 - 0.5 * x, 0.5 - 0.5 * x ^ v) * s) end
      end
      ui.pathStroke(ac.getUI().accentColor)
    end
    ui.popClipRect()
  end)
  slider(cfgControls, 'STEER', 'SPEED_SENSITIVITY', 0, 100, 100, '速度灵敏度 %.0f%%', '车速提高时降低转向灵敏度')
  
  ui.offsetCursorY(16)
  ui.header('其他')
  slider(cfgControls, 'STEER', 'DEBOUNCING_MS', 0, 200, 1, '防抖延迟 %.0f ms', '序列式变速箱两次换挡之间的最短间隔')
  if ac.getPatchVersionCode() > 2554 then
    axisGammaSlider('THROTTLE', '油门伽马 %.0f%%', '油门踏板')
  end
  axisGammaSlider('BRAKES', '制动伽马 %.0f%%', '制动踏板')
  if ac.getPatchVersionCode() > 2554 then
    axisGammaSlider('CLUTCH', '离合器伽马 %.0f%%', '离合器踏板')
    axisGammaSlider('HANDBRAKE', '手刹伽马 %.0f%%', '手刹')
  end

  ui.offsetCursorY(16)
  ui.header('力反馈')
  slider(cfgControls, 'STEER', 'FF_GAIN', 0, 200, 100, '增益 %.0f%%', '整体力反馈强度')
  slider(cfgControls, 'STEER', 'FILTER_FF', 0, 100, 100, '滤波 %.0f%%', '调高可让力反馈更平滑')
  slider(cfgControls, 'FF_SKIP_STEPS', 'VALUE', 0, 10, 1, '跳过步数 %.0f', 
    string.format('实际力反馈刷新率 %.0f Hz', 333 / (1 + math.max(0, cfgControls.data.FF_SKIP_STEPS.VALUE))))

  ui.offsetCursorY(16)
  ui.header('力反馈微调')
  slider(cfgControls, 'FF_TWEAKS', 'MIN_FF', 0, 100, 100, '最小力 %.0f%%', 
    '传给方向盘的最小作用力，数值过高可能导致高速抖动')
  slider(cfgControls, 'FF_TWEAKS', 'CENTER_BOOST_GAIN', 0, 1000, 100, '中心增益 %.0f%%',
    '调整方向盘中央区域额外增强的力反馈强度')
  slider(cfgControls, 'FF_TWEAKS', 'CENTER_BOOST_RANGE', 0, 100, 100, '中心范围 %.0f%%',
    '调整方向盘中央力反馈增强区域的宽度')

  ui.offsetCursorY(16)
  ui.header('力反馈增强效果')
  slider(cfgControls, 'FF_ENHANCEMENT', 'CURBS', 0, 200, 100, '路肩 %.0f%%', '压过路肩时增加振动')
  slider(cfgControls, 'FF_ENHANCEMENT', 'ROAD', 0, 200, 100, '路面 %.0f%%', '遇到颠簸路面时增加振动')
  slider(cfgControls, 'FF_ENHANCEMENT', 'SLIPS', 0, 200, 100, '打滑 %.0f%%', '车辆打滑时增加振动')
  slider(cfgControls, 'FF_ENHANCEMENT', 'ABS', 0, 200, 100, 'ABS: %.0f%%', 'ABS 介入时增加振动')
  if settings.showHidden then
    slider(cfgControls, 'FF_ENHANCEMENT_2', 'UNDERSTEER', 0, 200, 100, '转向不足 %.0f%%', '转向不足时模拟力反馈减弱的效果')
  end
  
  ui.offsetCursorY(16)
  ui.header('力反馈陀螺效应')
  gyroModeCombo()

  if settings.showHidden then
    ui.offsetCursorY(16)
    ui.header('低速力反馈衰减')
    slider(cfgSystem, 'LOW_SPEED_FF', 'SPEED_KMH', 0, 30, 1, '车速阈值 %.0f km/h', '低于此车速时减弱力反馈，避免异常振动')
    slider(cfgSystem, 'LOW_SPEED_FF', 'MIN_VALUE', 0, 100, 100, '力度倍率 %.0f%%', '车速低于阈值时的力反馈倍率')

    ui.offsetCursorY(16)
    ui.header('力反馈阻尼')
    slider(cfgSystem, 'FF_EXPERIMENTAL', 'DAMPER_GAIN', 0, 200, 100, '增益 %.0f%%', '低速时增加方向盘阻力，停车时会被低速力反馈衰减抵消')
    slider(cfgSystem, 'FF_EXPERIMENTAL', 'DAMPER_MIN_LEVEL', 0, 200, 100, '最低水平 %.0f%%', '车速较高时保留的阻尼量')
  end

  ui.offsetCursorY(16)
  ui.header('力反馈后处理')
  if cfgFFBTweaks.data.BASIC.ENABLED then
    slider(cfgFFBTweaks, 'POSTPROCESSING', 'RANGE_COMPRESSION', 50, 400, 100, '范围压缩 %.0f%%', '调高可压缩力度范围，让微弱的力更容易感知')
    if cfgFFBTweaks.data.POSTPROCESSING.RANGE_COMPRESSION ~= 1 then
      checkbox(cfgFFBTweaks, 'POSTPROCESSING', 'RANGE_COMPRESSION_ASSIST', '使用车辆转向辅助', '对使用 STEER_ASSIST 的车辆自动将该参数转换为范围压缩')
    end
  end
  ppModeCombo()
end

local vr = ac.getVR()

function script.windowMain(dt)
  ui.pushFont(ui.Font.Small)
  ui.pushItemWidth(ui.availableSpaceX() - 24)

  if vr ~= nil and ac.getSim().isOpenVRMode then
    ui.header('OpenVR 控制器轴')
    local w = (ui.availableSpaceX() - 16) / 4
    for j = 0, 4 do
      ui.progressBar(0.5 + 0.5 * vr.hands[0].openVRAxis[j].x, vec2(w, 2), '')
      ui.sameLine(0, 4)
      ui.progressBar(0.5 + 0.5 * vr.hands[0].openVRAxis[j].y, vec2(w, 2), '')
      ui.sameLine(0, 8)
      ui.progressBar(0.5 + 0.5 * vr.hands[1].openVRAxis[j].x, vec2(w, 2), '')
      ui.sameLine(0, 4)
      ui.progressBar(0.5 + 0.5 * vr.hands[1].openVRAxis[j].y, vec2(w, 2), '')
    end
    ac.debug('0', vr.hands[1].openVRAxis[0].x)
    ui.offsetCursorY(20)
  end

  if configurators[cfgControls.data.HEADER.INPUT_METHOD] then
    configurators[cfgControls.data.HEADER.INPUT_METHOD]()
  else
    ui.textWrapped('未知输入方式 '..tostring(cfgControls.data.HEADER.INPUT_METHOD))
    return
  end

  ui.popItemWidth()

  if settings.showDisclaimer then
    ui.offsetCursorY(16)
    if cfgControls.data.HEADER.INPUT_METHOD == 'WHEEL' and not cfgFFBTweaks.data.BASIC.ENABLED then
      ui.textWrapped('FFB Tweaks 模块未启用。点击下方按钮启用更多选项。')
      if ui.button('启用 FFB Tweaks') then
        cfgFFBTweaks:set('BASIC', 'ENABLED', true)
      end
    elseif cfgControls.data.HEADER.INPUT_METHOD == 'WHEEL'then
      ui.textWrapped('按住 Shift 拖动滑块可微调，按住 Ctrl 点击滑块可直接输入数值。使用直驱方向盘时请谨慎，切勿设置极端数值。')
    elseif cfgControls.data.HEADER.INPUT_METHOD == '按住 Shift 拖动滑块可微调，按住 Ctrl 点击滑块可直接输入数值。比赛中可按 Ctrl+M 切换鼠标转向。' then 
      ui.textWrapped('Hold Shift when moving slider for more precision. Hold Ctrl and click on a slider to edit it. To toggle mouse steering during the race, use Ctrl+M.')
    else
      ui.textWrapped('按住 Shift 拖动滑块可微调，按住 Ctrl 点击滑块可直接输入数值。')
    end
  end

  ui.popFont()
end

function script.windowMainSettings(dt)
  ui.pushFont(ui.Font.Small)
  
  if ui.checkbox('显示隐藏选项', settings.showHidden) then settings.showHidden = not settings.showHidden end
  if ui.itemHovered() then ui.setTooltip('隐藏选项属于实验功能，通常无需修改') end

  if ui.checkbox('显示注意事项', settings.showDisclaimer) then settings.showDisclaimer = not settings.showDisclaimer end
  if ui.itemHovered() then ui.setTooltip('即使隐藏了提示，设置直驱方向盘时也请保持谨慎') end
  
  if ui.checkbox('更高精度', settings.higherPrecision) then settings.higherPrecision = not settings.higherPrecision end
  if ui.itemHovered() then ui.setTooltip('用于精细调整') end

  ui.offsetCursorY(16)
  ui.header('使用技巧')
  ui.textWrapped('• 窗口打开时，配置文件一旦变更就会自动重新加载力反馈设置。也可在原版启动器或 Content Manager 中修改力反馈。', 400)
  ui.textWrapped('• 在曲线列表选择「用 WheelCheck 创建曲线…」，即可使用 WheelCheck 生成新的 LUT 曲线。', 400)

  ui.popFont()
end

-- function script.windowMain(dt)
--   for i = 1, ac.getJoystickCount() do
--     ui.header(ac.getJoystickName(i - 1))
--     ui.text(ac.getJoystickAxisCount(i - 1))
--     for j = 1, ac.getJoystickAxisCount(i - 1) do
--       ui.text(ac.getJoystickAxisValue(i - 1, j - 1))
--     end
--     for j = 1, ac.getJoystickButtonsCount(i - 1) do
--       ui.text(ac.isJoystickButtonPressed(i - 1, j - 1) and '1' or '0')
--       ui.sameLine(0, 0)
--     end
--     ui.newLine()
--   end
-- end
