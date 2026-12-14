local Masque = LibStub('Masque')
local art = [[Interface\AddOns\Bagnon_Masque\skins\diablo\]]

local function register(shape, frameSize, iconSize, round)
	local prefix = art .. shape:lower() ..'/'
	local backdrop = round and (art .. 'circle/') or prefix

	local border = {Texture = prefix .. 'border.tga', Width = frameSize, Height = frameSize}
	local overlay = {Texture = prefix .. 'overlay.tga', Width = frameSize, Height = frameSize}

	Masque:AddSkin('Diablo III ' .. shape .. ' (Bagnon)', {
		API_VERSION = 120001,
		Author = 'Blizzard Entertainment',
		Shape = shape,
		Version = '1.6',
		Backdrop = {Texture = backdrop .. 'backdrop.tga', Width = iconSize, Height = iconSize},
		Icon = {Width = iconSize, Height = iconSize, UseMask = round},
		Mask = round and {Texture = backdrop .. 'backdrop.tga', Width = iconSize, Height = iconSize},
		Normal = {Texture = prefix .. 'normal.tga', Width = frameSize, Height = frameSize},
		Pushed = overlay,
		Checked = overlay,
		SlotHighlight = overlay,
		Highlight = {Texture = prefix .. 'highlight.tga', Width = frameSize, Height = frameSize},
		Border = border,
		IconBorder = border,
		Gloss = {Texture = backdrop .. 'gloss.tga', Width = iconSize, Height = iconSize},
		Cooldown = {Width = iconSize, Height = iconSize}
	})
end

register('Square', 36, 34)
register('Circle', 36, 32, true)
register('Spiked', 42, 32, true)
