@{
    Name        = 'Hide Shop Ads'
    Description = 'Hides the shop ads in the main menu: the large bundle ad, the Reborn Collection and Winter Pack buttons, the Jade BUY button and sale popup, and the ads on the matchmaking screen. The Store button still works.'
    Type        = 'UI'
    Badge       = 'test'

    Targets = @(
        @{ Path = 'ui/scripts/fe3/main.lua'; Size = 0 }
        @{ Path = 'ui/scripts/fe3/matchmaking.lua'; Size = 0 }
        @{ Path = 'ui/scripts/fe3/jade_sale.lua'; Size = 0 }
        @{ Path = 'ui/fe3/templates/system_bar_templates.package'; Size = 0 }
    )

    # Every line is looked for in every file above; each of them is in one file only.
    Patches = @(
        # main.lua: the large bundle ad on the left
        @{
            Find    = 'available = function() return Main.marketplaceAnnounceEnabled end,'
            Replace = 'available = function() return false end,'
        }
        # main.lua: the Reborn Collection button
        @{
            Find    = 'available = function() return StarterPackage and StarterPackage.HasValuePacks and StarterPackage:HasValuePacks() end,'
            Replace = 'available = function() return false end,'
        }
        # main.lua: the Winter Pack button
        @{
            Find    = 'available = function() return StarterPackage and StarterPackage.HasWinterPack and StarterPackage:HasWinterPack() end,'
            Replace = 'available = function() return false end,'
        }
        # matchmaking.lua: always take the path that hides the three ads (the game uses it for the Battlecup card)
        @{
            Find    = 'if Battlecup and Battlecup.IsCardVisible and Battlecup:IsCardVisible() then'
            Replace = 'if true then'
        }
        # jade_sale.lua: never a Jade sale to advertise
        @{
            Find    = 'return now >= SALE.startsAt and now < SALE.endsAt'
            Replace = 'return false'
        }
        # system_bar_templates.package: the BUY button next to the Jade amount (the game hides it itself on narrow screens)
        @{
            Find    = 'onloadlua="if Main:IsNarrow() then self:SetVisible(0) end"'
            Replace = 'onloadlua="self:SetVisible(0)"'
        }
        # system_bar_templates.package: the sparkles that draw attention to the Jade icon
        @{
            Find    = "self:SetEffect('/ui/effects/jade_purchase_idle_attention.effect')"
            Replace = "self:SetEffect('')"
        }
        @{
            Find    = "self:SetEffect('/ui/effects/jade_purchase_cta.effect')"
            Replace = "self:SetEffect('')"
        }
    )
    Added       = '2027-01-01'
}
