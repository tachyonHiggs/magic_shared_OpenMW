-- Originally Not mine! Credit to arrean, thank you!
-- https://gitlab.com/Arrean/openmwluaparry/-/blob/master/scripts/ngarde/helpers/logger.lua?ref_type=heads

--simple logging helper
---@omw-context runtime
local aux_util          = require('openmw_aux.util')
local strFormat         = string.format
Logger                  = {}
Logger.__index          = Logger

---@enum LOG_LEVELS
local LOG_LEVELS        = {
    OFF = -1,
    INFO = 0,
    ERROR = 1,
    WARNING = 2,
    DEBUG = 3,
}

local Log_lvl           = LOG_LEVELS.DEBUG

function Logger.new(name)
    local self = setmetatable({}, Logger)
    self.LOG_LEVELS = LOG_LEVELS
    self.name = name
    return self
end

function Logger.logLevel(self)
    return Log_lvl and LOG_LEVELS.DEBUG or LOG_LEVELS.OFF
end

function Logger.logMessage(name, level, message, ...)
    print("name: ", name)
    local msg = (type(message) == "string" and select('#', ...) > 0) and strFormat(message, ...) or message
    if type(msg) == "string" then
        print(strFormat("[%s]:[%s]:%s", name, level, msg))
    elseif type(message) == "table" then
        print(strFormat("[%s]:[%s]:%s", name, level, "table contents:"))
        print(aux_util.deepToString(message, 4))
    else
        print(strFormat("[%s]:[%s]:%s", name, level, tostring(msg)))
    end
end

function Logger.info(self, message, ...)
    if self.LOG_LEVELS.INFO <= self.logLevel() then
        self.logMessage(self.name, "INFO", message, ...)
    end
end

function Logger.error(self, message, ...)
    if self.LOG_LEVELS.ERROR <= self.logLevel() then
        self.logMessage(self.name, "ERROR", message, ...)
    end
end

function Logger.warning(self, message, ...)
    if self.LOG_LEVELS.WARNING <= self.logLevel() then
        self.logMessage(self.name, "WARNING", message, ...)
    end
end

function Logger.debug(self, message, ...)
    if self.LOG_LEVELS.DEBUG <= self.logLevel() then
        self.logMessage(self.name, "DEBUG", message, ...)
    end
end

function Logger.status(self, message, ...)
    self.logMessage(self.name, "STATUS", message, ...)
end

function Logger.setLoglevel(self, level)
    self.logLevel = level
end

return Logger
