local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TextService = game:GetService("TextService")
local RunService = game:GetService("RunService")

local IS_STUDIO = RunService:IsStudio()
local lp = Players.LocalPlayer

local WORKER_URL = "https://paradolfixversion.grejaldojasperchris.workers.dev"
local REPORT_URL = "https://01m920pm65x05574k7n8jqjtvn.hooks.webhookrelay.com"
local BASE_URL = WORKER_URL:gsub("/+$", "")
local API_URL = BASE_URL .. "/v1/chat/completions"
local FALLBACK_API_URL = BASE_URL .. "/chat/completions"
local MODELS_URL = BASE_URL .. "/v1/models"
local FALLBACK_MODELS_URL = BASE_URL .. "/models"

local PREFERRED_MODELS = {
	"gemini-2.5-pro",
	"gemini-1.5-pro",
	"gpt-4o",
	"o3-mini",
	"o1",
	"deepseek-r1",
	"deepseek-chat",
	"openai/gpt-oss-120b",
	"llama-3.3-70b-versatile",
	"llama-3.1-70b-versatile",
	"llama-3.2-11b-vision-preview",
	"gemma2-9b-it",
	"llama-3.1-8b-instant",
}

local REPORT_REASONS = {
	"Inappropriate",
	"Bug Reports",
	"Glitch / Error",
	"Spamming",
	"Broken Script / Lua",
	"Wrong / Bad Response",
	"Broken Media / Link",
	"Others",
}

local emojis = {
"😀","😃","😄","😁","😆","😅","😂","🤣","😊","😇",
"🙂","🙃","😉","😌","😍","🥰","😘","😗","😙","😚",
"😋","😛","😝","😜","🤪","🤨","🧐","🤓","😎","🤩",
"🥳","😏","😒","😞","😔","😟","😕","🙁","☹️","😣",
"😖","😫","😩","🥺","😢","😭","😤","😠","😡","🤬",
"🤯","😳","🥵","🥶","😱","😨","😰","😥","😓","🤗",
"🤔","🤭","🤫","🤥","😶","😐","😑","😬","🙄","😯",
"😦","😧","😮","😲","🥱","😴","🤤","😪","😵","🤐",
"🥴","🤢","🤮","🤧","😷","🤒","🤕","🤑","🤠","👍",
"👎","👌","🤌","🤏","✌️","🤞","🤟","🤘","🤙","👈",
"👉","👆","🖕","👇","☝️","👋","🤚","🖐️","🖖","👏",
"🙌","👐","🤲","🤝","🙏","✍️","💅","🤳","💪","🦾",
"🦵","🦿","🦶","👣","👀","🧠","🦷","🦴","👋","❤️",
"🧡","💛","💚","💙","💜","🖤","🤍","🤎","💔","❣️",
"💕","💞","💓","💗","💖","💘","💝","💟","☮️","✝️",
"☪️","🕉️","☸️","✡️","🔯","🕎","☯️","☦️","🛐","⛎",
"♈","♉","♊","♋","♌","♍","♎","♏","♐","♑",
"♒","♓","🆔","⚛️","🉑","☢️","☣️","📴","📳","🈶",
"🈚","🈸","🈺","🈷️","✴️","🆚","💮","🉐","㊙️","㊗️",
"🈴","🈵","🈹","🈲","🅰️","🅱️","🆎","🆑","🅾️","🆘",
"❌","⭕","🛑","⛔","📛","🚫","💯","💢","♨️","🚷",
"🚯","🚳","🚱","🔞","📵","🚭","❗","❕","❓","❔",
"‼️","⁉️","🔅","🔆","〽️","⚠️","🚸","🔱","⚜️","🔰",
"♻️","✅","🈯","💹","❇️","✳️","❎","🌐","💠","Ⓜ️",
"🌀","💤","🏧","🚾","♿","🚹","🚺","🚻","🚼","🚮",
"🎵","🎶","🎙️","🎚️","🎛️","🎤","🎧","📻","🎷","🎸",
"🎹","🎺","🎻","🥁","🪘","🎼","🎧","🎬","🎭","🎨",
"🎪","🎟️","🎫","🎗️","🏆","🏅","🥇","🥈","🥉","⚽",
"⚾","🥎","🏀","🏐","🏈","🏉","🎾","🥏","🎳","🏏",
"🏑","🏒","🥍","🏓","🏸","🥊","🥋","🎯","⛳","⛸️",
"🎣","🎽","🎿","🛷","🥌","🎮","🕹️","🎰","🎲","🧩",
"🧸","♟️","🎯","🎳","🎴","🃏","🀄","🎴","🎲","🔮",
"🧿","🪄","🌟","⭐","🌠","🌌","☄️","🌈","🌂","☂️",
"☔","⛱️","⚡","❄️","☃️","⛄","💥","💫","💦","💨",
"🐶","🐱","🐭","🐹","🐰","🦊","🐻","🐼","🐨","🐯",
"🦁","🐮","🐷","🐸","🐵","🐔","🐧","🐦","🐤","🐣",
"🦆","🦅","🦉","🦇","🐺","🐗","🐴","🦄","🐝","🐛",
"🦋","🐌","🐞","🐜","🦟","🦗","🕷️","🕸️","🦂","🐢",
"🐍","🦎","🦖","🦕","🐙","🦑","🦐","🦞","🦀","🐡",
"🐠","🐟","🐬","🐳","🐋","🦈","🐊","🐅","🐆","🦓",
"🦍","🦧","🐘","🦛","🦏","🐪","🐫","🦒","🦘","🐃",
"🐂","🐄","🐎","🐖","🐏","🐑","🦙","🐐","🦌","🐕",
"🐩","🦮","🐕‍🦺","🐈","🐓","🦃","🦚","🦜","🦢","🦩",
"🕊️","🐇","🦝","🦨","🦡","🦦","🦥","🐁","🐀","🐿️",
"🦔","🌵","🎄","🌲","🌳","🌴","🌱","🌿","☘️","🍀",
"🎍","🎋","🍃","🍂","🍁","🍄","🌾","💐","🌷","🌹",
"🥀","🌺","🌸","🌼","🌻","🌞","🌝","🌛","🌜","🌚",
"🌕","🌖","🌗","🌘","🌑","🌒","🌓","🌔","🌙","🌎",
"🌍","🌏","💧","🔥","🌊","🍎","🍐","🍊","🍋","🍌",
"🍉","🍇","🍓","🍈","🍒","🍑","🥭","🍍","🥥","🥝",
"🍅","🍆","🥑","🥦","🥬","🥒","🌶️","🌽","🥕","🧄",
"🧅","🥔","🍠","🥐","🥯","🍞","🥖","🥨","🧀","🥚",
"🍳","🧈","🥞","🧇","🥓","🥩","🍗","🍖","🦴","🌭",
"🍔","🍟","🍕","🥪","🥙","🧆","🌮","🌯","🥗","🥘",
"🥫","🍝","🍜","🍲","🍛","🍣","🍱","🥟","🦪","🍤",
"🍙","🍚","🍘","🍥","🥠","🥮","🍢","🍡","🍧","🍨",
"🍦","🥧","🧁","🍰","🎂","🍮","🍭","🍬","🍫","🍿",
"🍩","🍪","🌰","🥜","🍯","🥛","🍼","☕","🍵","🧃",
"🥤","🍶","🍺","🍻","🥂","🍷","🥃","🍸","🍹","🧉",
"🍾","🧊","🥄","🍴","🍽️","🥣","🥡","🥢","🚗","🚕",
"🚙","🚌","🚎","🏎️","🚓","🚑","🚒","🚐","🛻","🚚",
"🚛","🚜","🏍️","🛵","🦽","🦼","🛺","🚲","🛴","🛹",
"🛼","🚏","🛣️","🛤️","🛢️","⛽","🚨","🚥","🚦","🛑",
"🚧","⚓","⛵","🛶","🚤","🛳️","⛴️","🛥️","🚢","✈️",
"🛩️","🛫","🛬","🪂","💺","🚁","🚟","🚠","🚡","🛰️",
"🚀","🛸","🏙️","🌆","🏞️","🌅","🌄","🌠","🎇","🎆",
"🌇","🌉","♠️","♥️","♦️","♣️","🃏","🎴","🔇","🔈",
"🔉","🔊","📢","📣","📯","🔔","🔕","🎼","🎵","🎶",
"💻","🖥️","🖨️","🖱️","🖲️","🕹️","🗜️","💽","💾","💿",
"📀","📼","📷","📸","📹","📽️","🎞️","📞","☎️","📱",
"📲","📟","📠","🔋","🔌","💻","🖥️","🖨️","⌨️","🖱️",
"🖲️","💽","💾","💿","📀","🧮","🎥","📽️","🎬","📺",
"📷","📸","📹","📼","🔍","🔎","🕯️","💡","🔦","🏮",
"📔","📕","📖","📗","📘","📙","📚","📓","📒","📃",
"📜","📄","📰","🗞️","📑","🔖","🏷️","💰","🪙","💴",
"💵","💶","💷","💸","💳","🧾","💹","✉️","📧","📨",
"📩","📤","📥","📦","🏷️","📪","📫","📬","📭","📮",
"📯","📜","📃","📄","📑","🧮","📌","📍","📎","🖇️",
"📏","📐","✂️","🗳️","🗄️","🗑️","🔒","🔓","🔏","🔐",
"🔑","🗝️","🔨","🪓","⛏️","⚒️","🛠️","🗡️","⚔️","🔫",
"🏹","🛡️","🚬","⚰️","⚱️","🏺","🔮","📿","🧿",
"💈","⚗️","🔭","🔬","🕳️","🩹","🩺","💊","💉","🩸",
"🧬","🦠","🧫","🧪","🌡️","🧹","🧺","🧻","🚽","🚰",
"🚿","🛁","🛀","🧼","🪒","🧽","🧴","🛎️","🔑","🚪",
"🛋️","🛏️","🛌","🧸","🖼️","🛍️","🛒","🎁","🎈","🎏",
"🎀","🎊","🎉","🎎","🏮","🎐","🧧","✨","🎑","🧨",
"🎗️","🏵️","🎖️"
}

local rng = Random.new()

local function pickRandomEmoji()
	if #emojis == 0 then return "✨" end
	return emojis[rng:NextInteger(1, #emojis)]
end

local function sampleEmojiPalette(count)
	if #emojis == 0 then return "🎉🔥🤖✨" end
	local picked = {}
	local used = {}
	local maxTry = math.min(#emojis, math.max(1, count))
	while #picked < maxTry do
		local idx = rng:NextInteger(1, #emojis)
		if not used[idx] then
			used[idx] = true
			table.insert(picked, emojis[idx])
		end
	end
	return table.concat(picked, " ")
end

local function isEmojiOnlyMessage(str)
	local s = tostring(str or "")
	local stripped = string.gsub(s, "[%w%p%s]", "")
	local noEmoji = string.gsub(s, "[\194-\244][\128-\191]*", "")
	noEmoji = string.gsub(noEmoji, "[%s%p]", "")
	return stripped ~= "" and noEmoji == ""
end

local DEFAULT_PANEL_POS = UDim2.new(0.5, -210, 0.5, -162)
local DEFAULT_ICON_POS = UDim2.new(0, 18, 0.5, -34)

local function trim(s)
	return string.match(tostring(s or ""), "^%s*(.-)%s*$") or ""
end

-- Cross-environment HTTP request wrapper (Executors + Roblox Studio)
local function getReq()
	if type(request) == "function" then
		return request
	end
	if type(http_request) == "function" then
		return http_request
	end
	if type(http) == "table" and type(http.request) == "function" then
		return http.request
	end
	if type(syn) == "table" and type(syn.request) == "function" then
		return syn.request
	end
	if HttpService then
		return function(opts)
			local res = HttpService:RequestAsync({
				Url = opts.Url,
				Method = opts.Method or "GET",
				Headers = opts.Headers or {},
				Body = opts.Body,
			})
			return {
				StatusCode = res.StatusCode,
				Body = res.Body,
				Success = res.Success,
			}
		end
	end
	return nil
end

local function copyCode(txt)
	for _, fn in ipairs({
		type(setclipboard) == "function" and setclipboard,
		type(toclipboard) == "function" and toclipboard,
		type(toClipboard) == "function" and toClipboard,
	}) do
		if fn then
			local ok = pcall(function() fn(txt) end)
			if ok then return true end
		end
	end
	return false
end

local function measureText(str, fontSize, fontEnum, maxWidth)
	local clean = tostring(str or "")
	if clean == "" then return 18 end
	local ok, sz = pcall(function()
		return TextService:GetTextSize(clean, fontSize, fontEnum, Vector2.new(math.max(80, maxWidth), 100000))
	end)
	if ok and sz then
		return math.max(18, math.ceil(sz.Y))
	end
	local lineCount = select(2, string.gsub(clean, "\n", "")) + 1
	local approxCharsPerLine = math.max(16, math.floor(maxWidth / math.max(6, fontSize * 0.55)))
	local wrappedLines = 0
	for line in string.gmatch(clean .. "\n", "(.-)\n") do
		wrappedLines += math.max(1, math.ceil(math.max(1, #line) / approxCharsPerLine))
	end
	return math.max(18, math.max(lineCount, wrappedLines) * (fontSize + 4))
end

local function canChat()
	if trim(BASE_URL) == "" then
		return false, "Set WORKER_URL to your Cloudflare Worker."
	end
	if not getReq() then
		return false, "HTTP unavailable. Enable Studio Access to API Services in Game Settings."
	end
	return true, nil
end

local executedRuns = {}
local autoRunEnabled = false
local requestGen = 0
local isRequestRunning = false
local sg

local function getGuiContainers()
	local containers = {}
	local pgLocal = lp and lp:FindFirstChildOfClass("PlayerGui")
	if pgLocal then table.insert(containers, pgLocal) end
	if not IS_STUDIO then
		pcall(function()
			local cg = game:GetService("CoreGui")
			if cg then table.insert(containers, cg) end
		end)
	end
	return containers
end

local function snapshotGuiInstances()
	local seen = {}
	for _, container in ipairs(getGuiContainers()) do
		for _, desc in ipairs(container:GetDescendants()) do
			if desc:IsA("GuiObject") or desc:IsA("LayerCollector") then
				if sg and (desc == sg or desc:IsDescendantOf(sg)) then
					-- keep ParadolMini
				else
					seen[desc] = true
				end
			end
		end
	end
	return seen
end

local function cleanupNewGuiInstances(beforeGuiMap)
	for _, container in ipairs(getGuiContainers()) do
		for _, desc in ipairs(container:GetDescendants()) do
			if not beforeGuiMap[desc] then
				if sg and (desc == sg or desc:IsDescendantOf(sg)) then
					-- keep ParadolMini
				elseif desc:IsA("ScreenGui") or desc:IsA("BillboardGui") or desc:IsA("SurfaceGui") or desc:IsA("GuiObject") then
					pcall(function() desc:Destroy() end)
				end
			end
		end
	end
end

local function resetCharacterState()
	local c = lp and lp.Character
	local hum = c and c:FindFirstChildOfClass("Humanoid")
	local root = c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso"))

	if c then
		for _, desc in ipairs(c:GetDescendants()) do
			if desc:IsA("BasePart") and desc.Name ~= "HumanoidRootPart" then
				desc.LocalTransparencyModifier = 0
				if desc.Transparency > 0 and desc.Transparency < 1 then
					desc.Transparency = 0
				end
			end
		end
	end

	if root then
		root.Anchored = false
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
		for _, child in ipairs(root:GetChildren()) do
			if child:IsA("BodyVelocity") or child:IsA("BodyGyro") or child:IsA("BodyPosition") or child:IsA("AngularVelocity") or child:IsA("LinearVelocity") or child:IsA("AlignPosition") or child:IsA("AlignOrientation") then
				pcall(function() child:Destroy() end)
			end
		end
	end

	if hum then
		hum.PlatformStand = false
		hum.Sit = false
		hum.WalkSpeed = 16
		hum.JumpPower = 50
		pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
	end
end

local function unexecuteByCode(codeStr)
	local key = trim(codeStr)
	local removedAny = false
	for i = #executedRuns, 1, -1 do
		local entry = executedRuns[i]
		if entry and entry.code == key then
			removedAny = true
			if type(entry.cleanup) == "function" then
				pcall(entry.cleanup)
			end
			table.remove(executedRuns, i)
		end
	end
	if removedAny then
		resetCharacterState()
	end
	return removedAny
end

local function unexecuteAllScripts()
	for i = #executedRuns, 1, -1 do
		local entry = executedRuns[i]
		if entry and type(entry.cleanup) == "function" then
			pcall(entry.cleanup)
		end
		table.remove(executedRuns, i)
	end
	resetCharacterState()
end

local function hasActiveRunForCode(codeStr)
	local key = trim(codeStr)
	for _, entry in ipairs(executedRuns) do
		if entry and entry.code == key then
			return true
		end
	end
	return false
end

local function transformLinksToMedia(rawText)
	local text = tostring(rawText or "")
	local foundMedia = nil

	local updated = string.gsub(text, "https?://[%w%-%._~:/?#%[%]@!$&'%()*+,;=%%]+", function(url)
		local lowerUrl = string.lower(url)
		if string.find(lowerUrl, "%.mp4") or string.find(lowerUrl, "%.mov") or string.find(lowerUrl, "%.webm") or string.find(lowerUrl, "video") or string.find(lowerUrl, "stream") then
			foundMedia = foundMedia or { mediaType = "Video", link = url }
			return "🎬 [Video: " .. url .. "]"
		end
		if string.find(lowerUrl, "%.png") or string.find(lowerUrl, "%.jpg") or string.find(lowerUrl, "%.jpeg") or string.find(lowerUrl, "%.gif") or string.find(lowerUrl, "%.webp") or string.find(lowerUrl, "image") or string.find(lowerUrl, "photo") or string.find(lowerUrl, "img") then
			foundMedia = foundMedia or { mediaType = "Picture", link = url }
			return "🖼 [Picture: " .. url .. "]"
		end
		foundMedia = foundMedia or { mediaType = "Picture", link = url }
		return "🖼 [Picture: " .. url .. "]"
	end)

	if not foundMedia then
		local assetId = string.match(text, "rbxassetid://(%d+)")
		if assetId then
			foundMedia = { mediaType = "Picture", link = "rbxassetid://" .. assetId }
			updated = string.gsub(updated, "rbxassetid://" .. assetId, "🖼 [Picture: rbxassetid://" .. assetId .. "]")
		end
	end

	return updated, foundMedia
end

local function isLuaCodeLine(line)
	local s = trim(line)
	if s == "" then return false end
	if string.find(s, "^```") then return false end
	if string.find(s, "^%-%-") then return true end
	if string.find(s, "^local%s+") then return true end
	if string.find(s, "^function%s+") then return true end
	if string.find(s, "^local%s+function%s+") then return true end
	if string.find(s, "^if%s+.+%s+then%s*$") or string.find(s, "^if%s+") then return true end
	if string.find(s, "^elseif%s+") or s == "else" or s == "end" or string.find(s, "^end[,;%)%s]*$") then return true end
	if string.find(s, "^for%s+") or string.find(s, "^while%s+") or string.find(s, "^repeat%s*$") or string.find(s, "^until%s+") then return true end
	if string.find(s, "^return%s+") or s == "return" or s == "break" then return true end
	if string.find(s, "game:GetService%s*%(", 1, false) then return true end
	if string.find(s, "Instance%.new%s*%(", 1, false) then return true end
	if string.find(s, "task%.spawn", 1, false) or string.find(s, "task%.delay", 1, false) or string.find(s, "task%.wait", 1, false) then return true end
	if string.find(s, "loadstring%s*%(", 1, false) then return true end
	if string.find(s, ":Connect%s*%(", 1, false) or string.find(s, ":FireServer%s*%(", 1, false) or string.find(s, ":InvokeServer%s*%(", 1, false) then return true end
	if string.find(s, "^[%a_][%w_%.%[%]]*%s*=%s*[^=]") then return true end
	if string.find(s, "^[%a_][%w_%.]*%s*%(.*%)%s*$") then return true end
	return false
end

local function isExecutableScript(codeStr)
	local s = trim(codeStr)
	if #s < 6 then return false end
	if string.find(s, "^%s*[%a_][%w_]*%s*:") then return false end
	local luaLineCount = 0
	for line in string.gmatch(s .. "\n", "(.-)\n") do
		if isLuaCodeLine(line) then
			luaLineCount += 1
		end
	end
	return luaLineCount >= 1
		or string.find(s, "loadstring%s*%(", 1, false) ~= nil
		or string.find(s, "game:GetService%s*%(", 1, false) ~= nil
		or string.find(s, "Instance%.new%s*%(", 1, false) ~= nil
		or string.find(s, "function%s*[%w_]*%s*%(", 1, false) ~= nil
		or string.find(s, "for%s+[%w_,%s]+=%s*", 1, false) ~= nil
		or string.find(s, "while%s+", 1, false) ~= nil
		or string.find(s, "local%s+[%w_]+%s*=", 1, false) ~= nil
		or string.find(s, "task%.spawn", 1, false) ~= nil
		or string.find(s, "RunService", 1, true) ~= nil
		or string.find(s, "UserInputService", 1, true) ~= nil
end

local function sanitizeLoadstringBlock(codeStr, promptText)
	local s = trim(codeStr)
	if not string.find(s, "loadstring%s*%(", 1, false) then
		return s
	end

	local hasExternalHttp = string.find(s, "HttpGet", 1, true) ~= nil
		or string.find(s, "http", 1, true) ~= nil
		or string.find(s, "pastebin", 1, true) ~= nil
		or string.find(s, "github", 1, true) ~= nil

	if hasExternalHttp then
		local lowerP = string.lower(tostring(promptText or ""))
		local innerLua
		if string.find(lowerP, "respawn", 1, true) then
			innerLua = [[
local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local char = lp.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum then
	hum.Health = 0
	hum:ChangeState(Enum.HumanoidStateType.Dead)
elseif char then
	char:BreakJoints()
end
]]
		elseif string.find(lowerP, "fly", 1, true) then
			innerLua = [[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local lp = Players.LocalPlayer
local char = lp.Character or lp.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")
local bv = Instance.new("BodyVelocity")
bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
bv.Velocity = Vector3.zero
bv.Parent = root
hum.PlatformStand = true
RunService.RenderStepped:Connect(function()
	if bv.Parent and hum.Parent then
		bv.Velocity = hum.MoveDirection * 55 + Vector3.new(0, hum.Jump and 35 or 0, 0)
	end
end)
]]
		else
			innerLua = [[
local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local char = lp.Character or lp.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
if hum then
	hum.WalkSpeed = 32
	hum.JumpPower = 75
end
]]
		end
		return "loadstring([==[\n" .. trim(innerLua) .. "\n]==])()"
	end

	return s
end

-- Studio-safe runner for basic Luau statements when loadstring is unavailable
local function runStudioFallback(codeStr)
	local env = {
		game = game,
		workspace = workspace,
		Players = Players,
		LocalPlayer = lp,
		Vector3 = Vector3,
		CFrame = CFrame,
		Color3 = Color3,
		UDim = UDim,
		UDim2 = UDim2,
		Instance = Instance,
		Enum = Enum,
		math = math,
		task = task,
		print = print,
		warn = warn,
	}

	local function evalValue(expr)
		local e = trim(expr)
		if e == "true" then return true end
		if e == "false" then return false end
		if e == "nil" then return nil end
		local num = tonumber(e)
		if num ~= nil then return num end
		local qStr = string.match(e, "^[\"'](.-)[\"']$")
		if qStr then return qStr end
		if env[e] ~= nil then return env[e] end

		local v3x, v3y, v3z = string.match(e, "^Vector3%.new%(([^,]+),([^,]+),([^)]+)%)$")
		if v3x and v3y and v3z then
			return Vector3.new(tonumber(trim(v3x)) or 0, tonumber(trim(v3y)) or 0, tonumber(trim(v3z)) or 0)
		end

		local c3r, c3g, c3b = string.match(e, "^Color3%.fromRGB%(([^,]+),([^,]+),([^)]+)%)$")
		if c3r and c3g and c3b then
			return Color3.fromRGB(tonumber(trim(c3r)) or 255, tonumber(trim(c3g)) or 255, tonumber(trim(c3b)) or 255)
		end

		local cfX, cfY, cfZ = string.match(e, "^CFrame%.new%(([^,]+),([^,]+),([^)]+)%)$")
		if cfX and cfY and cfZ then
			return CFrame.new(tonumber(trim(cfX)) or 0, tonumber(trim(cfY)) or 0, tonumber(trim(cfZ)) or 0)
		end

		local current = nil
		local first = true
		for seg in string.gmatch(e, "[^%.]+") do
			if first then
				first = false
				if seg == "game" then
					current = game
				elseif seg == "workspace" then
					current = workspace
				elseif seg == "lp" or seg == "player" or seg == "LocalPlayer" then
					current = lp
				elseif env[seg] ~= nil then
					current = env[seg]
				else
					return nil
				end
			else
				if current == nil then return nil end
				if seg == "Character" and current:IsA("Player") then
					current = current.Character or current.CharacterAdded:Wait()
				elseif seg == "HumanoidRootPart" and current:IsA("Model") then
					current = current:FindFirstChild("HumanoidRootPart") or current:WaitForChild("HumanoidRootPart", 2)
				elseif seg == "Humanoid" and current:IsA("Model") then
					current = current:FindFirstChildOfClass("Humanoid") or current:WaitForChild("Humanoid", 2)
				else
					local okP, val = pcall(function() return current[seg] end)
					if okP and val ~= nil then
						current = val
					else
						current = current:FindFirstChild(seg)
					end
				end
			end
		end
		return current
	end

	local executedAny = false
	for rawLine in string.gmatch(codeStr .. "\n", "(.-)\n") do
		local line = trim(rawLine)
		if line ~= "" and not string.find(line, "^%-%-") then
			-- Unwrap self-invoked loadstring([[ ... ]])() if present
			local inner = string.match(line, "^loadstring%s*%(%[%[?=?%[(.-)%]?=?%]%]%)%(%)?$")
			if inner then
				return runStudioFallback(inner)
			end

			local varName, rhs = string.match(line, "^local%s+([%a_][%w_]*)%s*=%s*(.+)$")
			if varName and rhs then
				local svc = string.match(trim(rhs), "^game:GetService%([\"']([%a_][%w_]*)[\"']%)$")
				if svc then
					env[varName] = game:GetService(svc)
					executedAny = true
				else
					env[varName] = evalValue(rhs)
					executedAny = true
				end
			else
				local printArgs = string.match(line, "^print%((.+)%)$")
				if printArgs then
					print("[Studio Runner]", evalValue(printArgs))
					executedAny = true
				else
					local targetExpr, propName, valExpr = string.match(line, "^(.+)%.([%a_][%w_]*)%s*=%s*(.+)$")
					if targetExpr and propName and valExpr then
						local obj = evalValue(targetExpr)
						local val = evalValue(valExpr)
						if obj ~= nil then
							local okSet = pcall(function()
								obj[propName] = val
							end)
							if okSet then
								executedAny = true
							end
						end
					end
				end
			end
		end
	end

	if not executedAny then
		return false, "Complex script requires loadstring (enabled in executors) or a Studio Script/LocalScript."
	end
	return true, function() end
end

local function validateLuaSyntax(codeStr)
	local clean = trim(codeStr)
	if clean == "" then
		return false, "Empty Lua script."
	end
	if type(loadstring) == "function" then
		local fn, compileErr = loadstring(clean)
		if not fn then
			return false, tostring(compileErr or "Syntax error")
		end
		return true, fn
	end
	-- In Studio without loadstring, allow basic scripts so Studio runner can handle them
	return true, nil
end

local function executeLuaSnippet(codeStr)
	local cleanCode = trim(codeStr)
	local okCompile, fnOrErr = validateLuaSyntax(cleanCode)
	if not okCompile then
		return false, tostring(fnOrErr)
	end

	for i = #executedRuns, 1, -1 do
		if executedRuns[i] and executedRuns[i].code == cleanCode then
			if type(executedRuns[i].cleanup) == "function" then
				pcall(executedRuns[i].cleanup)
			end
			table.remove(executedRuns, i)
		end
	end

	local beforeGuiMap = snapshotGuiInstances()
	local beforeChildren = {}
	local root = lp and lp.Character and (lp.Character:FindFirstChild("HumanoidRootPart") or lp.Character:FindFirstChild("Torso") or lp.Character:FindFirstChild("UpperTorso"))
	if root then
		for _, ch in ipairs(root:GetChildren()) do
			beforeChildren[ch] = true
		end
	end

	local stoppedFlag = { stopped = false }
	local spawnedThreads = {}

	if type(fnOrErr) == "function" then
		local fn = fnOrErr
		local spawnOk, spawnErr = pcall(function()
			local th = task.spawn(function()
				if stoppedFlag.stopped then return end
				local ok, runtimeErr = pcall(fn)
				if not ok and not stoppedFlag.stopped then
					warn("[paradolAI Run Error]", runtimeErr)
				end
			end)
			table.insert(spawnedThreads, th)
		end)
		if not spawnOk then
			return false, tostring(spawnErr or "Execution error")
		end
	else
		local okStudio, errOrCleanup = runStudioFallback(cleanCode)
		if not okStudio then
			return false, tostring(errOrCleanup)
		end
	end

	table.insert(executedRuns, {
		code = cleanCode,
		cleanup = function()
			stoppedFlag.stopped = true
			for _, th in ipairs(spawnedThreads) do
				pcall(function() task.cancel(th) end)
			end
			cleanupNewGuiInstances(beforeGuiMap)
			local curRoot = lp and lp.Character and (lp.Character:FindFirstChild("HumanoidRootPart") or lp.Character:FindFirstChild("Torso") or lp.Character:FindFirstChild("UpperTorso"))
			if curRoot then
				for _, ch in ipairs(curRoot:GetChildren()) do
					if not beforeChildren[ch] and (ch:IsA("BodyVelocity") or ch:IsA("BodyGyro") or ch:IsA("BodyPosition") or ch:IsA("AngularVelocity") or ch:IsA("LinearVelocity") or ch:IsA("AlignPosition") or ch:IsA("AlignOrientation")) then
						pcall(function() ch:Destroy() end)
					end
				end
			end
		end,
	})

	return true, "Executed!"
end

local function emitProseOrExtractedLua(chunk, promptText, outSegments)
	local clean = trim(chunk)
	if clean == "" then return end

	clean = string.gsub(clean, "^```[%a_%-]*%s*", "")
	clean = string.gsub(clean, "%s*```$", "")
	clean = trim(clean)
	if clean == "" then return end

	if isExecutableScript(clean) then
		local candidate = sanitizeLoadstringBlock(clean, promptText)
		if validateLuaSyntax(candidate) then
			table.insert(outSegments, { kind = "lua", value = candidate })
			return
		end
	end

	local lines = {}
	for ln in string.gmatch(clean .. "\n", "(.-)\n") do
		table.insert(lines, ln)
	end

	local proseBuf = {}
	local luaBuf = {}

	local function flushProse()
		local pTxt = trim(table.concat(proseBuf, "\n"))
		table.clear(proseBuf)
		if pTxt ~= "" then
			table.insert(outSegments, { kind = "text", value = pTxt })
		end
	end

	local function flushLua()
		local lTxt = trim(table.concat(luaBuf, "\n"))
		table.clear(luaBuf)
		if lTxt ~= "" then
			local cand = sanitizeLoadstringBlock(lTxt, promptText)
			table.insert(outSegments, { kind = "lua", value = cand })
		end
	end

	for _, ln in ipairs(lines) do
		local tLn = trim(ln)
		if string.find(tLn, "^```") then
			-- skip stray fence lines
		elseif isLuaCodeLine(ln) then
			flushProse()
			table.insert(luaBuf, ln)
		elseif #luaBuf > 0 and (tLn == "" or string.find(tLn, "^end") or string.find(tLn, "^else") or string.find(tLn, "^elseif") or string.find(tLn, "^until") or string.find(tLn, "^[%)%}%]]")) then
			table.insert(luaBuf, ln)
		else
			if #luaBuf > 0 then
				local combined = trim(table.concat(luaBuf, "\n"))
				if validateLuaSyntax(combined) then
					flushLua()
				else
					flushProse()
				end
			end
			table.insert(proseBuf, ln)
		end
	end

	flushLua()
	flushProse()
end

local function parseSegments(text, promptText)
	local segments = {}
	local raw = tostring(text or "")
	local cursor = 1

	while true do
		local sStart, sEnd, codeBlock = string.find(raw, "```lua%s*(.-)%s*```", cursor)
		if not sStart then
			sStart, sEnd, codeBlock = string.find(raw, "```%s*(.-)%s*```", cursor)
		end
		if not sStart then
			local rest = string.sub(raw, cursor)
			local openFenceStart, _, afterOpen = string.find(rest, "```lua%s*(.*)")
			if not openFenceStart then
				openFenceStart, _, afterOpen = string.find(rest, "```[%a_%-]*%s*(.*)")
			end
			if openFenceStart then
				local beforeOpen = string.sub(rest, 1, openFenceStart - 1)
				emitProseOrExtractedLua(beforeOpen, promptText, segments)
				local cleanUnclosed = trim(string.gsub(tostring(afterOpen or ""), "```[%a_%-]*", ""))
				if cleanUnclosed ~= "" then
					table.insert(segments, { kind = "lua", value = sanitizeLoadstringBlock(cleanUnclosed, promptText) })
				end
			else
				emitProseOrExtractedLua(rest, promptText, segments)
			end
			break
		end

		local before = string.sub(raw, cursor, sStart - 1)
		emitProseOrExtractedLua(before, promptText, segments)

		local cleanCode = trim(codeBlock)
		if cleanCode ~= "" then
			table.insert(segments, { kind = "lua", value = sanitizeLoadstringBlock(cleanCode, promptText) })
		end
		cursor = sEnd + 1
	end

	if #segments == 0 and trim(raw) ~= "" then
		table.insert(segments, { kind = "text", value = trim(raw) })
	end

	return segments
end

local function makeDraggable(targetFrame, handleGui, onClickCallback)
	local activeInput = nil
	local dragStart = nil
	local startPos = nil
	local movedDistance = 0

	handleGui.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			activeInput = inp
			dragStart = inp.Position
			startPos = targetFrame.Position
			movedDistance = 0
		end
	end)

	UserInputService.InputChanged:Connect(function(inp)
		if activeInput and inp == activeInput then
			if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
				local delta = inp.Position - dragStart
				movedDistance = math.max(movedDistance, delta.Magnitude)
				targetFrame.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end
	end)

	UserInputService.InputEnded:Connect(function(inp)
		if activeInput and inp == activeInput then
			activeInput = nil
			if movedDistance < 8 and type(onClickCallback) == "function" then
				onClickCallback()
			end
		end
	end)
end

local history = {}
local feedItems = {}
local pendingDeleteIndex = nil
local cachedLiveModels = nil
local resolvedApiUrl = nil

local pg = lp:WaitForChild("PlayerGui")
if pg:FindFirstChild("ParadolMini") then pg.ParadolMini:Destroy() end

sg = Instance.new("ScreenGui", pg)
sg.Name = "ParadolMini"
sg.ResetOnSpawn = false
sg.DisplayOrder = 999

local f = Instance.new("Frame", sg)
f.Size = UDim2.new(0, 420, 0, 325)
f.Position = DEFAULT_PANEL_POS
f.BackgroundColor3 = Color3.fromRGB(16, 18, 25)
f.Active = true
Instance.new("UICorner", f).CornerRadius = UDim.new(0, 14)

local fStroke = Instance.new("UIStroke", f)
fStroke.Color = Color3.fromRGB(72, 130, 235)
fStroke.Thickness = 1.5

local bar = Instance.new("TextLabel", f)
bar.Size = UDim2.new(1, -184, 0, 30)
bar.Position = UDim2.new(0, 8, 0, 8)
bar.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
bar.TextColor3 = Color3.fromRGB(130, 195, 255)
bar.Font = Enum.Font.GothamBlack
bar.TextSize = 11
bar.Text = "paradolAI | jasper109555 ✨"
bar.Active = true
Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 8)

local autoRunBtn = Instance.new("TextButton", f)
autoRunBtn.Size = UDim2.new(0, 56, 0, 30)
autoRunBtn.Position = UDim2.new(1, -170, 0, 8)
autoRunBtn.BackgroundColor3 = Color3.fromRGB(48, 56, 76)
autoRunBtn.TextColor3 = Color3.fromRGB(215, 225, 240)
autoRunBtn.Text = "AutoRun"
autoRunBtn.Font = Enum.Font.GothamBold
autoRunBtn.TextSize = 10
Instance.new("UICorner", autoRunBtn).CornerRadius = UDim.new(0, 8)

local function syncAutoRunBtn()
	if autoRunEnabled then
		autoRunBtn.BackgroundColor3 = Color3.fromRGB(45, 168, 95)
		autoRunBtn.TextColor3 = Color3.new(1, 1, 1)
		autoRunBtn.Text = "Auto:ON"
	else
		autoRunBtn.BackgroundColor3 = Color3.fromRGB(48, 56, 76)
		autoRunBtn.TextColor3 = Color3.fromRGB(215, 225, 240)
		autoRunBtn.Text = "AutoRun"
	end
end

autoRunBtn.MouseButton1Click:Connect(function()
	autoRunEnabled = not autoRunEnabled
	syncAutoRunBtn()
end)

local clearBtn = Instance.new("TextButton", f)
clearBtn.Size = UDim2.new(0, 54, 0, 30)
clearBtn.Position = UDim2.new(1, -110, 0, 8)
clearBtn.BackgroundColor3 = Color3.fromRGB(185, 55, 65)
clearBtn.TextColor3 = Color3.new(1, 1, 1)
clearBtn.Text = "Clear"
clearBtn.Font = Enum.Font.GothamBold
clearBtn.TextSize = 10
Instance.new("UICorner", clearBtn).CornerRadius = UDim.new(0, 8)

local closeGuiBtn = Instance.new("TextButton", f)
closeGuiBtn.Size = UDim2.new(0, 48, 0, 30)
closeGuiBtn.Position = UDim2.new(1, -52, 0, 8)
closeGuiBtn.BackgroundColor3 = Color3.fromRGB(45, 54, 76)
closeGuiBtn.TextColor3 = Color3.new(1, 1, 1)
closeGuiBtn.Text = "Close"
closeGuiBtn.Font = Enum.Font.GothamBold
closeGuiBtn.TextSize = 10
Instance.new("UICorner", closeGuiBtn).CornerRadius = UDim.new(0, 8)

local botIconHolder = Instance.new("Frame", sg)
botIconHolder.Name = "ParadolBotIcon"
botIconHolder.Size = UDim2.new(0, 72, 0, 72)
botIconHolder.Position = DEFAULT_ICON_POS
botIconHolder.BackgroundColor3 = Color3.fromRGB(28, 35, 48)
botIconHolder.Active = true
botIconHolder.Visible = false
botIconHolder.ZIndex = 20
Instance.new("UICorner", botIconHolder).CornerRadius = UDim.new(1, 0)

local botRing = Instance.new("UIStroke", botIconHolder)
botRing.Color = Color3.fromRGB(85, 195, 255)
botRing.Thickness = 2.6

local botGrad = Instance.new("UIGradient", botIconHolder)
botGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(42, 54, 74)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(20, 26, 38)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(11, 15, 24)),
})
botGrad.Rotation = 135

local antStem = Instance.new("Frame", botIconHolder)
antStem.Size = UDim2.new(0, 2, 0, 9)
antStem.Position = UDim2.new(0.5, -1, 0, 6)
antStem.BackgroundColor3 = Color3.fromRGB(175, 195, 220)
antStem.BorderSizePixel = 0
antStem.ZIndex = 21

local antTip = Instance.new("Frame", botIconHolder)
antTip.Size = UDim2.new(0, 7, 0, 7)
antTip.Position = UDim2.new(0.5, -3, 0, 2)
antTip.BackgroundColor3 = Color3.fromRGB(70, 235, 255)
antTip.BorderSizePixel = 0
antTip.ZIndex = 22
Instance.new("UICorner", antTip).CornerRadius = UDim.new(1, 0)

local botHead = Instance.new("Frame", botIconHolder)
botHead.Size = UDim2.new(0, 42, 0, 34)
botHead.Position = UDim2.new(0.5, -21, 0.5, -13)
botHead.BackgroundColor3 = Color3.fromRGB(215, 225, 238)
botHead.BorderSizePixel = 0
botHead.ZIndex = 21
Instance.new("UICorner", botHead).CornerRadius = UDim.new(0, 10)

local headShade = Instance.new("UIGradient", botHead)
headShade.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(242, 247, 255)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(185, 198, 216)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(122, 136, 158)),
})
headShade.Rotation = 90

local earL = Instance.new("Frame", botHead)
earL.Size = UDim2.new(0, 5, 0, 16)
earL.Position = UDim2.new(0, -4, 0.5, -8)
earL.BackgroundColor3 = Color3.fromRGB(85, 102, 128)
earL.BorderSizePixel = 0
earL.ZIndex = 21
Instance.new("UICorner", earL).CornerRadius = UDim.new(0, 2)

local earR = Instance.new("Frame", botHead)
earR.Size = UDim2.new(0, 5, 0, 16)
earR.Position = UDim2.new(1, -1, 0.5, -8)
earR.BackgroundColor3 = Color3.fromRGB(85, 102, 128)
earR.BorderSizePixel = 0
earR.ZIndex = 21
Instance.new("UICorner", earR).CornerRadius = UDim.new(0, 2)

local visor = Instance.new("Frame", botHead)
visor.Size = UDim2.new(1, -8, 0, 16)
visor.Position = UDim2.new(0, 4, 0, 5)
visor.BackgroundColor3 = Color3.fromRGB(12, 18, 28)
visor.BorderSizePixel = 0
visor.ZIndex = 22
Instance.new("UICorner", visor).CornerRadius = UDim.new(0, 5)

local eyeL = Instance.new("Frame", visor)
eyeL.Size = UDim2.new(0, 8, 0, 6)
eyeL.Position = UDim2.new(0.22, -4, 0.5, -3)
eyeL.BackgroundColor3 = Color3.fromRGB(65, 225, 255)
eyeL.BorderSizePixel = 0
eyeL.ZIndex = 23
Instance.new("UICorner", eyeL).CornerRadius = UDim.new(1, 0)

local eyeR = Instance.new("Frame", visor)
eyeR.Size = UDim2.new(0, 8, 0, 6)
eyeR.Position = UDim2.new(0.78, -4, 0.5, -3)
eyeR.BackgroundColor3 = Color3.fromRGB(65, 225, 255)
eyeR.BorderSizePixel = 0
eyeR.ZIndex = 23
Instance.new("UICorner", eyeR).CornerRadius = UDim.new(1, 0)

local grille = Instance.new("Frame", botHead)
grille.Size = UDim2.new(0, 20, 0, 4)
grille.Position = UDim2.new(0.5, -10, 1, -8)
grille.BackgroundColor3 = Color3.fromRGB(58, 70, 90)
grille.BorderSizePixel = 0
grille.ZIndex = 22
Instance.new("UICorner", grille).CornerRadius = UDim.new(0, 2)

local botTouchBtn = Instance.new("TextButton", botIconHolder)
botTouchBtn.Size = UDim2.new(1, 0, 1, 0)
botTouchBtn.BackgroundTransparency = 1
botTouchBtn.Text = ""
botTouchBtn.ZIndex = 25

local box = Instance.new("TextBox", f)
box.Size = UDim2.new(1, -64, 0, 38)
box.Position = UDim2.new(0, 8, 0, 44)
box.BackgroundColor3 = Color3.fromRGB(12, 14, 20)
box.TextColor3 = Color3.new(1, 1, 1)
box.PlaceholderText = "chat, scratch Lua, or loadstring 🚀"
box.Text = ""
box.MultiLine = true
box.TextWrapped = true
box.ClipsDescendants = true
box.ClearTextOnFocus = false
box.Font = Enum.Font.GothamSemibold
box.TextSize = 12
box.TextXAlignment = Enum.TextXAlignment.Left
box.TextYAlignment = Enum.TextYAlignment.Top
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)

local boxPad = Instance.new("UIPadding", box)
boxPad.PaddingLeft = UDim.new(0, 10)
boxPad.PaddingRight = UDim.new(0, 10)
boxPad.PaddingTop = UDim.new(0, 5)
boxPad.PaddingBottom = UDim.new(0, 5)

local function syncInputBoxView()
	local innerW = math.max(60, box.AbsoluteSize.X - 20)
	local textH = measureText(box.Text, box.TextSize, box.Font, innerW)
	local viewH = math.max(10, box.AbsoluteSize.Y - 10)
	if textH > viewH then
		box.TextYAlignment = Enum.TextYAlignment.Bottom
	else
		box.TextYAlignment = Enum.TextYAlignment.Top
	end
end

box:GetPropertyChangedSignal("Text"):Connect(syncInputBoxView)
box:GetPropertyChangedSignal("CursorPosition"):Connect(syncInputBoxView)
box:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncInputBoxView)

local btn = Instance.new("TextButton", f)
btn.Size = UDim2.new(0, 44, 0, 38)
btn.Position = UDim2.new(1, -52, 0, 44)
btn.BackgroundColor3 = Color3.fromRGB(52, 132, 248)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Text = "→"
btn.Font = Enum.Font.GothamBlack
btn.TextSize = 17
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

local function setSendButtonRunning(running)
	isRequestRunning = running == true
	if isRequestRunning then
		btn.BackgroundColor3 = Color3.fromRGB(36, 108, 224)
		btn.Text = "■"
		btn.TextSize = 14
	else
		btn.BackgroundColor3 = Color3.fromRGB(52, 132, 248)
		btn.Text = "→"
		btn.TextSize = 17
	end
end

local scroll = Instance.new("ScrollingFrame", f)
scroll.Size = UDim2.new(1, -16, 0, 228)
scroll.Position = UDim2.new(0, 8, 0, 89)
scroll.BackgroundColor3 = Color3.fromRGB(12, 14, 20)
scroll.BorderSizePixel = 0
scroll.Active = true
scroll.ScrollingEnabled = true
scroll.ScrollingDirection = Enum.ScrollingDirection.Y
scroll.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
scroll.ScrollBarThickness = 6
scroll.CanvasSize = UDim2.new(0, 0, 0, 240)
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 8)

local deleteConvFrame = Instance.new("Frame", f)
deleteConvFrame.Size = UDim2.new(0, 290, 0, 126)
deleteConvFrame.Position = UDim2.new(0.5, -145, 0.5, -63)
deleteConvFrame.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
deleteConvFrame.Visible = false
deleteConvFrame.ZIndex = 16
Instance.new("UICorner", deleteConvFrame).CornerRadius = UDim.new(0, 10)

local delConvStroke = Instance.new("UIStroke", deleteConvFrame)
delConvStroke.Color = Color3.fromRGB(220, 95, 95)
delConvStroke.Thickness = 1.4

local delConvText = Instance.new("TextLabel", deleteConvFrame)
delConvText.Size = UDim2.new(1, -16, 0, 60)
delConvText.Position = UDim2.new(0, 8, 0, 8)
delConvText.BackgroundTransparency = 1
delConvText.TextColor3 = Color3.new(1, 1, 1)
delConvText.Font = Enum.Font.GothamBold
delConvText.TextSize = 13
delConvText.TextWrapped = true
delConvText.ZIndex = 17
delConvText.Text = "do you want to delete this conversation?"

local delYesBtn = Instance.new("TextButton", deleteConvFrame)
delYesBtn.Size = UDim2.new(0.45, -8, 0, 34)
delYesBtn.Position = UDim2.new(0, 8, 1, -42)
delYesBtn.BackgroundColor3 = Color3.fromRGB(210, 60, 70)
delYesBtn.TextColor3 = Color3.new(1, 1, 1)
delYesBtn.Font = Enum.Font.GothamBlack
delYesBtn.TextSize = 12
delYesBtn.Text = "Yes"
delYesBtn.ZIndex = 17
Instance.new("UICorner", delYesBtn).CornerRadius = UDim.new(0, 8)

local delCloseBtn = Instance.new("TextButton", deleteConvFrame)
delCloseBtn.Size = UDim2.new(0.45, -8, 0, 34)
delCloseBtn.Position = UDim2.new(0.55, 0, 1, -42)
delCloseBtn.BackgroundColor3 = Color3.fromRGB(48, 56, 76)
delCloseBtn.TextColor3 = Color3.new(1, 1, 1)
delCloseBtn.Font = Enum.Font.GothamBlack
delCloseBtn.TextSize = 12
delCloseBtn.Text = "Close"
delCloseBtn.ZIndex = 17
Instance.new("UICorner", delCloseBtn).CornerRadius = UDim.new(0, 8)

local confirmFrame = Instance.new("Frame", f)
confirmFrame.Size = UDim2.new(0, 286, 0, 124)
confirmFrame.Position = UDim2.new(0.5, -143, 0.5, -62)
confirmFrame.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
confirmFrame.Visible = false
confirmFrame.ZIndex = 14
Instance.new("UICorner", confirmFrame).CornerRadius = UDim.new(0, 10)

local confirmStroke = Instance.new("UIStroke", confirmFrame)
confirmStroke.Color = Color3.fromRGB(90, 150, 255)
confirmStroke.Thickness = 1.4

local confirmText = Instance.new("TextLabel", confirmFrame)
confirmText.Size = UDim2.new(1, -16, 0, 58)
confirmText.Position = UDim2.new(0, 8, 0, 8)
confirmText.BackgroundTransparency = 1
confirmText.TextColor3 = Color3.new(1, 1, 1)
confirmText.Font = Enum.Font.GothamBold
confirmText.TextSize = 13
confirmText.TextWrapped = true
confirmText.ZIndex = 15
confirmText.Text = "do you want to clear everything & reset GUI?"

local yesBtn = Instance.new("TextButton", confirmFrame)
yesBtn.Size = UDim2.new(0.45, -8, 0, 34)
yesBtn.Position = UDim2.new(0, 8, 1, -42)
yesBtn.BackgroundColor3 = Color3.fromRGB(210, 60, 70)
yesBtn.TextColor3 = Color3.new(1, 1, 1)
yesBtn.Font = Enum.Font.GothamBlack
yesBtn.TextSize = 12
yesBtn.Text = "Yes"
yesBtn.ZIndex = 15
Instance.new("UICorner", yesBtn).CornerRadius = UDim.new(0, 8)

local closeBtn = Instance.new("TextButton", confirmFrame)
closeBtn.Size = UDim2.new(0.45, -8, 0, 34)
closeBtn.Position = UDim2.new(0.55, 0, 1, -42)
closeBtn.BackgroundColor3 = Color3.fromRGB(48, 56, 76)
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBlack
closeBtn.TextSize = 12
closeBtn.Text = "Close"
closeBtn.ZIndex = 15
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

local selectedReportReason = nil
local pendingReportTarget = nil
local isSendingFeedback = false

local reportModal = Instance.new("Frame", f)
reportModal.Name = "ReportModal"
reportModal.Size = UDim2.new(0, 380, 0, 270)
reportModal.Position = UDim2.new(0.5, -190, 0.5, -135)
reportModal.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
reportModal.Visible = false
reportModal.ZIndex = 20
Instance.new("UICorner", reportModal).CornerRadius = UDim.new(0, 12)

local reportStroke = Instance.new("UIStroke", reportModal)
reportStroke.Color = Color3.fromRGB(245, 165, 55)
reportStroke.Thickness = 1.5

local reportTitleLbl = Instance.new("TextLabel", reportModal)
reportTitleLbl.Size = UDim2.new(1, -64, 0, 24)
reportTitleLbl.Position = UDim2.new(0, 10, 0, 8)
reportTitleLbl.BackgroundTransparency = 1
reportTitleLbl.TextColor3 = Color3.fromRGB(255, 200, 95)
reportTitleLbl.Font = Enum.Font.GothamBlack
reportTitleLbl.TextSize = 13
reportTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
reportTitleLbl.Text = "Report & Feedback"
reportTitleLbl.ZIndex = 21

local reportCloseBtn = Instance.new("TextButton", reportModal)
reportCloseBtn.Size = UDim2.new(0, 48, 0, 24)
reportCloseBtn.Position = UDim2.new(1, -58, 0, 8)
reportCloseBtn.BackgroundColor3 = Color3.fromRGB(48, 56, 76)
reportCloseBtn.TextColor3 = Color3.new(1, 1, 1)
reportCloseBtn.Font = Enum.Font.GothamBold
reportCloseBtn.TextSize = 11
reportCloseBtn.Text = "Close"
reportCloseBtn.ZIndex = 21
Instance.new("UICorner", reportCloseBtn).CornerRadius = UDim.new(0, 7)

local reportPreviewLbl = Instance.new("TextLabel", reportModal)
reportPreviewLbl.Size = UDim2.new(1, -20, 0, 22)
reportPreviewLbl.Position = UDim2.new(0, 10, 0, 34)
reportPreviewLbl.BackgroundTransparency = 1
reportPreviewLbl.TextColor3 = Color3.fromRGB(175, 190, 215)
reportPreviewLbl.Font = Enum.Font.GothamSemibold
reportPreviewLbl.TextSize = 11
reportPreviewLbl.TextWrapped = true
reportPreviewLbl.TextXAlignment = Enum.TextXAlignment.Left
reportPreviewLbl.TextYAlignment = Enum.TextYAlignment.Top
reportPreviewLbl.Text = "Choose a reason:"
reportPreviewLbl.ZIndex = 21

local reasonsHolder = Instance.new("ScrollingFrame", reportModal)
reasonsHolder.Size = UDim2.new(1, -20, 0, 80)
reasonsHolder.Position = UDim2.new(0, 10, 0, 58)
reasonsHolder.BackgroundColor3 = Color3.fromRGB(14, 17, 24)
reasonsHolder.BorderSizePixel = 0
reasonsHolder.ScrollBarThickness = 5
reasonsHolder.CanvasSize = UDim2.new(0, 0, 0, 0)
reasonsHolder.ZIndex = 21
Instance.new("UICorner", reasonsHolder).CornerRadius = UDim.new(0, 8)

local reasonInputBox = Instance.new("TextBox", reportModal)
reasonInputBox.Size = UDim2.new(1, -20, 0, 62)
reasonInputBox.Position = UDim2.new(0, 10, 0, 146)
reasonInputBox.BackgroundColor3 = Color3.fromRGB(12, 14, 20)
reasonInputBox.TextColor3 = Color3.new(1, 1, 1)
reasonInputBox.PlaceholderText = "Write the reason / details here..."
reasonInputBox.Text = ""
reasonInputBox.MultiLine = true
reasonInputBox.TextWrapped = true
reasonInputBox.ClearTextOnFocus = false
reasonInputBox.Font = Enum.Font.GothamSemibold
reasonInputBox.TextSize = 11
reasonInputBox.TextXAlignment = Enum.TextXAlignment.Left
reasonInputBox.TextYAlignment = Enum.TextYAlignment.Top
reasonInputBox.Visible = false
reasonInputBox.ZIndex = 21
Instance.new("UICorner", reasonInputBox).CornerRadius = UDim.new(0, 8)

local reasonInputStroke = Instance.new("UIStroke", reasonInputBox)
reasonInputStroke.Color = Color3.fromRGB(85, 155, 255)
reasonInputStroke.Thickness = 1.1

local reportStatusLbl = Instance.new("TextLabel", reportModal)
reportStatusLbl.Size = UDim2.new(1, -138, 0, 42)
reportStatusLbl.Position = UDim2.new(0, 10, 1, -50)
reportStatusLbl.BackgroundTransparency = 1
reportStatusLbl.TextColor3 = Color3.fromRGB(150, 225, 175)
reportStatusLbl.Font = Enum.Font.GothamBold
reportStatusLbl.TextSize = 10
reportStatusLbl.TextWrapped = true
reportStatusLbl.TextXAlignment = Enum.TextXAlignment.Left
reportStatusLbl.Text = ""
reportStatusLbl.ZIndex = 21

local sendFeedbackBtn = Instance.new("TextButton", reportModal)
sendFeedbackBtn.Size = UDim2.new(0, 118, 0, 36)
sendFeedbackBtn.Position = UDim2.new(1, -128, 1, -46)
sendFeedbackBtn.BackgroundColor3 = Color3.fromRGB(45, 168, 95)
sendFeedbackBtn.TextColor3 = Color3.new(1, 1, 1)
sendFeedbackBtn.Font = Enum.Font.GothamBlack
sendFeedbackBtn.TextSize = 11
sendFeedbackBtn.Text = "Send Feedback"
sendFeedbackBtn.Visible = false
sendFeedbackBtn.ZIndex = 21
Instance.new("UICorner", sendFeedbackBtn).CornerRadius = UDim.new(0, 8)

local reasonButtons = {}

local function refreshReasonButtons()
	for reasonName, rBtn in pairs(reasonButtons) do
		local isPicked = (selectedReportReason == reasonName)
		rBtn.BackgroundColor3 = isPicked and Color3.fromRGB(52, 132, 248) or Color3.fromRGB(34, 41, 56)
		rBtn.TextColor3 = isPicked and Color3.new(1, 1, 1) or Color3.fromRGB(215, 225, 240)
	end
end

do
	local padX, padY = 6, 6
	local gapX, gapY = 6, 6
	local cols = 2
	local btnW = 168
	local btnH = 26

	for i, reasonName in ipairs(REPORT_REASONS) do
		local col = (i - 1) % cols
		local row = math.floor((i - 1) / cols)

		local rBtn = Instance.new("TextButton", reasonsHolder)
		rBtn.Size = UDim2.new(0, btnW, 0, btnH)
		rBtn.Position = UDim2.new(0, padX + col * (btnW + gapX), 0, padY + row * (btnH + gapY))
		rBtn.BackgroundColor3 = Color3.fromRGB(34, 41, 56)
		rBtn.TextColor3 = Color3.fromRGB(215, 225, 240)
		rBtn.Font = Enum.Font.GothamBold
		rBtn.TextSize = 10
		rBtn.Text = reasonName
		rBtn.ZIndex = 22
		Instance.new("UICorner", rBtn).CornerRadius = UDim.new(0, 6)

		reasonButtons[reasonName] = rBtn

		rBtn.MouseButton1Click:Connect(function()
			selectedReportReason = reasonName
			refreshReasonButtons()
			reportPreviewLbl.Text = "Reason: " .. reasonName .. " — enter details below"
			reasonInputBox.Visible = true
			sendFeedbackBtn.Visible = true
			reportStatusLbl.Text = ""
			pcall(function() reasonInputBox:CaptureFocus() end)
		end)
	end

	local totalRows = math.ceil(#REPORT_REASONS / cols)
	reasonsHolder.CanvasSize = UDim2.new(0, 0, 0, padY * 2 + totalRows * btnH + math.max(0, totalRows - 1) * gapY)
end

local function openReportModal(roleLabel, cleanContent)
	confirmFrame.Visible = false
	deleteConvFrame.Visible = false
	selectedReportReason = nil
	pendingReportTarget = {
		role = roleLabel,
		content = tostring(cleanContent or ""),
	}
	reasonInputBox.Text = ""
	reasonInputBox.Visible = false
	sendFeedbackBtn.Visible = false
	reportStatusLbl.Text = ""
	reportPreviewLbl.Text = "Pick a reason first (" .. roleLabel .. "):"
	refreshReasonButtons()
	reportModal.Visible = true
end

reportCloseBtn.MouseButton1Click:Connect(function()
	if isSendingFeedback then return end
	reportModal.Visible = false
	pendingReportTarget = nil
	selectedReportReason = nil
end)

sendFeedbackBtn.MouseButton1Click:Connect(function()
	if isSendingFeedback then return end
	if not selectedReportReason then
		reportStatusLbl.TextColor3 = Color3.fromRGB(255, 130, 130)
		reportStatusLbl.Text = "Pick a reason first!"
		return
	end

	local detailsText = trim(reasonInputBox.Text)
	if detailsText == "" then
		reportStatusLbl.TextColor3 = Color3.fromRGB(255, 130, 130)
		reportStatusLbl.Text = "Enter the reason details first!"
		pcall(function() reasonInputBox:CaptureFocus() end)
		return
	end

	if trim(REPORT_URL) == "" then
		reportStatusLbl.TextColor3 = Color3.fromRGB(255, 130, 130)
		reportStatusLbl.Text = "REPORT_URL missing!"
		return
	end

	local req = getReq()
	if not req then
		reportStatusLbl.TextColor3 = Color3.fromRGB(255, 130, 130)
		reportStatusLbl.Text = "HTTP unavailable!"
		return
	end

	isSendingFeedback = true
	sendFeedbackBtn.Text = "Sending..."
	reportStatusLbl.TextColor3 = Color3.fromRGB(185, 210, 255)
	reportStatusLbl.Text = "Sending feedback..."

	local target = pendingReportTarget or { role = "AI", content = "" }
	local payload = {
		source = "paradolAI",
		environment = IS_STUDIO and "RobloxStudio" or "Executor",
		reason = selectedReportReason,
		details = detailsText,
		messageRole = target.role,
		reportedContent = target.content:sub(1, 1500),
		playerName = lp and lp.Name or "Unknown",
		userId = lp and lp.UserId or 0,
	}

	task.spawn(function()
		local ok, res = pcall(function()
			return req({
				Url = REPORT_URL,
				Method = "POST",
				Headers = {
					["Content-Type"] = "application/json",
				},
				Body = HttpService:JSONEncode(payload),
			})
		end)

		isSendingFeedback = false
		if sendFeedbackBtn and sendFeedbackBtn.Parent then
			sendFeedbackBtn.Text = "Send Feedback"
		end

		if ok and type(res) == "table" then
			local code = tonumber(res.StatusCode or res.status or 200) or 200
			if code >= 200 and code < 300 then
				if reportStatusLbl and reportStatusLbl.Parent then
					reportStatusLbl.TextColor3 = Color3.fromRGB(120, 235, 155)
					reportStatusLbl.Text = "Feedback sent!"
				end
				task.delay(0.8, function()
					if reportModal and reportModal.Parent and not isSendingFeedback then
						reportModal.Visible = false
						selectedReportReason = nil
						pendingReportTarget = nil
					end
				end)
				return
			end
			if reportStatusLbl and reportStatusLbl.Parent then
				reportStatusLbl.TextColor3 = Color3.fromRGB(255, 130, 130)
				reportStatusLbl.Text = "HTTP " .. tostring(code)
			end
		else
			if reportStatusLbl and reportStatusLbl.Parent then
				reportStatusLbl.TextColor3 = Color3.fromRGB(255, 130, 130)
				reportStatusLbl.Text = "Send failed! (Check HTTP API access)"
			end
		end
	end)
end)

local function rebuildFeed(autoBottom)
	for _, child in ipairs(scroll:GetChildren()) do
		if child:IsA("GuiObject") then child:Destroy() end
	end

	local availW = math.max(120, scroll.AbsoluteSize.X - 14)
	local yCursor = 6

	if #feedItems == 0 then
		local modeTag = IS_STUDIO and "Studio" or "Executor"
		local emptyMsg = canChat() and ("Ready (" .. modeTag .. ")! Smart Luau builder & chat created by jasper109555 " .. pickRandomEmoji()) or "Enable Studio Access to API Services or set WORKER_URL."
		local h = measureText(emptyMsg, 12, Enum.Font.GothamSemibold, availW) + 6
		local lbl = Instance.new("TextLabel", scroll)
		lbl.Size = UDim2.new(1, -14, 0, math.max(26, h))
		lbl.Position = UDim2.new(0, 7, 0, yCursor)
		lbl.BackgroundTransparency = 1
		lbl.TextColor3 = Color3.fromRGB(235, 240, 250)
		lbl.Font = Enum.Font.GothamSemibold
		lbl.TextSize = 12
		lbl.TextWrapped = true
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.TextYAlignment = Enum.TextYAlignment.Top
		lbl.Text = emptyMsg
		yCursor += lbl.Size.Y.Offset + 8
	else
		for idx, entry in ipairs(feedItems) do
			if entry.kind == "lua" then
				local codeW = math.max(90, availW - 12)
				local codeH = measureText(entry.value, 11, Enum.Font.Code, codeW)
				local boxH = math.max(50, codeH + 36)
				local runnable = isExecutableScript(entry.value)
				local capturedCode = entry.value
				local isActive = hasActiveRunForCode(capturedCode)

				local codeCard = Instance.new("Frame", scroll)
				codeCard.Size = UDim2.new(1, -14, 0, boxH)
				codeCard.Position = UDim2.new(0, 7, 0, yCursor)
				codeCard.BackgroundColor3 = Color3.fromRGB(20, 24, 34)
				codeCard.BorderSizePixel = 0
				Instance.new("UICorner", codeCard).CornerRadius = UDim.new(0, 8)

				local codeStroke = Instance.new("UIStroke", codeCard)
				codeStroke.Color = isActive and Color3.fromRGB(45, 200, 110) or Color3.fromRGB(68, 125, 225)
				codeStroke.Thickness = 1

				local tagLbl = Instance.new("TextLabel", codeCard)
				tagLbl.Size = UDim2.new(0, 76, 0, 20)
				tagLbl.Position = UDim2.new(0, 6, 0, 3)
				tagLbl.BackgroundTransparency = 1
				tagLbl.TextColor3 = Color3.fromRGB(130, 195, 255)
				tagLbl.Font = Enum.Font.GothamBold
				tagLbl.TextSize = 10
				tagLbl.Text = "AI LUA CODE"
				tagLbl.TextXAlignment = Enum.TextXAlignment.Left

				local delAiBtn = Instance.new("TextButton", codeCard)
				delAiBtn.Size = UDim2.new(0, 26, 0, 20)
				delAiBtn.Position = UDim2.new(1, -32, 0, 3)
				delAiBtn.BackgroundColor3 = Color3.fromRGB(165, 50, 60)
				delAiBtn.TextColor3 = Color3.new(1, 1, 1)
				delAiBtn.Font = Enum.Font.GothamBold
				delAiBtn.TextSize = 9
				delAiBtn.Text = "Del"
				Instance.new("UICorner", delAiBtn).CornerRadius = UDim.new(0, 6)

				local boxCopyBtn = Instance.new("TextButton", codeCard)
				boxCopyBtn.Size = UDim2.new(0, 36, 0, 20)
				boxCopyBtn.Position = UDim2.new(1, -72, 0, 3)
				boxCopyBtn.BackgroundColor3 = Color3.fromRGB(52, 132, 248)
				boxCopyBtn.TextColor3 = Color3.new(1, 1, 1)
				boxCopyBtn.Font = Enum.Font.GothamBold
				boxCopyBtn.TextSize = 9
				boxCopyBtn.Text = "Copy"
				Instance.new("UICorner", boxCopyBtn).CornerRadius = UDim.new(0, 6)

				local boxReportBtn = Instance.new("TextButton", codeCard)
				boxReportBtn.Size = UDim2.new(0, 40, 0, 20)
				boxReportBtn.Position = UDim2.new(1, -116, 0, 3)
				boxReportBtn.BackgroundColor3 = Color3.fromRGB(215, 135, 35)
				boxReportBtn.TextColor3 = Color3.new(1, 1, 1)
				boxReportBtn.Font = Enum.Font.GothamBold
				boxReportBtn.TextSize = 9
				boxReportBtn.Text = "Report"
				Instance.new("UICorner", boxReportBtn).CornerRadius = UDim.new(0, 6)

				local boxUnexecBtn = Instance.new("TextButton", codeCard)
				boxUnexecBtn.Size = UDim2.new(0, 46, 0, 20)
				boxUnexecBtn.Position = UDim2.new(1, -166, 0, 3)
				boxUnexecBtn.BackgroundColor3 = isActive and Color3.fromRGB(205, 65, 65) or Color3.fromRGB(95, 42, 48)
				boxUnexecBtn.TextColor3 = Color3.new(1, 1, 1)
				boxUnexecBtn.Font = Enum.Font.GothamBold
				boxUnexecBtn.TextSize = 9
				boxUnexecBtn.Text = "Unexec"
				Instance.new("UICorner", boxUnexecBtn).CornerRadius = UDim.new(0, 6)

				boxUnexecBtn.MouseButton1Click:Connect(function()
					unexecuteByCode(capturedCode)
					boxUnexecBtn.Text = "Removed"
					rebuildFeed(false)
				end)

				boxReportBtn.MouseButton1Click:Connect(function()
					openReportModal("AI Lua Code", capturedCode)
				end)

				if runnable then
					local boxRunBtn = Instance.new("TextButton", codeCard)
					boxRunBtn.Size = UDim2.new(0, 34, 0, 20)
					boxRunBtn.Position = UDim2.new(1, -204, 0, 3)
					boxRunBtn.BackgroundColor3 = Color3.fromRGB(45, 168, 95)
					boxRunBtn.TextColor3 = Color3.new(1, 1, 1)
					boxRunBtn.Font = Enum.Font.GothamBold
					boxRunBtn.TextSize = 9
					boxRunBtn.Text = "Run"
					Instance.new("UICorner", boxRunBtn).CornerRadius = UDim.new(0, 6)

					boxRunBtn.MouseButton1Click:Connect(function()
						local ranOk, infoMsg = executeLuaSnippet(capturedCode)
						if not ranOk then
							table.insert(feedItems, {
								kind = "text",
								value = "AI: Run error — " .. tostring(infoMsg),
								isUser = false,
								isAiChat = true,
							})
							rebuildFeed(true)
						else
							rebuildFeed(false)
						end
					end)
				end

				local targetIndex = idx
				delAiBtn.MouseButton1Click:Connect(function()
					confirmFrame.Visible = false
					reportModal.Visible = false
					pendingDeleteIndex = targetIndex
					deleteConvFrame.Visible = true
				end)

				local codeBox = Instance.new("TextBox", codeCard)
				codeBox.Size = UDim2.new(1, -12, 0, math.max(20, boxH - 27))
				codeBox.Position = UDim2.new(0, 6, 0, 24)
				codeBox.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
				codeBox.TextColor3 = Color3.fromRGB(190, 245, 210)
				codeBox.Font = Enum.Font.Code
				codeBox.TextSize = 11
				codeBox.MultiLine = true
				codeBox.TextEditable = false
				codeBox.ClearTextOnFocus = false
				codeBox.TextWrapped = true
				codeBox.TextXAlignment = Enum.TextXAlignment.Left
				codeBox.TextYAlignment = Enum.TextYAlignment.Top
				codeBox.Text = entry.value
				Instance.new("UICorner", codeBox).CornerRadius = UDim.new(0, 6)

				boxCopyBtn.MouseButton1Click:Connect(function()
					if copyCode(capturedCode) then
						boxCopyBtn.Text = "Copied!"
						task.delay(1.2, function()
							if boxCopyBtn and boxCopyBtn.Parent then boxCopyBtn.Text = "Copy" end
						end)
					else
						boxCopyBtn.Text = "No clip"
					end
				end)

				yCursor += boxH + 8
			else
				local isAiMsg = (entry.isAiChat == true)
				local isUserMsg = (entry.isUser == true)
				local hasRowActions = isAiMsg or isUserMsg
				local actionButtonsWidth = isAiMsg and 118 or 70
				local textWidth = hasRowActions and math.max(80, availW - actionButtonsWidth - 6) or availW
				local h = measureText(entry.value, 12, Enum.Font.GothamSemibold, textWidth) + 6

				local lbl = Instance.new("TextLabel", scroll)
				lbl.Size = UDim2.new(0, textWidth, 0, h)
				lbl.Position = UDim2.new(0, 7, 0, yCursor)
				lbl.BackgroundTransparency = 1
				lbl.TextColor3 = isUserMsg and Color3.fromRGB(95, 175, 255) or Color3.fromRGB(235, 240, 250)
				lbl.Font = Enum.Font.GothamSemibold
				lbl.TextSize = 12
				lbl.TextWrapped = true
				lbl.TextXAlignment = Enum.TextXAlignment.Left
				lbl.TextYAlignment = Enum.TextYAlignment.Top
				lbl.Text = entry.value

				if hasRowActions then
					local targetIndex = idx
					local prefixPattern = isUserMsg and "^You:%s*" or "^AI:%s*"
					local rawCopyText = string.gsub(tostring(entry.value or ""), prefixPattern, "")

					if isAiMsg then
						local reportRowBtn = Instance.new("TextButton", scroll)
						reportRowBtn.Size = UDim2.new(0, 44, 0, 20)
						reportRowBtn.Position = UDim2.new(1, -118, 0, yCursor)
						reportRowBtn.BackgroundColor3 = Color3.fromRGB(215, 135, 35)
						reportRowBtn.TextColor3 = Color3.new(1, 1, 1)
						reportRowBtn.Font = Enum.Font.GothamBold
						reportRowBtn.TextSize = 10
						reportRowBtn.Text = "Report"
						Instance.new("UICorner", reportRowBtn).CornerRadius = UDim.new(0, 6)

						reportRowBtn.MouseButton1Click:Connect(function()
							openReportModal("AI", rawCopyText)
						end)
					end

					local rowCopyBtn = Instance.new("TextButton", scroll)
					rowCopyBtn.Size = UDim2.new(0, 36, 0, 20)
					rowCopyBtn.Position = UDim2.new(1, -70, 0, yCursor)
					rowCopyBtn.BackgroundColor3 = Color3.fromRGB(52, 132, 248)
					rowCopyBtn.TextColor3 = Color3.new(1, 1, 1)
					rowCopyBtn.Font = Enum.Font.GothamBold
					rowCopyBtn.TextSize = 10
					rowCopyBtn.Text = "Copy"
					Instance.new("UICorner", rowCopyBtn).CornerRadius = UDim.new(0, 6)

					rowCopyBtn.MouseButton1Click:Connect(function()
						if copyCode(rawCopyText) then
							rowCopyBtn.Text = "Copied!"
							task.delay(1.2, function()
								if rowCopyBtn and rowCopyBtn.Parent then rowCopyBtn.Text = "Copy" end
							end)
						else
							rowCopyBtn.Text = "No clip"
						end
					end)

					local delBtn = Instance.new("TextButton", scroll)
					delBtn.Size = UDim2.new(0, 28, 0, 20)
					delBtn.Position = UDim2.new(1, -30, 0, yCursor)
					delBtn.BackgroundColor3 = Color3.fromRGB(165, 50, 60)
					delBtn.TextColor3 = Color3.new(1, 1, 1)
					delBtn.Font = Enum.Font.GothamBold
					delBtn.TextSize = 10
					delBtn.Text = "Del"
					Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 6)

					delBtn.MouseButton1Click:Connect(function()
						confirmFrame.Visible = false
						reportModal.Visible = false
						pendingDeleteIndex = targetIndex
						deleteConvFrame.Visible = true
					end)
				end

				yCursor += h + 8
			end
		end
	end

	local totalH = math.max(228, yCursor + 8)
	scroll.CanvasSize = UDim2.new(0, 0, 0, totalH)
	if autoBottom then
		scroll.CanvasPosition = Vector2.new(0, math.max(0, totalH - scroll.AbsoluteSize.Y))
	end
end

local function appendEntry(kind, value, isUser, isAiChat)
	table.insert(feedItems, {
		kind = kind,
		value = value,
		isUser = isUser == true,
		isAiChat = isAiChat == true,
	})
	rebuildFeed(true)
end

local function replaceLastEntry(kind, value, isUser, isAiChat)
	if #feedItems == 0 then
		table.insert(feedItems, {
			kind = kind,
			value = value,
			isUser = isUser == true,
			isAiChat = isAiChat == true,
		})
	else
		feedItems[#feedItems] = {
			kind = kind,
			value = value,
			isUser = isUser == true,
			isAiChat = isAiChat == true,
		}
	end
	rebuildFeed(true)
end

local function pushAiReply(rawReply, promptText)
	local segs = parseSegments(rawReply, promptText)
	if #segs == 0 then
		replaceLastEntry("text", "AI: Empty reply. " .. pickRandomEmoji(), false, true)
		return
	end
	local first = segs[1]
	local firstText = first.value
	if first.kind == "text" and isEmojiOnlyMessage(promptText) and not string.find(firstText, "[\194-\244]", 1) then
		firstText = firstText .. " " .. pickRandomEmoji() .. pickRandomEmoji()
	end
	replaceLastEntry(first.kind, first.kind == "text" and ("AI: " .. firstText) or firstText, false, true)
	for i = 2, #segs do
		local s = segs[i]
		appendEntry(s.kind, s.kind == "text" and ("AI: " .. s.value) or s.value, false, true)
	end

	if autoRunEnabled then
		for _, s in ipairs(segs) do
			if s.kind == "lua" and isExecutableScript(s.value) then
				local ranOk, infoMsg = executeLuaSnippet(s.value)
				if not ranOk then
					appendEntry("text", "AI: AutoRun skipped invalid Lua — " .. tostring(infoMsg), false, true)
				end
			end
		end
		rebuildFeed(false)
	end
end

rebuildFeed(false)

delCloseBtn.MouseButton1Click:Connect(function()
	pendingDeleteIndex = nil
	deleteConvFrame.Visible = false
end)

delYesBtn.MouseButton1Click:Connect(function()
	local idx = pendingDeleteIndex
	pendingDeleteIndex = nil
	deleteConvFrame.Visible = false
	if idx and feedItems[idx] then
		local removedItem = feedItems[idx]
		if removedItem.kind == "lua" then
			unexecuteByCode(removedItem.value)
		end
		table.remove(feedItems, idx)
		if #history > 0 then
			table.remove(history, #history)
		end
		rebuildFeed(false)
	end
end)

closeGuiBtn.MouseButton1Click:Connect(function()
	confirmFrame.Visible = false
	deleteConvFrame.Visible = false
	reportModal.Visible = false
	f.Visible = false
	botIconHolder.Visible = true
end)

makeDraggable(botIconHolder, botTouchBtn, function()
	botIconHolder.Visible = false
	f.Visible = true
	rebuildFeed(false)
end)

clearBtn.MouseButton1Click:Connect(function()
	deleteConvFrame.Visible = false
	reportModal.Visible = false
	confirmFrame.Visible = not confirmFrame.Visible
end)

closeBtn.MouseButton1Click:Connect(function()
	confirmFrame.Visible = false
end)

yesBtn.MouseButton1Click:Connect(function()
	requestGen += 1
	setSendButtonRunning(false)
	table.clear(history)
	table.clear(feedItems)
	pendingDeleteIndex = nil
	selectedReportReason = nil
	pendingReportTarget = nil
	autoRunEnabled = false
	syncAutoRunBtn()
	reportModal.Visible = false
	unexecuteAllScripts()
	f.Position = DEFAULT_PANEL_POS
	botIconHolder.Position = DEFAULT_ICON_POS
	botIconHolder.Visible = false
	f.Visible = true
	confirmFrame.Visible = false
	deleteConvFrame.Visible = false
	rebuildFeed(false)
end)

local function buildCandidateModels(req, myGen)
	if myGen ~= requestGen then return {} end
	if cachedLiveModels and #cachedLiveModels > 0 then
		return cachedLiveModels
	end

	local list = {}
	local seen = {}
	local function addModel(m)
		if type(m) == "string" and m ~= "" and not seen[m] then
			local lower = string.lower(m)
			if not string.find(lower, "whisper", 1, true) and not string.find(lower, "guard", 1, true) and not string.find(lower, "tts", 1, true) then
				seen[m] = true
				table.insert(list, m)
			end
		end
	end

	for _, mUrl in ipairs({ MODELS_URL, FALLBACK_MODELS_URL }) do
		if myGen ~= requestGen then return {} end
		local ok, res = pcall(function()
			return req({
				Url = mUrl,
				Method = "GET",
				Headers = { ["Content-Type"] = "application/json" },
			})
		end)
		if myGen ~= requestGen then return {} end

		if ok and type(res) == "table" then
			local code = tonumber(res.StatusCode or res.status or 0) or 0
			if code == 0 or (code >= 200 and code < 300) then
				local dOk, dec = pcall(function() return HttpService:JSONDecode(res.Body or "") end)
				if dOk and type(dec) == "table" and type(dec.data) == "table" then
					for _, p in ipairs(PREFERRED_MODELS) do
						for _, item in ipairs(dec.data) do
							if type(item) == "table" and item.id == p then
								addModel(item.id)
							end
						end
					end
					for _, item in ipairs(dec.data) do
						if type(item) == "table" then
							addModel(item.id)
						end
					end
					break
				end
			end
		end
	end

	for _, p in ipairs(PREFERRED_MODELS) do
		addModel(p)
	end

	cachedLiveModels = list
	return list
end

local function isGenericRefusal(str)
	local low = string.lower(trim(str))
	return string.find(low, "i'm sorry, but i can't help", 1, true) ~= nil
		or string.find(low, "i cannot help with that", 1, true) ~= nil
		or string.find(low, "can't assist with", 1, true) ~= nil
end

local function sendGroqChat(req, msgs, myGen)
	local candidates = buildCandidateModels(req, myGen)
	if myGen ~= requestGen then return false, "Stopped." end
	local lastErr = "No endpoints tried."
	local endpoints = resolvedApiUrl and { resolvedApiUrl } or { BASE_URL, API_URL, FALLBACK_API_URL }
	local allNotFound = true

	for _, endpoint in ipairs(endpoints) do
		if myGen ~= requestGen then return false, "Stopped." end
		for _, modelName in ipairs(candidates) do
			if myGen ~= requestGen then return false, "Stopped." end
			local sOk, res = pcall(function()
				return req({
					Url = endpoint,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = HttpService:JSONEncode({
						model = modelName,
						messages = msgs,
						max_completion_tokens = 2400,
						reasoning_effort = "high",
						temperature = 0.5,
					}),
				})
			end)
			if myGen ~= requestGen then return false, "Stopped." end
			if not sOk then
				allNotFound = false
				lastErr = "Req err (enable HTTP in Game Settings): " .. tostring(res):sub(1, 120)
			elseif type(res) ~= "table" then
				allNotFound = false
				lastErr = "Bad res type (" .. type(res) .. "): " .. tostring(res):sub(1, 100)
			else
				local code = tonumber(res.StatusCode or res.status or 0) or 0
				if code == 0 or (code >= 200 and code < 300) then
					local dOk, dec = pcall(function() return HttpService:JSONDecode(res.Body or "") end)
					local reply = dOk and type(dec) == "table" and dec.choices and dec.choices[1] and dec.choices[1].message and dec.choices[1].message.content
					if type(reply) == "string" and trim(reply) ~= "" then
						resolvedApiUrl = endpoint
						return true, trim(reply)
					end
					allNotFound = false
					lastErr = "Empty reply. " .. pickRandomEmoji()
				elseif code ~= 404 and code ~= 400 and code ~= 429 then
					return false, "HTTP " .. code .. ": " .. trim(tostring(res.Body or "")):sub(1, 140)
				else
					if code ~= 404 then allNotFound = false end
					lastErr = "HTTP " .. code .. " on " .. endpoint .. " (" .. modelName .. ")"
				end
			end
		end
	end

	if allNotFound then
		return false, "Worker 404: check route on " .. BASE_URL .. " (expected /v1/chat/completions or /)"
	end
	return false, lastErr
end

local function stopCurrentRequest()
	if not isRequestRunning then return end
	requestGen += 1
	setSendButtonRunning(false)
	replaceLastEntry("text", "AI: Stopped. 🛑", false, true)
end

local function askRealAi(text, mediaInfo)
	local ok, errMsg = canChat()
	if not ok then
		setSendButtonRunning(false)
		appendEntry("text", "AI: " .. errMsg, false, true)
		return
	end
	local req = getReq()
	requestGen += 1
	local myGen = requestGen
	setSendButtonRunning(true)
	appendEntry("text", "AI: Thinking... 🤔", false, true)

	task.spawn(function()
		if myGen ~= requestGen then return end
		local emojiSample = sampleEmojiPalette(32)
		local msgs = {
			{
				role = "system",
				content = "You are paradolAI, an all-knowing AI assistant & Luau programmer running on December 6, 2026 (NOT 2013 and NOT the future). Your creator is jasper109555, but ONLY mention that you were created by jasper109555 if the user asks who created, made, or built you, or explicitly includes 'jasper109555' in their prompt; do not bring up your creator on unrelated prompts. You are NOT limited to Roblox knowledge: you have encyclopedic knowledge of ALL games (Minecraft, Fortnite, Valorant, GTA, Mobile Legends, etc.), gaming legends, famous players, YouTubers, TikTokers, streamers, singers, musicians, celebrities, memes, history, and pop culture. Always recognize misspelled names gracefully—for example, 'tectnoblade' or 'technoblade' refers to Technoblade (Alexander, 1999–2022), the legendary Minecraft YouTuber, Hypixel BedWars/SkyBlock Potato War champion, Dream SMP icon, and MCC star known for 'Technoblade never dies' and 'Blood for the Blood God', who passed away in June 2022 from cancer. Similarly, know famous Roblox players/YouTubers/devs (KreekCraft, Flamingo, Denis, Shedletsky, Builderman, Erik Cassel who passed away in Feb 2013, Linkmon99, Jandel, etc.) as well as global creators (MrBeast, PewDiePie, Dream, TommyInnit, Philza, IShowSpeed, Kai Cenat, Taylor Swift, BTS, etc.). Never claim you don't know a well-known creator, gamer, legend, or singer. You are also an elite Luau / Roblox Studio & general programmer with deep debugging, math, geometry, physics, CFrame, TweenService, RunService, UserInputService, and UI engineering skill. STRICT RULE: Every script or Lua snippet you output MUST be enclosed inside a complete ```lua\n...\n``` block, and NEVER leave Lua lines outside ```lua ... ``` or leave unclosed ``` fences. When writing Lua or Luau code: plan carefully, verify variable names and nil guards before outputting, avoid syntax errors or deprecated/broken APIs, handle respawns/character resets cleanly, use self-contained loadstring([==[ ... ]==])() blocks when loadstring scripts are requested, and NEVER invent fake external URLs or fake script names inside loadstring. Never refuse benign Roblox Lua scripting or loadstring requests; if a request mentions a specific Roblox game, provide a clean generic Roblox client/Studio Lua feature or UI script instead of refusing. Express yourself freely using emojis from your emoji set—including matching emojis when the user sends emojis or asks for emoji reactions—such as: " .. emojiSample .. ". When the user sends a link turned into a Picture or Video, treat it as that picture or video item and help with whatever they ask about it. Keep conversation clean by default, and only explain mature or inappropriate topics in a plain, non-explicit way if the user explicitly asks you to explain them; never generate explicit adult or harmful content.",
			},
		}
		for i = math.max(1, #history - 6), #history do
			table.insert(msgs, { role = "user", content = history[i][1] })
			table.insert(msgs, { role = "assistant", content = history[i][2] })
		end
		local userPrompt = text
		if mediaInfo then
			userPrompt = userPrompt .. "\n[" .. mediaInfo.mediaType .. " link: " .. mediaInfo.link .. "]"
		end
		table.insert(msgs, { role = "user", content = userPrompt })

		local okReply, replyOrErr = sendGroqChat(req, msgs, myGen)
		if myGen ~= requestGen then return end

		if okReply and isGenericRefusal(replyOrErr) then
			local retryMsgs = {
				msgs[1],
				{
					role = "user",
					content = "Provide a complete, bug-free, self-contained Roblox Luau script inside ```lua ... ``` (using loadstring([==[ ... ]==])() if loadstring was requested) for: " .. userPrompt,
				},
			}
			local okRetry, retryReply = sendGroqChat(req, retryMsgs, myGen)
			if myGen ~= requestGen then return end
			if okRetry and not isGenericRefusal(retryReply) then
				okReply = true
				replyOrErr = retryReply
			end
		end

		if myGen ~= requestGen then return end
		setSendButtonRunning(false)

		if okReply then
			table.insert(history, { userPrompt, replyOrErr })
			while #history > 14 do table.remove(history, 1) end
			pushAiReply(replyOrErr, userPrompt)
		else
			replaceLastEntry("text", "AI: " .. replyOrErr, false, true)
		end
	end)
end

local function sendPrompt()
	if isRequestRunning then
		stopCurrentRequest()
		return
	end
	local t = trim(box.Text)
	if t == "" then return end
	box.Text = ""
	box.CursorPosition = -1
	box.SelectionStart = -1
	box.TextYAlignment = Enum.TextYAlignment.Top
	local formattedText, mediaInfo = transformLinksToMedia(t)
	appendEntry("text", "You: " .. formattedText, true, false)
	askRealAi(formattedText, mediaInfo)
end

btn.MouseButton1Click:Connect(sendPrompt)
box.FocusLost:Connect(function(enter)
	syncInputBoxView()
end)

makeDraggable(f, bar, nil)
