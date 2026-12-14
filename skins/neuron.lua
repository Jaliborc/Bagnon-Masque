local Masque = LibStub('Masque')
local art = [[Interface\AddOns\Bagnon_Masque\skins\neuron\square\]]
local border = {Texture = art .. 'border.tga', Width = 40, Height = 40}
local overlay = {Texture = art .. 'overlay.tga', Width = 40, Height = 40}

Masque:AddSkin('Neuron (Bagnon)', {
	API_VERSION = 120001,
	Author = 'Britt W. Yazel',
	Shape = 'Square',
	Version = '1.1.4',
	Backdrop = {Texture = art .. 'backdrop.tga', Width = 40, Height = 40},
	Icon = {Width = 31, Height = 31},
	Normal = {Texture = art .. 'normal.tga', Width = 40, Height = 40},
	Pushed = overlay,
	Checked = overlay,
	SlotHighlight = overlay,
	Highlight = {Texture = art .. 'highlight.tga', Width = 40, Height = 40},
	Border = border,
	IconBorder = border,
	Gloss = {Texture = art .. 'gloss.tga', Width = 40, Height = 40},
	Cooldown = {Width = 31, Height = 31}
})
