script_name("UltraFuck")
script_author("MaksQ")
script_url("https://www.blast.hk/threads/53786/")
script_properties("work-in-pause")
script_version(2.36)

dontshowpass = true
dontshowpin = true
arzfastguncheck = true

-- РњР°СЃСЃРёРІС‹ РґР»СЏ С…СЂР°РЅРµРЅРёСЏ РґР°РЅРЅС‹С… РёРіСЂРѕРєРѕРІ
local playerDataArrays = {
	{},
	{}
}

-- РЎС‡РµС‚С‡РёРєРё Рё РёРґРµРЅС‚РёС„РёРєР°С‚РѕСЂС‹
local playerCounter = 0
local lastPlayerId = -1
local currentPlayerId = -1
local frameCounter = 0
local isInitialized = false
local playerList = {}
local isConnected = false
local updateCounter = 0

-- РќР°СЃС‚СЂРѕР№РєРё СЌРєСЂР°РЅР° Рё СЂР°Р·СЂРµС€РµРЅРёСЏ
local screenAspectRatioX = representIntAsFloat(readMemory(11987984, 4, false))
local screenAspectRatioY = representIntAsFloat(readMemory(11987988, 4, false))
local screenWidth, screenHeight = getScreenResolution()
local adjustedScreenWidth = screenWidth * screenAspectRatioY
local adjustedScreenHeight = screenHeight * screenAspectRatioX

tableguns = {
	rf = 357,
	de = 348,
	uzi = 352,
	m4 = 356,
	sh = 349,
	mp5 = 353
}
gname, ammoclip, findedgun = "nothing", -1, false

local dialogRestoreFlag = false
local dialogResponseCache = {}
local currentDialogId = 0
local skywalkObject

-- FlyCar variables
local flyCarSyncData = {}
local isFlyCarActive = false
local flyCarSpeed = 0.0

require("lib.moonloader")

local sampEvents = require("lib.samp.events")
local imgui = require("imgui")
local encoding = require("encoding")
local memory = require("memory")
local inicfg = require("inicfg")
local ffi = require("ffi")
local downloadStatus = require("moonloader").download_status

-- РђР»РёР°СЃС‹ РґР»СЏ СѓРґРѕР±СЃС‚РІР°
local mem = memory
local ffiLib = ffi
local fontSmall = renderCreateFont("Arial", 10, 12)
local fontMedium = renderCreateFont("Arial", 12, 9)
local memoryFunction = ffi.cast("int (__thiscall*)(void*, float*, int, bool)", 6177408)

encoding.default = "CP1251"
u8 = encoding.UTF8

if doesFileExist("moonloader/lib/imgui_addons.lua") then
	madd = require("imgui_addons")
	imgui.HotKey = require("imgui_addons").HotKey
end

if doesFileExist("moonloader/lib/rkeys.lua") then
	rkeys = require("rkeys")

	function rkeys.onHotKey(hotkeyId, isPressed)
		if sampIsChatInputActive() or sampIsDialogActive() or isSampfuncsConsoleActive() then
			return false
		end
	end
end

function _()
	(""): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(""): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(""): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(""): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(""): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()(): ()
end

lang = {
	{
		label = u8("English"),
		osnova = u8(" Main"),
		buttons = u8(" Buttons"),
		avto = u8(" For car"),
		cheats = u8(" Cheats"),
		other = u8(" Other"),
		settings = u8(" Settings"),
		tracerr = u8("Bullet Tracer"),
		demorgan = u8("Demorgan sec to min"),
		fisheye = u8("Fish Eye"),
		sbivx = u8("Knocking Animations [X]"),
		antiblocked = u8("AntiBlockedPlayer"),
		infinityrun = u8("Infinity Run"),
		clearmem = u8("Clearing memory every 400mb"),
		showfps = u8("Render FPS"),
		chatnat = u8("Chat on [T]"),
		antilomka = u8("Anti Scrap"),
		radar = u8("OFF radar in inta"),
		altenter = u8("Block ALT + ENTER"),
		dlwh = u8("Draw distance /DL"),
		box = u8("Render box"),
		plusc = u8("Auto +C [RMB + R]"),
		separator = u8("Money separator"),
		cloud = u8("No clouds"),
		bell = u8("Bell"),
		time = u8("Time [0 - 23]"),
		weather = u8("Weather [0 - 45]"),
		cchat = u8("Clear chat "),
		restart = u8("Restart script "),
		unload = u8("Unload script "),
		delete = u8("Delete script "),
		disconnect = u8("Disconnect "),
		connect = u8("Connect "),
		close = u8("Close connection "),
		reset = u8("Reset settings "),
		teleportc = u8("Teleport checkpoint "),
		teleportm = u8("Teleport marker "),
		spawn = u8("Spawn player "),
		repair = u8("Repair car "),
		wheel = u8("Fix wheels "),
		die = u8("Die "),
		showdialog = u8("Show dialog "),
		closedialog = u8("Hide dialog "),
		gmcar = u8("GM Car"),
		gmwheel = u8("GM Wheel"),
		nobikee = u8("Imperceptible NoBike"),
		dl = u8("Remove trash from /dl"),
		tank = u8("Tank Mode"),
		drivewater = u8("Drive on water"),
		bmx = u8("Big Jump BMX"),
		floodcomp = u8("Flood Comp"),
		perevorot = u8("Coup  ar [DEL]"),
		carjump = u8("Jump Car [B]"),
		cartramplin = u8("Springboard [K]"),
		brake = u8("Brake Car [J]"),
		twist = u8("Twiste Car [C]"),
		hydr = u8("Hydraulics [H]"),
		rendercardoor = u8("Show door status"),
		ogran = u8("Anti Speed Limiter"),
		carnames = u8("Show car names"),
		hotkey = u8("Settings HotKey   |   Press Enter to save the text."),
		addhotkey = u8("  Add HotKey"),
		delhotkey = u8("  Delete HotKey"),
		savehotkey = u8("  Save"),
		nohotkey = u8("Empty message ..."),
		discord = u8(" Discord channel "),
		blasthack = u8(" Official topic "),
		donat = u8(" Donate "),
		activation = u8(" Activation by command"),
		keyactivation = u8(" Key activation"),
		ipcheck = u8("Check my IP"),
		iddialog = u8(" ID Dialogs"),
		idtextdraw = u8(" ID Textdraws"),
		idpickup = u8(" ID Pickup"),
		autoupd = u8("Check for updates automatically")
	},
	{
		label = u8("       "),
		osnova = u8("         "),
		buttons = u8("         "),
		avto = u8("         "),
		cheats = u8("     "),
		other = u8("          "),
		settings = u8("          "),
		tracerr = u8("            "),
		demorgan = u8("                         "),
		fisheye = u8("          "),
		sbivx = u8("        X"),
		antiblocked = u8("                          "),
		infinityrun = u8("               "),
		clearmem = u8("                      400mb"),
		showfps = u8("           FPS"),
		chatnat = u8("       [T]"),
		antilomka = u8("          "),
		radar = u8("OFF             "),
		altenter = u8("       ALT + ENTER"),
		dlwh = u8("                      /DL"),
		box = u8("       "),
		plusc = u8("     +  [    + R]"),
		separator = u8("                        "),
		cloud = u8("             "),
		bell = u8("           "),
		time = u8("      [0 - 23]"),
		weather = u8("       [0 - 45]"),
		cchat = u8("             "),
		restart = u8("                     "),
		unload = u8("                 "),
		delete = u8("               "),
		disconnect = u8("            "),
		connect = u8("             "),
		close = u8("                   "),
		reset = u8("                   "),
		teleportc = u8("               "),
		teleportm = u8("                  "),
		spawn = u8("                "),
		repair = u8("                     "),
		wheel = u8("                "),
		die = u8("        "),
		showdialog = u8("                "),
		closedialog = u8("              "),
		gmcar = u8("GM     "),
		gmwheel = u8("GM       "),
		nobikee = u8("            NoBike"),
		dl = u8("               /dl"),
		tank = u8("        "),
		drivewater = u8("            "),
		bmx = u8("               BMX"),
		floodcomp = u8("                 "),
		perevorot = u8("               [DEL]"),
		carjump = u8("            [B]"),
		cartramplin = u8("         [K]"),
		brake = u8("                 [J]"),
		twist = u8("              [C]"),
		hydr = u8("           [H]"),
		rendercardoor = u8("                        "),
		ogran = u8("                "),
		carnames = u8("                        "),
		hotkey = u8("          HotKey   |                                 Enter."),
		addhotkey = u8("           HotKey"),
		delhotkey = u8("          HotKey"),
		savehotkey = u8("           "),
		nohotkey = u8("                 ..."),
		discord = u8("               "),
		blasthack = u8("         BlastHack "),
		donat = u8("       "),
		activation = u8("                   "),
		keyactivation = u8("                    "),
		ipcheck = u8("             IP"),
		iddialog = u8(" ID         "),
		idtextdraw = u8(" ID            "),
		idpickup = u8(" ID        "),
		autoupd = u8("                                  ")
	}
}

local configData = inicfg.load({
	config = {
		antistun = false,
		settime = false,
		fisheye = false,
		clickwarp = false,
		setweather = false,
		kolokol = false,
		SummaTochka = false,
		kvadrat = false,
		espline = false,
		tracer = false,
		firetroll = false,
		fastdeagle = false,
		infinityammo = false,
		jumpcar = false,
		perevorot = false,
		nogears = false,
		fastdeagleslide = 2,
		arzautovzlom = false,
		clearmemx = false,
		espbox = false,
		doorcar = false,
		inputhelper = false,
		fastconnect = false,
		arzLauncher = false,
		infinityfuel = false,
		anticarskill = false,
		speedhackalt = false,
		noanim = false,
		Pseatcar = false,
		waterproofengide = false,
		FastMap = false,
		animspeedslide = 2,
		show_car_name = false,
		SensFixFixed = false,
		idDialog = false,
		autoremovemarker = false,
		jetpackfix = false,
		arzmobile = false,
		megajump = false,
		TagFix = false,
		Fama_Opis_OFF = false,
		vodacar = false,
		triggerbot = false,
		antimask = false,
		suicideped = false,
		login = "",
		skiprep = false,
		auto_zapravka = false,
		loginpass = "",
		espbones = false,
		hphud = false,
		GmNaX = false,
		fastwalk = false,
		gmkolesa = false,
		SurfOnVehicle = false,
		ZapretAltEnter = false,
		driftfix = false,
		fullskillgun = false,
		airspeed = "0.25",
		sectomindemorgan = false,
		musordl = false,
		tramplin = false,
		carfpsup = false,
		BlockDrugsAnim = false,
		hydraulic = false,
		tankmode = false,
		airbrake = false,
		floodcompcar = false,
		antidriverkill = false,
		antiblockedplayer = false,
		mapzoomfix = false,
		godcar = false,
		AntiDriveBy = false,
		walksky = false,
		animspeed = false,
		fastwalkslide = 2,
		twiste = false,
		noradio = false,
		AvtoPlusC = false,
		nospread = false,
		InfinityNitro = false,
		ChangeRenderAmmo = false,
		driftcar = false,
		skipzz = false,
		CollisionSkin = false,
		cruisec = false,
		noreload = false,
		antiwaitdeath = false,
		antiogranichitel = false,
		seatcar = false,
		flyCar = false,
		antibh = false,
		infinityrun = false,
		ReducedDamageVeh = false,
		excar = false,
		rapidfireslide = 2,
		ShowCrossHair = false,
		sbivx = false,
		rapidfire = false,
		maxdamage = false,
		arzfastgun = false,
		DegreeCar = false,
		chatfix = false,
		idPickup = false,
		sprintfire = false,
		dgunammo = "200",
		AutoRunSpeed = false,
		nodialogrestore = false,
		AutoScroll = false,
		nobikebez = false,
		antilomka = false,
		lang_id = 2,
		idTexdraw = false,
		AntiDropObjets = false,
		tormoza = false,
		NoAnimMoney = false,
		ShadowBlade = false,
		jumpbmx = false,
		wallhack = false,
		fastexitcar = false,
		camhack = false,
		HP160BAR = false,
		antiafk = false,
		nocamrestore = false,
		flipcar = false,
		prorisovkaDL = false,
		offradarinta = false,
		noclouds = false,
		anticapt = false,
		godmode = false,
		antieject = false,
		heliblades = false,
		collisionobjectped = false,
		antifall = false,
		carshot = false,
		antibarrier = false,
		oxygen = false,
		nobike = false,
		fps = false,
		nodialog = false
	},
	aim = {
		aimpromax = "10",
		aimlimit = "150",
		radiusaim = "20",
		aimtexture = false,
		aimkey = 121,
		SilentOnOff = false,
		Show_Circle = false
	},
	render = {
		oleni = false,
		present = false,
		renderlines = false,
		semki = false,
		len = false,
		zakladki = false,
		graffiti = false,
		drug = false,
		guns = false,
		xlopok = false,
		mati = false,
		renderactive = false
	},
	settings = {
		autopass = false,
		comandamenu = "ff",
		time = "3",
		offerDiscord = false,
		weather = "42",
		pinbankvvod = false,
		AutoUpdate = true,
		loginakk = u8("            "),
		pinbank = u8("             ")
	},
	hotkeys = {
		nitroactivate = "17",
		PlusC_hotkey = encodeJson({
			82
		}),
		GodMode_hotkey = encodeJson({
			88
		}),
		WallHack_hotkey = encodeJson({
			120
		}),
		CarShot_hotkey = encodeJson({
			123
		}),
		Menu1_hotkey = encodeJson({
			82
		}),
		Menu2_hotkey = encodeJson({
			71
		})
	},
	flood = {
		four = "",
		twosec = "1",
		sixsec = "1",
		threesec = "1",
		foursec = "1",
		onesec = "1",
		threeda = false,
		two = "",
		twoda = false,
		oneda = false,
		one = "",
		fourda = false,
		fivesec = "1",
		five = "",
		sixda = false,
		six = "",
		fiveda = false,
		three = ""
	},
	sphora = {
		sphora = encodeJson(u8("      !              ...                                   ."))
	}
}, "UltraFuck/Settings")

if not doesFileExist("moonloader/config/UltraFuck/Settings.ini") then
	inicfg.save(configData, "UltraFuck/Settings.ini")
end

sphoraTXT = imgui.ImBuffer("" .. decodeJson(configData.sphora.sphora), 60000)
PlusC_hotkey = {
	v = decodeJson(configData.hotkeys.PlusC_hotkey)
}
GodMode_hotkey = {
	v = decodeJson(configData.hotkeys.GodMode_hotkey)
}
WallHack_hotkey = {
	v = decodeJson(configData.hotkeys.WallHack_hotkey)
}
CarShot_hotkey = {
	v = decodeJson(configData.hotkeys.CarShot_hotkey)
}
Menu1_hotkey = {
	v = decodeJson(configData.hotkeys.Menu1_hotkey)
}
Menu2_hotkey = {
	v = decodeJson(configData.hotkeys.Menu2_hotkey)
}
nitroactivate = imgui.ImBuffer("" .. configData.hotkeys.nitroactivate, 9)
autopass = imgui.ImBool(configData.settings.autopass)
pinbankvvod = imgui.ImBool(configData.settings.pinbankvvod)
tracer = imgui.ImBool(configData.config.tracer)
antiafk = imgui.ImBool(configData.config.antiafk)
sectomindemorgan = imgui.ImBool(configData.config.sectomindemorgan)
antibh = imgui.ImBool(configData.config.antibh)
anticarskill = imgui.ImBool(configData.config.anticarskill)
fisheye = imgui.ImBool(configData.config.fisheye)
skipzz = imgui.ImBool(configData.config.skipzz)
skiprep = imgui.ImBool(configData.config.skiprep)
sbivx = imgui.ImBool(configData.config.sbivx)
antiblockedplayer = imgui.ImBool(configData.config.antiblockedplayer)
fps = imgui.ImBool(configData.config.fps)
infinityrun = imgui.ImBool(configData.config.infinityrun)
gmkolesa = imgui.ImBool(configData.config.gmkolesa)
godcar = imgui.ImBool(configData.config.godcar)
floodcompcar = imgui.ImBool(configData.config.floodcompcar)
nobike = imgui.ImBool(configData.config.nobike)
nobikebez = imgui.ImBool(configData.config.nobikebez)
musordl = imgui.ImBool(configData.config.musordl)
vodacar = imgui.ImBool(configData.config.vodacar)
tankmode = imgui.ImBool(configData.config.tankmode)
tormoza = imgui.ImBool(configData.config.tormoza)
firetroll = imgui.ImBool(configData.config.firetroll)
tramplin = imgui.ImBool(configData.config.tramplin)
hydraulic = imgui.ImBool(configData.config.hydraulic)
twiste = imgui.ImBool(configData.config.twiste)
doorcar = imgui.ImBool(configData.config.doorcar)
cruisec = imgui.ImBool(configData.config.cruisec)
perevorot = imgui.ImBool(configData.config.perevorot)
fastexitcar = imgui.ImBool(configData.config.fastexitcar)
excar = imgui.ImBool(configData.config.excar)
jumpcar = imgui.ImBool(configData.config.jumpcar)
jumpbmx = imgui.ImBool(configData.config.jumpbmx)
clearmemx = imgui.ImBool(configData.config.clearmemx)
driftcar = imgui.ImBool(configData.config.driftcar)
noanim = imgui.ImBool(configData.config.noanim)
nodialog = imgui.ImBool(configData.config.nodialog)
nodialogrestore = imgui.ImBool(configData.config.nodialogrestore)
mapzoomfix = imgui.ImBool(configData.config.mapzoomfix)
inputhelper = imgui.ImBool(configData.config.inputhelper)
antiogranichitel = imgui.ImBool(configData.config.antiogranichitel)
godmode = imgui.ImBool(configData.config.godmode)
fullskillgun = imgui.ImBool(configData.config.fullskillgun)
antifall = imgui.ImBool(configData.config.antifall)
collisionobjectped = imgui.ImBool(configData.config.collisionobjectped)
infinityfuel = imgui.ImBool(configData.config.infinityfuel)
speedhackalt = imgui.ImBool(configData.config.speedhackalt)
antistun = imgui.ImBool(configData.config.antistun)
megajump = imgui.ImBool(configData.config.megajump)
nospread = imgui.ImBool(configData.config.nospread)
TagFix = imgui.ImBool(configData.config.TagFix)
airbrake = imgui.ImBool(configData.config.airbrake)
flyCar = imgui.ImBool(configData.config.flyCar)
suicideped = imgui.ImBool(configData.config.suicideped)
oxygen = imgui.ImBool(configData.config.oxygen)
clickwarp = imgui.ImBool(configData.config.clickwarp)
triggerbot = imgui.ImBool(configData.config.triggerbot)
nocamrestore = imgui.ImBool(configData.config.nocamrestore)
idDialog = imgui.ImBool(configData.config.idDialog)
idTexdraw = imgui.ImBool(configData.config.idTexdraw)
idPickup = imgui.ImBool(configData.config.idPickup)
AutoUpdate = imgui.ImBool(configData.settings.AutoUpdate)
offerDiscord = imgui.ImBool(configData.settings.offerDiscord)
noreload = imgui.ImBool(configData.config.noreload)
ShowCrossHair = imgui.ImBool(configData.config.ShowCrossHair)
kolokol = imgui.ImBool(configData.config.kolokol)
HP160BAR = imgui.ImBool(configData.config.HP160BAR)
ChangeRenderAmmo = imgui.ImBool(configData.config.ChangeRenderAmmo)
infinityammo = imgui.ImBool(configData.config.infinityammo)
rapidfire = imgui.ImBool(configData.config.rapidfire)
AntiDriveBy = imgui.ImBool(configData.config.AntiDriveBy)
hphud = imgui.ImBool(configData.config.hphud)
antieject = imgui.ImBool(configData.config.antieject)
CollisionSkin = imgui.ImBool(configData.config.CollisionSkin)
waterproofengide = imgui.ImBool(configData.config.waterproofengide)
FastMap = imgui.ImBool(configData.config.FastMap)
heliblades = imgui.ImBool(configData.config.heliblades)
AntiDropObjets = imgui.ImBool(configData.config.AntiDropObjets)
ShadowBlade = imgui.ImBool(configData.config.ShadowBlade)
DegreeCar = imgui.ImBool(configData.config.DegreeCar)
animspeed = imgui.ImBool(configData.config.animspeed)
AutoRunSpeed = imgui.ImBool(configData.config.AutoRunSpeed)
ZapretAltEnter = imgui.ImBool(configData.config.ZapretAltEnter)
prorisovkaDL = imgui.ImBool(configData.config.prorisovkaDL)
carfpsup = imgui.ImBool(configData.config.carfpsup)
antidriverkill = imgui.ImBool(configData.config.antidriverkill)
espline = imgui.ImBool(configData.config.espline)
espbox = imgui.ImBool(configData.config.espbox)
espbones = imgui.ImBool(configData.config.espbones)
kvadrat = imgui.ImBool(configData.config.kvadrat)
AvtoPlusC = imgui.ImBool(configData.config.AvtoPlusC)
NoAnimMoney = imgui.ImBool(configData.config.NoAnimMoney)
SummaTochka = imgui.ImBool(configData.config.SummaTochka)
seatcar = imgui.ImBool(configData.config.seatcar)
Pseatcar = imgui.ImBool(configData.config.Pseatcar)
GmNaX = imgui.ImBool(configData.config.GmNaX)
SensFixFixed = imgui.ImBool(configData.config.SensFixFixed)
wallhack = imgui.ImBool(configData.config.wallhack)
settime = imgui.ImBool(configData.config.settime)
stime = imgui.ImInt(configData.settings.time)
setweather = imgui.ImBool(configData.config.setweather)
sweather = imgui.ImInt(configData.settings.weather)
jetpackfix = imgui.ImBool(configData.config.jetpackfix)
maxdamage = imgui.ImBool(configData.config.maxdamage)
airspeed = imgui.ImFloat(configData.config.airspeed)
noclouds = imgui.ImBool(configData.config.noclouds)
camhack = imgui.ImBool(configData.config.camhack)
InfinityNitro = imgui.ImBool(configData.config.InfinityNitro)
fastconnect = imgui.ImBool(configData.config.fastconnect)
walksky = imgui.ImBool(configData.config.walksky)
ReducedDamageVeh = imgui.ImBool(configData.config.ReducedDamageVeh)
show_car_name = imgui.ImBool(configData.config.show_car_name)
auto_zapravka = imgui.ImBool(configData.config.auto_zapravka)
antibarrier = imgui.ImBool(configData.config.antibarrier)
AutoScroll = imgui.ImBool(configData.config.AutoScroll)
carshot = imgui.ImBool(configData.config.carshot)
SurfOnVehicle = imgui.ImBool(configData.config.SurfOnVehicle)
antimask = imgui.ImBool(configData.config.antimask)
SilentOnOff = imgui.ImBool(configData.aim.SilentOnOff)
aimtexture = imgui.ImBool(configData.aim.aimtexture)
Show_Circle = imgui.ImBool(configData.aim.Show_Circle)
radiusaim = imgui.ImFloat(configData.aim.radiusaim)
aimlimit = imgui.ImFloat(configData.aim.aimlimit)
aimpromax = imgui.ImFloat(configData.aim.aimpromax)
aimkey = imgui.ImBuffer("" .. configData.aim.aimkey, 10)
semki = imgui.ImBool(configData.render.semki)
oleni = imgui.ImBool(configData.render.semki)
mati = imgui.ImBool(configData.render.mati)
present = imgui.ImBool(configData.render.present)
zakladki = imgui.ImBool(configData.render.zakladki)
drug = imgui.ImBool(configData.render.drug)
guns = imgui.ImBool(configData.render.guns)
graffiti = imgui.ImBool(configData.render.graffiti)
len = imgui.ImBool(configData.render.len)
xlopok = imgui.ImBool(configData.render.xlopok)
renderactive = imgui.ImBool(configData.render.renderactive)
renderlines = imgui.ImBool(configData.render.renderlines)
arzfastgun = imgui.ImBool(configData.config.arzfastgun)
arzautovzlom = imgui.ImBool(configData.config.arzautovzlom)
arzmobile = imgui.ImBool(configData.config.arzmobile)
arzLauncher = imgui.ImBool(configData.config.arzLauncher)
Fama_Opis_OFF = imgui.ImBool(configData.config.Fama_Opis_OFF)
antiwaitdeath = imgui.ImBool(configData.config.antiwaitdeath)
anticapt = imgui.ImBool(configData.config.anticapt)
nogears = imgui.ImBool(configData.config.nogears)
driftfix = imgui.ImBool(configData.config.driftfix)
chatfix = imgui.ImBool(configData.config.chatfix)
antilomka = imgui.ImBool(configData.config.antilomka)
autoremovemarker = imgui.ImBool(configData.config.autoremovemarker)
offradarinta = imgui.ImBool(configData.config.offradarinta)
noradio = imgui.ImBool(configData.config.noradio)
flipcar = imgui.ImBool(configData.config.flipcar)
BlockDrugsAnim = imgui.ImBool(configData.config.BlockDrugsAnim)
fastwalk = imgui.ImBool(configData.config.fastwalk)
fastdeagle = imgui.ImBool(configData.config.fastdeagle)
sprintfire = imgui.ImBool(configData.config.sprintfire)
fastwalkslide = imgui.ImFloat(configData.config.fastwalkslide)
fastdeagleslide = imgui.ImFloat(configData.config.fastdeagleslide)
rapidfireslide = imgui.ImFloat(configData.config.rapidfireslide)
animspeedslide = imgui.ImFloat(configData.config.animspeedslide)
setPlayerSkin = imgui.ImInt(0)
carvisual = imgui.ImInt(0)
GiveMoney = imgui.ImInt(0)
one = imgui.ImBuffer("" .. configData.flood.one, 500)
onesec = imgui.ImInt(configData.flood.onesec)
oneda = imgui.ImBool(configData.flood.oneda)
two = imgui.ImBuffer("" .. configData.flood.two, 500)
twosec = imgui.ImInt(configData.flood.twosec)
twoda = imgui.ImBool(configData.flood.twoda)
three = imgui.ImBuffer("" .. configData.flood.three, 500)
threesec = imgui.ImInt(configData.flood.threesec)
threeda = imgui.ImBool(configData.flood.threeda)
four = imgui.ImBuffer("" .. configData.flood.four, 500)
foursec = imgui.ImInt(configData.flood.foursec)
fourda = imgui.ImBool(configData.flood.fourda)
five = imgui.ImBuffer("" .. configData.flood.five, 500)
fivesec = imgui.ImInt(configData.flood.fivesec)
fiveda = imgui.ImBool(configData.flood.fiveda)
six = imgui.ImBuffer("" .. configData.flood.six, 500)
sixsec = imgui.ImInt(configData.flood.sixsec)
sixda = imgui.ImBool(configData.flood.sixda)

function CheckUpdate()
	local update_temp_file_path = os.getenv("TEMP") .. "\\UltraFuck_" .. thisScript().version .. ".json"

	downloadUrlToFile("https://raw.githubusercontent.com/MaksQi/UltraFuck/master/UltraFuckUpdate", update_temp_file_path, function(id, status, p1, p2)
		if status == downloadStatus.STATUS_ENDDOWNLOADDATA then
			local update_file_handle = io.open(update_temp_file_path, "r")

			if update_file_handle then
				local update_data = decodeJson(update_file_handle:read("*a"))

				updatelink = update_data.updateurl

				if update_data and update_data.latest then
					version = tonumber(update_data.latest)

					if version > tonumber(thisScript().version) then
						if AutoUpdate.v then
							lua_thread.create(GoUpdate)
						else
							log("{FFFFFF}                     " .. version)
							log("{FFFFFF}                                                                    .")
						end
					else
						log("{FFFFFF}                          ,                " .. version)

						if AutoUpdate.v then
							log("{FFFFFF}                                                       .")
						end
					end
				end
			end
		end
	end)
end

function GoUpdate()
	msg("              : " .. thisScript().version .. " |             : " .. version)
	wait(300)
	downloadUrlToFile(updatelink, thisScript().path, function(id, status, p1, p2)
		if status == downloadStatus.STATUS_ENDDOWNLOADDATA then
			msg("                    !")
			thisScript():reload()
		end
	end)
end

local selectedWeaponId = imgui.ImInt(1)
local weaponNames = {
	[0] = "##",
	"Brass Knuckles",
	"Golf Club",
	"Nightstick",
	"Knife",
	"Baseball Bat\t",
	"Shovel",
	"Pool Cue",
	"Katana",
	"Chainsaw",
	"Purple Dildo",
	"Dildo",
	"Vibrator",
	"Silver Vibrator",
	"Flowers",
	"Cane",
	"Grenade",
	"Tear Gas",
	"Molotov Cocktail",
	"##",
	"##",
	"##",
	"Pistol",
	"Silent Pistol",
	"Desert Eagle",
	"Shotgun",
	"Sawnoff Shotgun",
	"Combat Shotgun",
	"Micro SMG/Uzi",
	"MP5",
	"AK-47",
	"M4",
	"Tec-9",
	"Contry Riffle",
	"Sniper Riffle",
	"RPG",
	"HS Rocket",
	"Flame Thrower",
	"Minigun",
	"Satchel charge",
	"Detonator",
	"Spraycan",
	"Fire Extiguisher",
	"Camera",
	"Nigh Vision Goggles",
	"Thermal Goggles",
	"Parachute"
}

easter = {
	count = 1,
	texts = {
		"                      ?",
		"                         ?",
		"                         !",
		"           ,           !!!",
		"           ,                                         !",
		"*                  *"
	}
}
active_menu = imgui.ImBool(false)
render_menu = imgui.ImBool(false)
DialogEditor = imgui.ImBool(false)
faketime = imgui.ImBool(false)
silentaim = imgui.ImBool(false)

local help_text = "-              /piss\n-                   /ztp\n-                      /ztpc\n-               /crashx\n-                              /delplayers\n-                                   /delcars\n-                      /rnd\n-                                 /warpto ID\n-         Dialog Editor /dedi\n-                            /rec [sec]\n-             /name [Nick_Name]\n- /getskin [ID]        ID             \n-                          /ftalk [ID] [Text]\n-                            /b     /fbtalk [ID] [Text]\n- /setmarker [X, Y, Z]                 \n\n"

commandinfo = imgui.ImBuffer(65536)
dgun = imgui.ImBool(false)
INFO = {}
activation = true
checkIP = true
buf = imgui.ImBuffer(2056)
CarCreateModelID = imgui.ImInt(522)
DateText = imgui.ImBuffer(3)
MothText = imgui.ImBuffer(20)
TimeText = imgui.ImBuffer(6)
PlayedTime = imgui.ImBuffer(3)
NumButton = imgui.ImInt(1)
Samp_Server_Name = imgui.ImBuffer(20)
buffermenu = imgui.ImBuffer(tostring(configData.settings.comandamenu), 256)
passwrd = imgui.ImBuffer(u8("") .. configData.settings.loginakk, 256)
pinbank = imgui.ImBuffer(u8("") .. configData.settings.pinbank, 256)
login = imgui.ImBuffer("" .. configData.config.login, 256)
loginpass = imgui.ImBuffer("" .. configData.config.loginpass, 256)
dgunammo = imgui.ImBuffer("" .. configData.config.dgunammo, 256)
PickupID = imgui.ImBuffer(20)
TextDrawID = imgui.ImBuffer(20)

function imgui.OnDrawFrame()
	theme1()

	local settings_file_path = "UltraFuck/Settings.ini"
	local current_lang = lang[configData.config.lang_id]
	local screen_width, screen_height = getScreenResolution()

	if active_menu.v then
		if not offerDiscord.v then
			imgui.OpenPopup("##discordDialog")
		end

		if imgui.BeginPopupModal("##discordDialog", false, imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize) then
			imgui.CenterText(u8("                                             "))
			imgui.CenterText(u8("                                "))
			imgui.CenterText(u8("               ."))
			imgui.NewLine()
			imgui.CenterText(fa.ICON_FA_QUESTION .. u8("  v2.4        ") .. fa.ICON_FA_QUESTION)
			imgui.NewLine()

			if imgui.Button(u8("                               "), imgui.ImVec2(300, 35)) then
				configData.settings.offerDiscord = true

				inicfg.save(configData, settings_file_path)

				local discord_url = "https://discord.gg/gP4Uu4egsM"

				os.execute("explorer " .. discord_url)

				offerDiscord.v = true
			end

			imgui.SameLine()

			if offerDiscord.v then
				imgui.CloseCurrentPopup()
			end

			imgui.EndPopup()
		end

		imgui.SetNextWindowPos(imgui.ImVec2(screenWidth / 2, screenHeight / 2), imgui.Cond.FirstUseEver, imgui.ImVec2(0.5, 0.5))
		imgui.SetNextWindowSize(imgui.ImVec2(940, 505), imgui.Cond.FirstUseEver)
		imgui.Begin(u8("UltraFuck"), active_menu, imgui.WindowFlags.NoResize + imgui.WindowFlags.NoCollapse + imgui.WindowFlags.NoTitleBar)
		imgui.BeginChild("Panel", imgui.ImVec2(176, 490), true, imgui.WindowFlags.NoScrollbar)

		if not selected then
			selected = 1
		end

		imgui.GetStyle().Colors[imgui.Col.Button] = imgui.ImVec4(0.15, 0.18, 0.22, 1)
		imgui.GetStyle().Colors[imgui.Col.HeaderHovered] = imgui.ImVec4(1.15, 0.18, 0.22, 1)
		imgui.GetStyle().Colors[imgui.Col.HeaderActive] = imgui.ImVec4(1.15, 0.28, 0.22, 1)

		if selected == 1 then
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(1.15, 0.18, 0.22, 1))
		else
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(0.15, 0.18, 0.22, 1))
		end

		if imgui.Button(fa.ICON_FA_FOLDER_MINUS .. current_lang.osnova, imgui.ImVec2(160, 61)) then
			selected = 1

			Clicked()
		end

		imgui.PopStyleColor(1)

		if selected == 2 then
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(1.15, 0.18, 0.22, 1))
		else
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(0.15, 0.18, 0.22, 1))
		end

		if imgui.Button(fa.ICON_FA_LAYER_GROUP .. current_lang.buttons, imgui.ImVec2(160, 61)) then
			selected = 2

			Clicked()
		end

		imgui.PopStyleColor(1)

		if selected == 3 then
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(1.15, 0.18, 0.22, 1))
		else
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(0.15, 0.18, 0.22, 1))
		end

		if imgui.Button(fa.ICON_FA_CAR_ALT .. current_lang.avto, imgui.ImVec2(160, 61)) then
			selected = 3

			Clicked()
		end

		imgui.PopStyleColor(1)

		if selected == 4 then
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(1.15, 0.18, 0.22, 1))
		else
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(0.15, 0.18, 0.22, 1))
		end

		if imgui.Button(fa.ICON_FA_EXCLAMATION_TRIANGLE .. current_lang.cheats, imgui.ImVec2(160, 61)) then
			selected = 4

			Clicked()
		end

		imgui.PopStyleColor(1)

		if selected == 5 then
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(1.15, 0.18, 0.22, 1))
		else
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(0.15, 0.18, 0.22, 1))
		end

		if imgui.Button(fa.ICON_FA_FEATHER_ALT .. current_lang.other, imgui.ImVec2(160, 61)) then
			selected = 5

			Clicked()
		end

		imgui.PopStyleColor(1)

		if selected == 6 then
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(1.15, 0.18, 0.22, 1))
		else
			imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(0.15, 0.18, 0.22, 1))
		end

		if imgui.Button(fa.ICON_FA_COG .. current_lang.settings, imgui.ImVec2(160, 61)) then
			selected = 6

			Clicked()
		end

		imgui.PopStyleColor(1)
		imgui.Author("UltraFuck by MaksQ v" .. thisScript().version)

		if imgui.IsItemClicked() then
			msg("" .. easter.texts[easter.count], 16738262)

			easter.time, easter.count = os.clock(), easter.count + 1

			if easter.count > 6 then
				easter.count = 6
			end
		end

		imgui.EndChild()
		imgui.SameLine(190)

		imgui.GetStyle().Colors[imgui.Col.Button] = imgui.ImVec4(0.2, 0.25, 0.29, 1)

		if selected == 1 then
			imgui.BeginChild("##MenuOs1", imgui.ImVec2(744, 490), true, imgui.WindowFlags.NoScrollbar)
			imgui.BeginGroup()

			if imgui.Checkbox(current_lang.tracerr, tracer) then
				configData.config.tracer = tracer.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                  ."))

			if imgui.Checkbox(u8("AntiAFK"), antiafk) then
				configData.config.antiafk = antiafk.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                             ."))

			if imgui.Checkbox(current_lang.demorgan, sectomindemorgan) then
				configData.config.sectomindemorgan = sectomindemorgan.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                   ."))

			if imgui.Checkbox(u8("Anti BunnyHop"), antibh) then
				configData.config.antibh = antibh.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                  ,                                                               ."))

			if imgui.Checkbox(u8("Anti CarSkill"), anticarskill) then
				configData.config.anticarskill = anticarskill.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                         ."))

			if imgui.Checkbox(current_lang.fisheye, fisheye) then
				configData.config.fisheye = fisheye.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                       ."))

			if imgui.Checkbox(u8("Skip ZZ"), skipzz) then
				configData.config.skipzz = skipzz.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                          ."))

			if imgui.Checkbox(u8("Skip Report"), skiprep) then
				configData.config.skiprep = skiprep.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                          ."))

			if imgui.Checkbox(current_lang.sbivx, sbivx) then
				configData.config.sbivx = sbivx.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                             ."))

			if imgui.Checkbox(current_lang.antiblocked, antiblockedplayer) then
				configData.config.antiblockedplayer = antiblockedplayer.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                     ."))

			if imgui.Checkbox(current_lang.infinityrun, infinityrun) then
				configData.config.infinityrun = infinityrun.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                               ."))

			if imgui.Checkbox(current_lang.clearmem, clearmemx) then
				configData.config.clearmemx = clearmemx.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                       400mb."))

			if imgui.Checkbox(u8("TagFix"), TagFix) then
				configData.config.TagFix = TagFix.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                    ,                            -                             ,                               "))

			if imgui.Checkbox(current_lang.showfps, fps) then
				configData.config.fps = fps.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("           FPS"))

			if imgui.Checkbox(u8("160 HP Bar"), HP160BAR) then
				configData.config.HP160BAR = HP160BAR.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                      160."))

			if imgui.Checkbox(current_lang.chatnat, chatfix) then
				configData.config.chatfix = chatfix.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                           (    )."))

			if imgui.Checkbox(current_lang.antilomka, antilomka) then
				configData.config.antilomka = antilomka.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                ."))
			imgui.EndGroup()
			imgui.SameLine(248)
			imgui.BeginGroup()

			if imgui.Checkbox(u8("Block Overdose Animation"), BlockDrugsAnim) then
				configData.config.BlockDrugsAnim = BlockDrugsAnim.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                        ."))

			if imgui.Checkbox(u8("AutoBikeMotoRun MaxSpeed"), AutoRunSpeed) then
				configData.config.AutoRunSpeed = AutoRunSpeed.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                              W /              ,\n                                    .\n\n         :\n\n             :                  \n            /       /           :                   \n             :        W + 1 \n                 :        1"))

			if imgui.Checkbox(current_lang.radar, offradarinta) then
				configData.config.offradarinta = offradarinta.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                              ."))

			if imgui.Checkbox(u8("NoRadio"), noradio) then
				configData.config.noradio = noradio.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                      ."))

			if imgui.Checkbox(u8("AutoRemoveMarker"), autoremovemarker) then
				configData.config.autoremovemarker = autoremovemarker.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                           ,                              ."))

			if imgui.Checkbox(u8("HP HUD"), hphud) then
				configData.config.hphud = hphud.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                            ."))

			if imgui.Checkbox(u8("Fast Map [M]"), FastMap) then
				configData.config.FastMap = FastMap.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                   M                ."))

			if imgui.Checkbox(current_lang.altenter, ZapretAltEnter) then
				configData.config.ZapretAltEnter = ZapretAltEnter.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("            ALT + ENTER | GTA                                           ."))

			if imgui.Checkbox(u8("NoAnimationMoney"), NoAnimMoney) then
				configData.config.NoAnimMoney = NoAnimMoney.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                 ."))

			if imgui.Checkbox(u8("ChangeRenderAmmo"), ChangeRenderAmmo) then
				configData.config.ChangeRenderAmmo = ChangeRenderAmmo.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                 ."))

			if imgui.Checkbox(current_lang.dlwh, prorisovkaDL) then
				configData.config.prorisovkaDL = prorisovkaDL.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                 /DL         ."))

			if imgui.Checkbox(u8("Anti DriverKill"), antidriverkill) then
				configData.config.antidriverkill = antidriverkill.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                      ,                                              G."))

			if imgui.Checkbox(current_lang.box, kvadrat) then
				configData.config.kvadrat = kvadrat.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                         (                      )"))

			if imgui.Checkbox(current_lang.plusc .. "", AvtoPlusC) then
				configData.config.AvtoPlusC = AvtoPlusC.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("       +        .          :                         R"))
			imgui.SameLine()

			if imgui.HotKey("##PlusC_", PlusC_hotkey, {}, 40) then
				rkeys.changeHotKey(Plus _id, PlusC_hotkey.v)

				configData.hotkeys.PlusC_hotkey = encodeJson(PlusC_hotkey.v)

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(current_lang.separator, SummaTochka) then
				configData.config.SummaTochka = SummaTochka.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                        .\n$100000                            $100,000."))

			if imgui.Checkbox(u8("SensFix"), SensFixFixed) then
				configData.config.SensFixFixed = SensFixFixed.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                             Y."))

			if imgui.Checkbox(u8("InputHelper"), inputhelper) then
				configData.config.inputhelper = inputhelper.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("             .                   ."))
			imgui.EndGroup()
			imgui.SameLine(496)
			imgui.BeginGroup()

			if imgui.Checkbox(u8("FPS UP Car"), carfpsup) then
				configData.config.carfpsup = carfpsup.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                         ."))

			if imgui.Checkbox(current_lang.cloud, noclouds) then
				configData.config.noclouds = noclouds.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                         ."))

			if imgui.Checkbox(u8("CamHack"), camhack) then
				configData.config.camhack = camhack.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("              .\n\n         : [ C + 1 ]\n            [ C + 2 ]\n                          [ + ]   [ - ]"))

			if imgui.Checkbox(u8("FastConnect"), fastconnect) then
				configData.config.fastconnect = fastconnect.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                       ."))

			if imgui.Checkbox(current_lang.bell, kolokol) then
				configData.config.kolokol = kolokol.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                                ."))

			if imgui.Checkbox(u8("NoAnim"), noanim) then
				configData.config.noanim = noanim.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                           ."))

			if imgui.Checkbox(u8("NoDialog"), nodialog) then
				configData.config.nodialog = nodialog.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                          ."))

			if imgui.Checkbox(u8("NoDialogRestore"), nodialogrestore) then
				configData.config.nodialogrestore = nodialogrestore.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                     ."))

			if imgui.Checkbox(u8("MapZoomFix"), mapzoomfix) then
				configData.config.mapzoomfix = mapzoomfix.v

				inicfg.save(configData, settings_file_path)

				if mapzoomfix.v and isOpcodesAvailable() then
					for iter_7_0 = 0, 6 do
						mem.setint8(5719354 + iter_7_0, 144, false)
					end
				end
			end

			imgui.IfItem(u8("                          ."))

			if imgui.Checkbox(u8("ARZ FastGun"), arzfastgun) then
				configData.config.arzfastgun = arzfastgun.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                           .\n\n         : \n\n/de - Deagle\n/m4 - M4\n/sh - Shotgun\n/rf - Country Rifle\n/mp5 - MP5\n/uzi - UZI"))

			if imgui.Checkbox(u8("ARZ                "), arzautovzlom) then
				configData.config.arzautovzlom = arzautovzlom.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                       ALT     SHIFT                ."))

			if imgui.Checkbox(u8("ARZ Mobile Emulator"), arzmobile) then
				configData.config.arzmobile = arzmobile.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                          [Arizona Mobile]."))

			if imgui.Checkbox(u8("ARZ Launcher Emulator"), arzLauncher) then
				configData.config.arzLauncher = arzLauncher.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                 .\n                                           ."))

			if imgui.Checkbox(u8("    .                "), Fama_Opis_OFF) then
				configData.config.Fama_Opis_OFF = Fama_Opis_OFF.v

				inicfg.save(configData, settings_file_path)
				removeAll3dText()
			end

			imgui.IfItem(u8("                                  ."))

			if imgui.Checkbox(current_lang.time, settime) then
				configData.config.settime = settime.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                   ."))
			imgui.SameLine()
			imgui.PushItemWidth(80)

			if imgui.InputInt(u8("##timses"), stime) then
				configData.settings.time = stime.v

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(current_lang.weather, setweather) then
				configData.config.setweather = setweather.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                    ."))
			imgui.SameLine()

			if imgui.InputInt(u8("##sweathers"), sweather) then
				configData.settings.weather = sweather.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.Spacing()

			if imgui.Button(u8("Fake Time")) then
				faketime.v = not faketime.v
			end

			imgui.SameLine()

			if imgui.Button(u8("Dialog Editor")) then
				DialogEditor.v = not DialogEditor.v
			end

			imgui.EndGroup()
			imgui.EndChild()
		end

		if selected == 2 then
			imgui.BeginChild("##Buttons", imgui.ImVec2(744, 490), true, imgui.WindowFlags.NoScrollbar)
			imgui.BeginGroup()

			if imgui.Button(current_lang.cchat .. fa.ICON_FA_COMMENT, imgui.ImVec2(176, 59)) then
				ClearChat()
			end

			if imgui.Button(current_lang.connect .. fa.ICON_FA_PLUS, imgui.ImVec2(176, 59)) then
				sampDisconnectWithReason(0)
				sampSetGamestate(GAMESTATE_WAIT_CONNECT)
			end

			if imgui.Button(current_lang.disconnect .. fa.ICON_FA_MINUS, imgui.ImVec2(176, 59)) then
				sampSetGamestate(GAMESTATE_DISCONNECTED)
				sampDisconnectWithReason(0)
			end

			if imgui.Button(current_lang.close .. fa.ICON_FA_WIFI, imgui.ImVec2(176, 59)) then
				CloseConnect()
			end

			if imgui.Button(u8("Slap Up ") .. fa.ICON_FA_ARROW_UP, imgui.ImVec2(176, 27.5)) then
				local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)
				local newZ = playerZ + 3

				setCharCoordinates(PLAYER_PED, playerX, playerY, newZ)
			end

			if imgui.Button(u8("Slap Down ") .. fa.ICON_FA_ARROW_DOWN, imgui.ImVec2(176, 27.5)) then
				local playerX2, playerY2, playerZ2 = getCharCoordinates(PLAYER_PED)
				local newZ2 = playerZ2 - 3

				setCharCoordinates(PLAYER_PED, playerX2, playerY2, newZ2)
			end

			imgui.EndGroup()
			imgui.SameLine()
			imgui.BeginGroup()

			if imgui.Button(u8("UnFreeze ") .. fa.ICON_FA_SNOWFLAKE, imgui.ImVec2(176, 59)) then
				freezeCharPosition(PLAYER_PED, true)
				freezeCharPosition(PLAYER_PED, false)
				setPlayerControl(PLAYER_HANDLE, true)
				restoreCameraJumpcut()
				clearCharTasksImmediately(PLAYER_PED)
			end

			if imgui.Button(current_lang.teleportc .. fa.ICON_FA_MAP_MARKER_ALT, imgui.ImVec2(176, 59)) then
				TeleportMetka()
			end

			if imgui.Button(current_lang.teleportm .. fa.ICON_FA_MAP_MARKED_ALT, imgui.ImVec2(176, 59)) then
				TeleportCheckpoint()
			end

			if imgui.Button(current_lang.die .. fa.ICON_FA_SKULL, imgui.ImVec2(176, 59)) then
				Smert()
			end

			if imgui.Button(current_lang.spawn .. fa.ICON_FA_MALE, imgui.ImVec2(176, 59)) then
				sampSpawnPlayer()
				restoreCameraJumpcut()
			end

			imgui.EndGroup()
			imgui.SameLine()
			imgui.BeginGroup()

			if imgui.Button(current_lang.closedialog .. fa.ICON_FA_EYE_SLASH, imgui.ImVec2(176, 59)) then
				enableDialog(false)
			end

			if imgui.Button(current_lang.showdialog .. fa.ICON_FA_EYE, imgui.ImVec2(176, 59)) then
				enableDialog(true)
			end

			if imgui.Button(current_lang.wheel .. fa.ICON_FA_TRUCK_MONSTER, imgui.ImVec2(176, 59)) then
				if isCharInAnyCar(PLAYER_PED) and not isCharOnAnyBike(PLAYER_PED) then
					local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

					for tireIndex = 0, 3 do
						fixCarTire(currentCar, tireIndex)
					end
				else
					if not isCharInAnyCar(PLAYER_PED) then
						msgError("              !")
					end

					if isCharOnAnyBike(PLAYER_PED) then
						msgError("                                  !")
					end
				end
			end

			if imgui.Button(current_lang.repair .. fa.ICON_FA_CAR, imgui.ImVec2(176, 59)) then
				if isCharInAnyCar(PLAYER_PED) then
					local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

					setCarHealth(currentCar, 1000)
				else
					msgError("              !")
				end
			end

			imgui.EndGroup()
			imgui.SameLine()
			imgui.BeginGroup()

			if imgui.Button(current_lang.unload .. fa.ICON_FA_LOCK, imgui.ImVec2(176, 59)) then
				CrashDialog = true

				ScriptUnload()
			end

			if imgui.Button(current_lang.restart .. fa.ICON_FA_SYNC_ALT, imgui.ImVec2(176, 59)) then
				CrashDialog = true

				ScriptReload()
			end

			if imgui.Button(current_lang.reset .. fa.ICON_FA_COGS, imgui.ImVec2(176, 59)) then
				CrashDialog = true

				if doesFileExist("moonloader/config/UltraFuck/Settings.ini") then
					os.remove("moonloader/config/UltraFuck/Settings.ini")
					ScriptReload()
				end
			end

			if imgui.Button(current_lang.delete .. fa.ICON_FA_EXCLAMATION_TRIANGLE, imgui.ImVec2(176, 59)) then
				CrashDialog = true

				imgui.OpenPopup("##DeleteScript")
			end

			if imgui.BeginPopupModal("##DeleteScript", true, imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize) then
				imgui.CenterText(u8("          ?"))

				if imgui.Button(u8("   ") .. fa.ICON_FA_CHECK, imgui.ImVec2(150, 30)) then
					printString("~r~ Successful Deleted", 1500)
					showCursor(false, false)
					os.remove(thisScript().path)
					thisScript():unload()
				end

				if imgui.Button(u8("    ") .. fa.ICON_FA_TIMES, imgui.ImVec2(150, 30)) then
					imgui.CloseCurrentPopup()
				end

				local windowWidth = imgui.GetWindowWidth()

				imgui.SetCursorPosX(windowWidth / 2 - 50)
				imgui.EndPopup()
			end

			imgui.EndGroup()
			imgui.EndChild()
		end

		if selected == 3 then
			imgui.BeginChild("##ForCar", imgui.ImVec2(744, 490), true, imgui.WindowFlags.NoScrollba)
			imgui.BeginGroup()

			if imgui.Checkbox(current_lang.gmcar, godcar) then
				configData.config.godcar = godcar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                           HP                         ."))

			if imgui.Checkbox(current_lang.gmwheel, gmkolesa) then
				configData.config.gmkolesa = gmkolesa.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                   ."))

			if imgui.Checkbox(u8("NoBike"), nobike) then
				configData.config.nobike = nobike.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                               /      .\n                                                     ."))

			if imgui.Checkbox(current_lang.nobikee, nobikebez) then
				configData.config.nobikebez = nobikebez.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                                 W     SHIFT.\n                                                     ."))

			if imgui.Checkbox(current_lang.dl, musordl) then
				configData.config.musordl = musordl.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                             /dl,                                   ."))

			if imgui.Checkbox(u8("Speed Hack [ALT]"), speedhackalt) then
				configData.config.speedhackalt = speedhackalt.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("           ALT."))
			imgui.SameLine()

			if imgui.Button(fa.ICON_FA_COGS .. u8("##         ")) then
				active_menu.v = false

				sampProcessChatInput("/speedhack")
			end

			if imgui.Checkbox(u8("AntiEjectVehicle"), antieject) then
				configData.config.antieject = antieject.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                  .\n                                    ."))

			if imgui.Checkbox(u8("Drift [SHIFT]"), driftcar) then
				configData.config.driftcar = driftcar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("            SHIFT + A     D                              ."))

			if imgui.Checkbox(current_lang.tank, tankmode) then
				configData.config.tankmode = tankmode.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                             ."))

			if imgui.Checkbox(current_lang.drivewater, vodacar) then
				configData.config.vodacar = vodacar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                            ."))

			if imgui.Checkbox(current_lang.bmx, jumpbmx) then
				configData.config.jumpbmx = jumpbmx.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                      BMX."))

			if imgui.Checkbox(u8("InfinityFuel"), infinityfuel) then
				configData.config.infinityfuel = infinityfuel.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                          ."))

			if imgui.Checkbox(u8("DriftFix"), driftfix) then
				configData.config.driftfix = driftfix.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                                                         ,                                         ,                          ."))

			if imgui.Checkbox(u8("CarNoExplosion"), excar) then
				configData.config.excar = excar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                       ."))

			if imgui.Checkbox(u8("Anti Barrier"), antibarrier) then
				configData.config.antibarrier = antibarrier.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                            ."))

			if imgui.Checkbox(u8("NoGears"), nogears) then
				configData.config.nogears = nogears.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                ,                                                             ."))

			if imgui.Checkbox(current_lang.floodcomp, floodcompcar) then
				configData.config.floodcompcar = floodcompcar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                              .\n[            ]"))
			imgui.EndGroup()
			imgui.SameLine(248)
			imgui.BeginGroup()

			if imgui.Checkbox(current_lang.perevorot, perevorot) then
				configData.config.perevorot = perevorot.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                             \n          DEL"))

			if imgui.Checkbox(u8("Waterproof Engine"), waterproofengide) then
				configData.config.waterproofengide = waterproofengide.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                      ."))

			if imgui.Checkbox(current_lang.carjump, jumpcar) then
				configData.config.jumpcar = jumpcar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                 .\n             B."))

			if imgui.Checkbox(u8("Cruise Control [I]"), cruisec) then
				configData.config.cruisec = cruisec.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("     -                              .\n     2              :\n1.                                                    .\n2.                                                    .\n                                    ."))

			if imgui.Checkbox(u8("Fast Exit Vehicle [U + J]"), fastexitcar) then
				configData.config.fastexitcar = fastexitcar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                     \n             U + J"))

			if imgui.Checkbox(current_lang.cartramplin, tramplin) then
				configData.config.tramplin = tramplin.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                        .\n             K"))

			if imgui.Checkbox(current_lang.brake, tormoza) then
				configData.config.tormoza = tormoza.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                    .\n                 J"))

			if imgui.Checkbox(u8("Fire Troll [O]"), firetroll) then
				configData.config.firetroll = firetroll.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                            .\n             O"))

			if imgui.Checkbox(current_lang.twist, twiste) then
				configData.config.twiste = twiste.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("       ,                                            \n         /               C"))

			if imgui.Checkbox(current_lang.hydr, hydraulic) then
				configData.config.hydraulic = hydraulic.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                          \n             H"))

			if imgui.Checkbox(u8("FlipCar [SHIFT]"), flipcar) then
				configData.config.flipcar = flipcar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                       .              SHIFT"))

			if imgui.Checkbox(u8("180 Degree Turn [Backspace]"), DegreeCar) then
				configData.config.DegreeCar = DegreeCar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                          180         .              BackSpace."))

			if imgui.Checkbox(u8("Instant Heli Blades"), heliblades) then
				configData.config.heliblades = heliblades.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                            ."))

			if imgui.Checkbox(u8("Infinity Nitro [CTRL]"), InfinityNitro) then
				configData.config.InfinityNitro = InfinityNitro.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                               ."))
			imgui.SameLine()
			imgui.PushItemWidth(30)

			if imgui.InputText(u8("##Nitrs"), nitroactivate) then
				configData.hotkeys.nitroactivate = nitroactivate.v

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(current_lang.rendercardoor, doorcar) then
				configData.config.doorcar = doorcar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                3D                 /                                          30               ."))

			if imgui.Checkbox(current_lang.ogran, antiogranichitel) then
				configData.config.antiogranichitel = antiogranichitel.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                           ."))

			if imgui.Checkbox(u8("Reduced Vehicle Damage [ 50% ]"), ReducedDamageVeh) then
				configData.config.ReducedDamageVeh = ReducedDamageVeh.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("              ,                            50%."))
			imgui.EndGroup()
			imgui.SameLine(496)
			imgui.BeginGroup()

			if imgui.Checkbox(current_lang.carnames, show_car_name) then
				configData.config.show_car_name = show_car_name.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                   70       ."))

			if imgui.Checkbox(u8("ARZ                   "), auto_zapravka) then
				configData.config.auto_zapravka = auto_zapravka.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                         ."))
			imgui.EndGroup()
			imgui.EndChild()
		end

		if selected == 4 then
			imgui.BeginChild("##Cheats", imgui.ImVec2(744, 490), true, imgui.WindowFlags.NoScrollbar)
			imgui.BeginGroup()

			if imgui.Checkbox(u8("GodMode"), godmode) then
				configData.config.godmode = godmode.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                      ."))

			if imgui.Checkbox(u8("GodMode   "), GmNaX) then
				configData.config.GmNaX = GmNaX.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("          GodMode    X."))
			imgui.SameLine()

			if imgui.HotKey("##GodModeX_", GodMode_hotkey, {}, 40) then
				rkeys.changeHotKey(GodMode_id, GodMode_hotkey.v)

				configData.hotkeys.GodMode_hotkey = encodeJson(GodMode_hotkey.v)

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(u8("Full Skill Gun"), fullskillgun) then
				configData.config.fullskillgun = fullskillgun.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                  ."))

			if imgui.Checkbox(u8("            "), antifall) then
				configData.config.antifall = antifall.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                             ."))

			if imgui.Checkbox(u8("No Collision"), collisionobjectped) then
				configData.config.collisionobjectped = collisionobjectped.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                   ."))

			if imgui.Checkbox(u8("AntiStun"), antistun) then
				configData.config.antistun = antistun.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                    ."))

			if imgui.Checkbox(u8("Mega Jump"), megajump) then
				configData.config.megajump = megajump.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                      ."))

			if imgui.Checkbox(u8("No Spread"), nospread) then
				configData.config.nospread = nospread.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("             /                      ."))

			if imgui.Checkbox(u8("       [Z + 1]"), suicideped) then
				configData.config.suicideped = suicideped.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("       .          : [Z + 1]"))

			if imgui.Checkbox(u8("                    "), oxygen) then
				configData.config.oxygen = oxygen.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                    ."))

			if imgui.Checkbox(u8("TriggerBot"), triggerbot) then
				configData.config.triggerbot = triggerbot.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                               ."))

			if imgui.Checkbox(u8("NoCamRestore"), nocamrestore) then
				configData.config.nocamrestore = nocamrestore.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                                                      ."))

			if imgui.Checkbox(u8("Fast Spawn"), antiwaitdeath) then
				configData.config.antiwaitdeath = antiwaitdeath.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                ."))

			if imgui.Checkbox(u8("         "), anticapt) then
				configData.config.anticapt = anticapt.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                   ac     a  c            .\n                  20HP                      ."))

			if imgui.Checkbox(u8("SprintFire"), sprintfire) then
				configData.config.sprintfire = sprintfire.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                            /        .               ,              ."))

			if imgui.Checkbox(u8("Infinity Ammo"), infinityammo) then
				configData.config.infinityammo = infinityammo.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                   ."))

			if imgui.Checkbox(u8("Anti Drop Objects"), AntiDropObjets) then
				configData.config.AntiDropObjets = AntiDropObjets.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                    . .                                           .\n                                           ALT."))
			imgui.EndGroup()
			imgui.SameLine(248)
			imgui.BeginGroup()

			if imgui.Checkbox(u8("Fast Walk"), fastwalk) then
				configData.config.fastwalk = fastwalk.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                      ."))
			imgui.PushItemWidth(210)

			if imgui.SliderFloat("##fwalkslide", fastwalkslide, 0, 10, u8("         - %0.1f")) then
				configData.config.fastwalkslide = fastwalkslide.v

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(u8("FastDeagle"), fastdeagle) then
				configData.config.fastdeagle = fastdeagle.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                         ."))

			if imgui.SliderFloat("##fastdeagle", fastdeagleslide, 0, 10, u8("         - %0.1f")) then
				configData.config.fastdeagleslide = fastdeagleslide.v

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(u8("RapidFire"), rapidfire) then
				configData.config.rapidfire = rapidfire.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                 ."))

			if imgui.SliderFloat("##rapidfire", rapidfireslide, 0, 10, u8("         - %0.1f")) then
				configData.config.rapidfireslide = rapidfireslide.v

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(u8("Anim Speed"), animspeed) then
				configData.config.animspeed = animspeed.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                     ."))

			if imgui.SliderFloat("##animSpeed", animspeedslide, 0, 10, u8("         - %0.1f")) then
				configData.config.animspeedslide = animspeedslide.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.Spacing()
			imgui.Text(u8("                       [Car ID]"))
			imgui.PushItemWidth(120)
			imgui.InputInt(u8("##carcreate"), CarCreateModelID, 0, 0)
			imgui.SameLine()

			if imgui.Button(u8("      ##CreCar"), imgui.ImVec2(50, 25)) and tonumber(CarCreateModelID.v) and not isCharInAnyCar(PLAYER_PED) then
				if tonumber(CarCreateModelID.v) < 612 and tonumber(CarCreateModelID.v) > 399 then
					if not hasModelLoaded(CarCreateModelID.v) then
						requestModel(CarCreateModelID.v)
						loadAllModelsNow()
					end

					local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)

					CreateVeh = createCar(CarCreateModelID.v, playerX, playerY + 1, playerZ)

					warpCharIntoCar(1, CreateVeh)
				else
					msgError("                      ID     !")
					msgError("ID         400    612!")
				end
			end

			if imgui.Checkbox(u8("Collision Skin"), CollisionSkin) then
				configData.config.CollisionSkin = CollisionSkin.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                 ."))

			if imgui.Checkbox(u8("ShadowBlade"), ShadowBlade) then
				configData.config.ShadowBlade = ShadowBlade.v

				inicfg.save(configData, settings_file_path)
				addOneOffSound(0, 0, 0, 1083)
			end

			imgui.IfItem(u8("                        ."))

			if imgui.Checkbox(u8("ESP Bones"), espbones) then
				configData.config.espbones = espbones.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                 ."))

			if imgui.Checkbox(u8("ESP Line"), espline) then
				configData.config.espline = espline.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                           ."))

			if imgui.Checkbox(u8("ESP Box"), espbox) then
				configData.config.espbox = espbox.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                ."))

			if imgui.Checkbox(u8("No Reload"), noreload) then
				configData.config.noreload = noreload.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                        ."))

			if imgui.Checkbox(u8("ShowCrossHairInstantly"), ShowCrossHair) then
				configData.config.ShowCrossHair = ShowCrossHair.v

				inicfg.save(configData, settings_file_path)
				showCrosshairInstantlyPatch(configData.config.ShowCrossHair)
			end

			imgui.IfItem(u8("                                                                    ."))
			imgui.EndGroup()
			imgui.SameLine(496)
			imgui.BeginGroup()

			if imgui.Checkbox(u8("AirBrake [R.SHIFT]"), airbrake) then
				configData.config.airbrake = airbrake.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("        AirBrake.          :        SHIFT."))
			imgui.PushItemWidth(210)

			if imgui.SliderFloat("  airbrakespeed", airspeed, 0.01, 2, u8("         - %0.2f")) then
				configData.config.airspeed = airspeed.v

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(u8("Fly Car [1 + 2]"), flyCar) then
				configData.config.flyCar = flyCar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("        Fly Car.\n         : [1 + 2]\n           : [3]"))

			if imgui.Checkbox(u8("JetPack /jet"), jetpackfix) then
				configData.config.jetpackfix = jetpackfix.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                               ."))

			if imgui.Checkbox(u8("ClickWarp"), clickwarp) then
				configData.config.clickwarp = clickwarp.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                .                            ."))

			if imgui.Checkbox(u8("/seat [ID]"), seatcar) then
				configData.config.seatcar = seatcar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                    ."))

			if imgui.Checkbox(u8("/pseat [ID]"), Pseatcar) then
				configData.config.Pseatcar = Pseatcar.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                     (                                   )."))

			if imgui.Checkbox(u8("AntiDriveBy"), AntiDriveBy) then
				configData.config.AntiDriveBy = AntiDriveBy.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                         ."))

			if imgui.Checkbox(u8("WallHack"), wallhack) then
				configData.config.wallhack = wallhack.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("WallHack        .           F9."))
			imgui.SameLine()

			if imgui.HotKey("##WallHack_", WallHack_hotkey, {}, 40) then
				rkeys.changeHotKey(WallHack_id, WallHack_hotkey.v)

				configData.hotkeys.WallHack_hotkey = encodeJson(WallHack_hotkey.v)

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(u8("Shot Max Damage"), maxdamage) then
				configData.config.maxdamage = maxdamage.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                            ."))

			if imgui.Checkbox(u8("Walk on Sky [F4]"), walksky) then
				configData.config.walksky = walksky.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                 .\n\n          : \n        [ + ]                \n        [ - ]               "))

			if imgui.Checkbox(u8("Auto Scroll [1-PT]"), AutoScroll) then
				configData.config.AutoScroll = AutoScroll.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                                     1       ."))

			if imgui.Checkbox(u8("Carshot"), carshot) then
				configData.config.carshot = carshot.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("               .          : [F12]"))
			imgui.SameLine()

			if imgui.HotKey("##CarShot_", CarShot_hotkey, {}, 40) then
				rkeys.changeHotKey(CarShot_id, CarShot_hotkey.v)

				configData.hotkeys.CarShot_hotkey = encodeJson(CarShot_hotkey.v)

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(u8("SurfOnVehicle"), SurfOnVehicle) then
				configData.config.SurfOnVehicle = SurfOnVehicle.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                          ."))

			if imgui.Checkbox(u8("Anti Mask"), antimask) then
				configData.config.antimask = antimask.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.IfItem(u8("                                            ."))
			imgui.Spacing()

			if imgui.Button(u8("Silent Aim")) then
				silentaim.v = not silentaim.v
			end

			imgui.SameLine()

			if imgui.Button(u8("Render")) then
				render_menu.v = not render_menu.v
			end

			imgui.SameLine()

			if imgui.Button(u8("Give Weapon")) then
				dgun.v = not dgun.v
			end

			imgui.EndGroup()
			imgui.EndChild()
		end

		if selected == 5 then
			imgui.BeginChild("##Other", imgui.ImVec2(744, 490), true, imgui.WindowFlags.NoScrollba)

			if imgui.CollapsingHeader(fa.ICON_FA_ALIGN_LEFT .. u8("  Flooder")) then
				imgui.TextDisabled(u8("             ") .. fa.ICON_FA_KEYBOARD .. u8("                                                                                               [   .]         /    "))
				imgui.BeginGroup()
				imgui.PushItemWidth(350)

				if imgui.InputText(u8("  [  1  ]  "), one) then
					configData.flood.one = one.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.InputText(u8("  [  2  ]  "), two) then
					configData.flood.two = two.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.InputText(u8("  [  3  ]  "), three) then
					configData.flood.three = three.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.InputText(u8("  [  4  ]  "), four) then
					configData.flood.four = four.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.InputText(u8("  [  5  ]  "), five) then
					configData.flood.five = five.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.InputText(u8("  [  6  ]  "), six) then
					configData.flood.six = six.v

					inicfg.save(configData, settings_file_path)
				end

				imgui.EndGroup()
				imgui.SameLine()
				imgui.BeginGroup()
				imgui.PushItemWidth(100)

				if imgui.InputInt(u8("##sec1"), onesec) then
					configData.flood.onesec = onesec.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.InputInt(u8("##sec2"), twosec) then
					configData.flood.twosec = twosec.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.InputInt(u8("##sec3"), threesec) then
					configData.flood.threesec = threesec.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.InputInt(u8("##sec4"), foursec) then
					configData.flood.foursec = foursec.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.InputInt(u8("##sec5"), fivesec) then
					configData.flood.fivesec = fivesec.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.InputInt(u8("##sec6"), sixsec) then
					configData.flood.sixsec = sixsec.v

					inicfg.save(configData, settings_file_path)
				end

				imgui.EndGroup()
				imgui.SameLine(530)
				imgui.BeginGroup()

				if imgui.Checkbox("##check1", oneda) then
					configData.flood.oneda = oneda.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.Checkbox("##check2", twoda) then
					configData.flood.twoda = twoda.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.Checkbox("##check3", threeda) then
					configData.flood.threeda = threeda.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.Checkbox("##check4", fourda) then
					configData.flood.fourda = fourda.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.Checkbox("##check5", fiveda) then
					configData.flood.fiveda = fiveda.v

					inicfg.save(configData, settings_file_path)
				end

				if imgui.Checkbox("##check6", sixda) then
					configData.flood.sixda = sixda.v

					inicfg.save(configData, settings_file_path)
				end

				imgui.EndGroup()
			end

			imgui.NewLine()

			if imgui.CollapsingHeader(fa.ICON_FA_FILE_ALT .. u8("           ")) then
				imgui.Spacing()

				if imgui.InputTextMultiline("##sphora", sphoraTXT, imgui.ImVec2(729, 350)) then
					configData.sphora.sphora = encodeJson(sphoraTXT.v)

					inicfg.save(configData, settings_file_path)
				end
			end

			imgui.EndChild()
		end

		if selected == 6 then
			imgui.BeginChild("## Setting", imgui.ImVec2(744, 490), true, imgui.WindowFlags.NoScrollbar)
			imgui.PushItemWidth(90)

			if imgui.InputText(current_lang.activation, buffermenu) then
				sampUnregisterChatCommand(configData.settings.comandamenu)

				configData.settings.comandamenu = buffermenu.v

				inicfg.save(configData, settings_file_path)
				sampRegisterChatCommand(tostring(configData.settings.comandamenu), function()
					active_menu.v = not active_menu.v
				end)
			end

			if imgui.HotKey("##Menu1_", Menu1_hotkey, {}, 30) then
				rkeys.changeHotKey(Menu1_id, Menu1_hotkey.v)

				configData.hotkeys.Menu1_hotkey = encodeJson(Menu1_hotkey.v)

				inicfg.save(configData, settings_file_path)
			end

			imgui.SameLine()
			imgui.Text(fa.ICON_FA_PLUS .. "")
			imgui.SameLine()

			if imgui.HotKey("##Menu2_", Menu2_hotkey, {}, 30) then
				rkeys.changeHotKey(Menu2_id, Menu2_hotkey.v)

				configData.hotkeys.Menu2_hotkey = encodeJson(Menu2_hotkey.v)

				inicfg.save(configData, settings_file_path)
			end

			imgui.SameLine()
			imgui.Text(current_lang.keyactivation)
			imgui.NewLine()
			imgui.PushItemWidth(150)

			if imgui.InputText(u8("              "), passwrd, dontshowpass and imgui.InputTextFlags.Password or 0) then
				configData.settings.loginakk = passwrd.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.SameLine()

			if dontshowpass then
				if imgui.Button(fa.ICON_FA_EYE .. u8("##               ")) then
					dontshowpass = not dontshowpass
				end
			elseif imgui.Button(fa.ICON_FA_EYE_SLASH .. u8("##             ")) then
				dontshowpass = not dontshowpass
			end

			imgui.SameLine()

			if imgui.Checkbox(u8("##autopass1"), autopass) then
				configData.settings.autopass = autopass.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.SameLine()

			if autopass.v then
				imgui.TextColored(imgui.ImVec4(0, 143, 0, 1), u8("   ."))
			else
				imgui.TextColored(imgui.ImVec4(255, 0, 0, 1), u8("    ."))
			end

			if imgui.InputText(u8("           -   "), pinbank, dontshowpin and imgui.InputTextFlags.Password or 0) then
				configData.settings.pinbank = pinbank.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.SameLine()

			if dontshowpin then
				if imgui.Button(fa.ICON_FA_EYE .. u8("##            ")) then
					dontshowpin = not dontshowpin
				end
			elseif imgui.Button(fa.ICON_FA_EYE_SLASH .. u8("##          ")) then
				dontshowpin = not dontshowpin
			end

			imgui.SameLine()

			if imgui.Checkbox(u8("##autopin"), pinbankvvod) then
				configData.settings.pinbankvvod = pinbankvvod.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.SameLine()

			if pinbankvvod.v then
				imgui.TextColored(imgui.ImVec4(0, 143, 0, 1), u8("   ."))
			else
				imgui.TextColored(imgui.ImVec4(255, 0, 0, 1), u8("    ."))
			end

			imgui.NewLine()
			imgui.InputInt("##PlayerSkin", setPlayerSkin)
			imgui.SameLine()

			if imgui.Button("Set Skin") then
				if setPlayerSkin.v < 312 and setPlayerSkin.v ~= 74 and setPlayerSkin.v > -1 then
					requestModel(setPlayerSkin.v)
					loadAllModelsNow()
					setPlayerModel(PLAYER_HANDLE, setPlayerSkin.v)
				else
					msgError("                   ID      !")
				end
			end

			imgui.InputInt("##Money", GiveMoney)
			imgui.SameLine()

			if imgui.Button("Give Visual Money") then
				givePlayerMoney(PLAYER_HANDLE, GiveMoney.v - getPlayerMoney(PLAYER_HANDLE))
			end

			imgui.NewLine()
			imgui.TextDisabled(u8("Update settings:"))

			if imgui.Checkbox(current_lang.autoupd, AutoUpdate) then
				configData.settings.AutoUpdate = AutoUpdate.v

				inicfg.save(configData, settings_file_path)
			end

			imgui.SameLine()

			if imgui.Button("" .. fa.ICON_FA_CLOUD_DOWNLOAD_ALT) then
				CheckUpdate()
			end

			imgui.IfItem("Check Update...")
			imgui.NewLine()
			imgui.TextDisabled(u8("Language settings:"))

			for iter_7_2, iter_7_3 in ipairs(lang) do
				if imgui.RadioButton(lang[iter_7_2].label .. "###language " .. iter_7_2, configData.config.lang_id == iter_7_2) then
					configData.config.lang_id = iter_7_2

					inicfg.save(configData, settings_file_path)
				end

				imgui.SameLine(90)
			end

			imgui.NewLine()
			imgui.NewLine()
			imgui.TextDisabled(u8("        :"))
			imgui.NewLine()
			imgui.Text(fa.ICON_FA_USER_SECRET .. u8("    ...                             ."))
			imgui.NewLine()
			imgui.Text(fa.ICON_FA_BULLSEYE .. current_lang.discord)
			imgui.SameLine()
			imgui.Link("https://discord.gg/e3XUcvs")
			imgui.Text(fa.ICON_FA_MONEY_BILL_ALT .. current_lang.donat)
			imgui.SameLine()
			imgui.Link("https://donationalerts.com/r/maksqi", "https://donationalerts.com/r/MaksQi")
			imgui.Text(fa.ICON_FA_CLOUD .. current_lang.blasthack)
			imgui.SameLine()
			imgui.Link("https://www.blast.hk/threads/53786/")
			imgui.SetCursorPos(imgui.ImVec2(395, 5))
			imgui.BeginChild("##CommandInfa", imgui.ImVec2(500, 200), false)

			commandinfo.v = u8:encode(commandInfoText)

			imgui.TextDisabled(u8("          :"))

			if imgui.CollapsingHeader(fa.ICON_FA_STREAM .. u8("                ")) then
				imgui.InputTextMultiline("##commandinfo", commandinfo, imgui.ImVec2(340, 190), imgui.InputTextFlags.ReadOnly)
			end

			imgui.NewLine()

			if checkIP then
				if imgui.Button(fa.ICON_FA_SEARCH_LOCATION) then
					if doesFileExist("moonloader/lib/requests.lua") then
						requests = require("requests")
					end

					local current_lang9 = requests.get("https://api.myip.com/")

					if current_lang9 then
						ip, _, country = current_lang9.text:match("{\"ip\":\"(.*)\",\"country\":\"(.*)\",\"cc\":\"(.*)\"}")
						checkIP = false
					end
				end

				imgui.SameLine()
				imgui.Text(current_lang.ipcheck)
			end

			if not checkIP then
				if imgui.Button(fa.ICON_FA_EYE_SLASH) then
					checkIP = true
				end

				imgui.SameLine()
				imgui.Text("[" .. country .. "] " .. ip)
			end

			imgui.EndChild()
			imgui.SetCursorPos(imgui.ImVec2(395, 225))
			imgui.BeginChild("##Developer", imgui.ImVec2(320, 250), false, imgui.WindowFlags.NoScrollbar)
			imgui.TextDisabled(u8("Developer Tools:"))

			if imgui.Checkbox(current_lang.iddialog, idDialog) then
				configData.config.idDialog = idDialog.v

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(current_lang.idtextdraw, idTexdraw) then
				configData.config.idTexdraw = idTexdraw.v

				inicfg.save(configData, settings_file_path)
			end

			if imgui.Checkbox(current_lang.idpickup, idPickup) then
				configData.config.idPickup = idPickup.v

				inicfg.save(configData, settings_file_path)
			end

			local isTeleport = false

			if imgui.RadioButton(u8("                          "), isTeleport) then
				local x, y, z = getCharCoordinates(PLAYER_PED)
				local formattedX = string.gsub(x, ",", ".")
				local formattedY = string.gsub(y, ",", ".")
				local formattedZ = string.gsub(z, ",", ".")

				msg(string.format("                                            ", formattedX, formattedY, formattedZ, key))
				setClipboardText(string.format("%s, %s, %s", formattedX, formattedY, formattedZ))

				local anotherFlag = false
			end

			imgui.PushItemWidth(50)
			imgui.InputText(u8("##PickupID"), PickupID)
			imgui.SameLine()

			if imgui.Button("Take Pickup") then
				sampSendPickedUpPickup(tonumber(PickupID.v))
			end

			imgui.Spacing()
			imgui.InputText(u8("##TextDrawID"), TextDrawID)
			imgui.SameLine()

			if imgui.Button("Take TextDraw") then
				sampSendClickTextdraw(tonumber(TextDrawID.v))
			end

			imgui.EndChild()
			imgui.EndChild()
		end

		imgui.End()
	end

	if render_menu.v then
		imgui.SetNextWindowPos(imgui.ImVec2(screenWidth / 1.34, screenHeight / 3.75), imgui.Cond.FirstUseEver)
		imgui.SetNextWindowSize(imgui.ImVec2(190, 420), imgui.Cond.FirstUseEver)
		imgui.Begin(u8("Render"), render_menu, imgui.WindowFlags.NoResize + imgui.WindowFlags.NoCollapse + imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoScrollbar)
		imgui.BeginChild("##render23", imgui.ImVec2(180, 385), true, imgui.WindowFlags.NoScrollbar)

		if madd.ToggleButton("##rend", renderactive) then
			configData.render.renderactive = renderactive.v

			inicfg.save(configData, settings_file_path)
		end

		imgui.SameLine()

		if renderactive.v then
			imgui.TextColored(imgui.ImVec4(0, 143, 0, 1), u8("       "))
		else
			imgui.TextColored(imgui.ImVec4(255, 0, 0, 1), u8("        "))
		end

		if madd.ToggleButton("##linii", renderlines) then
			configData.render.renderlines = renderlines.v

			inicfg.save(configData, settings_file_path)
		end

		imgui.SameLine()

		if renderlines.v then
			imgui.TextColored(imgui.ImVec4(0, 143, 0, 1), u8("         ."))
		else
			imgui.TextColored(imgui.ImVec4(255, 0, 0, 1), u8("          ."))
		end

		imgui.Spacing()
		imgui.Spacing()
		imgui.Spacing()

		if imgui.Checkbox(u8("     "), oleni) then
			configData.render.oleni = oleni.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.Checkbox(u8("    "), mati) then
			configData.render.mati = mati.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.Checkbox(u8("       "), present) then
			configData.render.present = present.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.Checkbox(u8("    "), zakladki) then
			configData.render.zakladki = zakladki.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.Checkbox(u8("         "), drug) then
			configData.render.drug = drug.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.Checkbox(u8("      "), guns) then
			configData.render.guns = guns.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.Checkbox(u8("      "), semki) then
			configData.render.semki = semki.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.Checkbox(u8("        "), graffiti) then
			configData.render.graffiti = graffiti.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.Checkbox(u8("Лё "), len) then
			configData.render.len = len.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.Checkbox(u8("      "), xlopok) then
			configData.render.xlopok = xlopok.v

			inicfg.save(configData, settings_file_path)
		end

		imgui.Spacing()

		if imgui.Button(u8("       "), imgui.ImVec2(165, 27)) then
			render_menu.v = false
		end

		imgui.EndChild()
		imgui.End()
	end

	if DialogEditor.v then
		imgui.SetNextWindowPos(imgui.ImVec2(screenWidth / 2, screenHeight / 2), imgui.Cond.FirstUseEver, imgui.ImVec2(0.5, 0.5))
		imgui.SetNextWindowSize(imgui.ImVec2(500, 510), imgui.Cond.FirstUseEver)
		imgui.Begin(u8("Dialog Editor"), DialogEditor, imgui.WindowFlags.NoResize + imgui.WindowFlags.NoCollapse + imgui.WindowFlags.NoTitleBar)
		imgui.BeginChild("##dhefitor", imgui.ImVec2(490, 480), true, imgui.WindowFlags.NoScrollbar)

		if imgui.InputTextMultiline(u8(""), buf, imgui.ImVec2(475, 420)) then
			sampShowDialog(INFO[1], INFO[3], u8:decode(buf.v), INFO[4], INFO[5], INFO[2])
			sampSetDialogClientside(false)
		end

		imgui.Spacing()

		if imgui.Button(u8("       "), imgui.ImVec2(475, 40)) then
			DialogEditor.v = false
		end

		imgui.EndChild()
		imgui.End()
	end

	if faketime.v then
		imgui.SetNextWindowPos(imgui.ImVec2(screenWidth / 2, screenHeight / 2), imgui.Cond.FirstUseEver, imgui.ImVec2(0.5, 0.5))
		imgui.SetNextWindowSize(imgui.ImVec2(540, 258), imgui.Cond.FirstUseEver)
		imgui.Begin("FakeTime", faketime, imgui.WindowFlags.NoResize + imgui.WindowFlags.NoCollapse + imgui.WindowFlags.NoScrollbar + imgui.WindowFlags.NoTitleBar)
		imgui.BeginChild("##fktime", imgui.ImVec2(530, 253), true, imgui.WindowFlags.NoScrollbar)
		imgui.Text(u8("           :"))
		imgui.PushItemWidth(250)
		imgui.RadioButton("Arizona RP", NumButton, 1)
		imgui.RadioButton("Samp RP", NumButton, 2)

		if NumButton.v == 1 then
			imgui.InputText(u8("     (       30)"), DateText)
			imgui.InputText(u8("      (       May)"), MothText)
			imgui.InputText(u8("      (       12:58)"), TimeText)
			imgui.InputText(u8("                "), PlayedTime)
		end

		if NumButton.v == 2 then
			imgui.InputText(u8("     (       30)"), DateText)
			imgui.InputText(u8("      (       May)"), MothText)
			imgui.InputText(u8("      (       12:58)"), TimeText)
			imgui.InputText(u8("                 (       revolution)"), Samp_Server_Name)
		end

		imgui.NewLine()

		if imgui.Button(u8("                   "), imgui.ImVec2(140, 30)) then
			if NumButton.v == 1 then
				printStyledString("~y~" .. DateText.v .. "~y~ " .. MothText.v .. "~n~~w~" .. TimeText.v .. "~n~ ~g~ Played ~w~" .. PlayedTime.v .. " min.", 3300, 2)
			end

			if NumButton.v == 2 then
				printStyledString("~y~~h~" .. DateText.v .. " " .. MothText.v .. "~n~~g~~w~" .. TimeText.v .. "~n~~g~~h~Server " .. Samp_Server_Name.v .. "", 3300, 2)
			end

			faketime.v = false
			active_menu.v = false
		end

		imgui.SameLine(383)

		if imgui.Button(u8("       "), imgui.ImVec2(140, 30)) then
			faketime.v = false
		end

		imgui.EndChild()
		imgui.End()
	end

	if dgun.v then
		imgui.SetNextWindowPos(imgui.ImVec2(screenWidth / 1.26, screenHeight / 1.53), imgui.Cond.FirstUseEver, imgui.ImVec2(0.5, 0.5))
		imgui.SetNextWindowSize(imgui.ImVec2(200, 160), imgui.Cond.FirstUseEver)
		imgui.Begin("Give Weapon", dgun, imgui.WindowFlags.NoResize + imgui.WindowFlags.NoCollapse + imgui.WindowFlags.NoScrollbar + imgui.WindowFlags.AlwaysAutoResize + imgui.WindowFlags.NoTitleBar)
		imgui.BeginChild("##gvweapon", imgui.ImVec2(340, 150), true, imgui.WindowFlags.NoScrollbar)
		imgui.PushItemWidth(200)
		imgui.Combo(u8("##weapons"), weaponIndex, weaponNames)
		imgui.SameLine()

		if imgui.Button(u8("             ")) then
			giveGun(weaponIndex.v)
		end

		imgui.Spacing()
		imgui.PushItemWidth(50)

		if imgui.InputText(u8("                         "), dgunammo) then
			configData.config.dgunammo = dgunammo.v

			inicfg.save(configData, settings_file_path)
		end

		imgui.Spacing()

		if imgui.Button(u8("              ")) then
			removeWeaponFromChar(PLAYER_PED, weaponIndex.v)
		end

		imgui.SameLine()

		if imgui.Button(u8("                  ")) then
			for iter_7_4 = 1, 46 do
				removeWeaponFromChar(PLAYER_PED, iter_7_4)
			end
		end

		imgui.SameLine()

		if imgui.Button(u8("       ")) then
			dgun.v = false
		end

		imgui.EndChild()
		imgui.End()
	end

	if silentaim.v then
		imgui.SetNextWindowPos(imgui.ImVec2(screenWidth / 2, screenHeight / 2), imgui.Cond.FirstUseEver, imgui.ImVec2(0.5, 0.5))
		imgui.SetNextWindowSize(imgui.ImVec2(390, 250), imgui.Cond.FirstUseEver)
		imgui.Begin("Silent Aim", silentaim, imgui.WindowFlags.NoResize + imgui.WindowFlags.NoCollapse + imgui.WindowFlags.NoScrollbar + imgui.WindowFlags.NoTitleBar)
		imgui.BeginChild("##silent", imgui.ImVec2(380, 240), true, imgui.WindowFlags.NoScrollbar)

		if madd.ToggleButton("##aim", SilentOnOff) then
			configData.aim.SilentOnOff = SilentOnOff.v

			inicfg.save(configData, settings_file_path)
		end

		imgui.SameLine()
		imgui.Text(u8("      :"))
		imgui.SameLine()

		if SilentOnOff.v then
			imgui.TextColored(imgui.ImVec4(0, 143, 0, 1), u8("       "))
		else
			imgui.TextColored(imgui.ImVec4(255, 0, 0, 1), u8("        "))
		end

		if madd.ToggleButton("##texture", aimtexture) then
			configData.aim.aimtexture = aimtexture.v

			inicfg.save(configData, settings_file_path)
		end

		imgui.SameLine()
		imgui.Text(u8("                        "))

		if madd.ToggleButton("##e3", Show_Circle) then
			configData.aim.Show_Circle = Show_Circle.v

			inicfg.save(configData, settings_file_path)
		end

		imgui.SameLine()
		imgui.Text(u8("                        "))
		imgui.PushItemWidth(35)

		if imgui.InputText(u8("          /          [F10]"), aimkey) then
			configData.aim.aimkey = aimkey.v

			inicfg.save(configData, settings_file_path)
		end

		imgui.PushItemWidth(210)

		if imgui.SliderFloat(u8("             "), radiusaim, 0.1, 100, u8("%0.1f")) then
			configData.aim.radiusaim = radiusaim.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.SliderFloat(u8("               "), aimlimit, 1, 1000, u8("%1.0f")) then
			configData.aim.aimlimit = aimlimit.v

			inicfg.save(configData, settings_file_path)
		end

		if imgui.SliderFloat(u8("                      %"), aimpromax, 1, 100, u8("%1.0f")) then
			configData.aim.aimpromax = aimpromax.v

			inicfg.save(configData, settings_file_path)
		end

		imgui.NewLine()

		if imgui.Button(u8("       "), imgui.ImVec2(365, 30)) then
			silentaim.v = false
		end

		imgui.EndChild()
		imgui.End()
	end
end

function main()
	while not isSampAvailable() do
		wait(100)
	end

	jp = 0

	sampRegisterChatCommand(tostring(configData.settings.comandamenu), function()
		if doesFileExist("moonloader/lib/rkeys.lua") then
			active_menu.v = not active_menu.v
		else
			msg("                        ")
		end
	end)
	sampRegisterChatCommand("rnd", function()
		render_menu.v = not render_menu.v
	end)
	sampRegisterChatCommand("dedi", dialogeditor)
	sampRegisterChatCommand("jet", function()
		jp = jp + 5

		if jetpackfix.v and jp < 8 then
			sampSetSpecialAction(2)
		else
			sampSetSpecialAction(0)

			jp = 0
		end
	end)
	sampRegisterChatCommand("piss", function()
		sampSetSpecialAction(68)
	end)
	sampRegisterChatCommand("crashx", function()
		readMemory(0, 1)
	end)
	sampRegisterChatCommand("ztp", TeleportMetka)
	sampRegisterChatCommand("ztpc", TeleportCheckpoint)
	sampRegisterChatCommand("seat", seat)
	sampRegisterChatCommand("pseat", PseaTt)
	sampRegisterChatCommand("delplayers", delplayers)
	sampRegisterChatCommand("delcars", delcars)
	sampRegisterChatCommand("warpto", cmdWarp)
	sampRegisterChatCommand("name", nick)
	sampRegisterChatCommand("rec", rec)
	sampRegisterChatCommand("getskin", GetSkin)
	sampRegisterChatCommand("ftalk", talk)
	sampRegisterChatCommand("fbtalk", btalk)
	sampRegisterChatCommand("setmarker", function(params)
		local x, y, z = params:match("(.+), (.+), (.+)")

		setMarker(1, x, y, z, 1, -1)
	end)
	script.load(getWorkingDirectory() .. "/config/UltraFuck/Scripts/speed.lua")
	CheckUpdate()
	FileCheck()
	FPS()
	lua_thread.create(InputFun )
	lua_thread.create(esplineXX)
	lua_thread.create(RunSpeed)
	lua_thread.create(NITROO)
	lua_thread.create(FastMapM)
	lua_thread.create(ClickWP)
	lua_thread.create(camhackX)
	lua_thread.create(RenderItem)
	lua_thread.create(TracerBullet)
	lua_thread.create(Cruis)
	lua_thread.create(AutScroll)
	lua_thread.create(renderCarNames)

	pSpreadValue = mem.getfloat(9252452)

	local objectInfoAddress = sampGetBase() + 885672

	plate = ffiLib.cast("void(__thiscall*)(void*this, const char* text)", sampGetBase() + 728048)

	local pi = 3.14159
	local zero = 0

	if ShowCrossHair.v then
		showCrosshairInstantlyPatch(true)
	end

	if mapzoomfix.v and isOpcodesAvailable() then
		for iter_9_0 = 0, 6 do
			mem.setint8(5719354 + iter_9_0, 144, false)
		end
	end

	InputHelp = renderCreateFont(FontName, FontSize, FontFlag)

	while true do
		wait(0)

		imgui.Process = true

		if active_menu.v or render_menu.v or DialogEditor.v or faketime.v or dgun.v or silentaim.v then
			imgui.ShowCursor = true
		else
			imgui.ShowCursor = false
		end

		menuA1 = configData.hotkeys.Menu1_hotkey
		menuA2 = configData.hotkeys.Menu2_hotkey

		if isKeyDown(menuA1:gsub("%[", ""):gsub("%]", "")) and wasKeyPressed(menuA2:gsub("%[", ""):gsub("%]", "")) and not sampIsChatInputActive() and not isSampfuncsConsoleActive() and doesFileExist("moonloader/lib/rkeys.lua") then
			active_menu.v = not active_menu.v

			showCursor(true, true)
		end

		if isKeyJustPressed(configData.hotkeys.CarShot_hotkey:gsub("%[", ""):gsub("%]", "")) and isKeyCheckAvailable() and carshot.v and isCharInAnyCar(PLAYER_PED) then
			carshoty = not carshoty
		end

		if isKeyJustPressed(configData.hotkeys.GodMode_hotkey:gsub("%[", ""):gsub("%]", "")) and isKeyCheckAvailable() and GmNaX.v then
			GMnaX = not GMnaX
		end

		if isKeyJustPressed(configData.hotkeys.PlusC_hotkey:gsub("%[", ""):gsub("%]", "")) and isKeyCheckAvailable() and isKeyDown(VK_RBUTTON) and AvtoPlusC.v and not isCharInAnyCar(PLAYER_PED) then
			lua_thread.create(function()
				setGameKeyState(17, 255)
				wait(55)
				setGameKeyState(6, 0)
				sendKey(2)
				setGameKeyState(18, 255)
			end)
		end

		if isKeyJustPressed(configData.hotkeys.WallHack_hotkey:gsub("%[", ""):gsub("%]", "")) and isKeyCheckAvailable() and wallhack.v then
			wallhk = not wallhk

			if wallhk then
				nameTagOn()
				addOneOffSound(0, 0, 0, 1139)
				printString("WallHack ~g~ON", 500)
			else
				nameTagOff()
				addOneOffSound(0, 0, 0, 1139)
				printString("WallHack ~r~OFF", 500)
			end
		end

		if SummaTochka.v and doesFileExist("moonloader/config/UltraFuck/Scripts/money_separator.lua") then
			require("moonloader/config/UltraFuck/Scripts/money_separator")
		end

		if gmkolesa.v and isCharInAnyCar(PLAYER_PED) then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

			setCanBurstCarTires(currentCar, false)
		end

		if godcar.v and isCharInAnyCar(PLAYER_PED) then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

			setCarProofs(currentCar, true, true, true, true, true)
		end

		if noclouds.v then
			mem.setfloat(7431746, 100000, 0)
			mem.setfloat(7431765, 100000, 0)
		else
			mem.setfloat(7431746, 200, 0)
			mem.setfloat(7431765, 200, 0)
		end

		if nobike.v or nobikebez.v and isCharOnAnyBike(PLAYER_PED) and isKeyDown(87) or isKeyDown(16) then
			setCharCanBeKnockedOffBike(PLAYER_PED, true)
		else
			setCharCanBeKnockedOffBike(PLAYER_PED, false)
		end

		if isCharOnAnyBike(PLAYER_PED) and isCarInWater(storeCarCharIsInNoSave(PLAYER_PED)) then
			setCharCanBeKnockedOffBike(PLAYER_PED, false)
		end

		if musordl.v then
			local oldProtect = mem.unprotect(objectInfoAddress, 135)

			ffiLib.copy(ffiLib.cast("void*", objectInfoAddress), "[id: %d, type: %d subtype: %d Health: %.1f]", 135)
			mem.protect(objectInfoAddress, oldProtect)
		else
			local oldProtect = mem.unprotect(objectInfoAddress, 135)

			ffiLib.copy(ffiLib.cast("void*", objectInfoAddress), "[id: %d, type: %d subtype: %d Health: %.1f preloaded: %u]\nDistance: %.2fm\nPassengerSeats: %u\ncPos: %.3f,%.3f,%.3f\nsPos: %.3f,%.3f,%.3f", 135)
			mem.protect(objectInfoAddress, oldProtect)
		end

		if vodacar.v and isCharInAnyCar(PLAYER_PED) then
			mem.write(9867602, 1, 4)
		else
			mem.write(9867602, 0, 4)
		end

		if tankmode.v and isCharInAnyCar(PLAYER_PED) then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

			setCarHeavy(currentCar, true)
		elseif isCharInAnyCar(PLAYER_PED) then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

			setCarHeavy(currentCar, false)
		end

		if firetroll.v then
			if isKeyJustPressed(VK_O) and isKeyCheckAvailable() then
				troll = not troll
			end

			if troll then
				if not isCharInAnyCar(PLAYER_PED) then
					troll = false
				elseif isCharInAnyCar(PLAYER_PED) then
					local currentCar = storeCarCharIsInNoSave(PLAYER_PED)
					local clockInt, clockFrac = math.modf(localClock())

					if math.fmod(clockInt, 2) == 0 and clockFrac < 0.1 then
						setCarHealth(currentCar, 1000)
					else
						setCarHealth(currentCar, 1)
					end
				end
			end
		end

		if hydraulic.v and isCharInAnyCar(PLAYER_PED) then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

			isCarInAirProper(currentCar)
			setCarCollision(currentCar, true)
			setCarHydraulics(currentCar, true)

			if isCarInAirProper(currentCar) then
				setCarCollision(currentCar, true)
			end
		end

		if twiste.v and isKeyJustPressed(67) and isKeyCheckAvailable() then
			timer = 0
			rage = not rage
		end

		if rage then
			if not isCharInAnyCar(PLAYER_PED) then
				local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

				rage = false
			else
				timer = timer + 20

				if timer >= 360 then
					timer = 0
				end

				if isCharInAnyCar(PLAYER_PED) then
					local currentCar = storeCarCharIsInNoSave(PLAYER_PED)
					local speedX, speedY, speedZ = getCarSpeedVector(currentCar)
					local camX, camY, camZ = getActiveCameraCoordinates()
					local pointX, pointY, pointZ = getActiveCameraPointAt()
					local heading = getHeadingFromVector2d(pointX - camX, pointY - camY)

					applyForceToCar(currentCar, math.sin(-math.rad(timer)) / 2 - speedX / 50, math.cos(-math.rad(timer)) / 2 - speedY / 50, 0, 0, 0, 0)
					setCarRotationVelocity(currentCar, 0, 0, 20)
				end
			end
		end

		if perevorot.v and isKeyJustPressed(46) and isCharInAnyCar(PLAYER_PED) and isKeyCheckAvailable() then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)
			local offsetX, offsetY, offsetZ = getOffsetFromCarInWorldCoords(currentCar, 0, 0, 0)

			setCarCoordinates(currentCar, offsetX, offsetY, offsetZ)
		end

		if fastexitcar.v and isKeyDown(VK_U) and wasKeyPressed(VK_J) and isCharInAnyCar(PLAYER_PED) then
			local carX, carY, carZ = getCarCoordinates(storeCarCharIsInNoSave(PLAYER_PED))

			warpCharFromCarToCoord(PLAYER_PED, carX, carY, carZ)
		end

		if excar.v and isCharInAnyCar(PLAYER_PED) and isKeyCheckAvailable() then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

			if isCarUpsidedown(currentCar) then
				setCarHealth(currentCar, 1000)
			end
		end

		if jumpcar.v and isKeyJustPressed(VK_B) and isCharInAnyCar(PLAYER_PED) and isKeyCheckAvailable() then
			local speedX, speedY, speedZ = getCarSpeedVector(storeCarCharIsInNoSave(PLAYER_PED))

			if speedZ < 7 then
				applyForceToCar(storeCarCharIsInNoSave(PLAYER_PED), 0, 0, 0.2, 0, 0, 0)
			end
		end

		if jumpbmx.v then
			mem.setint8(9867617, 1)
		else
			mem.setint8(9867617, 0)
		end

		if clearmemx.v and mem.read(9325748, 4, true) > 419430400 then
			cleanStreamMemoryBuffer()
		end

		if triggerbot.v and isKeyDown(VK_RBUTTON) and not isCharDead(PLAYER_PED) then
			lua_thread.create(function()
				local memoryAddress = readMemory(11989944, 4, 0) + 1948

				if readMemory(memoryAddress, 4, 0) > 0 then
					local baseAddress = 12006488
					local targetAddress = baseAddress + 34

					writeMemory(targetAddress, 4, 255, 0)
					wait(100)

					local memoryAddress2 = readMemory(11989944, 4, 0) + 1948

					writeMemory(memoryAddress2, 4, 0, 0)
				end
			end)
		end

		if sprintfire.v and isButtonPressed(PLAYER_HANDLE, 16) and isButtonPressed(PLAYER_HANDLE, 6) and isPlayerPlaying(PLAYER_HANDLE) and isCharOnFoot(PLAYER_PED) and not isCharInAir(PLAYER_PED) then
			lua_thread.create(function()
				local currentWeapon = getCurrentCharWeapon(PLAYER_PED)
				local weaponSlot = getWeapontypeSlot(currentWeapon)

				if weaponSlot >= 2 and weaponSlot <= 8 then
					while isButtonPressed(PLAYER_HANDLE, 6) do
						wait(0)
						setGameKeyState(16, 0)
					end
				end
			end)
		end

		if heliblades.v and isCharInAnyHeli(PLAYER_PED) and isCarEngineOn(storeCarCharIsInNoSave(PLAYER_PED)) then
			lua_thread.create(function()
				wait(60)

				if isCharInAnyHeli(PLAYER_PED) then
					setHeliBladesFullSpeed(storeCarCharIsInNoSave(PLAYER_PED))
				end
			end)
		end

		if driftcar.v and isCharInAnyCar(PLAYER_PED) then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)
			local carSpeed = getCarSpeed(currentCar)

			isCarInAirProper(currentCar)
			setCarCollision(currentCar, true)

			if isKeyDown(VK_LSHIFT) and isVehicleOnAllWheels(currentCar) and doesVehicleExist(currentCar) and carSpeed > 5 then
				setCarCollision(currentCar, false)

				if isCarInAirProper(currentCar) then
					setCarCollision(currentCar, true)

					if isKeyDown(VK_A) then
						addToCarRotationVelocity(currentCar, 0, 0, 0.1)
					end

					if isKeyDown(VK_D) then
						addToCarRotationVelocity(currentCar, 0, 0, -0.1)
					end
				end
			end
		end

		if floodcompcar.v and isCharInAnyCar(PLAYER_PED) and not isCharOnAnyBike(PLAYER_PED) then
			lua_thread.create(function()
				local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

				for doorIndex = 0, 5 do
					fixCarDoor(currentCar, doorIndex)
				end

				for panelIndex = 0, 6 do
					fixCarPanel(currentCar, panelIndex)
				end

				wait(50)

				for doorIndex = 0, 5 do
					popCarDoor(currentCar, doorIndex, true)
				end

				for panelIndex = 0, 6 do
					popCarPanel(currentCar, panelIndex, true)
				end
			end)
		end

		if tramplin.v and isCharInAnyCar(PLAYER_PED) and isKeyJustPressed(75) and isKeyCheckAvailable() then
			lua_thread.create(function()
				local currentCar = storeCarCharIsInNoSave(PLAYER_PED)
				local carHeading = getCarHeading(currentCar)
				local offsetX, offsetY, offsetZ = getOffsetFromCarInWorldCoords(currentCar, 0, 14.5, -1.3)
				local rampObject = createObject(1634, offsetX, offsetY, offsetZ)
				local objectHeading = getObjectHeading(rampObject)

				setObjectHeading(rampObject, carHeading)
				wait(3500)
				deleteObject(rampObject)
			end)
		end

		if tormoza.v and isCharInAnyCar(PLAYER_PED) and isKeyJustPressed(74) and isKeyCheckAvailable() then
			lua_thread.create(function()
				repeat
					local currentCar = storeCarCharIsInNoSave(PLAYER_PED)
					local carSpeed = getCarSpeed(currentCar)

					setCarForwardSpeed(currentCar, carSpeed - 0.5)
					wait(0)
				until carSpeed > 0
			end)
		end

		if antiblockedplayer.v then
			for playerId = 0, sampGetMaxPlayerId(false) do
				if sampIsPlayerConnected(playerId) then
					local playerHandle, pedHandle = sampGetCharHandleBySampPlayerId(playerId)

					if playerHandle and doesCharExist(pedHandle) then
						local otherPlayerX, otherPlayerY, otherPlayerZ = getCharCoordinates(pedHandle)
						local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)

						if getDistanceBetweenCoords3d(otherPlayerX, otherPlayerY, otherPlayerZ, playerX, playerY, playerZ) < 0.4 then
							setCharCollision(pedHandle, false)
						end
					end
				end
			end
		end

		if fullskillgun.v then
			for statId = 70, 79 do
				registerIntStat(statId, 1000)
			end
		else
			for statId = 70, 79 do
				registerIntStat(statId, 0)
			end
		end

		if antifall.v and (isCharPlayingAnim(PLAYER_PED, "KO_SKID_BACK") or isCharPlayingAnim(PLAYER_PED, "FALL_COLLAPSE")) then
			clearCharTasksImmediately(PLAYER_PED)
		end

		if infinityfuel.v and isCharInAnyCar(PLAYER_PED) then
			setCarEngineOn(storeCarCharIsInNoSave(PLAYER_PED), true)
		end

		if collisionobjectped.v then
			local objectHandle, objectId = findAllRandomObjectsInSphere(pPlayerPosX, pPlayerPosY, pPlayerPosZ, 10, 1)

			if objectHandle then
				if objectId > 0 then
					setObjectCollision(objectId, false)
				else
					local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)
					local allObjectsHandle, allObjectsId = findAllRandomObjectsInSphere(playerX, playerY, playerZ, 100, 1)

					if allObjectsHandle then
						setObjectCollision(allObjectsId, true)
					end
				end
			end
		end

		if megajump.v then
			mem.setint8(9867628, 1)
		else
			mem.setint8(9867628, 0)
		end

		if nospread.v then
			mem.setfloat(9252452, 0)
		else
			mem.setfloat(9252452, pSpreadValue)
		end

		if suicideped.v then
			if isKeyDown(VK_Z) and wasKeyPressed(VK_1) and not isCharInAnyCar(PLAYER_PED) then
				setCharHealth(PLAYER_PED, 0)
			end

			if isKeyDown(VK_Z) and wasKeyPressed(VK_1) and isCharInAnyCar(PLAYER_PED) then
				explodeCar(storeCarCharIsInNoSave(PLAYER_PED))
			end
		end

		if oxygen.v and isCharInWater(PLAYER_PED) then
			mem.setint8(9867630, 1)
		else
			mem.setint8(9867630, 0)
		end

		if infinityrun.v then
			setPlayerNeverGetsTired(PLAYER_HANDLE, true)
		else
			setPlayerNeverGetsTired(PLAYER_HANDLE, false)
		end

		if nocamrestore.v then
			mem.write(5310892, 235, 1, true)
			mem.write(5310917, 235, 1, true)
			mem.write(5386662, 235, 1, true)
			mem.write(5386797, 235, 1, true)
			mem.write(5387194, 235, 1, true)
		else
			mem.write(5310892, 122, 1, true)
			mem.write(5310917, 122, 1, true)
			mem.write(5386662, 117, 1, true)
			mem.write(5386797, 117, 1, true)
			mem.write(5387194, 117, 1, true)
		end

		if noreload.v then
			local bitStream = raknetNewBitStream()

			raknetBitStreamWriteInt32(bitStream, getCurrentCharWeapon(PLAYER_PED))
			raknetBitStreamWriteInt32(bitStream, 0)
			raknetEmulRpcReceiveBitStream(22, bitStream)
			raknetDeleteBitStream(bitStream)
		end

		if HP160BAR.v then
			mem.setfloat(12030944, 910.4)
		else
			mem.setfloat(12030944, 569)
		end

		if antiwaitdeath.v and isCharDead(PLAYER_PED) then
			mem.fill(4467992, 144, 6)
		end

		if anticapt.v and getCharHealth(PLAYER_PED) < 20 then
			setCharHealth(PLAYER_PED, 0)
		end

		if nogears.v and isCharInAnyCar(PLAYER_PED) then
			header = getCarModel(storeCarCharIsInNoSave(PLAYER_PED))
			header = mem.getint32(header * 4 + 11120840, false)
			header = mem.getint16(header + 74, false)

			mem.setint8(header * 224 + 12761564 + 116, 1, false)
		end

		if driftfix.v and isCharInAnyCar(PLAYER_PED) then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

			if currentCar > 0 then
				setCarDrivingStyle(currentCar, 5)
			end
		end

		if chatfix.v and isKeyJustPressed(VK_T) and not sampIsDialogActive() and isKeyCheckAvailable() then
			sampSetChatInputEnabled(true)
		end

		if autoremovemarker.v then
			local hasBlip, blipX, blipY, blipZ = getTargetBlipCoordinates()

			if hasBlip then
				local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)

				if math.floor(getDistanceBetweenCoords3d(blipX, blipY, blipZ, playerX, playerY, playerZ)) < 20 then
					removeWaypoint()
				end
			end
		end

		if offradarinta.v and getActiveInterior() ~= 0 then
			displayRadar(false)
		end

		if noradio.v then
			mem.copy(5159328, mem.strptr(" \x04\x00"), 3, true)
		end

		if flipcar.v and isCharInAnyCar(PLAYER_PED) and isKeyDown(16) and not sampIsCursorActive() and isSampLoaded() and isCharInAnyCar(PLAYER_PED) and isCharInAnyCar(PLAYER_PED) then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

			setCarRotationVelocity(currentCar, -18, 0, 0)

			if isKeyDown(87) and toggle then
				setCarRotationVelocity(currentCar, 0, 0, 0)
			end
		end

		if fastwalk.v then
			local sprintAnims = {
				"SPRINT_CIVI",
				"SPRINT_PANIC",
				"SWAT_RUN",
				"WOMAN_RUNPANIC",
				"FATSPRINT"
			}

			for _, anim in pairs(sprintAnims) do
				setCharAnimSpeed(PLAYER_PED, anim, fastwalkslide.v)
				setPlayerNeverGetsTired(PLAYER_PED, 0)
			end
		end

		if fastdeagle.v then
			setCharAnimSpeed(PLAYER_PED, "PYTHON_CROUCHFIRE", fastdeagleslide.v)
			setCharAnimSpeed(PLAYER_PED, "PYTHON_FIRE", fastdeagleslide.v)
			setCharAnimSpeed(PLAYER_PED, "PYTHON_FIRE_POOR", fastdeagleslide.v)
		end

		if BlockDrugsAnim.v and (isCharPlayingAnim(PLAYER_PED, "CRCKIDLE4") or isCharPlayingAnim(PLAYER_PED, "CRCKIDLE2") or isCharPlayingAnim(PLAYER_PED, "CRCKDETH2")) then
			clearCharTasksImmediately(PLAYER_PED)
		end

		if infinityammo.v then
			mem.write(9867640, 1, 1, true)
		else
			mem.write(9867640, 0, 1, true)
		end

		if rapidfire.v then
			pGunsAnimations = {
				"PYTHON_CROUCHFIRE",
				"PYTHON_FIRE",
				"PYTHON_FIRE_POOR",
				"PYTHON_CROCUCHRELOAD",
				"RIFLE_CROUCHFIRE",
				"RIFLE_CROUCHLOAD",
				"RIFLE_FIRE",
				"RIFLE_FIRE_POOR",
				"RIFLE_LOAD",
				"SHOTGUN_CROUCHFIRE",
				"SHOTGUN_FIRE",
				"SHOTGUN_FIRE_POOR",
				"SILENCED_CROUCH_RELOAD",
				"SILENCED_CROUCH_FIRE",
				"SILENCED_FIRE",
				"SILENCED_RELOAD",
				"TEC_crouchfire",
				"TEC_crouchreload",
				"TEC_fire",
				"TEC_reload",
				"UZI_crouchfire",
				"UZI_crouchreload",
				"UZI_fire",
				"UZI_fire_poor",
				"UZI_reload",
				"idle_rocket",
				"Rocket_Fire",
				"run_rocket",
				"walk_rocket",
				"WALK_start_rocket",
				"WEAPON_sniper"
			}

			for iter_9_6, iter_9_7 in pairs(pGunsAnimations) do
				setCharAnimSpeed(PLAYER_PED, iter_9_7, rapidfireslide.v)
			end
		end

		if AntiDriveBy.v then
			setPlayerCanDoDriveBy(PLAYER_HANDLE, false)
		else
			setPlayerCanDoDriveBy(PLAYER_HANDLE, true)
		end

		if hphud.v and not HP160BAR.v and not sampIsScoreboardOpen() then
			if not sampTextdrawIsExists(500) and sampIsLocalPlayerSpawned() then
				sampTextdrawCreate(500, "_", 569, 66.9)
			end

			sampTextdrawSetLetterSizeAndColor(500, 0.29, 0.9, 4294967295)
			sampTextdrawSetPos(500, 569.2, 66.9)
			sampTextdrawSetStyle(500, 3)
			sampTextdrawSetAlign(500, 569)
			sampTextdrawSetOutlineColor(500, 1, 4278190080)
			sampTextdrawSetString(500, "" .. getCharHealth(PLAYER_PED))
		elseif not hphud.v and sampTextdrawIsExists(500) then
			sampTextdrawDelete(500)
		end

		if hphud.v and getCharArmour(PLAYER_PED) > 0 and not sampIsScoreboardOpen() then
			if not sampTextdrawIsExists(501) and sampIsLocalPlayerSpawned() then
				sampTextdrawCreate(501, "_", 569, 66.9)

				hpp = false
			end

			sampTextdrawSetLetterSizeAndColor(501, 0.29, 0.9, 4294967295)
			sampTextdrawSetPos(501, 569.2, 45)
			sampTextdrawSetStyle(501, 3)
			sampTextdrawSetAlign(501, 569)
			sampTextdrawSetOutlineColor(501, 1, 4278190080)
			sampTextdrawSetProportional(501, 2)
			sampTextdrawSetString(501, "" .. getCharArmour(PLAYER_PED))
		elseif not hphud.v and sampTextdrawIsExists(501) then
			sampTextdrawDelete(501)
		end

		if CollisionSkin.v then
			for iter_9_8, iter_9_9 in ipairs(getAllChars()) do
				if doesCharExist(iter_9_9) and iter_9_9 ~= PLAYER_PED then
					setCharCollision(iter_9_9, false)
				end
			end
		end

		if waterproofengide.v then
			mem.write(7127811, 6430602, 3, true)
			mem.write(6983877, 235, 1, true)
		end

		if ShadowBlade.v then
			local screenX, screenY = convertGameScreenCoordsToWindowScreenCoords(40, 430)

			renderDrawBox(screenX, screenY, 3, 3, 4294901760)
		end

		if DegreeCar.v and isKeyJustPressed(8) and isCharInAnyCar(PLAYER_PED) and isKeyCheckAvailable() then
			local speedX, speedY, speedZ = getCarSpeedVector(storeCarCharIsInNoSave(PLAYER_PED))

			applyForceToCar(storeCarCharIsInNoSave(PLAYER_PED), -speedX / 25, -speedY / 25, -speedZ / 25, 0, 0, 0)

			local qX, qY, qZ, qW = getVehicleQuaternion(storeCarCharIsInNoSave(PLAYER_PED))
			local matrix = {
				convertQuaternionToMatrix(qW, qX, qY, qZ)
			}

			matrix[1] = -matrix[1]
			matrix[2] = -matrix[2]
			matrix[4] = -matrix[4]
			matrix[5] = -matrix[5]
			matrix[7] = -matrix[7]
			matrix[8] = -matrix[8]

			local newQX, newQY, newQZ, newQW = convertMatrixToQuaternion(matrix[1], matrix[2], matrix[3], matrix[4], matrix[5], matrix[6], matrix[7], matrix[8], matrix[9])

			setVehicleQuaternion(storeCarCharIsInNoSave(PLAYER_PED), newQY, newQZ, newQW, newQX)
			setCarForwardSpeed(storeCarCharIsInNoSave(PLAYER_PED), 0)
		end

		if animspeed.v then
			all_anims = {
				"abseil",
				"arrestgun",
				"atm",
				"bike_elbowl",
				"bike_elbowr",
				"bike_fallr",
				"bike_fall_off",
				"bike_pickupl",
				"bike_pickupr",
				"bike_pullupl",
				"bike_pullupr",
				"bomber",
				"car_alignhi_lhs",
				"car_alignhi_rhs",
				"car_align_lhs",
				"car_align_rhs",
				"car_closedoorl_lhs",
				"car_closedoorl_rhs",
				"car_closedoor_lhs",
				"car_closedoor_rhs",
				"car_close_lhs",
				"car_close_rhs",
				"car_crawloutrhs",
				"car_dead_lhs",
				"car_dead_rhs",
				"car_doorlocked_lhs",
				"car_doorlocked_rhs",
				"car_fallout_lhs",
				"car_fallout_rhs",
				"car_getinl_lhs",
				"car_getinl_rhs",
				"car_getin_lhs",
				"car_getin_rhs",
				"car_getoutl_lhs",
				"car_getoutl_rhs",
				"car_getout_lhs",
				"car_getout_rhs",
				"car_hookertalk",
				"car_jackedlhs",
				"car_jackedrhs",
				"car_jumpin_lhs",
				"car_lb",
				"car_lb_pro",
				"car_lb_weak",
				"car_ljackedlhs",
				"car_ljackedrhs",
				"car_lshuffle_rhs",
				"car_lsit",
				"car_open_lhs",
				"car_open_rhs",
				"car_pulloutl_lhs",
				"car_pulloutl_rhs",
				"car_pullout_lhs",
				"car_pullout_rhs",
				"car_qjacked",
				"car_rolldoor",
				"car_rolldoorlo",
				"car_rollout_lhs",
				"car_rollout_rhs",
				"car_shuffle_rhs",
				"car_sit",
				"car_sitp",
				"car_sitplo",
				"car_sit_pro",
				"car_sit_weak",
				"car_tune_radio",
				"climb_idle",
				"climb_jump",
				"climb_jump2fall",
				"climb_jump_b",
				"climb_pull",
				"climb_stand",
				"climb_stand_finish",
				"cower",
				"crouch_roll_l",
				"crouch_roll_r",
				"dam_arml_frmbk",
				"dam_arml_frmft",
				"dam_arml_frmlt",
				"dam_armr_frmbk",
				"dam_armr_frmft",
				"dam_armr_frmrt",
				"dam_legl_frmbk",
				"dam_legl_frmft",
				"dam_legl_frmlt",
				"dam_legr_frmbk",
				"dam_legr_frmft",
				"dam_legr_frmrt",
				"dam_stomach_frmbk",
				"dam_stomach_frmft",
				"dam_stomach_frmlt",
				"dam_stomach_frmrt",
				"door_lhinge_o",
				"door_rhinge_o",
				"drivebyl_l",
				"drivebyl_r",
				"driveby_l",
				"driveby_r",
				"drive_boat",
				"drive_boat_back",
				"drive_boat_l",
				"drive_boat_r",
				"drive_l",
				"drive_lo_l",
				"drive_lo_r",
				"drive_l_pro",
				"drive_l_pro_slow",
				"drive_l_slow",
				"drive_l_weak",
				"drive_l_weak_slow",
				"drive_r",
				"drive_r_pro",
				"drive_r_pro_slow",
				"drive_r_slow",
				"drive_r_weak",
				"drive_r_weak_slow",
				"drive_truck",
				"drive_truck_back",
				"drive_truck_l",
				"drive_truck_r",
				"drown",
				"duck_cower",
				"endchat_01",
				"endchat_02",
				"endchat_03",
				"ev_dive",
				"ev_step",
				"facanger",
				"facgum",
				"facsurp",
				"facsurpm",
				"factalk",
				"facurios",
				"fall_back",
				"fall_collapse",
				"fall_fall",
				"fall_front",
				"fall_glide",
				"fall_land",
				"fall_skydive",
				"fight2idle",
				"fighta_1",
				"fighta_2",
				"fighta_3",
				"fighta_block",
				"fighta_g",
				"fighta_m",
				"fightidle",
				"fightshb",
				"fightshf",
				"fightsh_bwd",
				"fightsh_fwd",
				"fightsh_left",
				"fightsh_right",
				"flee_lkaround_01",
				"floor_hit",
				"floor_hit_f",
				"fucku",
				"gang_gunstand",
				"gas_cwr",
				"getup",
				"getup_front",
				"gum_eat",
				"guncrouchbwd",
				"guncrouchfwd",
				"gunmove_bwd",
				"gunmove_fwd",
				"gunmove_l",
				"gunmove_r",
				"gun_2_idle",
				"gun_butt",
				"gun_butt_crouch",
				"gun_stand",
				"handscower",
				"handsup",
				"hita_1",
				"hita_2",
				"hita_3",
				"hit_back",
				"hit_behind",
				"hit_front",
				"hit_gun_butt",
				"hit_l",
				"hit_r",
				"hit_walk",
				"hit_wall",
				"idlestance_fat",
				"idlestance_old",
				"idle_armed",
				"idle_chat",
				"idle_csaw",
				"idle_gang1",
				"idle_hbhb",
				"idle_rocket",
				"idle_stance",
				"idle_taxi",
				"idle_tired",
				"jetpack_idle",
				"jog_femalea",
				"jog_malea",
				"jump_glide",
				"jump_land",
				"jump_launch",
				"jump_launch_r",
				"kart_drive",
				"kart_l",
				"kart_lb",
				"kart_r",
				"kd_left",
				"kd_right",
				"ko_shot_face",
				"ko_shot_front",
				"ko_shot_stom",
				"ko_skid_back",
				"ko_skid_front",
				"ko_spin_l",
				"ko_spin_r",
				"pass_smoke_in_car",
				"phone_in",
				"phone_out",
				"phone_talk",
				"player_sneak",
				"player_sneak_walkstart",
				"roadcross",
				"roadcross_female",
				"roadcross_gang",
				"roadcross_old",
				"run_1armed",
				"run_armed",
				"run_civi",
				"run_csaw",
				"run_fat",
				"run_fatold",
				"run_gang1",
				"run_left",
				"run_old",
				"run_player",
				"run_right",
				"run_rocket",
				"run_stop",
				"run_stopr",
				"run_wuzi",
				"seat_down",
				"seat_idle",
				"seat_up",
				"shot_leftp",
				"shot_partial",
				"shot_partial_b",
				"shot_rightp",
				"shove_partial",
				"smoke_in_car",
				"sprint_civi",
				"sprint_panic",
				"sprint_wuzi",
				"swat_run",
				"swim_tread",
				"tap_hand",
				"tap_handp",
				"turn_180",
				"turn_l",
				"turn_r",
				"walk_armed",
				"walk_civi",
				"walk_csaw",
				"walk_doorpartial",
				"walk_drunk",
				"walk_fat",
				"walk_fatold",
				"walk_gang1",
				"walk_gang2",
				"walk_old",
				"walk_player",
				"walk_rocket",
				"walk_shuffle",
				"walk_start",
				"walk_start_armed",
				"walk_start_csaw",
				"walk_start_rocket",
				"walk_wuzi",
				"weapon_crouch",
				"woman_idlestance",
				"woman_run",
				"woman_runbusy",
				"woman_runfatold",
				"woman_runpanic",
				"woman_runsexy",
				"woman_walkbusy",
				"woman_walkfatold",
				"woman_walknorm",
				"woman_walkold",
				"woman_walkpro",
				"woman_walksexy",
				"woman_walkshop",
				"xpressscratch"
			}

			for iter_9_10, iter_9_11 in pairs(all_anims) do
				setCharAnimSpeed(PLAYER_PED, iter_9_11, animspeedslide.v)
			end
		end

		if prorisovkaDL.v then
			writeMemory(sampGetBase() + 866308, 4, 1342111744, 1)
		else
			writeMemory(sampGetBase() + 866308, 4, 1101004800, 1)
		end

		if carfpsup.v then
			writeMemory(5425646, 1, 1, true)
		else
			writeMemory(5425646, 1, 0, true)
		end

		if antidriverkill.v then
			lua_thread.create(function()
				if isCharInAnyCar(PLAYER_PED) and getCharHealth(PLAYER_PED) >= 1 then
					if isCharPlayingAnim(PLAYER_PED, "CAR_fallout_LHS") then
						local offsetX, offsetY, offsetZ = getOffsetFromCharInWorldCoords(PLAYER_PED, 0, 0, 2.5)

						warpCharFromCarToCoord(PLAYER_PED, offsetX, offsetY, offsetZ)
					elseif isCharPlayingAnim(PLAYER_PED, "CAR_rollout_LHS") then
						wait(1610)
						clearCharTasksImmediately(PLAYER_PED)
					end
				end
			end)
		end

		if kvadrat.v then
			local screenWidth, screenHeight = getScreenResolution()
			local boxSize = 0.04 * (screenWidth / (getCameraFov() * 0.017453))
			local boxX, boxY = convertGameScreenCoordsToWindowScreenCoords(339.1, 179.1)

			renderDrawBoxWithBorder(boxX - boxSize / 2, boxY - boxSize / 2, boxSize, boxSize, nil, 1, 4278255360)
		end

		if NoAnimMoney.v then
			mem.setuint8(5701879, 184, true)
			mem.copy(5701883, mem.strptr("   \x00\x00\x00"), 6, true)
			mem.setuint8(5701891, 235, true)
		end

		if ChangeRenderAmmo.v then
			mem.setuint8(5805175, 80, true)
			mem.setuint8(5805176, 81, true)
		end

		if SensFixFixed.v then
			axisx = readMemory(11987996, 4, false)
			axisy = readMemory(11987992, 4, false)

			if axisx ~= axisy then
				writeMemory(11987992, 4, axisx, false)
			end
		end

		if settime.v and stime.v ~= nil and stime.v >= 0 and stime.v <= 23 then
			setTimeOfDay(stime.v, 0)
		end

		if setweather.v and sweather.v ~= nil and sweather.v > -0 and sweather.v < 45 then
			forceWeatherNow(sweather.v)
		end

		if godmode.v or GMnaX and GmNaX.v then
			if GMnaX and GmNaX.v then
				renderFontDrawText(fontHUD, "GM ON", 49, 285, 4278255360, 2415919104)
			end

			setCharProofs(PLAYER_PED, true, true, true, true, true)
			writeMemory(9867629, 1, 1, true)
			writeMemory(12046054, 1, 1, true)
			makePlayerFireProof(PLAYER_HANDLE, true)

			local charPointer = getCharPointer(PLAYER_PED) + 66

			writeMemory(charPointer, 1, 204, false)
		else
			setCharProofs(PLAYER_PED, false, false, false, false, false)
			writeMemory(9867629, 1, 0, true)
			writeMemory(12046054, 1, 0, true)
			makePlayerFireProof(PLAYER_HANDLE, false)

			local charPointer = getCharPointer(PLAYER_PED) + 66

			writeMemory(charPointer, 1, 0, false)
		end

		if fastconnect.v then
			writeMemory(sampGetBase() + 2964549, 2, 0, true)
			writeMemory(sampGetBase() + 2964549, 4, 0, 1)
		end

		if idTexdraw.v then
			local textDraws = sampGetAllTextDraws()

			for _, textDrawId in pairs(textDraws) do
				local posX, posY = sampTextdrawGetPos(textDrawId)
				local screenX, screenY = convertGameScreenCoordsToWindowScreenCoords(posX, posY)

				renderFontDrawText(font2, tostring(textDrawId), tonumber(screenX), tonumber(screenY), 3623878655)
			end
		end

		if idPickup.v then
			for pickupId = 1, 4096 do
				local pickupHandle = sampGetPickupHandleBySampId(pickupId)
				local pickupPoolPtr = sampGetPickupPoolPtr()
				local pickupPtr = pickupId * 20 + 61444 + pickupPoolPtr
				local pickupX, pickupY, pickupZ = getPickupCoordinates(pickupHandle)

				if isPointOnScreen(pickupX, pickupY, pickupZ, 0) then
					local screenX, screenY = convert3DCoordsToScreen(pickupX, pickupY, pickupZ)

					renderFontDrawText(fontRender, string.format("Pickup:{FF0000} %d {FFBEBEBE}", pickupId), screenX, screenY, 4290690750)
				end
			end
		end

		if doorcar.v then
			for _, vehicle in pairs(getAllVehicles()) do
				local vehX, vehY, vehZ = getCarCoordinates(vehicle)
				local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)
				local vehId, _ = sampGetVehicleIdByCarHandle(vehicle)
				local doorStatus = getCarDoorLockStatus(vehicle)
				local screenX, screenY = convert3DCoordsToScreen(vehX, vehY, vehZ)
				local statusText = ""

				if doorStatus == 0 then
					statusText = "{00FF00}[OPEN]"
				elseif doorStatus == 2 then
					statusText = "{FF0000}[CLOSED]"
				end

				local distance = getDistanceBetweenCoords3d(playerX, playerY, playerZ, vehX, vehY, vehZ)

				if isPointOnScreen(vehX, vehY, vehZ, 0) and distance < 30 then
					renderFontDrawText(fontHUD, statusText, screenX, screenY, -255878787)
				end
			end
		end

		if arzfastgun.v then
			if arzfastguncheck == true then
				sampRegisterChatCommand("de", function(params)
					getguninvent("de", params)
				end)
				sampRegisterChatCommand("m4", function(params)
					getguninvent("m4", params)
				end)
				sampRegisterChatCommand("sh", function(params)
					getguninvent("sh", params)
				end)
				sampRegisterChatCommand("rf", function(params)
					getguninvent("rf", params)
				end)
				sampRegisterChatCommand("mp5", function(params)
					getguninvent("mp5", params)
				end)
				sampRegisterChatCommand("uzi", function(params)
					getguninvent("uzi", params)
				end)

				arzfastguncheck = false
			end
		else
			sampUnregisterChatCommand("de")
			sampUnregisterChatCommand("m4")
			sampUnregisterChatCommand("sh")
			sampUnregisterChatCommand("rf")
			sampUnregisterChatCommand("mp5")
			sampUnregisterChatCommand("uzi")

			arzfastguncheck = true
		end

		if antiafk.v then
			mem.setuint8(7634870, 1)
			mem.setuint8(7635034, 1)
			mem.fill(7623723, 144, 8)
			mem.fill(5499528, 144, 6)
		else
			mem.setuint8(7634870, 0)
			mem.setuint8(7635034, 0)
			mem.hex2bin("5051FF1500838500", 7623723, 8)
			mem.hex2bin("0F847B010000", 5499528, 6)
		end

		if fisheye.v then
			if isCurrentCharWeapon(PLAYER_PED, 34) and isKeyDown(2) then
				if not locked then
					cameraSetLerpFov(70, 70, 1000, 1)

					locked = true
				end
			else
				cameraSetLerpFov(101, 101, 1000, 1)

				locked = false
			end
		end

		if sbivx.v and isKeyJustPressed(VK_X) and isKeyCheckAvailable() and not sampIsDialogActive() then
			if isCharInAnyCar(PLAYER_PED) then
				freezeCarPosition(storeCarCharIsInNoSave(PLAYER_PED), false)
			else
				setPlayerControl(PLAYER_HANDLE, true)
				freezeCharPosition(PLAYER_PED, false)
				clearCharTasksImmediately(PLAYER_PED)
			end
		end

		if jetpackfix.v and isPlayerUsingJetpack(PLAYER_HANDLE) then
			mem.setfloat(8796548, 0.05, true)
		else
			mem.setfloat(8796548, 0.008, true)
		end

		if carshoty and isCharInAnyCar(playerPed) and carshot.v then
			local currentCar = storeCarCharIsInNoSave(PLAYER_PED)

			setCarProofs(currentCar, true, true, true, true, true)
			renderFontDrawText(fontHUD, "Carshot ON", 49, 305, 4278255360, 2415919104)

			local camX, camY, camZ = getActiveCameraCoordinates()
			local pointX, pointY, pointZ = getActiveCameraPointAt()

			setCarHeading(storeCarCharIsInNoSave(playerPed), getHeadingFromVector2d(pointX - camX, pointY - camY))

			if isKeyDown(VK_W) then
				setCarForwardSpeed(storeCarCharIsInNoSave(playerPed), 119.76047904191617)
			elseif isKeyDown(VK_S) then
				setCarForwardSpeed(storeCarCharIsInNoSave(playerPed), 0)
			end
		end

		bs = raknetNewBitStream()

		if airbrake.v and isKeyJustPressed(VK_RSHIFT) and isKeyCheckAvailable() then
			airbreakz = not airbreakz

			local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)

			airBrkCoords = {
				playerX,
				playerY,
				playerZ,
				0,
				0,
				getCharHeading(PLAYER_PED)
			}
		end

		if airbreakz and airbrake.v then
			renderFontDrawText(fontHUD, "AirBrake ON", 49, 285, 4278255360, 2415919104)

			if isCharInAnyCar(PLAYER_PED) then
				heading = getCarHeading(storeCarCharIsInNoSave(PLAYER_PED))
			else
				heading = getCharHeading(PLAYER_PED)
			end

			local camX, camY, camZ = getActiveCameraCoordinates()
			local pointX, pointY, pointZ = getActiveCameraPointAt()
			local heading = getHeadingFromVector2d(pointX - camX, pointY - camY)

			if isCharInAnyCar(PLAYER_PED) then
				difference = 0.79
			else
				difference = 1
			end

			setCharCoordinates(PLAYER_PED, airBrkCoords[1], airBrkCoords[2], airBrkCoords[3] - difference)

			if isKeyDown(VK_W) and not sampIsChatInputActive() then
				airBrkCoords[1] = airBrkCoords[1] + airspeed.v * math.sin(-math.rad(heading))
				airBrkCoords[2] = airBrkCoords[2] + airspeed.v * math.cos(-math.rad(heading))

				if not isCharInAnyCar(PLAYER_PED) then
					setCharHeading(PLAYER_PED, heading)
				else
					setCarHeading(storeCarCharIsInNoSave(PLAYER_PED), heading)
				end
			elseif isKeyDown(VK_S) and not sampIsChatInputActive() then
				airBrkCoords[1] = airBrkCoords[1] - airspeed.v * math.sin(-math.rad(heading))
				airBrkCoords[2] = airBrkCoords[2] - airspeed.v * math.cos(-math.rad(heading))
			end

			if isKeyDown(VK_A) and not sampIsChatInputActive() then
				airBrkCoords[1] = airBrkCoords[1] - airspeed.v * math.sin(-math.rad(heading - 90))
				airBrkCoords[2] = airBrkCoords[2] - airspeed.v * math.cos(-math.rad(heading - 90))
			elseif isKeyDown(VK_D) and not sampIsChatInputActive() then
				airBrkCoords[1] = airBrkCoords[1] - airspeed.v * math.sin(-math.rad(heading + 90))
				airBrkCoords[2] = airBrkCoords[2] - airspeed.v * math.cos(-math.rad(heading + 90))
			end

			if isKeyDown(VK_UP) and not sampIsChatInputActive() then
				airBrkCoords[3] = airBrkCoords[3] + airspeed.v / 2
			end

			if isKeyDown(VK_DOWN) and not sampIsChatInputActive() and airBrkCoords[3] > -95 then
				airBrkCoords[3] = airBrkCoords[3] - airspeed.v / 2
			end

			if isKeyDown(VK_SPACE) and not sampIsChatInputActive() then
				airBrkCoords[3] = airBrkCoords[3] + airspeed.v / 2
			end

			if isKeyDown(VK_LSHIFT) and not sampIsChatInputActive() and airBrkCoords[3] > -95 then
				airBrkCoords[3] = airBrkCoords[3] - airspeed.v / 2
			end
		end

		if flyCar.v and not isFlyCarActive and isKeyDown(VK_1) and isKeyJustPressed(VK_2) and isCharInAnyCar(PLAYER_PED) and not sampIsChatInputActive() and not sampIsDialogActive() then
			printStringNow("FlyCar ~g~ON", 1200)

			isFlyCarActive = not isFlyCarActive
			flyCarSyncData = {}
		elseif isFlyCarActive and isKeyJustPressed(VK_3) then
			printStringNow("FlyCar ~r~OFF", 1200)

			isFlyCarActive = not isFlyCarActive
			flyCarSyncData = {}
		end

		if flyCar.v and isFlyCarActive and isCharInAnyCar(PLAYER_PED) then
			local currentCar = getCarCharIsUsing(PLAYER_PED)

			if getDriverOfCar(currentCar) == -1 then
				pcall(sampForcePassengerSyncSeatId, flyCarSyncData[1], flyCarSyncData[2])
				pcall(sampForceUnoccupiedSyncSeatId, flyCarSyncData[1], flyCarSyncData[2])
			else
				pcall(sampForceVehicleSync, flyCarSyncData[1])
			end

			local carSpeed = getCarSpeed(currentCar)

			setCarHeavy(currentCar, false)
			setCarProofs(currentCar, true, true, true, true, true)

			local leftX, leftY, rightX, rightY = getPositionOfAnalogueSticks(0)
			local rotZ = leftX / -64
			local rotX = leftY / 64

			setCarRotationVelocity(currentCar, rotX, 0, rotZ)

			if isKeyDown(VK_W) then
				if carSpeed <= 150 then
					flyCarSpeed = flyCarSpeed + 0.4
				end
			elseif isKeyDown(VK_S) then
				if flyCarSpeed >= 0 then
					flyCarSpeed = flyCarSpeed - 0.3
				else
					flyCarSpeed = 0
				end
			end

			if isKeyDown(VK_S) and isKeyDown(VK_SPACE) then
				flyCarSpeed = 0

				setCarRotationVelocity(currentCar, 0, 0, 0, 0)
				setCarRoll(currentCar, 0)
			end

			setCarForwardSpeed(currentCar, flyCarSpeed)
		elseif not isCharInAnyCar(PLAYER_PED) and isFlyCarActive then
			printStringNow("FlyCar ~r~OFF", 1200)

			isFlyCarActive = not isFlyCarActive
			flyCarSyncData = {}
		end

		if wasKeyPressed(aimkey.v) and not sampIsChatInputActive() and not sampIsDialogActive() then
			SilentOnOff.v = not SilentOnOff.v
			configData.aim.SilentOnOff = SilentOnOff.v

			inicfg.save(configData, savee)
			printStringNow(SilentOnOff.v and "Silent Aim ~g~ON" or "Silent Aim ~r~OFF", 500)
		end

		if SilentOnOff.v and Show_Circle.v and isKeyDown(2) and isCharOnFoot(1) and getDamage(getCurrentCharWeapon(1)) then
			local radius = getpx()
			local step = radius / 10000
			local centerX = screenWidth / 2
			local centerY = screenHeight / 2

			for angle = 0, 6.28, step do
				if angle > pi * 1.875 or angle < pi * 0.125 or angle > pi * 0.875 and angle < pi * 1.125 or angle > pi * 0.375 and angle < pi * 0.625 or angle > pi * 1.375 and angle < pi * 1.625 then
					renderDrawBox(centerX + math.cos(angle) * radius, centerY + math.sin(angle) * radius, 3, 3, 1426096127)
				end
			end
		end

		function sampEvents.onSendDialogResponse(dialogId, button, listboxId, inputText)
			if nodialogrestore.v then
				dialogResponseCache[dialogId] = {
					listboxId,
					inputText
				}
			end
		end

		function sampEvents.onShowDialog(dialogId, style, title, button1, button2, text)
			buf.v = u8(text)

			if skipzz.v and text:find("                      ") then
				return false
			end

			if autopass.v and dialogId == 2 and not text:find("               !") then
				sampSendDialogResponse(dialogId, 1, _, configData.settings.loginakk)

				return false
			elseif text:find("               !") and autopass.v then
				msg("                                    .                     .")
			end

			if pinbankvvod.v and dialogId == 991 then
				sampSendDialogResponse(dialogId, 1, _, configData.settings.pinbank)
			end

			if skiprep.v and dialogId == 1333 or skiprep.v and dialogId == 1332 then
				return false
			end

			if arzfastgun.v and findedgun and gname ~= "nothing" and dialogId == 3011 then
				sampSendDialogResponse(3011, 1, 0, ammoclip)
				sampSendClickTextdraw(2110)
				sampSendClickTextdraw(2109)

				gname = "nothing"

				return false
			end

			currentDialogId = dialogId

			if idDialog.v then
				title = "[" .. dialogId .. "] " .. title

				return {
					dialogId,
					style,
					title,
					button1,
					button2,
					text
				}
			end
		end

		if fps.v then
			local screenWidth, screenHeight = getScreenResolution()

			if framerate ~= nil then
				renderFontDrawText(fontHUD, "" .. tostring(framerate), screenWidth / 70.5, screenHeight / 1.04, 4278255360)
			end
		end

		if walksky.v then
			if isKeyJustPressed(VK_F4) then
				skywalk = not skywalk
			end

			if skywalk and walksky.v then
				requestModel(19372)
				loadAllModelsNow()

				if skywalkObject ~= nil then
					deleteObject(skywalkObject)
				end

				if wasKeyPressed(187) and isKeyCheckAvailable() then
					local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)

					setCharCoordinatesDontResetAnim(PLAYER_PED, playerX, playerY, playerZ + 5)
				end

				if wasKeyPressed(189) and isKeyCheckAvailable() then
					local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)

					setCharCoordinatesDontResetAnim(PLAYER_PED, playerX, playerY, playerZ - 5)
				end

				local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)

				skywalkObject = createObject(19372, playerX, playerY, playerZ - 2.8362)

				setObjectQuaternion(skywalkObject, 1.5, 0, 0.7, 0)
			end

			if false then
				-- block empty
			end

			if not skywalk and skywalkObject ~= nil then
				deleteObject(skywalkObject)
			end
		end

		if nodialogrestore.v and currentDialogId ~= 0 and dialogResponseCache[currentDialogId] then
			local cachedResponse = dialogResponseCache[currentDialogId]

			if cachedResponse[1] and not dialogRestoreFlag then
				sampSetCurrentDialogListItem(cachedResponse[1])
			end

			if cachedResponse[2] then
				sampSetCurrentDialogEditboxText(cachedResponse[2])
			end

			dialogRestoreFlag = 0
		end

		if arzautovzlom.v then
			lua_thread.create(function()
				text = sampTextdrawGetString(2052)

				if text == "PRESS ~r~~k~~SNEAK_ABOUT~" then
					wait(100)
					setGameKeyState(21, 256)
				end

				if text == "PRESS ~r~~k~~PED_JUMPING~" then
					wait(100)
					setGameKeyState(14, 256)
				end
			end)
		end

		if isCharInCar(PLAYER_PED, CreateVeh) then
			local syncData = samp_create_sync_data("player", true)
			local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)

			syncData.position = {
				x = playerX,
				y = playerY,
				z = playerZ - 5
			}
			syncData.moveSpeed.x = 0.3
			syncData.moveSpeed.y = 0
			syncData.moveSpeed.z = -1

			syncData.send()
		else
			deleteCar(CreateVeh)
		end
	end
end

function sampEvents.onSetPlayerDrunk(drunkLevel)
	if antilomka.v then
		return {
			1
		}
	end
end

function sampEvents.onShowTextDraw(textdrawId, textdrawData)
	if gname ~= "nothing" then
		if not findedgun then
			if textdrawData.modelId == tableguns[gname] then
				findedgun = true

				sampSendClickTextdraw(textdrawId)
			end
		elseif textdrawId == 2302 then
			sampSendClickTextdraw(textdrawId)
		end
	end
end

function sampEvents.onDisplayGameText(style, time, text)
	if sectomindemorgan.v and style == 3 and time == 1000 and text:find("~n~~n~~n~~n~~n~~n~~n~~n~~n~~n~~g~Jailed %d+ Sec%.") then
		local minutes, fractional = math.modf(tonumber(text:match("Jailed (%d+)")) / 60)

		return {
			style,
			time,
			string.format("~n~~n~~n~~n~~n~~n~~n~~n~~n~~n~~g~Jailed %s Sec = %s Min.", text:match("Jailed (%d+)"), minutes)
		}
	end

	if auto_zapravka.v then
		if text == "~w~This type of fuel ~r~ is not suitable~w~~n~ for your vehicles!" then
			sampSendClickTextdraw(18)
		end

		if text == "~w~" then
			sampSendClickTextdraw(2106)
			sampSendClickTextdraw(32)
		end
	end
end

function sampEvents.onCreateObject(objectId, objectData)
	if antibarrier.v and objectData.modelId == 968 or antibarrier.v and objectData.modelId == 966 then
		return false
	end
end

function onWindowMessage(msg, wParam, lParam)
	if ZapretAltEnter.v and msg == 261 and wParam == 13 then
		consumeWindowMessage(true, true)
	end

	if (msg == 256 or msg == 257) and wParam == 27 and active_menu.v and not isPauseMenuActive() then
		consumeWindowMessage(true, false)

		if msg == 257 then
			active_menu.v = false
		end
	end
end

function sampEvents.onSendClientJoin(version, mod, nickname, clientChallengeResponse, authKey, clientVer, connCookie)
	if TagFix.v and nickname:find("%[.+%]") then
		nickname = nickname:gsub("%[.+%]", "", 1)
	end

	if arzmobile.v then
		clientVer = "arizona-mobile"
	end

	if arzLauncher.v then
		clientVer = "Arizona PC"
	end

	return {
		version,
		mod,
		nickname,
		clientChallengeResponse,
		authKey,
		clientVer,
		connCookie
	}
end

local text3DLabels = {}

function sampEvents.onCreate3DText(id, color, text)
		table.insert(text3DLabels, id)

	if Fama_Opis_OFF.v then
		return false
	end

	if false then
		-- block empty
	end
end

function sampEvents.onRemove3DTextLabel(id)
	table.remove(text3DLabels, id)
end

function removeAll3dText()
	lua_thread.create(function()
		for iter_42_0 = 1, #text3DLabels do
			sampDestroy3dText(text3DLabels[iter_42_0])
		end
	end)
end

function sampEvents.onSendGiveDamage(playerId, damage, weapon, bodypart, healthLoss)
	if kolokol.v and doesFileExist("moonloader/config/UltraFuck/kolokol.mp3") then
		local audioStream = loadAudioStream("moonloader/config/UltraFuck/kolokol.mp3")

		setAudioStreamState(audioStream, 1)
	end

	if maxdamage.v and weapon == 25 then
		return {
			playerId,
			48,
			weapon,
			bodypart,
			healthLoss
		}
	end
end

function onReceiveRpc(rpcId, bitStream)
	if noanim.v and rpcId == 86 then
		return false
	end

	if nodialog.v and rpcId == 61 then
		return false
	end

	if antiogranichitel.v and rpcId == 91 and isCharInAnyCar(PLAYER_PED) then
		return false
	end
end

function sampEvents.onRemovePlayerFromVehicle()
	if antieject.v then
		return false
	end
end

function sampEvents.onPlayerStreamIn(playerId, team, model, posX, posY, posZ, color, health)
	if antimask.v then
		local r, g, b, a = explode_rgba(color)

		if a >= 0 and a <= 4 then
			return {
				playerId,
				team,
				model,
				posX,
				posY,
				posZ,
				join_rgba(r, g, b, 170),
				health
			}
		end
	end
end

function sampEvents.onSetPlayerColor(playerId, color)
	if antimask.v then
		local r, g, b, a = explode_rgba(color)

		if a >= 0 and a <= 4 then
			setPlayerColor(playerId, join_rgba(r, g, b, 170))

			return false
		end
	end
end

function explode_rgba(color)
	local r = bit.band(bit.rshift(color, 24), 255)
	local g = bit.band(bit.rshift(color, 16), 255)
	local b = bit.band(bit.rshift(color, 8), 255)
	local a = bit.band(color, 255)

	return r, g, b, a
end

function join_rgba(r, g, b, a)
	local result = a
	local temp1 = bit.bor(result, bit.lshift(b, 8))
	local temp2 = bit.bor(temp1, bit.lshift(g, 16))

	return (bit.bor(temp2, bit.lshift(r, 24)))
end

function setPlayerColor(playerId, color)
	local bitStream = raknetNewBitStream()

	raknetBitStreamWriteInt16(bitStream, playerId)
	raknetBitStreamWriteInt32(bitStream, color)
	raknetEmulRpcReceiveBitStream(72, bitStream)
	raknetDeleteBitStream(bitStream)

	return false
end

local isVehicleDamageReductionEnabled = true
local previousVehicleHealth = 1000

function sampEvents.onSendVehicleSync(vehicleSyncData)
	if isCharInAnyCar(PLAYER_PED) and airbreakz and airbrake.v then
		local moveSpeed = vehicleSyncData.moveSpeed

		actualSpeed = math.sqrt(moveSpeed.x^2 + moveSpeed.y^2 + moveSpeed.z^2) * 140
		moveSpeed.x = 0.35714285714285715
		moveSpeed.y = 0
		moveSpeed.z = 0
		vehicleSyncData.position.z = -10
	end

	if ReducedDamageVeh.v then
		local vehicleHealth = vehicleSyncData.vehicleHealth

		if vehicleHealth < previousVehicleHealth and isCharInAnyCar(PLAYER_PED) then
			local adjustedHealth = vehicleHealth + (previousVehicleHealth - vehicleHealth) * 0.5

			setCarHealth(storeCarCharIsInNoSave(1), adjustedHealth)

			vehicleSyncData.vehicleHealth = adjustedHealth
		end

		previousVehicleHealth = vehicleHealth
	end

	if flyCar.v and isFlyCarActive then
		flyCarSyncData = {
			vehicleSyncData.vehicleId
		}

		local vehicleId, vehicleHandle = sampGetCarHandleBySampVehicleId(vehicleSyncData.vehicleId)
		local heading = getCarHeading(vehicleHandle)

		vehicleSyncData.moveSpeed = getMoveSpeed(heading, 1.25)

		return vehicleSyncData
	end
end

function sampEvents.onSendPassengerSync(arg_52_0)
	if flyCar.v and isFlyCarActive then
		flyCarSyncData = {
			arg_52_0.vehicleId,
			arg_52_0.seatId
		}
	end
end

function sampEvents.onSendUnoccupiedSync(unoccupiedSyncData)
	if flyCar.v and isFlyCarActive then
		local vehicleId, vehicleHandle = sampGetCarHandleBySampVehicleId(unoccupiedSyncData.vehicleId)
		local heading = getCarHeading(vehicleHandle)

		unoccupiedSyncData.moveSpeed = getMoveSpeed(heading, 0.2)

		return unoccupiedSyncData
	end
end

function getMoveSpeed(arg_54_0, arg_54_1)
	moveSpeed = {
		z = 0.25,
		x = math.sin(-math.rad(arg_54_0)) * arg_54_1,
		y = math.cos(-math.rad(arg_54_0)) * arg_54_1
	}

	return moveSpeed
end

function math.round(value, decimals)
	local multiplier = 10^(decimals or 0)

	return math.floor(value * multiplier + 0.5) / multiplier
end

function sampEvents.onSendPlayerSync(playerSyncData)
	if airbreakz and airbrake.v then
		local moveSpeed = playerSyncData.moveSpeed

		actualSpeed = math.sqrt(moveSpeed.x^2 + moveSpeed.y^2 + moveSpeed.z^2) * 140
		playerSyncData.specialAction = 3
		playerSyncData.animationId = 1130
		playerSyncData.animationFlags = 32772
		playerSyncData.moveSpeed.x = 0.03571428571428571
		playerSyncData.moveSpeed.y = 0
		playerSyncData.moveSpeed.z = -0.1
	end

	if antistun.v and playerSyncData.animationId == 1084 then
		playerSyncData.animationFlags = 32772
		playerSyncData.animationId = 1189
	end

	if antibh.v and playerSyncData.keysData == 40 then
		playerSyncData.keysData = 32
	end

	if AntiDropObjets.v then
		playerSyncData.keysData = 0
	end

	if ShadowBlade.v then
		playerSyncData.surfingVehicleId = 2001
	end

	if jetpackfix.v and jp > 1 and jp < 8 then
		playerSyncData.specialAction = 0
		playerSyncData.moveSpeed = {
			z = -0.89,
			x = 0.89,
			y = 0.89
		}
	end

	if walksky.v and skywalk then
		playerSyncData.moveSpeed.z = -1
	end

	if SurfOnVehicle.v then
		playerSyncData.surfingVehicleId = 0
	end
end

function sampEvents.onSetPlayerSpecialAction()
	if AntiDropObjets.v then
		return false
	end
end

function sampEvents.onSendVehicleDamaged(arg_58_0, arg_58_1, arg_58_2, arg_58_3, arg_58_4)
	if anticarskill.v then
		return false
	end
end

function cleanStreamMemoryBuffer()
	local buffer1 = callFunction(5489920, 2, 2, true, true)
	local buffer2 = callFunction(5490704, 1, 1, true)
	local buffer3 = callFunction(4247424, 0, 0)
	local buffer4 = callFunction(4231328, 0, 0)
	local buffer5 = callFunction(5904560, 0, 0)
	local buffer6 = callFunction(7370608, 0, 0)
	local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)

	requestCollision(playerX, playerY)
	loadScene(playerX, playerY, playerZ)
end

function ClearChat()
	mem.fill(sampGetChatInfoPtr() + 306, 0, 25200)
	mem.write(sampGetChatInfoPtr() + 306, 25562, 4, 0)
	mem.write(sampGetChatInfoPtr() + 25562, 1, 1)
end

function CloseConnect()
	raknetEmulPacketReceiveBitStream(PACKET_DISCONNECTION_NOTIFICATION, raknetNewBitStream())
	raknetDeleteBitStream(raknetNewBitStream())
end

function nick(arg_62_0)
	if arg_62_0:find("_") then
		sampSetLocalPlayerName(arg_62_0)
		printStringNow("NickName - ~r~[~w~" .. arg_62_0 .. "~r~]", 1600)

		if sampIsDialogActive() then
			sampCloseCurrentDialogWithButton(0)
		end

		sampSetGamestate(GAMESTATE_DISCONNECTED)
		sampDisconnectWithReason(0)
		sampSetGamestate(GAMESTATE_WAIT_CONNECT)
	else
		printStringNow("Incorrect ~r~[~w~Nick_Name~r~]", 1600)
	end
end

function rec(arg_63_0)
	if tonumber(arg_63_0) then
		lua_thread.create(function()
			if sampIsDialogActive() then
				sampCloseCurrentDialogWithButton(0)
			end

			printStringNow("Reconnect in ~r~" .. arg_63_0 .. "  ~w~sec.", 1600)

			if sampGetGamestate() ~= GAMESTATE_RESTARTING then
				sampSetGamestate(GAMESTATE_DISCONNECTED)
				sampDisconnectWithReason(0)
			end

			wait(arg_63_0 * 1000)
			sampSetGamestate(GAMESTATE_WAIT_CONNECT)
		end)
	else
		printStringNow("Wrong ~r~[~w~value~r~]", 1600)
	end
end

function TeleportCheckpoint()
	local playerX, playerY, playerZ = getCharCoordinates(PLAYER_PED)
	local found, markerX, markerY, markerZ = SearchMarker(playerX, playerY, playerZ)

	if not found then
		return msgError("                  !")
	end

	setCharCoordinates(PLAYER_PED, markerX, markerY, markerZ)
end

function TeleportMetka()
	if getTargetBlipCoordinatesFixed() then
		local found, blipX, blipY, blipZ = getTargetBlipCoordinatesFixed()

		setCharCoordinates(PLAYER_PED, blipX, blipY, blipZ)
	else
		msgError("                !")
	end
end

function getTargetBlipCoordinatesFixed()
	local found1, x1, y1, z1 = getTargetBlipCoordinates()

	if not found1 then
		return false
	end

	requestCollision(x1, y1)
	loadScene(x1, y1, z1)

	local found2, x2, y2, z2 = getTargetBlipCoordinates()

	return found2, x2, y2, z2
end

function SearchMarker(playerX, playerY, playerZ)
	local markerX = 0
	local markerY = 0
	local markerZ = 0
	local found = false

	for i = 0, 31 do
		local distance = 0
		local address = 13103464 + i * 56
		local x = representIntAsFloat(readMemory(address + 0, 4, false))
		local y = representIntAsFloat(readMemory(address + 4, 4, false))
		local z = representIntAsFloat(readMemory(address + 8, 4, false))

		if x ~= 0 or y ~= 0 or z ~= 0 then
			local dist = getDistanceBetweenCoords3d(playerX, playerY, playerZ, x, y, z)

			if dist < 50 then
				markerX = x
				markerY = y
				markerZ = z
				found = true
			end
		end
	end

	return found, markerX, markerY, markerZ
end

function enableDialog(arg_69_0)
	mem.setint32(sampGetDialogInfoPtr() + 40, arg_69_0 and 1 or 0, true)
	sampToggleCursor(arg_69_0)
end

function Smert()
	if not isCharInAnyCar(PLAYER_PED) then
		setCharHealth(PLAYER_PED, 0)
	elseif isCharInAnyCar(PLAYER_PED) then
		explodeCar(storeCarCharIsInNoSave(PLAYER_PED))
	end
end

function getguninvent(arg_71_0, arg_71_1)
	if tonumber(arg_71_1) then
		gname, ammoclip, findedgun = arg_71_0, arg_71_1, false

		sampSendChat("/invent")
	else
		msg("                        !")
	end
end

function talk(arg_72_0)
	local var_72_0, var_72_1 = arg_72_0:match("(%d+) (.+)")

	if tonumber(var_72_0) and tonumber(var_72_0) <= 999 then
		lua_thread.create(function()
			local var_73_0 = raknetNewBitStream()

			raknetBitStreamWriteInt16(var_73_0, var_72_0)
			raknetBitStreamWriteInt32(var_73_0, -1)
			raknetBitStreamWriteFloat(var_73_0, 15)
			raknetBitStreamWriteInt32(var_73_0, 2000)
			raknetBitStreamWriteInt8(var_73_0, var_72_1:len())
			raknetBitStreamWriteString(var_73_0, var_72_1)
			raknetEmulRpcReceiveBitStream(59, var_73_0)
			raknetDeleteBitStream(var_73_0)
			sampAddChatMessage(sampGetPlayerNickname(var_72_0) .. "[" .. var_72_0 .. "]        :{B7AFAF} " .. var_72_1, 16777215)

			local var_73_1, var_73_2 = sampGetCharHandleBySampPlayerId(var_72_0)

			taskPlayAnim(var_73_2, "IDLE_CHAT", "PED", 4, false, false, true, true, 20000)

			if var_72_1:len() * 150 > 3000 then
				local var_73_3 = 3000
			end

			taskPlayAnim(var_73_2, "crry_prtial", "CARRY", 4, false, false, false, false, -1)
		end)
	else
		msgError("        /talk [ID] [Text]")
	end
end

function btalk(arg_74_0)
	local var_74_0, var_74_1 = arg_74_0:match("(%d+) (.+)")

	if tonumber(var_74_0) and tonumber(var_74_0) <= 999 then
		sampAddChatMessage("(( " .. sampGetPlayerNickname(var_74_0) .. "[" .. var_74_0 .. "]: {B7AFAF}" .. var_74_1 .. "{FFFFFF} ))", 16777215)
	else
		msgError("        /btalk [ID] [Text]")
	end
end

function setMarker(arg_75_0, arg_75_1, arg_75_2, arg_75_3, arg_75_4, arg_75_5)
	deleteCheckpoint(marker)
	removeBlip(checkpoint)

	checkpoint = addBlipForCoord(arg_75_1, arg_75_2, arg_75_3)
	marker = createCheckpoint(arg_75_0, arg_75_1, arg_75_2, arg_75_3, 1, 1, 1, arg_75_4)

	changeBlipColour(checkpoint, arg_75_5)
	lua_thread.create(function()
		repeat
			wait(0)

			local var_76_0, var_76_1, var_76_2 = getCharCoordinates(PLAYER_PED)
		until getDistanceBetweenCoords3d(arg_75_1, arg_75_2, arg_75_3, var_76_0, var_76_1, var_76_2) < arg_75_4 or not doesBlipExist(checkpoint)

		deleteCheckpoint(marker)
		removeBlip(checkpoint)
		addOneOffSound(0, 0, 0, 1149)
	end)
end

function GetSkin(arg_77_0)
	local var_77_0, var_77_1 = sampGetCharHandleBySampPlayerId(arg_77_0)

	if var_77_0 and isCharOnScreen(var_77_1) then
		msg("            " .. sampGetPlayerNickname(arg_77_0) .. " - [" .. getCharModel(var_77_1) .. "]")
	else
		msg("                         !")
	end
end

function seat(arg_78_0)
	lua_thread.create(function()
		if seatcar.v then
			if not arg_78_0:match("%d+") then
				printStringNow("~R~Error ~w~Invalid ~r~ID", 2000)
			else
				local var_79_0, var_79_1 = sampGetCarHandleBySampVehicleId(tonumber(arg_78_0))

				if var_79_0 then
					local var_79_2, var_79_3, var_79_4 = getCarCoordinates(var_79_1)

					setCharCoordinates(PLAYER_PED, var_79_2, var_79_3, var_79_4)
					sampSendEnterVehicle(tonumber(arg_78_0), true)
					wait(1000)
					warpCharIntoCar(PLAYER_PED, var_79_1)
					restoreCameraJumpcut()
				else
					printStringNow("~r~Veh not in your stream", 2000)
				end
			end
		end
	end)
end

function PseaTt(arg_80_0)
	if not isCharInAnyCar(PLAYER_PED) and tonumber(arg_80_0) and Pseatcar.v then
		SeatBool, SeatHand = sampGetCarHandleBySampVehicleId(arg_80_0)

		if SeatBool then
			lua_thread.create(function()
				nop(true, true)
				sampSendEnterVehicle(arg_80_0, false)
				wait(1000)
				warpCharIntoCarAsPassenger(1, SeatHand, 1)
				nop(false, false)
			end)
		end
	end
end

function nop(arg_82_0, arg_82_1)
	if arg_82_0 == true then
		SwitchPlayerSync = true
	else
		SwitchPlayerSync = false
	end

	if arg_82_1 == true then
		SwitchVehicleSync = true
	else
		SwitchVehicleSync = false
	end
end

function ScriptReload()
	showCursor(false, false)
	thisScript():reload()
end

function ScriptUnload()
	showCursor(false, false)
	thisScript():unload()
end

function delcars()
	for iter_85_0, iter_85_1 in ipairs(getAllVehicles()) do
		deleteCar(iter_85_1)
	end
end

function delplayers()
	for iter_86_0, iter_86_1 in ipairs(getAllChars()) do
		if doesCharExist(iter_86_1) then
			local var_86_0, var_86_1 = sampGetPlayerIdByCharHandle(iter_86_1)

			if var_86_1 ~= myid then
				deletePlayer(var_86_1)
			end
		end
	end
end

function deletePlayer(arg_87_0)
	local var_87_0 = raknetNewBitStream()

	raknetBitStreamWriteInt16(var_87_0, arg_87_0)
	raknetEmulRpcReceiveBitStream(163, var_87_0)
	raknetDeleteBitStream(var_87_0)
end

function FPS()
	lua_thread.create(function()
		wait(400)

		framerate = math.floor(mem.getfloat(12045136, true))

		return true
	end)
end

function renderCarNames()
	while true do
		wait(0)

		if show_car_name.v then
			for iter_90_0 = 0, 2000 do
				local var_90_0, var_90_1 = sampGetCarHandleBySampVehicleId(iter_90_0)

				if var_90_0 and isCarOnScreen(var_90_1) and not isCharSittingInCar(PLAYER_PED, var_90_1) then
					proccessInfo(var_90_1)
				end
			end
		end
	end
end

local vehicleNamesList = {
	{
		"Landstalker",
		"Bravura",
		"Buffalo",
		"Linerunner",
		"Perrenial",
		"Sentinel",
		"Dumper",
		"Firetruck",
		"Trashmaster",
		"Stretch",
		"Manana",
		"Infernus",
		"Voodoo",
		"Pony",
		"Mule",
		"Cheetah",
		"Ambulance",
		"Leviathan",
		"Moonbeam",
		"Esperanto",
		"Taxi",
		"Washington",
		"Bobcat",
		"Whoopee",
		"BF Injection",
		"Hunter",
		"Premier",
		"Enforcer",
		"Securicar",
		"Banshee",
		"Predator",
		"Bus",
		"Rhino",
		"Barracks",
		"Hotknife",
		"Article Trailer",
		"Previon",
		"Coach",
		"Cabbie",
		"Stallion",
		"Rumpo",
		"RC Bandit",
		"Romero",
		"Packer",
		"Monster",
		"Admiral",
		"Squalo",
		"Seasparrow",
		"Pizzaboy",
		"Tram",
		"Trailer #2",
		"Turismo",
		"Speeder",
		"Reefer",
		"Tropic",
		"Flatbed",
		"Yankee",
		"Caddy",
		"Solair",
		"Berkley's RC Van",
		"Skimmer",
		"PCJ-600",
		"Faggio",
		"Freeway",
		"RC Baron",
		"RC Raider",
		"Glendale",
		"Oceanic",
		"Sanchez",
		"Sparrow",
		"Patriot",
		"Quad",
		"Coastguard",
		"Dinghy",
		"Hermes",
		"Sabre",
		"Rustler",
		"ZR-350",
		"Walton",
		"Regina",
		"Comet",
		"BMX",
		"Burrito",
		"Camper",
		"Marquis",
		"Baggage",
		"Dozer",
		"Maverick",
		"NewsChopper",
		"Rancher",
		"FBI Rancher",
		"Virgo",
		"Greenwood",
		"Jetmax",
		"Hotring",
		"Sandking",
		"Blista Compact",
		"Police Maverick",
		"Boxville #1",
		"Benson",
		"Mesa",
		"RC Goblin",
		"Hotring Racer A",
		"Hotring Racer B",
		"Bloodring Banger",
		"Rancher Lure",
		"SuperGT",
		"Elegant",
		"Journey",
		"Bike",
		"Mountain Bike",
		"Beagle",
		"Cropduster",
		"Stunt",
		"Tanker",
		"Roadtrain",
		"Nebula",
		"Majestic",
		"Buccaneer",
		"Shamal",
		"Hydra",
		"FCR-900",
		"NRG-500",
		"HPV1000",
		"Cement Truck",
		"Tow Truck",
		"Fortune",
		"Cadrona",
		"FBI Truck",
		"Willard",
		"Forklift",
		"Tractor",
		"Combine",
		"Feltzer",
		"Remington",
		"Slamvan",
		"Blade",
		"Freight",
		"Streak",
		"Vortex",
		"Vincent",
		"Bullet",
		"Clover",
		"Sadler",
		"Firetruck",
		"Hustler",
		"Intruder",
		"Primo",
		"Cargobob",
		"Tampa",
		"Sunrise",
		"Merit",
		"Utility",
		"Nevada",
		"Yosemite",
		"Windsor",
		"Monster A",
		"Monster B",
		"Uranus",
		"Jester",
		"Sultan",
		"Stratum",
		"Elegy",
		"Raindance",
		"RC Tiger",
		"Flash",
		"Tahoma",
		"Savanna",
		"Bandito",
		"Freight Flat Trailer",
		"Streak Trailer",
		"Kart",
		"Mower",
		"Dune",
		"Sweeper",
		"Broadway",
		"Tornado",
		"AT-400",
		"DFT-30",
		"Huntley",
		"Stafford",
		"BF-400",
		"News Van",
		"Tug",
		" Petrol Trailer",
		"Emperor",
		"Wayfarer",
		"Euros",
		"Hotdog",
		"Club",
		"FreightBox",
		"Trailer",
		"Andromada",
		"Dodo",
		"RC Cam",
		"Launch",
		"LS:PD Cruiser",
		"SF:PD Cruiser",
		"LV:PD Cruiser",
		"Police Ranger",
		"Picador",
		"S.W.A.T",
		"Alpha",
		"Phoenix",
		"Glendale Shit",
		"Sadler Shit",
		"Luggage A",
		"Luggage B",
		"Stairs",
		"Boxville #2",
		"Tiller",
		"Utility Trailer"
	}
}

for iter_0_0 = 1, #var_0_36 do
	for iter_0_1, iter_0_2 in pairs(var_0_36[iter_0_0]) do
		var_0_0[iter_0_0][iter_0_1 + 399] = var_0_36[iter_0_0][iter_0_1]
	end

	var_0_36[iter_0_0] = {}
end

function proccessInfo(arg_91_0)
	local var_91_0, var_91_1, var_91_2 = getCharCoordinates(PLAYER_PED)
	local var_91_3, var_91_4, var_91_5 = getCarCoordinates(arg_91_0)

	if getDistanceBetweenCoords3d(var_91_0, var_91_1, var_91_2, var_91_3, var_91_4, var_91_5) < 70 then
		local var_91_6
		local var_91_7 = getCarModel(arg_91_0)

		if show_car_name.v then
			var_91_6 = var_0_0[1][var_91_7]
		end

		local var_91_8, var_91_9 = convert3DCoordsToScreen(var_91_3, var_91_4, var_91_5)

		renderFontDrawText(fontHUD, var_91_6, var_91_8 - 30, var_91_9 + 5, 4294967295)
	end
end

function RunSpeed()
	while true do
		wait(0)

		bike = {
			[481] = true,
			[509] = true,
			[510] = true
		}
		moto = {
			[448] = true,
			[463] = true,
			[462] = true,
			[523] = true,
			[581] = true,
			[586] = true,
			[468] = true,
			[471] = true,
			[522] = true,
			[521] = true,
			[461] = true
		}

		if AutoRunSpeed.v and isKeyCheckAvailable() then
			if isCharOnFoot(PLAYER_PED) and isKeyDown(VK_1) then
				setGameKeyState(16, 256)
				wait(10)
				setGameKeyState(16, 0)
			end

			if isCharInWater(PLAYER_PED) and isKeyDown(VK_1) then
				setGameKeyState(16, 256)
				wait(10)
				setGameKeyState(16, 0)
			end

			if isCharOnAnyBike(PLAYER_PED) and isKeyDown(VK_LSHIFT) then
				if bike[getCarModel(storeCarCharIsInNoSave(PLAYER_PED))] then
					setGameKeyState(16, 255)
					wait(10)
					setGameKeyState(16, 0)
				elseif moto[getCarModel(storeCarCharIsInNoSave(PLAYER_PED))] then
					setGameKeyState(1, -128)
					wait(10)
					setGameKeyState(1, 0)
				end
			end
		end
	end
end

function isKeyCheckAvailable()
	return not sampIsChatInputActive() and not sampIsDialogActive() and not isSampfuncsConsoleActive() and not sampIsScoreboardOpen()
end

function nameTagOn()
	sSp = sampGetServerSettingsPtr()

	mem.setfloat(sSp + 39, 1200)
	mem.setint8(sSp + 47, 0)
	mem.setint8(sSp + 56, 1)
end

function nameTagOff()
	sSp = sampGetServerSettingsPtr()

	mem.setfloat(sSp + 39, 25.5)
	mem.setint8(sSp + 47, 1)
	mem.setint8(sSp + 56, 1)
end

function giveGun(arg_96_0)
	local var_96_0 = getWeapontypeModel(arg_96_0)

	requestModel(var_96_0)
	loadAllModelsNow()
	giveWeaponToChar(PLAYER_PED, arg_96_0, dgunammo.v)
end

function showCrosshairInstantlyPatch(arg_97_0)
	if arg_97_0 then
		if not patch_showCrosshairInstantly then
			patch_showCrosshairInstantly = mem.read(5824985, 1, true)
		end

		mem.write(5824985, 235, 1, true)
	elseif patch_showCrosshairInstantly ~= nil then
		mem.write(5824985, patch_showCrosshairInstantly, 1, true)

		patch_showCrosshairInstantly = nil
	end
end

function esplineXX()
	while true do
		wait(0)

		for iter_98_0 = 0, sampGetMaxPlayerId(true) do
			if sampIsPlayerConnected(iter_98_0) then
				local var_98_0, var_98_1 = sampGetCharHandleBySampPlayerId(iter_98_0)

				if var_98_0 and isCharOnScreen(var_98_1) then
					local var_98_2 = {
						GetBodyPartCoordinates(3, PLAYER_PED)
					}
					local var_98_3 = {
						GetBodyPartCoordinates(3, var_98_1)
					}

					if isLineOfSightClear(var_98_2[1], var_98_2[2], var_98_2[3], var_98_3[1], var_98_3[2], var_98_3[3], true, true, false, true, true) then
						color = 4278255360
					else
						color = 4294901760
					end

					if espline.v then
						local var_98_4 = {
							convert3DCoordsToScreen(GetBodyPartCoordinates(3, PLAYER_PED))
						}
						local var_98_5 = {
							convert3DCoordsToScreen(GetBodyPartCoordinates(3, var_98_1))
						}

						renderDrawLine(var_98_4[1], var_98_4[2], var_98_5[1], var_98_5[2], 1, color)
					end

					if espbones.v then
						local var_98_6 = {
							3,
							4,
							5,
							51,
							52,
							41,
							42,
							31,
							32,
							33,
							21,
							22,
							23,
							2
						}

						for iter_98_1 = 1, #var_98_6 do
							pos1 = {
								GetBodyPartCoordinates(var_98_6[iter_98_1], var_98_1)
							}
							pos2 = {
								GetBodyPartCoordinates(var_98_6[iter_98_1] + 1, var_98_1)
							}
							pos1Screen = {
								convert3DCoordsToScreen(pos1[1], pos1[2], pos1[3])
							}
							pos2Screen = {
								convert3DCoordsToScreen(pos2[1], pos2[2], pos2[3])
							}

							renderDrawLine(pos1Screen[1], pos1Screen[2], pos2Screen[1], pos2Screen[2], 1, color)
						end
					end

					if espbox.v then
						local var_98_7 = {
							GetBodyPartCoordinates(8, var_98_1)
						}
						local var_98_8 = {
							GetBodyPartCoordinates(44, var_98_1)
						}
						local var_98_9 = {
							x = var_98_7[1] - 0.5,
							y = var_98_7[2],
							z = var_98_7[3] + 0.35
						}
						local var_98_10 = {
							x = var_98_7[1] + 0.5,
							y = var_98_7[2],
							z = var_98_7[3] - 0.35
						}
						local var_98_11 = {
							x = var_98_8[1] + 0.5,
							y = var_98_8[2],
							z = var_98_8[3] - 0.35
						}
						local var_98_12 = {
							convert3DCoordsToScreen(var_98_9.x, var_98_9.y, var_98_9.z)
						}
						local var_98_13 = {
							convert3DCoordsToScreen(var_98_10.x, var_98_10.y, var_98_9.z)
						}
						local var_98_14 = {
							convert3DCoordsToScreen(var_98_9.x, var_98_11.y, var_98_11.z)
						}
						local var_98_15 = {
							convert3DCoordsToScreen(var_98_10.x, var_98_11.y, var_98_11.z)
						}

						renderDrawLine(var_98_12[1], var_98_12[2], var_98_13[1], var_98_13[2], 1, color)
						renderDrawLine(var_98_14[1], var_98_14[2], var_98_15[1], var_98_15[2], 1, color)
						renderDrawLine(var_98_12[1], var_98_12[2], var_98_14[1], var_98_14[2], 1, color)
						renderDrawLine(var_98_13[1], var_98_13[2], var_98_15[1], var_98_15[2], 1, color)
					end
				end
			end
		end
	end
end

function GetBodyPartCoordinates(arg_99_0, arg_99_1)
	if doesCharExist(arg_99_1) then
		local var_99_0 = getCharPointer(arg_99_1)
		local var_99_1 = ffiLib.new("float[3]")

		var_0_28(ffiLib.cast("void*", var_99_0), var_99_1, arg_99_0, true)

		return var_99_1[0], var_99_1[1], var_99_1[2]
	end
end

function sendKey(arg_100_0)
	local var_100_0, var_100_1 = sampGetPlayerIdByCharHandle(PLAYER_PED)
	local var_100_2 = allocateMemory(68)

	sampStorePlayerOnfootData(var_100_1, var_100_2)
	setStructElement(var_100_2, 4, 2, arg_100_0, false)
	sampSendOnfootData(var_100_2)
	freeMemory(var_100_2)
end

function sampEvents.onResetPlayerWeapons()
	if godmode.v or GmNaX.v and GMnaX then
		return false
	end
end

function sampEvents.onSetCameraBehind()
	if godmode.v or GmNaX.v and GMnaX then
		return false
	end
end

function sampEvents.onTogglePlayerControllable()
	if godmode.v or GmNaX.v and GMnaX then
		return false
	end
end

function sampEvents.onSetPlayerHealth()
	if godmode.v or GmNaX.v and GMnaX then
		return false
	end
end

local tracerBulletData = {
	maxLines = 15,
	lastId = 0
}

for iter_0_3 = 1, tracerBulletData.maxLines do
	tracerBulletData[iter_0_3] = {
		tType = 0,
		time = 0,
		enable = false,
		o = {
			x,
			y,
			z
		},
		t = {
			x,
			y,
			z
		}
	}
end

function sampEvents.onBulletSync(arg_105_0, arg_105_1)
	if tracer.v then
		tracerBulletData.pid = arg_105_0

		if arg_105_1.target.x == -1 or arg_105_1.target.y == -1 or arg_105_1.target.z == -1 then
			return true
		end

		tracerBulletData.lastId = tracerBulletData.lastId + 1

		if tracerBulletData.lastId < 1 or tracerBulletData.lastId > tracerBulletData.maxLines then
			tracerBulletData.lastId = 1
		end

		local var_105_0 = tracerBulletData.lastId

		tracerBulletData[var_105_0].enable = true
		tracerBulletData[var_105_0].tType = arg_105_1.targetType
		tracerBulletData[var_105_0].time = os.time() + 15
		tracerBulletData[var_105_0].o.x, tracerBulletData[var_105_0].o.y, tracerBulletData[var_105_0].o.z = arg_105_1.origin.x, arg_105_1.origin.y, arg_105_1.origin.z
		tracerBulletData[var_105_0].t.x, tracerBulletData[var_105_0].t.y, tracerBulletData[var_105_0].t.z = arg_105_1.target.x, arg_105_1.target.y, arg_105_1.target.z
	end

	if godmode.v or GmNaX.v and GMnaX then
		return false
	end
end

function TracerBullet()
	while true do
		wait(0)

		local var_106_0 = os.time()

		if tracer.v then
			for iter_106_0 = 1, tracerBulletData.maxLines do
				if tracerBulletData[iter_106_0].enable == true and var_106_0 <= tracerBulletData[iter_106_0].time then
					local var_106_1, var_106_2, var_106_3 = calcScreenCoors(tracerBulletData[iter_106_0].o.x, tracerBulletData[iter_106_0].o.y, tracerBulletData[iter_106_0].o.z)
					local var_106_4, var_106_5, var_106_6 = calcScreenCoors(tracerBulletData[iter_106_0].t.x, tracerBulletData[iter_106_0].t.y, tracerBulletData[iter_106_0].t.z)
					local var_106_7 = sampGetPlayerColor(tracerBulletData.pid)
					local var_106_8, var_106_9, var_106_10, var_106_11 = explode_argb(var_106_7)
					local var_106_12 = join_argb(255, var_106_9, var_106_10, var_106_11)

					if var_106_3 > 1 and var_106_6 > 1 then
						renderDrawLine(var_106_1, var_106_2, var_106_4, var_106_5, 1, var_106_12)
						renderDrawPolygon(var_106_4, var_106_5 - 1, 3, 3, 4, 10, var_106_12)
					end
				end
			end
		end
	end
end

function join_argb(arg_107_0, arg_107_1, arg_107_2, arg_107_3)
	local var_107_0 = arg_107_3
	local var_107_1 = bit.bor(var_107_0, bit.lshift(arg_107_2, 8))
	local var_107_2 = bit.bor(var_107_1, bit.lshift(arg_107_1, 16))

	return (bit.bor(var_107_2, bit.lshift(arg_107_0, 24)))
end

function explode_argb(arg_108_0)
	local var_108_0 = bit.band(bit.rshift(arg_108_0, 24), 255)
	local var_108_1 = bit.band(bit.rshift(arg_108_0, 16), 255)
	local var_108_2 = bit.band(bit.rshift(arg_108_0, 8), 255)
	local var_108_3 = bit.band(arg_108_0, 255)

	return var_108_0, var_108_1, var_108_2, var_108_3
end

function calcScreenCoors(arg_109_0, arg_109_1, arg_109_2)
	local var_109_0 = 11991596
	local var_109_1 = mem.getfloat(var_109_0 + 0)
	local var_109_2 = mem.getfloat(var_109_0 + 4)
	local var_109_3 = mem.getfloat(var_109_0 + 8)
	local var_109_4 = mem.getfloat(var_109_0 + 16)
	local var_109_5 = mem.getfloat(var_109_0 + 20)
	local var_109_6 = mem.getfloat(var_109_0 + 24)
	local var_109_7 = mem.getfloat(var_109_0 + 32)
	local var_109_8 = mem.getfloat(var_109_0 + 36)
	local var_109_9 = mem.getfloat(var_109_0 + 40)
	local var_109_10 = mem.getfloat(var_109_0 + 48)
	local var_109_11 = mem.getfloat(var_109_0 + 52)
	local var_109_12 = mem.getfloat(var_109_0 + 56)
	local var_109_13 = mem.read(12677188, 4)
	local var_109_14 = mem.read(12677192, 4)

	frX = arg_109_2 * var_109_7 + arg_109_1 * var_109_4 + arg_109_0 * var_109_1 + var_109_10
	frY = arg_109_2 * var_109_8 + arg_109_1 * var_109_5 + arg_109_0 * var_109_2 + var_109_11
	frZ = arg_109_2 * var_109_9 + arg_109_1 * var_109_6 + arg_109_0 * var_109_3 + var_109_12
	fRecip = 1 / frZ
	frX = frX * (fRecip * var_109_13)
	frY = frY * (fRecip * var_109_14)

	if var_109_13 >= frX and var_109_14 >= frY and frZ > 1 then
		return frX, frY, frZ
	else
		return -1, -1, -1
	end
end

function Cruis()
	local var_110_0 = renderCreateFont("Arial", 16, 9)

	while true do
		wait(0)

		local var_110_1, var_110_2 = getScreenResolution()

		if cruisec.v and isCharInAnyCar(PLAYER_PED) and isKeyJustPressed(VK_I) and isKeyCheckAvailable() then
			if var_0_3 <= 0 then
				var_0_3 = mem.getfloat(GetVehicleHeader() * 224 + 12761564 + 132, false) * 100
			end

			if var_0_1 < 2 then
				var_0_1 = var_0_1 + 1
			else
				var_0_1 = 0
			end

			if var_0_1 == 1 then
				var_0_2 = storeCarCharIsInNoSave(PLAYER_PED)
				var_0_4 = getCarSpeed(var_0_2) / 0.5
			end

			if var_0_1 == 2 then
				var_0_2 = storeCarCharIsInNoSave(PLAYER_PED)
				var_0_4 = getCarSpeed(var_0_2) / 0.5
			end

			if var_0_1 == 0 then
				var_0_5 = false

				mem.setfloat(GetVehicleHeader() * 224 + 12761564 + 132, var_0_3 / 100, false)
			end
		end

		if isCharInAnyCar(PLAYER_PED) and isKeyJustPressed(VK_SPACE) and isKeyCheckAvailable() then
			var_0_5 = not var_0_5
		end

		if isCharInAnyCar(PLAYER_PED) then
			if var_0_1 == 1 then
				if var_0_4 > var_0_3 then
					var_0_4 = var_0_3
				end

				mem.setfloat(GetVehicleHeader() * 224 + 12761564 + 132, var_0_4 / 100, false)
			end

			if var_0_1 == 2 then
				if var_0_4 > var_0_3 then
					var_0_4 = var_0_3
				end

				if sampIsChatInputActive() and var_0_4 ~= 0 then
					setGameKeyState(16, 255)
					mem.setfloat(GetVehicleHeader() * 224 + 12761564 + 132, var_0_4 / 100, false)
				end

				if var_0_4 ~= 0 and not isKeyDown(VK_S) and not isKeyDown(VK_S) and not var_0_5 then
					setGameKeyState(16, 255)
					mem.setfloat(GetVehicleHeader() * 224 + 12761564 + 132, var_0_4 / 100, false)
				end
			end

			for iter_110_0 = 1, 2 do
				if var_0_1 == 1 then
					renderFontDrawText(var_110_0, string.format("{66CDAA}Cruise Speed: {FFFFFF}%d", var_0_4), var_110_1 / 19, var_110_2 - 40, -1)
				end

				if var_0_1 == 2 and not var_0_5 then
					renderFontDrawText(var_110_0, string.format("{66CDAA}Auto Cruise Speed: {FFFFFF}%d", var_0_4), var_110_1 / 21, var_110_2 - 40, -1)
				end

				if var_0_5 and var_0_1 == 2 then
					renderFontDrawText(var_110_0, "{66CDAA}Cruise Stopped", 80, var_110_2 - 40, -1)
				end
			end
		else
			var_0_1 = 0
		end

		if var_0_2 ~= -1 and var_0_3 ~= -1 and isCharOnFoot(PLAYER_PED) then
			var_0_2 = getCarModel(var_0_2)
			var_0_2 = mem.getint32(var_0_2 * 4 + 11120840, false)
			var_0_2 = mem.getint16(var_0_2 + 74, false)

			mem.setfloat(var_0_2 * 224 + 12761564 + 132, var_0_3 / 100, false)

			var_0_2 = -1
			var_0_3 = -1
			var_0_1 = 0
			var_0_5 = false
		end
	end
end

function GetVehicleHeader()
	local var_111_0 = 0
	local var_111_1 = storeCarCharIsInNoSave(PLAYER_PED)

	if var_111_1 then
		var_111_0 = getCarModel(var_111_1)
		var_111_0 = mem.getint32(var_111_0 * 4 + 11120840, false)
		var_111_0 = mem.getint16(var_111_0 + 74, false)
	end

	return var_111_0
end

function AutScroll()
	while true do
		wait(0)

		if AutoScroll.v and getAmmoInClip() == 1 then
			local var_112_0 = {
				22,
				23,
				24,
				26,
				27,
				28,
				29,
				30,
				31,
				32,
				37,
				38,
				41,
				42,
				43
			}
			local var_112_1 = getCurrentCharWeapon(PLAYER_PED)

			for iter_112_0, iter_112_1 in pairs(var_112_0) do
				if iter_112_1 == var_112_1 and getAmmoInCharWeapon(PLAYER_PED, var_112_1) ~= 1 then
					setCurrentCharWeapon(PLAYER_PED, 0)
					sampForceOnfootSync()
					wait(200)
					setCurrentCharWeapon(PLAYER_PED, var_112_1)
				end
			end
		end
	end
end

function getAmmoInClip()
	return mem.getuint32(getCharPointer(PLAYER_PED) + 1440 + getWeapontypeSlot(getCurrentCharWeapon(PLAYER_PED)) * 28 + 8)
end

function NITROO()
	while true do
		wait(0)

		if isCharInAnyCar(PLAYER_PED) and InfinityNitro.v then
			local var_114_0 = storeCarCharIsInNoSave(PLAYER_PED)

			if getDriverOfCar(var_114_0) == PLAYER_PED then
				if isKeyDown(nitroactivate.v) then
					giveNonPlayerCarNitro(var_114_0)

					while isKeyDown(nitroactivate.v) do
						wait(0)
						mem.setfloat(getCarPointer(var_114_0) + 2212, -0.5)
					end

					removeVehicleMod(var_114_0, 1008)
					removeVehicleMod(var_114_0, 1009)
					removeVehicleMod(var_114_0, 1010)
				end
			else
				while isCharInAnyCar(PLAYER_PED) do
					wait(0)
				end
			end
		end
	end
end

function cmdWarp(arg_115_0)
	if #arg_115_0 > 0 then
		local var_115_0 = tonumber(arg_115_0)

		if sampIsPlayerConnected(var_115_0) then
			local var_115_1, var_115_2, var_115_3, var_115_4 = sampGetStreamedOutPlayerPos(var_115_0)

			if var_115_1 then
				teleportToPlayer(var_115_0, var_115_2 + 1, var_115_3 + 1, var_115_4)
			else
				local var_115_5, var_115_6 = sampGetCharHandleBySampPlayerId(var_115_0)

				if var_115_5 and doesCharExist(var_115_6) then
					local var_115_7, var_115_8, var_115_9 = getCharCoordinates(var_115_6)

					teleportToPlayer(var_115_0, var_115_7 + 1, var_115_8 + 1, var_115_9 - 1)
				else
					msg(string.format("      %s(%d)                          .", sampGetPlayerNickname(var_115_0), var_115_0))
				end
			end
		else
			msg(string.format("      %d            .", var_115_0))
		end
	end
end

function teleportToPlayer(arg_116_0, arg_116_1, arg_116_2, arg_116_3)
	setCharCoordinates(PLAYER_PED, arg_116_1, arg_116_2, arg_116_3)
	msg(string.format("                       %s (%d).         %.2f %.2f %.2f", sampGetPlayerNickname(arg_116_0), arg_116_0, arg_116_1, arg_116_2, arg_116_3))
end

function FastMapM()
	reduceZoom = true

	local var_117_0 = 12216136

	while true do
		wait(20)

		if isPlayerPlaying(PLAYER_HANDLE) and FastMap.v and isKeyCheckAvailable() and isKeyDown(VK_M) then
			writeMemory(var_117_0 + 51, 1, 1, false)
			wait(0)
			writeMemory(var_117_0 + 348, 1, 1, false)
			writeMemory(var_117_0 + 349, 1, 5, false)

			if reduceZoom then
				writeMemory(var_117_0 + 100, 4, representFloatAsInt(300), false)
			end

			while isKeyDown(VK_M) do
				wait(80)
			end

			writeMemory(var_117_0 + 50, 1, 1, false)
		end
	end
end

function sampGetAllTextDraws()
	local var_118_0 = {}

	pTd = sampGetTextdrawPoolPtr() + 9216

	for iter_118_0 = 0, 2303 do
		if readMemory(pTd + iter_118_0 * 4, 4) ~= 0 then
			table.insert(var_118_0, iter_118_0)
		end
	end

	return var_118_0
end

function ClickWP()
	local var_119_0 = require("matrix3x3")
	local var_119_1 = require("vector3d")

	if not isSampfuncsLoaded() then
		return
	end

	initializeRender()

	while true do
		while isPauseMenuActive() do
			if cursorEnabled then
				showCursor(false)
			end

			wait(100)
		end

		if isKeyDown(VK_MBUTTON) and clickwarp.v then
			cursorEnabled = not cursorEnabled

			showCursor(cursorEnabled)

			while isKeyDown(VK_MBUTTON) do
				wait(80)
			end
		end

		if cursorEnabled and clickwarp.v and not active_menu.v and not render_menu.v and not DialogEditor.v and not dgun.v and not faketime.v and not silentaim.v then
			if sampGetCursorMode() == 0 then
				showCursor(true)
			end

			local var_119_2, var_119_3 = getCursorPos()
			local var_119_4, var_119_5 = getScreenResolution()

			if var_119_2 >= 0 and var_119_3 >= 0 and var_119_2 < var_119_4 and var_119_3 < var_119_5 then
				local var_119_6, var_119_7, var_119_8 = convertScreenCoordsToWorld3D(var_119_2, var_119_3, 700)
				local var_119_9, var_119_10, var_119_11 = getActiveCameraCoordinates()
				local var_119_12, var_119_13 = processLineOfSight(var_119_9, var_119_10, var_119_11, var_119_6, var_119_7, var_119_8, true, true, false, true, false, false, false)

				if var_119_12 and var_119_13.entity ~= 0 then
					local var_119_14 = var_119_13.normal
					local var_119_15 = var_119_1(var_119_13.pos[1], var_119_13.pos[2], var_119_13.pos[3]) - var_119_1(var_119_14[1], var_119_14[2], var_119_14[3]) * 0.1
					local var_119_16 = 300

					if var_119_14[3] >= 0.5 then
						var_119_16 = 1
					end

					local var_119_17, var_119_18 = processLineOfSight(var_119_15.x, var_119_15.y, var_119_15.z + var_119_16, var_119_15.x, var_119_15.y, var_119_15.z - 0.3, true, true, false, true, false, false, false)

					if var_119_17 then
						local var_119_19 = var_119_1(var_119_18.pos[1], var_119_18.pos[2], var_119_18.pos[3] + 1)
						local var_119_20, var_119_21, var_119_22 = getCharCoordinates(PLAYER_PED)
						local var_119_23 = getDistanceBetweenCoords3d(var_119_20, var_119_21, var_119_22, var_119_19.x, var_119_19.y, var_119_19.z)
						local var_119_24 = renderGetFontDrawHeight(fontRender)
						local var_119_25 = var_119_3 - 2
						local var_119_26 = var_119_2 - 2

						renderFontDrawText(fontRender, string.format("%0.2fm", var_119_23), var_119_26, var_119_25 - var_119_24, 4008636142)

						local var_119_27

						if var_119_13.entityType == 2 then
							local var_119_28 = getVehiclePointerHandle(var_119_13.entity)

							if doesVehicleExist(var_119_28) and (not isCharInAnyCar(PLAYER_PED) or storeCarCharIsInNoSave(PLAYER_PED) ~= var_119_28) then
								displayVehicleName(var_119_26, var_119_25 - var_119_24 * 2, getNameOfVehicleModel(getCarModel(var_119_28)))

								local var_119_29 = 2868903935

								if isKeyDown(VK_RBUTTON) then
									var_119_27 = var_119_28
									var_119_29 = 4294967295
								end

								renderFontDrawText(font2, "Hold right mouse button to teleport into the car", var_119_26, var_119_25 - var_119_24 * 3, var_119_29)
							end
						end

						createPointMarker(var_119_19.x, var_119_19.y, var_119_19.z)

						if isKeyDown(VK_LBUTTON) and clickwarp.v then
							if var_119_27 then
								if not jumpIntoCar(var_119_27) and clickwarp.v then
									teleportPlayer(var_119_19.x, var_119_19.y, var_119_19.z)
								end
							else
								if isCharInAnyCar(PLAYER_PED) then
									local var_119_30 = var_119_1(var_119_13.normal[1], var_119_13.normal[2], 0)
									local var_119_31 = var_119_1(var_119_18.normal[1], var_119_18.normal[2], var_119_18.normal[3])

									rotateCarAroundUpAxis(storeCarCharIsInNoSave(PLAYER_PED), var_119_31)

									var_119_19 = var_119_19 - var_119_30 * 1.8
									var_119_19.z = var_119_19.z - 0.8
								end

								teleportPlayer(var_119_19.x, var_119_19.y, var_119_19.z)
							end

							removePointMarker()

							while isKeyDown(VK_LBUTTON) do
								wait(0)
							end

							showCursor(false)
						end
					end
				end
			end
		end

		wait(0)
		removePointMarker()
	end
end

local fontRender
local fontHUD

function initializeRender()
	fontRender = renderCreateFont("Tahoma", 10, FCR_BOLD + FCR_BORDER)
	fontHUD = renderCreateFont("Arial", 12, 9)
	font2 = renderCreateFont("Arial", 8, FCR_ITALICS + FCR_BORDER)
end

function rotateCarAroundUpAxis(arg_121_0, arg_121_1)
	local var_121_0 = Matrix3X3(getVehicleRotationMatrix(arg_121_0))
	local var_121_1 = Vector3D(var_121_0.up:get())

	arg_121_1:normalize()
	var_121_1:normalize()

	local var_121_2 = math.acos(var_121_1:dotProduct(arg_121_1))

	if var_121_2 ~= 0 then
		var_121_1:crossProduct(arg_121_1)
		var_121_1:normalize()
		var_121_1:zeroNearZero()

		var_121_0 = var_121_0:rotate(var_121_1, -var_121_2)
	end

	setVehicleRotationMatrix(arg_121_0, var_121_0:get())
end

function readFloatArray(arg_122_0, arg_122_1)
	return representIntAsFloat(readMemory(arg_122_0 + arg_122_1 * 4, 4, false))
end

function writeFloatArray(arg_123_0, arg_123_1, arg_123_2)
	writeMemory(arg_123_0 + arg_123_1 * 4, 4, representFloatAsInt(arg_123_2), false)
end

function getVehicleRotationMatrix(arg_124_0)
	local var_124_0 = getCarPointer(arg_124_0)

	if var_124_0 ~= 0 then
		local var_124_1 = readMemory(var_124_0 + 20, 4, false)

		if var_124_1 ~= 0 then
			local var_124_2
			local var_124_3
			local var_124_4
			local var_124_5
			local var_124_6
			local var_124_7
			local var_124_8
			local var_124_9
			local var_124_10
			local var_124_11 = readFloatArray(var_124_1, 0)
			local var_124_12 = readFloatArray(var_124_1, 1)
			local var_124_13 = readFloatArray(var_124_1, 2)
			local var_124_14 = readFloatArray(var_124_1, 4)
			local var_124_15 = readFloatArray(var_124_1, 5)
			local var_124_16 = readFloatArray(var_124_1, 6)
			local var_124_17 = readFloatArray(var_124_1, 8)
			local var_124_18 = readFloatArray(var_124_1, 9)
			local var_124_19 = readFloatArray(var_124_1, 10)

			return var_124_11, var_124_12, var_124_13, var_124_14, var_124_15, var_124_16, var_124_17, var_124_18, var_124_19
		end
	end
end

function setVehicleRotationMatrix(arg_125_0, arg_125_1, arg_125_2, arg_125_3, arg_125_4, arg_125_5, arg_125_6, arg_125_7, arg_125_8, arg_125_9)
	local var_125_0 = getCarPointer(arg_125_0)

	if var_125_0 ~= 0 then
		local var_125_1 = readMemory(var_125_0 + 20, 4, false)

		if var_125_1 ~= 0 then
			writeFloatArray(var_125_1, 0, arg_125_1)
			writeFloatArray(var_125_1, 1, arg_125_2)
			writeFloatArray(var_125_1, 2, arg_125_3)
			writeFloatArray(var_125_1, 4, arg_125_4)
			writeFloatArray(var_125_1, 5, arg_125_5)
			writeFloatArray(var_125_1, 6, arg_125_6)
			writeFloatArray(var_125_1, 8, arg_125_7)
			writeFloatArray(var_125_1, 9, arg_125_8)
			writeFloatArray(var_125_1, 10, arg_125_9)
		end
	end
end

function displayVehicleName(arg_126_0, arg_126_1, arg_126_2)
	arg_126_0, arg_126_1 = convertWindowScreenCoordsToGameScreenCoords(arg_126_0, arg_126_1)

	useRenderCommands(true)
	setTextWrapx(640)
	setTextProportional(true)
	setTextJustify(false)
	setTextScale(0.33, 0.8)
	setTextDropshadow(0, 0, 0, 0, 0)
	setTextColour(255, 255, 255, 230)
	setTextEdge(1, 0, 0, 0, 100)
	setTextFont(1)
	displayText(arg_126_0, arg_126_1, arg_126_2)
end

function createPointMarker(arg_127_0, arg_127_1, arg_127_2)
	pointMarker = createUser3dMarker(arg_127_0, arg_127_1, arg_127_2 + 0.3, 4)
end

function removePointMarker()
	if pointMarker then
		removeUser3dMarker(pointMarker)

		pointMarker = nil
	end
end

function getCarFreeSeat(arg_129_0)
	if doesCharExist(getDriverOfCar(arg_129_0)) then
		local var_129_0 = getMaximumNumberOfPassengers(arg_129_0)

		for iter_129_0 = 0, var_129_0 do
			if isCarPassengerSeatFree(arg_129_0, iter_129_0) then
				return iter_129_0 + 1
			end
		end

		return nil
	else
		return 0
	end
end

function jumpIntoCar(arg_130_0)
	local var_130_0 = getCarFreeSeat(arg_130_0)

	if not var_130_0 then
		return false
	end

	if var_130_0 == 0 then
		warpCharIntoCar(PLAYER_PED, arg_130_0)
	else
		warpCharIntoCarAsPassenger(PLAYER_PED, arg_130_0, var_130_0 - 1)
	end

	restoreCameraJumpcut()

	return true
end

function teleportPlayer(arg_131_0, arg_131_1, arg_131_2)
	if isCharInAnyCar(PLAYER_PED) then
		setCharCoordinates(PLAYER_PED, arg_131_0, arg_131_1, arg_131_2)
	end

	setCharCoordinatesDontResetAnim(PLAYER_PED, arg_131_0, arg_131_1, arg_131_2)
end

function setCharCoordinatesDontResetAnim(arg_132_0, arg_132_1, arg_132_2, arg_132_3)
	if doesCharExist(arg_132_0) then
		local var_132_0 = getCharPointer(arg_132_0)

		setEntityCoordinates(var_132_0, arg_132_1, arg_132_2, arg_132_3)
	end
end

function setEntityCoordinates(arg_133_0, arg_133_1, arg_133_2, arg_133_3)
	if arg_133_0 ~= 0 then
		local var_133_0 = readMemory(arg_133_0 + 20, 4, false)

		if var_133_0 ~= 0 then
			local var_133_1 = var_133_0 + 48

			writeMemory(var_133_1 + 0, 4, representFloatAsInt(arg_133_1), false)
			writeMemory(var_133_1 + 4, 4, representFloatAsInt(arg_133_2), false)
			writeMemory(var_133_1 + 8, 4, representFloatAsInt(arg_133_3), false)
		end
	end
end

function showCursor(arg_134_0)
	if arg_134_0 then
		sampSetCursorMode(CMODE_LOCKCAM)
	else
		sampToggleCursor(false)
	end

	cursorEnabled = arg_134_0
end

function camhackX()
	flymode = 0
	var_0_4 = 0.15
	radarHud = 0
	time = 0
	keyPressed = 0

	while true do
		wait(0)

		time = time + 1

		if isKeyDown(VK_C) and isKeyDown(VK_1) and camhack.v and flymode == 0 then
			displayRadar(false)
			displayHud(false)

			posX, posY, posZ = getCharCoordinates(PLAYER_PED)
			angZ = getCharHeading(PLAYER_PED)
			angZ = angZ * -1

			setFixedCameraPosition(posX, posY, posZ, 0, 0, 0)

			angY = 0

			lockPlayerControl(true)

			flymode = 1
		end

		if flymode == 1 and isKeyCheckAvailable() then
			offMouX, offMouY = getPcMouseMovement()
			offMouX = offMouX / 4
			offMouY = offMouY / 4
			angZ = angZ + offMouX
			angY = angY + offMouY

			if angZ > 360 then
				angZ = angZ - 360
			end

			if angZ < 0 then
				angZ = angZ + 360
			end

			if angY > 89 then
				angY = 89
			end

			if angY < -89 then
				angY = -89
			end

			radZ = math.rad(angZ)
			radY = math.rad(angY)
			sinZ = math.sin(radZ)
			cosZ = math.cos(radZ)
			sinY = math.sin(radY)
			cosY = math.cos(radY)
			sinZ = sinZ * cosY
			cosZ = cosZ * cosY
			sinZ = sinZ * 1
			cosZ = cosZ * 1
			sinY = sinY * 1
			poiX = posX
			poiY = posY
			poiZ = posZ
			poiX = poiX + sinZ
			poiY = poiY + cosZ
			poiZ = poiZ + sinY

			pointCameraAtPoint(poiX, poiY, poiZ, 2)

			curZ = angZ + 180
			curY = angY * -1
			radZ = math.rad(curZ)
			radY = math.rad(curY)
			sinZ = math.sin(radZ)
			cosZ = math.cos(radZ)
			sinY = math.sin(radY)
			cosY = math.cos(radY)
			sinZ = sinZ * cosY
			cosZ = cosZ * cosY
			sinZ = sinZ * 10
			cosZ = cosZ * 10
			sinY = sinY * 10
			posPlX = posX + sinZ
			posPlY = posY + cosZ
			posPlZ = posZ + sinY
			angPlZ = angZ * -1
			radZ = math.rad(angZ)
			radY = math.rad(angY)
			sinZ = math.sin(radZ)
			cosZ = math.cos(radZ)
			sinY = math.sin(radY)
			cosY = math.cos(radY)
			sinZ = sinZ * cosY
			cosZ = cosZ * cosY
			sinZ = sinZ * 1
			cosZ = cosZ * 1
			sinY = sinY * 1
			poiX = posX
			poiY = posY
			poiZ = posZ
			poiX = poiX + sinZ
			poiY = poiY + cosZ
			poiZ = poiZ + sinY

			pointCameraAtPoint(poiX, poiY, poiZ, 2)

			if isKeyDown(VK_W) then
				radZ = math.rad(angZ)
				radY = math.rad(angY)
				sinZ = math.sin(radZ)
				cosZ = math.cos(radZ)
				sinY = math.sin(radY)
				cosY = math.cos(radY)
				sinZ = sinZ * cosY
				cosZ = cosZ * cosY
				sinZ = sinZ * var_0_4
				cosZ = cosZ * var_0_4
				sinY = sinY * var_0_4
				posX = posX + sinZ
				posY = posY + cosZ
				posZ = posZ + sinY

				setFixedCameraPosition(posX, posY, posZ, 0, 0, 0)
			end

			radZ = math.rad(angZ)
			radY = math.rad(angY)
			sinZ = math.sin(radZ)
			cosZ = math.cos(radZ)
			sinY = math.sin(radY)
			cosY = math.cos(radY)
			sinZ = sinZ * cosY
			cosZ = cosZ * cosY
			sinZ = sinZ * 1
			cosZ = cosZ * 1
			sinY = sinY * 1
			poiX = posX
			poiY = posY
			poiZ = posZ
			poiX = poiX + sinZ
			poiY = poiY + cosZ
			poiZ = poiZ + sinY

			pointCameraAtPoint(poiX, poiY, poiZ, 2)

			if isKeyDown(VK_S) then
				curZ = angZ + 180
				curY = angY * -1
				radZ = math.rad(curZ)
				radY = math.rad(curY)
				sinZ = math.sin(radZ)
				cosZ = math.cos(radZ)
				sinY = math.sin(radY)
				cosY = math.cos(radY)
				sinZ = sinZ * cosY
				cosZ = cosZ * cosY
				sinZ = sinZ * var_0_4
				cosZ = cosZ * var_0_4
				sinY = sinY * var_0_4
				posX = posX + sinZ
				posY = posY + cosZ
				posZ = posZ + sinY

				setFixedCameraPosition(posX, posY, posZ, 0, 0, 0)
			end

			radZ = math.rad(angZ)
			radY = math.rad(angY)
			sinZ = math.sin(radZ)
			cosZ = math.cos(radZ)
			sinY = math.sin(radY)
			cosY = math.cos(radY)
			sinZ = sinZ * cosY
			cosZ = cosZ * cosY
			sinZ = sinZ * 1
			cosZ = cosZ * 1
			sinY = sinY * 1
			poiX = posX
			poiY = posY
			poiZ = posZ
			poiX = poiX + sinZ
			poiY = poiY + cosZ
			poiZ = poiZ + sinY

			pointCameraAtPoint(poiX, poiY, poiZ, 2)

			if isKeyDown(VK_A) then
				curZ = angZ - 90
				radZ = math.rad(curZ)
				radY = math.rad(angY)
				sinZ = math.sin(radZ)
				cosZ = math.cos(radZ)
				sinZ = sinZ * var_0_4
				cosZ = cosZ * var_0_4
				posX = posX + sinZ
				posY = posY + cosZ

				setFixedCameraPosition(posX, posY, posZ, 0, 0, 0)
			end

			radZ = math.rad(angZ)
			radY = math.rad(angY)
			sinZ = math.sin(radZ)
			cosZ = math.cos(radZ)
			sinY = math.sin(radY)
			cosY = math.cos(radY)
			sinZ = sinZ * cosY
			cosZ = cosZ * cosY
			sinZ = sinZ * 1
			cosZ = cosZ * 1
			sinY = sinY * 1
			poiX = posX
			poiY = posY
			poiZ = posZ
			poiX = poiX + sinZ
			poiY = poiY + cosZ
			poiZ = poiZ + sinY

			pointCameraAtPoint(poiX, poiY, poiZ, 2)

			if isKeyDown(VK_D) then
				curZ = angZ + 90
				radZ = math.rad(curZ)
				radY = math.rad(angY)
				sinZ = math.sin(radZ)
				cosZ = math.cos(radZ)
				sinZ = sinZ * var_0_4
				cosZ = cosZ * var_0_4
				posX = posX + sinZ
				posY = posY + cosZ

				setFixedCameraPosition(posX, posY, posZ, 0, 0, 0)
			end

			radZ = math.rad(angZ)
			radY = math.rad(angY)
			sinZ = math.sin(radZ)
			cosZ = math.cos(radZ)
			sinY = math.sin(radY)
			cosY = math.cos(radY)
			sinZ = sinZ * cosY
			cosZ = cosZ * cosY
			sinZ = sinZ * 1
			cosZ = cosZ * 1
			sinY = sinY * 1
			poiX = posX
			poiY = posY
			poiZ = posZ
			poiX = poiX + sinZ
			poiY = poiY + cosZ
			poiZ = poiZ + sinY

			pointCameraAtPoint(poiX, poiY, poiZ, 2)

			if isKeyDown(VK_SPACE) then
				posZ = posZ + var_0_4

				setFixedCameraPosition(posX, posY, posZ, 0, 0, 0)
			end

			radZ = math.rad(angZ)
			radY = math.rad(angY)
			sinZ = math.sin(radZ)
			cosZ = math.cos(radZ)
			sinY = math.sin(radY)
			cosY = math.cos(radY)
			sinZ = sinZ * cosY
			cosZ = cosZ * cosY
			sinZ = sinZ * 1
			cosZ = cosZ * 1
			sinY = sinY * 1
			poiX = posX
			poiY = posY
			poiZ = posZ
			poiX = poiX + sinZ
			poiY = poiY + cosZ
			poiZ = poiZ + sinY

			pointCameraAtPoint(poiX, poiY, poiZ, 2)

			if isKeyDown(VK_SHIFT) then
				posZ = posZ - var_0_4

				setFixedCameraPosition(posX, posY, posZ, 0, 0, 0)
			end

			radZ = math.rad(angZ)
			radY = math.rad(angY)
			sinZ = math.sin(radZ)
			cosZ = math.cos(radZ)
			sinY = math.sin(radY)
			cosY = math.cos(radY)
			sinZ = sinZ * cosY
			cosZ = cosZ * cosY
			sinZ = sinZ * 1
			cosZ = cosZ * 1
			sinY = sinY * 1
			poiX = posX
			poiY = posY
			poiZ = posZ
			poiX = poiX + sinZ
			poiY = poiY + cosZ
			poiZ = poiZ + sinY

			pointCameraAtPoint(poiX, poiY, poiZ, 2)

			if keyPressed == 0 and isKeyDown(VK_F10) then
				keyPressed = 1

				if radarHud == 0 then
					displayRadar(true)
					displayHud(true)

					radarHud = 1
				else
					displayRadar(false)
					displayHud(false)

					radarHud = 0
				end
			end

			if wasKeyReleased(VK_F10) and keyPressed == 1 then
				keyPressed = 0
			end

			if isKeyDown(187) then
				var_0_4 = var_0_4 + 0.01

				printStringNow(var_0_4, 1000)
			end

			if isKeyDown(189) then
				var_0_4 = var_0_4 - 0.01

				if var_0_4 < 0.01 then
					var_0_4 = 0.01
				end

				printStringNow(var_0_4, 1000)
			end

			if isKeyDown(VK_C) and isKeyDown(VK_2) then
				displayRadar(true)
				displayHud(true)

				radarHud = 0
				angPlZ = angZ * -1

				lockPlayerControl(false)
				restoreCameraJumpcut()
				setCameraBehindPlayer()

				flymode = 0
			end
		end
	end
end

function sampEvents.onPlayerChatBubble(arg_136_0, arg_136_1, arg_136_2, arg_136_3, arg_136_4)
	if flymode == 1 then
		return {
			arg_136_0,
			arg_136_1,
			1488,
			arg_136_3,
			arg_136_4
		}
	end
end

function dialogeditor(arg_137_0)
	if not DialogEditor.v then
		if sampIsDialogActive() then
			activation = true
			DialogEditor.v = true
		else
			msgError("                  ")
		end
	else
		DialogEditor.v = false
	end
end

function onScriptTerminate(arg_138_0, arg_138_1)
	if arg_138_0 == thisScript() and not arg_138_1 then
		if not sampIsDialogActive() then
			showCursor(false, false)
		end

		if not CrashDialog then
			sampShowDialog(7474, "UltraFuck", "{a5ff07}                                                                                             ?{fcdb03}\n\n1.                                                   .\n\n2.                                              ,                                 \n                     .                             CTRL + R.\n\n3.                                                   \n- {EA1B1B}    -       {fcdb03}\n-       Samp Addon\n-        LUA/CLEO/SF/ASI\n\n4.                                         :\n- SAMPFUNCS\n- CLEO 4.1\n- MoonLoader 0.26\n-            (lib)\n\n5.                                                              ,                                \n-         {EA1B1B}moonloader/config/UltraFuck/{fcdb03}              Settings.ini\n\n6.                                ,                                                 \n\n{fcb503}                                                   (LIB),                                  .\n\n{fcb503}                                                                CTRL + R", "       ", _, 0)
			setClipboardText("https://tinyurl.com/UltraFuckLIB")
		end
	end
end

lua_thread.create(function()
	repeat
		wait(0)

		if oneda.v then
			sampSendChat(u8:decode(one.v))
		end

		wait(onesec.v * 1000)
	until f == 2
end)
lua_thread.create(function()
	repeat
		wait(0)

		if twoda.v then
			sampSendChat(u8:decode(two.v))
		end

		wait(twosec.v * 1000)
	until f == 2
end)
lua_thread.create(function()
	repeat
		wait(0)

		if threeda.v then
			sampSendChat(u8:decode(three.v))
		end

		wait(threesec.v * 1000)
	until f == 2
end)
lua_thread.create(function()
	repeat
		wait(0)

		if fourda.v then
			sampSendChat(u8:decode(four.v))
		end

		wait(foursec.v * 1000)
	until f == 2
end)
lua_thread.create(function()
	repeat
		wait(0)

		if fiveda.v then
			sampSendChat(u8:decode(five.v))
		end

		wait(fivesec.v * 1000)
	until f == 2
end)
lua_thread.create(function()
	repeat
		wait(0)

		if sixda.v then
			sampSendChat(u8:decode(six.v))
		end

		wait(sixsec.v * 1000)
	until f == 2
end)

function FileCheck()
	lua_thread.create(function()
		if not doesDirectoryExist("moonloader/config") then
			createDirectory("moonloader/config")
		end

		if not doesDirectoryExist("moonloader/config/UltraFuck") then
			createDirectory("moonloader/config/UltraFuck")
		end

		if not doesDirectoryExist("moonloader/config/UltraFuck/Scripts") then
			createDirectory("moonloader/config/UltraFuck/Scripts")
		end

		downloadFile("fa-solid-900.ttf", "moonloader/config/UltraFuck/fa-solid-900.ttf", "https://github.com/MaksQi/UltraFuck/blob/master/Files/fa-solid-900.ttf?raw=true")

		while not doesFileExist("moonloader/config/UltraFuck/fa-solid-900.ttf") do
			wait(0)
		end

		downloadFile("Fawesome.lua", "moonloader/config/UltraFuck/fAwesome5.lua", "https://raw.githubusercontent.com/MaksQi/UltraFuck/master/Files/fAwesome5.lua")

		while not doesFileExist("moonloader/config/UltraFuck/fAwesome5.lua") do
			wait(0)
		end

		if doesFileExist("moonloader/config/UltraFuck/fAwesome5.lua") then
			fa = require("moonloader/config/UltraFuck/fAwesome5")

			local var_146_0
			local var_146_1 = imgui.ImGlyphRanges({
				fa.min_range,
				fa.max_range
			})

			function imgui.BeforeDrawFrame()
				if var_146_0 == nil then
					local var_147_0 = imgui.ImFontConfig()

					var_147_0.MergeMode = true
					var_146_0 = imgui.GetIO().Fonts:AddFontFromFileTTF("moonloader/config/UltraFuck/fa-solid-900.ttf", 13, var_147_0, var_146_1)
				end
			end
		end

		downloadFile("imgui_addons.lua", "moonloader/lib/imgui_addons.lua", "https://raw.githubusercontent.com/MaksQi/UltraFuck/master/Files/imgui_addons.lua")

		while not doesFileExist("moonloader/lib/imgui_addons.lua") do
			wait(0)
		end

		downloadFile("rkeys.lua", "moonloader/lib/rkeys.lua", "https://raw.githubusercontent.com/MaksQi/UltraFuck/master/Files/rkeys.lua")

		while not doesFileExist("moonloader/lib/rkeys.lua") do
			wait(0)
		end

		downloadFile("requests.lua", "moonloader/lib/requests.lua", "https://raw.githubusercontent.com/MaksQi/UltraFuck/master/Files/requests.lua")

		while not doesFileExist("moonloader/lib/requests.lua") do
			wait(0)
		end

		downloadFile("speed.lua", "moonloader/config/UltraFuck/Scripts/speed.lua", "https://cdn.discordapp.com/attachments/640654470035800065/780615015823704154/speed.lua")
		downloadFile("money_separator.lua", "moonloader/config/UltraFuck/Scripts/money_separator.lua", "https://raw.githubusercontent.com/MaksQi/UltraFuck/master/Files/money_separator.lua")
		downloadFile("kolokol.mp3", "moonloader/config/UltraFuck/kolokol.mp3", "https://raw.githubusercontent.com/MaksQi/UltraFuck/master/Files/kolokol.mp3")

		if doesFileExist("moonloader/config/UltraFuck/UltraFuck.ini") then
			os.remove("moonloader/config/UltraFuck/UltraFuck.ini")
		end

		CrashDialog = true
	end)
end

function downloadFile(arg_148_0, arg_148_1, arg_148_2)
	if not doesFileExist(arg_148_1) then
		downloadUrlToFile(arg_148_2, arg_148_1, function(arg_149_0, arg_149_1, arg_149_2, arg_149_3)
			if arg_149_1 == var_0_27.STATUSEX_ENDDOWNLOAD then
				log("     - " .. arg_148_0 .. " -         !")
			end
		end)
	end
end

function RenderItem()
	while true do
		wait(0)

		if renderactive.v then
			for iter_150_0, iter_150_1 in pairs(getAllObjects()) do
				if sampGetObjectSampIdByHandle(iter_150_1) ~= -1 then
					local var_150_0 = 0
					local var_150_1 = sampGetObjectSampIdByHandle(iter_150_1)
				end

				local var_150_2 = getObjectModel(iter_150_1)

				if isObjectOnScreen(iter_150_1) then
					local var_150_3 = getObjectModel(iter_150_1)

					if guns.v and (var_150_3 == 347 or var_150_3 == 353 or var_150_3 == 358 or var_150_3 == 352 or var_150_3 == 348 or var_150_3 == 355 or var_150_3 == 356 or var_150_3 == 349 or var_150_3 == 357 or var_150_3 == 358) or semki.v and var_150_3 == 859 or oleni.v and var_150_3 == 19315 or mati.v and var_150_3 == 1279 or present.v and (var_150_3 == 19054 or var_150_3 == 19055 or var_150_3 == 19056 or var_150_3 == 19057 or var_150_3 == 19058) or zakladki.v and var_150_3 == 2680 or drug.v and (var_150_3 == 1575 or var_150_3 == 1576 or var_150_3 == 1577 or var_150_3 == 1578 or var_150_3 == 1579 or var_150_3 == 1580) then
						local var_150_4, var_150_5, var_150_6, var_150_7 = getObjectCoordinates(iter_150_1)
						local var_150_8, var_150_9 = convert3DCoordsToScreen(var_150_5, var_150_6, var_150_7)
						local var_150_10, var_150_11, var_150_12 = getCharCoordinates(PLAYER_PED)
						local var_150_13, var_150_14 = convert3DCoordsToScreen(var_150_10, var_150_11, var_150_12)
						local var_150_15 = string.format("%.0f", getDistanceBetweenCoords3d(var_150_5, var_150_6, var_150_7, var_150_10, var_150_11, var_150_12))

						if var_150_3 == 859 then
							nazvanie = "      "
							colorL = "0xFF00ff11"
							colorT = "{00ff11}"
						end

						if var_150_3 == 1575 or var_150_3 == 1576 or var_150_3 == 1577 or var_150_3 == 1578 or var_150_3 == 1579 or var_150_3 == 1580 then
							nazvanie = "         "
							colorL = "0xFF00ffcc"
							colorT = "{00ffcc}"
						end

						if var_150_3 == 19054 or var_150_3 == 19055 or var_150_3 == 19056 or var_150_3 == 19057 or var_150_3 == 19058 then
							nazvanie = "       "
							colorL = "0xFFff00ff"
							colorT = "{ff00ff}"
						end

						if var_150_3 == 2680 then
							nazvanie = "    "
							colorL = "0xFFffc400"
							colorT = "{ffc400}"
						end

						if var_150_3 == 19315 then
							nazvanie = "     "
							colorL = "0xFF0048ff"
							colorT = "{0048ff}"
						end

						if var_150_3 == 1279 then
							nazvanie = "    "
							colorL = "0xFF6b6b6b"
							colorT = "{6b6b6b}"
						end

						if var_150_3 == 347 or var_150_3 == 353 or var_150_3 == 358 or var_150_3 == 352 or var_150_3 == 355 or var_150_3 == 348 or var_150_3 == 356 or var_150_3 == 349 or var_150_3 == 357 or var_150_3 == 358 then
							if var_150_3 == 358 then
								nazvanie = "         "
							end

							if var_150_3 == 353 then
								nazvanie = "MP5"
							end

							if var_150_3 == 347 then
								nazvanie = "Silenced"
							end

							if var_150_3 == 355 then
								nazvanie = "AK47"
							end

							if var_150_3 == 352 then
								nazvanie = "UZI"
							end

							if var_150_3 == 348 then
								nazvanie = "    "
							end

							if var_150_3 == 356 then
								nazvanie = " 4"
							end

							if var_150_3 == 349 then
								nazvanie = "        "
							end

							if var_150_3 == 357 then
								nazvanie = "     "
							end

							colorL = "0xFFff0000"
							colorT = "{ff0000}"
						end

						if renderlines.v then
							renderDrawLine(var_150_13, var_150_14, var_150_8, var_150_9, 1, colorL)
						end

						renderFontDrawText(fontRender, colorT .. nazvanie .. " {ffffff}[" .. var_150_15 .. "]", var_150_8, var_150_9 - 15, -1)
					end
				end
			end

			for iter_150_2 = 1, 2048 do
				if sampIs3dTextDefined(iter_150_2) then
					local var_150_16, var_150_17, var_150_18, var_150_19, var_150_20, var_150_21, var_150_22, var_150_23, var_150_24 = sampGet3dTextInfoById(iter_150_2)
					local var_150_25, var_150_26, var_150_27 = getCharCoordinates(PLAYER_PED)
					local var_150_28 = getDistanceBetweenCoords2d(var_150_18, var_150_19, var_150_25, var_150_26)

					if xlopok.v and isPointOnScreen(var_150_18, var_150_19, var_150_20, 0) and var_150_16.find(var_150_16, "      %(") and var_150_28 > 8 then
						local var_150_29, var_150_30 = convert3DCoordsToScreen(var_150_18, var_150_19, var_150_20)

						renderFontDrawText(fontRender, "" .. var_150_16, var_150_29, var_150_30, var_150_17)

						local var_150_31, var_150_32 = getScreenResolution()

						if renderlines.v and var_150_29 < var_150_31 and var_150_30 < var_150_32 then
							renderDrawLine(var_150_31 / 2, var_150_32 / 2, var_150_29, var_150_30, 2, 2667602944)
						end
					end

					if len.v and isPointOnScreen(var_150_18, var_150_19, var_150_20, 0) and var_150_16.find(var_150_16, "Лё %(") and var_150_28 > 8 then
						local var_150_33, var_150_34 = convert3DCoordsToScreen(var_150_18, var_150_19, var_150_20)

						renderFontDrawText(fontRender, "" .. var_150_16, var_150_33, var_150_34, var_150_17)

						local var_150_35, var_150_36 = getScreenResolution()

						if renderlines.v and var_150_33 < var_150_35 and var_150_34 < var_150_36 then
							renderDrawLine(var_150_35 / 2, var_150_36 / 2, var_150_33, var_150_34, 2, 4291821568)
						end
					end

					if graffiti.v and isPointOnScreen(var_150_18, var_150_19, var_150_20, 0) and var_150_16.find(var_150_16, "        ") and var_150_28 > 8 then
						local var_150_37, var_150_38 = convert3DCoordsToScreen(var_150_18, var_150_19, var_150_20)

						renderFontDrawText(fontRender, "" .. var_150_16, var_150_37, var_150_38, var_150_17)
					end
				end
			end
		end
	end
end

function getpx()
	return var_0_11 / 2 / getCameraFov() * radiusaim.v
end

function canPedBeShot(arg_152_0)
	local var_152_0, var_152_1, var_152_2 = convertScreenCoordsToWorld3D(var_0_13, var_0_14, 0)
	local var_152_3, var_152_4, var_152_5 = getCharCoordinates(arg_152_0)

	return not select(1, processLineOfSight(var_152_0, var_152_1, var_152_2, var_152_3, var_152_4, var_152_5 + 0.7, true, false, false, true, false, true, false, false))
end

function getcond(arg_153_0)
	if aimtexture.v then
		return true
	else
		return canPedBeShot(arg_153_0)
	end
end

function getDistanceFromPed(arg_154_0)
	local var_154_0, var_154_1, var_154_2 = getCharCoordinates(1)
	local var_154_3, var_154_4, var_154_5 = getCharCoordinates(arg_154_0)

	return math.sqrt((var_154_0 - var_154_3)^2 + (var_154_1 - var_154_4)^2 + (var_154_2 - var_154_5)^2)
end

function getClosestPlayerFromCrosshair()
	local var_155_0, var_155_1 = getCharPlayerIsTargeting(0)
	local var_155_2, var_155_3 = sampGetPlayerIdByCharHandle(var_155_1)

	if var_155_2 then
		return var_155_3, var_155_1
	end

	local var_155_4 = getpx()
	local var_155_5 = -1
	local var_155_6 = -1

	for iter_155_0 = 0, 999 do
		local var_155_7, var_155_8 = sampGetCharHandleBySampPlayerId(iter_155_0)

		if var_155_7 and getDistanceFromPed(var_155_8) < tonumber(aimlimit.v) then
			local var_155_9, var_155_10 = convert3DCoordsToScreen(getCharCoordinates(var_155_8))
			local var_155_11 = math.sqrt((var_155_9 - var_0_13)^2 + (var_155_10 - var_0_14)^2)

			if var_155_11 < var_155_4 then
				var_155_4 = var_155_11
				var_155_5, var_155_6 = iter_155_0, var_155_8
			end
		end
	end

	return var_155_5, var_155_6
end

function rand()
	return math.random(-50, 50) / 100
end

function getDamage(arg_157_0)
	return (({
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		8.25,
		13.2,
		46.200000762939,
		30,
		30,
		30,
		6.6,
		8.25,
		9.9,
		9.9000005722046,
		6.6,
		[38] = 46.2,
		[33] = 25
	})[arg_157_0] or 0) + math.random(1000000000) / 1e+15
end

local bulletSyncCounter = 0

function sampEvents.onSendBulletSync(arg_158_0)
	math.randomseed(os.clock())

	if not SilentOnOff.v then
		return
	end

	local var_158_0 = getCurrentCharWeapon(1)

	if not getDamage(var_158_0) then
		return
	end

	local var_158_1, var_158_2 = getClosestPlayerFromCrosshair()

	if var_158_1 == -1 then
		return
	end

	local var_158_3 = sampGetPlayerNickname(var_158_1) .. " > " .. math.floor(getDistanceFromPed(var_158_2)) .. "m > " .. math.floor(getCharSpeed(1) * 3) .. " vs " .. math.floor(getCharSpeed(var_158_2) * 3) .. " > "

	if arg_158_0.targetType == 1 then
		return
	end

	if math.random(1, 100) < tonumber(aimpromax.v) and not isKeyDown(VK_E) then
		return
	end

	if not getcond(var_158_2) then
		return
	end

	arg_158_0.targetType = 1

	local var_158_4, var_158_5, var_158_6 = getCharCoordinates(var_158_2)

	arg_158_0.targetId = var_158_1
	arg_158_0.target = {
		x = var_158_4 + rand(),
		y = var_158_5 + rand(),
		z = var_158_6 + rand()
	}
	arg_158_0.center = {
		x = rand(),
		y = rand(),
		z = rand()
	}

	lua_thread.create(function()
		wait(1)
		sampSendGiveDamage(var_158_1, getDamage(var_158_0), var_158_0, 3)
	end)
end

function msg(arg_160_0)
	return sampAddChatMessage(">> UltraFuck: {ffffff}" .. arg_160_0, 15424552)
end

function msgError(arg_161_0)
	return sampAddChatMessage(">> UltraFuck{FF0000}:{ffffff} " .. arg_161_0, 15424552)
end

function log(arg_162_0)
	return sampfuncsLog("{eb5c28} >> UltraFuck:{FFFFFF} " .. arg_162_0)
end

function imgui.TextQuestion(arg_163_0)
	imgui.TextDisabled(fa.ICON_FA_QUESTION .. "   ")

	if imgui.IsItemHovered() then
		imgui.BeginTooltip()
		imgui.PushTextWrapPos(450)
		imgui.TextUnformatted(arg_163_0)
		imgui.PopTextWrapPos()
		imgui.EndTooltip()
	end
end

function imgui.TextSecret(arg_164_0, arg_164_1)
	imgui.TextDisabled(arg_164_0)

	if imgui.IsItemHovered() then
		imgui.BeginTooltip()
		imgui.PushTextWrapPos(640)
		imgui.TextUnformatted(arg_164_1)
		imgui.PopTextWrapPos()
		imgui.EndTooltip()
	end
end

function imgui.CenterText(arg_165_0)
	local var_165_0 = imgui.GetWindowWidth()
	local var_165_1 = imgui.CalcTextSize(arg_165_0)

	imgui.SetCursorPosX(var_165_0 / 2 - var_165_1.x / 2)
	imgui.Text(arg_165_0)
end

function imgui.Author(arg_166_0)
	local var_166_0 = imgui.GetWindowWidth()
	local var_166_1 = imgui.CalcTextSize(arg_166_0)

	imgui.SetCursorPos(imgui.ImVec2(var_166_0 / 2 - var_166_1.x / 2, 470))
	imgui.TextDisabled(arg_166_0)
end

function imgui.IfItem(arg_167_0, arg_167_1, arg_167_2)
	if imgui.IsItemHovered() then
		if go_hint == nil then
			go_hint = os.clock() + (arg_167_1 and arg_167_1 or 0)
		end

		local var_167_0 = (os.clock() - go_hint) * 5

		if os.clock() >= go_hint then
			imgui.PushStyleVar(imgui.StyleVar.WindowPadding, imgui.ImVec2(10, 10))
			imgui.PushStyleVar(imgui.StyleVar.Alpha, var_167_0 <= 1 and var_167_0 or 1)
			imgui.PushStyleColor(imgui.Col.PopupBg, imgui.ImVec4(0.11, 0.11, 0.11, 1))
			imgui.BeginTooltip()
			imgui.PushTextWrapPos(450)
			imgui.TextColored(imgui.GetStyle().Colors[imgui.Col.ButtonHovered], fa.ICON_FA_INFO_CIRCLE .. u8("          :"))
			imgui.TextUnformatted(arg_167_0)

			if arg_167_2 ~= nil then
				imgui.TextColored(imgui.GetStyle().Colors[imgui.Col.TextDisabled], "\n" .. fa.ICON_FA_SHARE .. " " .. arg_167_2)
			end

			if not imgui.IsItemVisible() and imgui.GetStyle().Alpha == 1 then
				go_hint = nil
			end

			imgui.PopTextWrapPos()
			imgui.EndTooltip()
			imgui.PopStyleColor()
			imgui.PopStyleVar(2)
		end
	end
end

function imgui.Link(arg_168_0, arg_168_1, arg_168_2)
	arg_168_2 = type(arg_168_1) == "boolean" and arg_168_1 or arg_168_2 or false
	arg_168_1 = type(arg_168_1) == "string" and arg_168_1 or type(arg_168_1) == "boolean" and arg_168_0 or arg_168_0

	local var_168_0 = imgui.CalcTextSize(arg_168_1)
	local var_168_1 = imgui.GetCursorScreenPos()
	local var_168_2 = imgui.GetCursorPos()
	local var_168_3 = imgui.InvisibleButton("##" .. arg_168_0 .. arg_168_1, var_168_0)

	if var_168_3 and not arg_168_2 then
		os.execute("explorer " .. arg_168_0)
	end

	imgui.SetCursorPos(var_168_2)

	if imgui.IsItemHovered() and arg_168_0 then
		if arg_168_1 then
			imgui.TextColored(imgui.GetStyle().Colors[imgui.Col.CheckMark], arg_168_1)
		else
			imgui.TextColored(imgui.GetStyle().Colors[imgui.Col.CheckMark], arg_168_0)
		end

		imgui.GetWindowDrawList():AddLine(imgui.ImVec2(var_168_1.x, var_168_1.y + var_168_0.y), imgui.ImVec2(var_168_1.x + var_168_0.x, var_168_1.y + var_168_0.y), imgui.GetColorU32(imgui.GetStyle().Colors[imgui.Col.CheckMark]))
	elseif arg_168_1 then
		imgui.TextColored(imgui.GetStyle().Colors[imgui.Col.CheckMark], arg_168_1)
	else
		imgui.TextColored(imgui.GetStyle().Colors[imgui.Col.CheckMark], arg_168_0)
	end

	return var_168_3
end

function imgui.DisableButton(arg_169_0, arg_169_1)
	imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(0.5, 0.5, 0.5, 1))
	imgui.PushStyleColor(imgui.Col.ButtonHovered, imgui.ImVec4(0.5, 0.5, 0.5, 1))
	imgui.PushStyleColor(imgui.Col.ButtonActive, imgui.ImVec4(0.5, 0.5, 0.5, 1))

	local var_169_0 = imgui.Button(arg_169_0, arg_169_1)

	imgui.PopStyleColor(3)

	return var_169_0
end

function Clicked()
	return
end

function ImRGBA(arg_171_0, arg_171_1, arg_171_2, arg_171_3)
	return imgui.ImVec4(arg_171_0 / 255, arg_171_1 / 255, arg_171_2 / 255, arg_171_3 / 255)
end

ffiLib.cdef("    short GetKeyState(int nVirtKey);\n    bool GetKeyboardLayoutNameA(char* pwszKLID);\n    int GetLocaleInfoA(int Locale, int LCType, char* lpLCData, int cchData);\n")

local keyboardLayoutBufferSize = 32
local keyboardLayoutBuffer = ffiLib.new("char[?]", keyboardLayoutBufferSize)
local localeInfoBuffer = ffiLib.new("char[?]", keyboardLayoutBufferSize)

FontName = "Segoe UI"
FontSize = 11
FontFlag = 13

function InputFun ()
	while true do
		wait(0)

		if sampIsChatInputActive() and inputhelper.v then
			in1 = sampGetInputInfoPtr()
			in1 = getStructElement(in1, 8, 4)
			in2 = getStructElement(in1, 8, 4)
			in3 = getStructElement(in1, 12, 4)
			fib = in3 + 40
			fib2 = in2 + 5
			_, pID = sampGetPlayerIdByCharHandle(playerPed)
			name = sampGetPlayerNickname(pID)
			ping = sampGetPlayerPing(pID)
			score = sampGetPlayerScore(pID)
			color = sampGetPlayerColor(pID)
			capsState = ffiLib.C.GetKeyState(20)
			numState = ffiLib.C.GetKeyState(144)
			success = ffiLib.C.GetKeyboardLayoutNameA(keyboardLayoutBuffer)
			errorCode = ffiLib.C.GetLocaleInfoA(tonumber(ffiLib.string(keyboardLayoutBuffer), 16), 2, localeInfoBuffer, keyboardLayoutBufferSize)
			localName = ffiLib.string(localeInfoBuffer)
			text = string.format("| {bde0ff}%s {ffffff}| {%0.6x}%s {ffffff}| ID: {ff8533}%d {ffffff}| LvL: {ff8533}%d {ffffff}| Ping: %s | Caps: %s | {ffeeaa}%s{ffffff}", os.date("%H:%M:%S"), bit.band(color, 16777215), name, pID, score, getStrByPing(ping), getStrByState(capsState), string.match(localName, "([^%(]*)"))

			renderFontDrawText(InputHelp, text, fib2, fib, -1)
		end
	end
end

function getStrByState(arg_173_0)
	if arg_173_0 == 0 then
		return "{ff8533}OFF{ffffff}"
	end

	return "{85cf17}ON{ffffff}"
end

function getStrByPing(arg_174_0)
	if arg_174_0 < 100 then
		return string.format("{85cf17}%d{ffffff}", arg_174_0)
	elseif arg_174_0 < 150 then
		return string.format("{ff8533}%d{ffffff}", arg_174_0)
	end

	return string.format("{BF0000}%d{ffffff}", arg_174_0)
end

function samp_create_sync_data(arg_175_0, arg_175_1)
	local var_175_0 = require("ffi")
	local var_175_1 = require("sampfuncs")
	local var_175_2 = require("samp.raknet")

	require("samp.synchronization")

	arg_175_1 = arg_175_1 or true

	local var_175_3 = ({
		player = {
			"PlayerSyncData",
			var_175_2.PACKET.PLAYER_SYNC,
			sampStorePlayerOnfootData
		},
		vehicle = {
			"VehicleSyncData",
			var_175_2.PACKET.VEHICLE_SYNC,
			sampStorePlayerIncarData
		},
		passenger = {
			"PassengerSyncData",
			var_175_2.PACKET.PASSENGER_SYNC,
			sampStorePlayerPassengerData
		},
		aim = {
			"AimSyncData",
			var_175_2.PACKET.AIM_SYNC,
			sampStorePlayerAimData
		},
		trailer = {
			"TrailerSyncData",
			var_175_2.PACKET.TRAILER_SYNC,
			sampStorePlayerTrailerData
		},
		unoccupied = {
			"UnoccupiedSyncData",
			var_175_2.PACKET.UNOCCUPIED_SYNC
		},
		bullet = {
			"BulletSyncData",
			var_175_2.PACKET.BULLET_SYNC
		},
		spectator = {
			"SpectatorSyncData",
			var_175_2.PACKET.SPECTATOR_SYNC
		}
	})[arg_175_0]
	local var_175_4 = "struct " .. var_175_3[1]
	local var_175_5 = var_175_0.new(var_175_4, {})
	local var_175_6 = tonumber(var_175_0.cast("uintptr_t", var_175_0.new(var_175_4 .. "*", var_175_5)))

	if arg_175_1 then
		local var_175_7 = var_175_3[3]

		if var_175_7 then
			local var_175_8
			local var_175_9

			if arg_175_1 == true then
				local var_175_10

				var_175_10, var_175_9 = sampGetPlayerIdByCharHandle(PLAYER_PED)
			else
				var_175_9 = tonumber(arg_175_1)
			end

			var_175_7(var_175_9, var_175_6)
		end
	end

	local function var_175_11()
		local var_176_0 = raknetNewBitStream()

		raknetBitStreamWriteInt8(var_176_0, var_175_3[2])
		raknetBitStreamWriteBuffer(var_176_0, var_175_6, var_175_0.sizeof(var_175_5))
		raknetSendBitStreamEx(var_176_0, var_175_1.HIGH_PRIORITY, var_175_1.UNRELIABLE_SEQUENCED, 1)
		raknetDeleteBitStream(var_176_0)
	end

	local var_175_12 = {
		__index = function(arg_177_0, arg_177_1)
			return var_175_5[arg_177_1]
		end,
		__newindex = function(arg_178_0, arg_178_1, arg_178_2)
			var_175_5[arg_178_1] = arg_178_2
		end
	}

	return setmetatable({
		send = var_175_11
	}, var_175_12)
end

function theme1()
	local var_179_0 = imgui.GetStyle()
	local var_179_1 = var_179_0.Colors
	local var_179_2 = imgui.Col
	local var_179_3 = imgui.ImVec4
	local var_179_4 = imgui.ImVec2

	var_179_0.FramePadding = var_179_4(5, 5)
	var_179_0.WindowTitleAlign = imgui.ImVec2(0.5, 0.5)
	var_179_0.WindowPadding = var_179_4(8, 8)
	var_179_0.ChildWindowRounding = 9
	var_179_0.FrameRounding = 6
	var_179_1[var_179_2.Text] = var_179_3(0.95, 0.96, 0.98, 1)
	var_179_1[var_179_2.TextDisabled] = var_179_3(0.36, 0.42, 0.47, 1)
	var_179_1[var_179_2.WindowBg] = var_179_3(0.15, 0.18, 0.22, 0)
	var_179_1[var_179_2.ChildWindowBg] = var_179_3(0.15, 0.18, 0.22, 1)
	var_179_1[var_179_2.PopupBg] = var_179_3(0.08, 0.08, 0.08, 0.94)
	var_179_1[var_179_2.Border] = var_179_3(0.43, 0.43, 0.5, 0.5)
	var_179_1[var_179_2.BorderShadow] = var_179_3(0, 0, 0, 0)
	var_179_1[var_179_2.FrameBg] = var_179_3(0.2, 0.25, 0.29, 1)
	var_179_1[var_179_2.FrameBgHovered] = var_179_3(0.12, 0.2, 0.28, 1)
	var_179_1[var_179_2.FrameBgActive] = var_179_3(0.09, 0.12, 0.14, 1)
	var_179_1[var_179_2.TitleBg] = var_179_3(0.09, 0.12, 0.14, 0.65)
	var_179_1[var_179_2.TitleBgCollapsed] = var_179_3(0, 0, 0, 0.51)
	var_179_1[var_179_2.TitleBgActive] = var_179_3(0.08, 0.1, 0.12, 1)
	var_179_1[var_179_2.MenuBarBg] = var_179_3(0.15, 0.18, 0.22, 1)
	var_179_1[var_179_2.ScrollbarBg] = var_179_3(0.02, 0.02, 0.02, 0.39)
	var_179_1[var_179_2.ScrollbarGrab] = var_179_3(1.15, 0.28, 0.22, 1)
	var_179_1[var_179_2.ScrollbarGrabHovered] = var_179_3(0.18, 0.22, 0.25, 1)
	var_179_1[var_179_2.ScrollbarGrabActive] = var_179_3(0.09, 0.21, 0.31, 1)
	var_179_1[var_179_2.ComboBg] = var_179_3(0.2, 0.25, 0.29, 1)
	var_179_1[var_179_2.CheckMark] = var_179_3(1.15, 0.28, 0.22, 1)
	var_179_1[var_179_2.SliderGrab] = var_179_3(1.15, 0.18, 0.22, 1)
	var_179_1[var_179_2.SliderGrabActive] = var_179_3(1.15, 0.28, 0.22, 1)
	var_179_1[var_179_2.Button] = var_179_3(0.2, 0.25, 0.29, 1)
	var_179_1[var_179_2.ButtonHovered] = var_179_3(1.15, 0.18, 0.22, 1)
	var_179_1[var_179_2.ButtonActive] = var_179_3(1.15, 0.28, 0.22, 1)
	var_179_1[var_179_2.Header] = var_179_3(0.2, 0.25, 0.29, 0.55)
	var_179_1[var_179_2.HeaderHovered] = var_179_3(0.26, 0.59, 0.98, 0.8)
	var_179_1[var_179_2.HeaderActive] = var_179_3(0.26, 0.59, 0.98, 1)
	var_179_1[var_179_2.ResizeGrip] = var_179_3(0.26, 0.59, 0.98, 0.25)
	var_179_1[var_179_2.ResizeGripHovered] = var_179_3(0.26, 0.59, 0.98, 0.67)
	var_179_1[var_179_2.ResizeGripActive] = var_179_3(0.06, 0.05, 0.07, 1)
	var_179_1[var_179_2.CloseButton] = var_179_3(0.4, 0.39, 0.38, 0.16)
	var_179_1[var_179_2.CloseButtonHovered] = var_179_3(0.4, 0.39, 0.38, 0.39)
	var_179_1[var_179_2.CloseButtonActive] = var_179_3(0.4, 0.39, 0.38, 1)
	var_179_1[var_179_2.PlotLines] = var_179_3(0.61, 0.61, 0.61, 1)
	var_179_1[var_179_2.PlotLinesHovered] = var_179_3(1, 0.43, 0.35, 1)
	var_179_1[var_179_2.PlotHistogram] = var_179_3(0.9, 0.7, 0, 1)
	var_179_1[var_179_2.PlotHistogramHovered] = var_179_3(1, 0.6, 0, 1)
	var_179_1[var_179_2.TextSelectedBg] = var_179_3(0.25, 1, 0, 0.43)
	var_179_1[var_179_2.ModalWindowDarkening] = var_179_3(0.8, 0.8, 0.8, 0.15)
end
