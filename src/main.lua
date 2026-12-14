--[[
	Copyright 2011-2026 João Cardoso
	All Rights Reserved
--]]

local Masque = LibStub('Masque')
local Addon = Bagnon or Bagnonium
if not Addon then return end

for i, frameID in ipairs {'inventory', 'bank', 'guildbank'} do
	Masque:Group(Addon.Name, frameID .. ' - items')
	Masque:Group(Addon.Name, frameID .. ' - bags')
end


--[[ Scrap2 ]]--

local Spotlight = Scrap2 and Scrap2.Spotlight
local Tagging = nop

if Spotlight then
	Tagging = function(b)
		local icon = Spotlight.Buttons and Spotlight.Buttons[b]
		if icon then
			icon.Glow:SetTexture(b.IconBorder:GetTexture())
		end
	end

	hooksecurefunc(Spotlight, 'CreateTextures', function(self, b)
		self.Buttons[b].Glow:SetTexture(b.IconBorder:GetTexture())
		self.Buttons[b].Glow:SetAllPoints(b.IconBorder)
	end)
end


--[[ BagBrother ]]--

local Item, Bag = Addon.Item, Addon.Bag
local NewItem, NewBag = Item.New, Bag.New

function Item:New(...)
	local b = NewItem(self, ...)
	local name = b:GetName()

	Masque:Group(Addon.Name, b:GetFrameID() .. ' - items'):AddButton(b, {
		Normal = b:GetNormalTexture(),
		Pushed = b:GetPushedTexture(),
		Highlight = b:GetHighlightTexture(),
		Count = b.Count or _G[name .. 'Count'],
		Icon = b.icon or _G[name .. 'IconTexture'],
		IconBorder  = b.IconBorder,
		Cooldown = b.Cooldown,
	})


	b.IconGlow:SetAllPoints(b.IconBorder)
	b.IconGlow:SetTexture(b.IconBorder:GetTexture())

	hooksecurefunc(b.IconBorder, 'SetTexture', function(border)
		b.IconGlow:SetTexture(border:GetTexture())
		Tagging(b)
	end)

	return b
end

function Bag:New(...)
	local b = NewBag(self, ...)

	Masque:Group(Addon.Name, b:GetFrameID() .. ' - bags'):AddButton(b, {
		Normal = b:GetNormalTexture(),
		Highlight = b:GetHighlightTexture(),
		Pushed = b:GetPushedTexture(),
		Checked = b:GetCheckedTexture(),
		Count = b.Count,
		Icon = b.Icon,
	})

	return b
end