@{
    Name        = 'No News Popup'
    Description = 'Stops the news page (Message of the Day) from opening by itself when you log in. The News button at the top still opens it.'
    Type        = 'UI'
    Badge       = 'test'

    Targets = @(
        @{ Path = 'ui/scripts/fe3/login.lua'; Size = 0 }
    )

    Patches = @(
        @{
            Find    = "Main:FSPanelToggle('motd')"
            Replace = 'Main:RestoreStadiumWidgets()'
        }
    )
    Added       = '2027-01-01'
}
