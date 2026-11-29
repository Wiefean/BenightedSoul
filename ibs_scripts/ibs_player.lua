--角色

local mod = Isaac_BenightedSoul

local function Load(fileName)
	return include('ibs_scripts.players.'..fileName)
end

mod.IBS_Player = {
	BIsaac = Load('bisaac'),
	BMaggy = Load('bmaggy'),
	BCBA = Load('bcain_and_babel'),
	BJudas = Load('bjudas'),
	BXXX = Load('bxxx'),
	BEve = Load('beve'),
	BSamson = Load('bsamson'),
	BAzazel = Load('bazazel'),
	BLazarus = Load('blazarus'),
	BEden = Load('beden'),
	BLost = Load('blost'),
	BKeeper = Load('bkeeper'),
	BApollyon = Load('bapollyon'),
	BForgotten = Load('bforgotten'),
	BBeth = Load('bbeth'),
}

