local Masque = LibStub('Masque')
local art = [[Interface\AddOns\Bagnon_Masque\skins\shadowlands\hexagon\]]
local checked = {Texture = art .. 'checked.tga', Width = 48, Height = 48}
local mask = {Texture = art .. 'cooldown.tga', Width = 48, Height = 48}

Masque:AddSkin('Shadowlands (Bagnon)', {
	API_VERSION = 120001,
	Author = 'Blizzard Entertainment',
	Shape = 'Hexagon',
	Version = '1.2',
	Backdrop = {Texture = art .. 'backdrop.tga', Width = 48, Height = 48},
	Mask = mask,
	Icon = {Width = 34, Height = 36, UseMask = true},
	Normal = {
		Texture = art .. 'normal.tga',
		EmptyTexture = art .. 'empty.tga',
		Width = 48, Height = 48
	},
	Pushed = {Texture = art .. 'pushed.tga', Width = 48, Height = 48},
	Checked = checked,
	SlotHighlight = checked,
	Highlight = {Texture = art .. 'highlight.tga', Width = 48, Height = 48},
	Border = checked,
	IconBorder = checked,
	Cooldown = {Texture = art .. 'cooldown.tga', Width = 48, Height = 48}
})
