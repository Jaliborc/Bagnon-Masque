local Masque = LibStub('Masque')
local art = [[Interface\AddOns\Bagnon_Masque\skins\sonata\square\]]
local border = {Texture = art .. 'border.tga', Width = 44, Height = 44}
local overlay = {Texture = art .. 'overlay.tga', Width = 44, Height = 44}

Masque:AddSkin('Sonata (Bagnon)', {
	API_VERSION = 120001,
	Author = 'Sonaza',
	Shape = 'Square',
	Version = '1.0.3',
	Backdrop = {Texture = art .. 'backdrop.tga', Width = 44, Height = 44},
	Icon = {Width = 32, Height = 32},
	Normal = {Texture = art .. 'normal.tga', Width = 44, Height = 44},
	Pushed = overlay,
	Checked = overlay,
	SlotHighlight = overlay,
	Highlight = {Texture = art .. 'border.tga', Width = 44, Height = 44, BlendMode = 'ADD'},
	Border = border,
	IconBorder = border,
	Gloss = {Texture = art .. 'gloss.tga', Width = 44, Height = 44},
	Cooldown = {Width = 32, Height = 32}
})
