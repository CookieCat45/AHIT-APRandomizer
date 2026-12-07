class Archipelago_HUDElementSaveIndicator extends Hat_HUDElement
	dependson(Archipelago_SlotData);

var Texture2D APIcon;
var int LastSaveIndex;
var float PosX;
var float PosY;
var float Scale;
var float TextScale;
var Archipelago_SlotData SlotData;
var Hat_SaveGame Save;

function bool Render(HUD H)
{
	local float scale1;
	local Hat_HUDMenuMainMenu menuHud;

	if (!Super.Render(H))
        return false;

	menuHud = Hat_HUDMenuMainMenu(Hat_HUD(H).GetHUD(class'Hat_HUDMenuMainMenu', true));
    if (menuHud == None || menuHud.MenuIndex != EHUDMainMenu_FileSelect)
    {
        return false;
    }
	
	if (SlotData == None)
	{
		SlotData = new class'Archipelago_SlotData';
	}
	
	if (LastSaveIndex != menuHud.CurrentFile)
	{
		// player switched the save file, change info accordingly
		LastSaveIndex = menuHud.CurrentFile;
		SlotData.Initialized = false;
		Save = `SaveManager.GetCurrentSaveData();
		if (Save == None || Save.CreationTimeStamp == 0)
			return false;
			
		if (!class'Archipelago_GameMod'.static.HasAPBit("ArchipelagoEnabled", 1, Save))
			return false;
			
		if (class'Engine'.static.BasicLoadObject(SlotData, "APSlotData/slot_data"$Save.CreationTimeStamp, false, class'Archipelago_GameMod'.const.SlotDataVersion))
		{
			SlotData.Initialized = true;
		}
		else
		{
			return false;
		}
	}
	
	if (!SlotData.Initialized || Save == None)
	{
		return false;
	}
    
    scale1 = FMin(H.Canvas.ClipX, H.Canvas.ClipY)*Scale;
	H.Canvas.SetDrawColor(255, 255, 255);
    DrawCenter(H, H.Canvas.ClipX*PosX, H.Canvas.ClipY*PosY, scale1, scale1, APIcon);
	DrawBorderedText(H.Canvas, SlotData.PlayerNames[SlotData.PlayerSlot], H.Canvas.ClipX*PosX, H.Canvas.ClipY*PosY, TextScale);
    return true;
}

defaultproperties
{
    APIcon = Texture2D'APRandomizer_contentNew.logo_new';
    RealTime = true;
	LastSaveIndex = -1;
	PosX = 0.18;
	PosY = 0.075;
	Scale = 0.1;
	TextScale = 0.4;
}
