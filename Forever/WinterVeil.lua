RXPGuides.RegisterGuide([[
  #forever
  << Alliance
  #name Winter Veil
  #version 1
  #group Forever Holiday Guides

  step
    #completewith next
    .zone Ironforge >>Head to Ironforge
  step
    >>Buy |cRXP_LOOT_Ice Cold Milk|r from the |cRXP_FRIENDLY_ Innkeeper|r
    .collect 1179,1,7025,1
    .goto Ironforge,18.4,51.3
  step
    >>Talk to |cRXP_FRIENDLY_Goli Krumn|r (near the bank)
    .accept 7062 >>The Reason for the Season
    .goto Ironforge,30.3,59.4
    .target Goli Krumn
  step
    >>Talk to |cRXP_FRIENDLY_Wulmort Jinglepocket|r (outside the bank)
    .accept 7022 >>Greatfather Winter is Here!
    .goto Ironforge,33.5,67.2
    .target Wulmort Jinglepocket
  step
    >>Talk to |cRXP_FRIENDLY_Wulmort Jinglepocket|r
    .accept 7042 >>Stolen Winter Veil Treats
    .goto Ironforge,33.5,67.2
    .target Wulmort Jinglepocket
    .xp <30,1 -- Skips if below level 30
  step
    >>Talk to |cRXP_FRIENDLY_Wulmort Jinglepocket|r
    .accept 8762 >>Metzen the Reindeer
    .goto Ironforge,33.5,67.2
    .target Wulmort Jinglepocket
    .xp <40,1 -- Skips if below level 40
  step
    #completewith next
    >>Buy Ingredients and the Cooking Recipe
    >>From |cRXP_FRIENDLY_Wulmort Jinglepocket|r:
    .collect 17194,5
    >>|cRXP_WARN_IF YOU HAVEN'T LEARNED IT ALREADY|r:
    .collect 17200,1
    .goto Ironforge,33.4,67.6
    .target Wulmort Jinglepocket
  step
    #completewith next
    >>Buy from the Auction House
    .collect 6889,5
    .goto Ironforge,24.7,74.1
  step
    >>Cook |cRXP_LOOT_Gingerbread Cookies|r next to the brazier or create your own cooking fire.
    .goto Ironforge,33.61,65.46
    .collect 17197,5,7025,1
  step
    #completewith next
    >>Make sure you have these items for the next quest
    .collect 17197,5,7025,1
    .collect 1179,1,7025,1
  step
    >>Talk to |cRXP_FRIENDLY_Greatfather Winter|r
    .turnin 7022 >>Greatfather Winter is Here!
    .accept 7025
    .turnin 7025
    .goto Ironforge,33.15,65.46
    .target Greatfather Winter
  step
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r in The Hall of Explorers
    .turnin 7062 >>The Reason for the Season
    .accept 7063 >>The Feast of Winter Veil
    .goto Ironforge,77.5,11.8
    .target Historian Karnik
  step
    >>Go to The High Seat of Ironforge
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .turnin 7063 >>The Feast of Winter Veil
    .goto Ironforge,39.3,55.9
    .target King Magni Bronzebeard
  step
    #completewith next
    .isOnQuest 8762
    .fly Thorium Point
    .goto Ironforge,55.6,47.8
  step
    .isOnQuest 8762
    >>Open the |cRXP_LOOT_Smokywood Satchel|r in your bag
    >>Use the |cRXP_LOOT_Pouch of Reindeer Dust|r to free |cRXP_FRIENDLY_Metzen|r
    .complete 8762,1
    .use 21315
    .use 21211
    .goto Searing Gorge,68.8,34.2
    .target Metzen the Reindeer
  step
    #completewith StrangeSnowman
    .isOnQuest 8762
    .fly Southshore
    .goto Searing Gorge,37.9,30.8
  step
    #completewith StrangeSnowman
    .isNotOnQuest 8762
    .fly Southshore
    .goto Ironforge,55.6,47.8
    .xp <30,1
  step
    #label StrangeSnowman
    >>Talk to the |cRXP_FRIENDLY_Strange Snowman|r in Alterac Mountains.
    .turnin 7042 >>Stolen Winter Veil Treats
    .accept 7043 >>You're a Mean One...
    .goto Alterac Mountains,35.4,72.6
    .target Strange Snowman
    .xp <30,1
  step
    >>Kill |cRXP_ENEMY_The Abominable Greench|r. He has a 5-min re-spawn timer and has multiple spawn locations (see the map / follow the arrow).
    >>Loot him for the |cRXP_LOOT_Stolen Treats|r.
    .goto Alterac Mountains,35,69,0
    .goto Alterac Mountains,38,72,0
    .goto Alterac Mountains,40,67,0
    .goto Alterac Mountains,40,62,0
    .goto Alterac Mountains,32,47,0
    .goto Alterac Mountains,30,64,0
    .goto Alterac Mountains,29,60,0
    .goto Alterac Mountains,44,62
    .complete 7043,1
    .unitscan The Abominable Greench
    .target The Abominable Greench
    .xp <30,1
  step
    #completewith next
    .zone Ironforge >>Teleport to Ironforge << Mage
    .zone Ironforge >>Return to Ironforge << !Mage
    .xp <30,1
  step
    >>Talk to |cRXP_FRIENDLY_Wulmort Jinglepocket|r
    .turnin 7043 >>You're a Mean One...
    .accept 7045 >>A Smokywood Pastures' Thank You!
    .goto Ironforge,33.5,67.2
    .target Wulmort Jinglepocket
    .xp <30,1
  step
    .isOnQuest 8762
    >>Talk to |cRXP_FRIENDLY_Wulmort Jinglepocket|r
    .turnin 8762 >>Metzen the Reindeer
    .goto Ironforge,33.5,67.2
    .target Wulmort Jinglepocket
  step
    >>Talk to |cRXP_FRIENDLY_Wulmort Jinglepocket|r
    >>|cRXP_WARN_NOTE|r: Requires 300 Cooking and 5 gold. This step is skipped if your Cooking is below 300.
    .accept 8763 >>The Hero of the Day
    .goto Ironforge,33.5,67.2
    .target Wulmort Jinglepocket
    .isQuestTurnedIn 8762
    .skill cooking,<300,1
  step
    >>Talk to |cRXP_FRIENDLY_Greatfather Winter|r
    .turnin 7045 >>A Smokywood Pastures' Thank You!
    .goto Ironforge,33.1,65.5
    .target Greatfather Winter
    .xp <30,1
  step
    .isOnQuest 8763
    >>Buy |cRXP_LOOT_Deeprock Salt|r from the Auction House
    .collect 8150,1,8763,1
    .goto Ironforge,24.7,74.1
  step
    .isOnQuest 8763
    >>Click the |cRXP_FRIENDLY_Holly Preserver|r next to |cRXP_FRIENDLY_Wulmort Jinglepocket|r
    .turnin 8763 >>The Hero of the Day
    .goto Ironforge,35.0,68.2
  step
    >>Talk to the |cRXP_FRIENDLY_Wonderform Operator|r outside the gates of Ironforge
    >>|cRXP_WARN_NOTE|r: This quest is available from Dec 25th through the end of the event.
    .accept 8827 >>Winter's Presents
    .goto Dun Morogh,53.2,35.6
    .target Wonderform Operator
  step
    >>Talk to |cRXP_FRIENDLY_Greatfather Winter|r
    .turnin 8827 >>Winter's Presents
    .goto Ironforge,33.1,65.5
    .target Greatfather Winter
  step
    +Open the presents underneath the Winter Veil tree.
    >>|cRXP_WARN_NOTE|r: The presents are available from Dec 25th through the end of the event.
    .goto Ironforge,33.53,65.72
  step
    +CONGRATULATIONS!!! You have completed the Winter Veil guide.
]])

RXPGuides.RegisterGuide([[
  #forever
  << Horde
  #name Winter Veil
  #version 1
  #group Forever Holiday Guides

  step
    #completewith next
    .zone Orgrimmar >>Head to Orgrimmar
  step
    >>Buy |cRXP_LOOT_Ice Cold Milk|r from the |cRXP_FRIENDLY_ Innkeeper|r
    .collect 1179,1,6962,1
    .goto Orgrimmar,54.06,68.52
  step
    >>Talk to |cRXP_FRIENDLY_Furmund|r (near the bank)
    .accept 6964
    .goto Orgrimmar,50.9,65.3
    .target Furmund
  step
    >>Talk to |cRXP_FRIENDLY_Kaymard Copperpinch|r
    .accept 6961
    .goto Orgrimmar,53.22,66.5
    .target Kaymard Copperpinch
  step
    >>Talk to |cRXP_FRIENDLY_Kaymard Copperpinch|r
    .accept 6963
    .goto Orgrimmar,53.22,66.5
    .target Kaymard Copperpinch
    .xp <30,1 -- Skips if below level 30
  step
    >>Talk to |cRXP_FRIENDLY_Kaymard Copperpinch|r
    .accept 8746
    .goto Orgrimmar,53.22,66.5
    .target Kaymard Copperpinch
    .xp <40,1 -- Skips if below level 40
  step
    #completewith next
    >>Buy Ingredients and the Cooking Recipe
    >>From |cRXP_FRIENDLY_Penney Copperpinch|r:
    .collect 17194,5
    >>Holiday Recipe (|cRXP_WARN_if needed|r)
    .collect 17200,1
    .goto Orgrimmar,53.22,66.5
    .target Penney Copperpinch
  step
    #completewith next
    >>Buy from the Auction House
    .collect 6889,5
    .goto Orgrimmar,55.7,62.88
  step
    >>Cook |cRXP_LOOT_Gingerbread Cookies|r next to the bonfire or create your own cooking fire.
    .use 17200
    .goto Orgrimmar,54.48,70.81
    .collect 17197,5,6962,1
  step
    #completewith next
    >>Make sure you have these items for the next quest
    .collect 17197,5,6962,1
    .collect 1179,1,6962,1
  step
    >>Talk to |cRXP_FRIENDLY_Great-father Winter|r
    .turnin 6961
    .accept 6962
    .turnin 6962
    .goto Orgrimmar,52.53,68.94
    .target Great-father Winter
  step
    >>Talk to |cRXP_FRIENDLY_Sagorne Creststrider|r in the Valley of Wisdom
    .turnin 6964
    .accept 7061
    .goto Orgrimmar,38.7,35.9
    .target Sagorne Creststrider
  step << Mage
    #completewith next
    .zone Thunder Bluff >>Teleport to Thunder Bluff
  step << !Mage
    #completewith next
    .fly Thunder Bluff
    .goto Orgrimmar,45.23,63.73
  step
    >>Talk to |cRXP_FRIENDLY_Cairne Bloodhoof|r
    .turnin 7061
    .goto Thunder Bluff,59.8,51.6
    .target Cairne Bloodhoof
  step
    #completewith next
    .isOnQuest 8746
    .fly Gadgetzan
    .goto Thunder Bluff,46.83,49.84
  step
    .isOnQuest 8746
    >>Open the |cRXP_LOOT_Smokywood Satchel|r in your bag
    >>Use the |cRXP_LOOT_Pouch of Reindeer Dust|r to free |cRXP_FRIENDLY_Metzen|r
    .complete 8746,1
    .use 21315
    .use 21211
    .goto Tanaris,73.2,48.0
    .target Metzen the Reindeer
  step
    #completewith next
    .zone Undercity >>Teleport to Undercity << Mage
    .zone Undercity >>Head to Undercity << !Mage
    .xp <30,1
  step
    #completewith next
    .fly Tarren Mill
    .goto Undercity,63.21,48.42
    .xp <30,1
  step
    >>Talk to the |cRXP_FRIENDLY_Strange Snowman|r in Alterac Mountains.
    .turnin 6963
    .accept 6983
    .goto Alterac Mountains,35.4,72.6
    .target Strange Snowman
    .xp <30,1
  step
    >>Kill |cRXP_ENEMY_The Abominable Greench|r. He has a 5-min re-spawn timer and has multiple spawn locations (see the map / follow the arrow).
    >>Loot him for the |cRXP_LOOT_Stolen Treats|r.
    .goto Alterac Mountains,35,69,0
    .goto Alterac Mountains,38,72,0
    .goto Alterac Mountains,40,67,0
    .goto Alterac Mountains,40,62,0
    .goto Alterac Mountains,32,47,0
    .goto Alterac Mountains,30,64,0
    .goto Alterac Mountains,29,60,0
    .goto Alterac Mountains,44,62
    .complete 6983,1
    .unitscan The Abominable Greench
    .target The Abominable Greench
    .xp <30,1
  step
    #completewith next
    .zone Orgrimmar >>Teleport to Orgrimmar << Mage
    .zone Orgrimmar >>Head to Orgrimmar << !Mage
    .xp <30,1
  step
    >>Return to |cRXP_FRIENDLY_Kaymard Copperpinch|r
    .turnin 6983
    .accept 6984
    .goto Orgrimmar,53.22,66.5
    .target Kaymard Copperpinch
    .xp <30,1
  step
    .isOnQuest 8746
    >>Talk to |cRXP_FRIENDLY_Kaymard Copperpinch|r
    .turnin 8746
    .goto Orgrimmar,53.22,66.5
    .target Kaymard Copperpinch
  step
    >>Talk to |cRXP_FRIENDLY_Kaymard Copperpinch|r
    >>|cRXP_WARN_NOTE|r: Requires 300 Cooking and 5 gold. This step is skipped if your Cooking is below 300.
    .accept 8799
    .goto Orgrimmar,53.22,66.5
    .target Kaymard Copperpinch
    .isQuestTurnedIn 8746
    .skill cooking,<300,1
  step
    >>Talk to |cRXP_FRIENDLY_Great-father Winter|r
    .turnin 6984
    .goto Orgrimmar,52.53,68.94
    .target Great-father Winter
    .xp <30,1
  step
    .isOnQuest 8799
    >>Buy |cRXP_LOOT_Deeprock Salt|r from the Auction House
    .collect 8150,1,8799,1
    .goto Orgrimmar,55.7,62.88
  step
    .isOnQuest 8799
    >>Click the |cRXP_FRIENDLY_Holly Preserver|r next to |cRXP_FRIENDLY_Kaymard Copperpinch|r
    .turnin 8799
    .goto Orgrimmar,53.6,67.2
  step
    #completewith next
    .zone Orgrimmar >>Teleport to Orgrimmar << Mage
    .zone Orgrimmar >>Head to Orgrimmar << !Mage
  step
    >>Talk to the |cRXP_FRIENDLY_Wonderform Operator|r outside Orgrimmar by the zeppelin tower
    >>|cRXP_WARN_NOTE|r: This quest is available from Dec 25th through the end of the event.
    .accept 8828
    .goto Durotar,50.0,13.6
    .target Wonderform Operator
  step
    >>Talk to |cRXP_FRIENDLY_Great-father Winter|r
    .turnin 8828
    .goto Orgrimmar,52.53,68.94
    .target Great-father Winter
  step
    +Open the presents underneath the Winter Veil tree.
    >>|cRXP_WARN_NOTE|r: The presents are available from Dec 25th through the end of the event.
    .goto Orgrimmar,52.25,69.97
  step
    +CONGRATULATIONS!!! You have completed the Winter Veil guide.
]])