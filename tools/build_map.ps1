# tools/build_map.ps1
# Programmatically builds the entire stylized low-poly Chronos Vault map into default.project.json

$project = [ordered]@{
    "name" = "ChronosVault"
    "tree" = [ordered]@{
        "`$className" = "DataModel"
        "ReplicatedStorage" = [ordered]@{
            "`$className" = "ReplicatedStorage"
            "Shared" = [ordered]@{
                "`$path" = "src/shared"
            }
        }
        "ServerScriptService" = [ordered]@{
            "`$path" = "src/server"
        }
        "StarterPlayer" = [ordered]@{
            "`$className" = "StarterPlayer"
            "StarterPlayerScripts" = [ordered]@{
                "`$path" = "src/client"
            }
        }
        "Workspace" = [ordered]@{
            "`$className" = "Workspace"
            "EggSpawns" = [ordered]@{
                "`$className" = "Folder"
            }
            "ChronosMap" = [ordered]@{
                "`$className" = "Folder"
                "Lobby" = [ordered]@{ "`$className" = "Folder" }
                "Plots" = [ordered]@{ "`$className" = "Folder" }
                "Props" = [ordered]@{ "`$className" = "Folder" }
                "Zones" = [ordered]@{
                    "`$className" = "Folder"
                    "Zone1_Stardust" = [ordered]@{ "`$className" = "Folder" }
                    "Zone2_Solar"    = [ordered]@{ "`$className" = "Folder" }
                    "Zone3_Void"     = [ordered]@{ "`$className" = "Folder" }
                    "Zone4_Core"     = [ordered]@{ "`$className" = "Folder" }
                }
            }
        }
    }
}

$lobby = $project["tree"]["Workspace"]["ChronosMap"]["Lobby"]
$plots = $project["tree"]["Workspace"]["ChronosMap"]["Plots"]
$props = $project["tree"]["Workspace"]["ChronosMap"]["Props"]
$zones = $project["tree"]["Workspace"]["ChronosMap"]["Zones"]

function Add-Part {
    param(
        [Parameter(Mandatory=$true)] $Folder,
        [Parameter(Mandatory=$true)] [string] $Name,
        [Parameter(Mandatory=$true)] [double] $SizeX,
        [Parameter(Mandatory=$true)] [double] $SizeY,
        [Parameter(Mandatory=$true)] [double] $SizeZ,
        [Parameter(Mandatory=$true)] [double] $PosX,
        [Parameter(Mandatory=$true)] [double] $PosY,
        [Parameter(Mandatory=$true)] [double] $PosZ,
        [Parameter(Mandatory=$true)] [double] $ColorR,
        [Parameter(Mandatory=$true)] [double] $ColorG,
        [Parameter(Mandatory=$true)] [double] $ColorB,
        [string] $Material = "SmoothPlastic",
        [string] $Shape = $null,
        [double] $Transparency = 0
    )

    $partProperties = [ordered]@{
        "Size" = @([double]$SizeX, [double]$SizeY, [double]$SizeZ)
        "Position" = @([double]$PosX, [double]$PosY, [double]$PosZ)
        "Anchored" = $true
        "Color" = @([double]$ColorR, [double]$ColorG, [double]$ColorB)
        "Material" = $Material
    }
    if ($Shape) {
        $partProperties["Shape"] = $Shape
    }
    if ($Transparency -gt 0) {
        $partProperties["Transparency"] = [double]$Transparency
    }

    $Folder[$Name] = [ordered]@{
        "`$className" = "Part"
        "`$properties" = $partProperties
    }
}

# -------------------------------------------------------------
# 1. LOBBY ISLAND WITH CLIFFS & COBBLESTONE ROADS
# -------------------------------------------------------------
# Main Island Surface
Add-Part $lobby "LobbyGround" 140 4 90 0 16 -135 0.08 0.06 0.14 -Material "Slate"
# Island Cliff Underbelly
Add-Part $lobby "LobbyCliff1" 134 8 84 0 10 -135 0.05 0.04 0.08 -Material "Slate"
Add-Part $lobby "LobbyCliff2" 120 10 70 0 2 -135 0.03 0.02 0.05 -Material "Slate"

# Cobblestone Walkways
Add-Part $lobby "MainPlazaRoad" 16 0.2 55 0 18.1 -135 0.25 0.22 0.32 -Material "Cobblestone"
Add-Part $lobby "RoadToRebirth" 45 0.2 10 25 18.1 -145 0.25 0.22 0.32 -Material "Cobblestone"
Add-Part $lobby "RoadToShops"   45 0.2 10 -25 18.1 -145 0.25 0.22 0.32 -Material "Cobblestone"

# Spawns (Carved Stone Runes)
for ($i = -2; $i -le 2; $i++) {
    $spName = "SpawnPad_" + ($i + 3)
    $sX = [double]($i * 14)
    Add-Part $lobby $spName 7 0.5 7 $sX 18.2 -165 0 0.85 1 -Material "Neon"
}

# -------------------------------------------------------------
# 2. STYLIZED SPEED LAB (Blacksmith / Alchemy Shop)
# -------------------------------------------------------------
$spX = -48.0
$spZ = -145.0
$spY = 18.0

# Foundation & Walls
Add-Part $lobby "SpeedShop_Floor" 18 1 12 $spX ($spY + 0.5) $spZ 0.2 0.18 0.25 -Material "Cobblestone"
Add-Part $lobby "SpeedShop_BackWall" 18 12 1.5 $spX ($spY + 6.5) ($spZ - 5) 0.25 0.16 0.1 -Material "WoodPlanks"
Add-Part $lobby "SpeedShop_LeftWall" 1.5 12 11 ($spX - 8.25) ($spY + 6.5) $spZ 0.25 0.16 0.1 -Material "WoodPlanks"
Add-Part $lobby "SpeedShop_RightWall" 1.5 12 11 ($spX + 8.25) ($spY + 6.5) $spZ 0.25 0.16 0.1 -Material "WoodPlanks"
# Timber Corner Beams
Add-Part $lobby "SpeedShop_BeamFL" 1.8 13 1.8 ($spX - 8.5) ($spY + 7.0) ($spZ + 5.5) 0.18 0.1 0.05 -Material "WoodPlanks"
Add-Part $lobby "SpeedShop_BeamFR" 1.8 13 1.8 ($spX + 8.5) ($spY + 7.0) ($spZ + 5.5) 0.18 0.1 0.05 -Material "WoodPlanks"
# Service Counter
Add-Part $lobby "SpeedShop" 15 4 3 $spX ($spY + 2.5) ($spZ + 4) 0.35 0.22 0.12 -Material "WoodPlanks"
Add-Part $lobby "SpeedShop_CounterTop" 16 0.5 3.6 $spX ($spY + 4.75) ($spZ + 4) 0 0.85 1 -Material "Neon"

# Striped Canopy Awning (Cyan & White)
for ($a = 0; $a -lt 5; $a++) {
    $awnName = "SpeedShop_Awning_" + $a
    $awnX = [double]($spX - 6.4 + ($a * 3.2))
    $awnY = [double]($spY + 11.5)
    $awnZ = [double]($spZ + 3.0)
    if ($a % 2 -eq 0) {
        Add-Part $lobby $awnName 3.2 0.6 6 $awnX $awnY $awnZ 0 0.9 1 -Material "SmoothPlastic"
    } else {
        Add-Part $lobby $awnName 3.2 0.6 6 $awnX $awnY $awnZ 0.95 0.95 0.95 -Material "SmoothPlastic"
    }
}
# Tiled Slate Roof
Add-Part $lobby "SpeedShop_Roof" 20 2 14 $spX ($spY + 13.5) $spZ 0.12 0.08 0.18 -Material "Slate"

# -------------------------------------------------------------
# 3. STYLIZED VAULT PERKS SHOP (Adventurers' Guild)
# -------------------------------------------------------------
$vpX = -20.0
$vpZ = -115.0
$vpY = 18.0

Add-Part $lobby "PerksShop_Floor" 18 1 12 $vpX ($spY + 0.5) $vpZ 0.2 0.18 0.25 -Material "Cobblestone"
Add-Part $lobby "PerksShop_BackWall" 18 12 1.5 $vpX ($vpY + 6.5) ($vpZ - 5) 0.25 0.16 0.1 -Material "WoodPlanks"
Add-Part $lobby "PerksShop_LeftWall" 1.5 12 11 ($vpX - 8.25) ($vpY + 6.5) $vpZ 0.25 0.16 0.1 -Material "WoodPlanks"
Add-Part $lobby "PerksShop_RightWall" 1.5 12 11 ($vpX + 8.25) ($vpY + 6.5) $vpZ 0.25 0.16 0.1 -Material "WoodPlanks"
Add-Part $lobby "PerksShop_BeamFL" 1.8 13 1.8 ($vpX - 8.5) ($vpY + 7.0) ($vpZ + 5.5) 0.18 0.1 0.05 -Material "WoodPlanks"
Add-Part $lobby "PerksShop_BeamFR" 1.8 13 1.8 ($vpX + 8.5) ($vpY + 7.0) ($vpZ + 5.5) 0.18 0.1 0.05 -Material "WoodPlanks"
Add-Part $lobby "PerksShop" 15 4 3 $vpX ($vpY + 2.5) ($vpZ + 4) 0.35 0.22 0.12 -Material "WoodPlanks"
Add-Part $lobby "PerksShop_CounterTop" 16 0.5 3.6 $vpX ($vpY + 4.75) ($vpZ + 4) 1 0.7 0 -Material "Neon"

# Striped Awning (Gold & Royal Purple)
for ($a = 0; $a -lt 5; $a++) {
    $awnName = "PerksShop_Awning_" + $a
    $awnX = [double]($vpX - 6.4 + ($a * 3.2))
    $awnY = [double]($vpY + 11.5)
    $awnZ = [double]($vpZ + 3.0)
    if ($a % 2 -eq 0) {
        Add-Part $lobby $awnName 3.2 0.6 6 $awnX $awnY $awnZ 1 0.75 0 -Material "SmoothPlastic"
    } else {
        Add-Part $lobby $awnName 3.2 0.6 6 $awnX $awnY $awnZ 0.55 0.1 0.8 -Material "SmoothPlastic"
    }
}
Add-Part $lobby "PerksShop_Roof" 20 2 14 $vpX ($vpY + 13.5) $vpZ 0.12 0.08 0.18 -Material "Slate"

# -------------------------------------------------------------
# 4. THE GREAT DEPOSIT VAULT (The Royal Treasury)
# -------------------------------------------------------------
$dpX = 0.0
$dpZ = -115.0
$dpY = 18.0

# Tiered Steps
Add-Part $lobby "Deposit_Step1" 26 1.5 26 $dpX ($dpY + 0.5) $dpZ 0.3 0.28 0.38 -Material "Cobblestone" -Shape "Cylinder"
Add-Part $lobby "Deposit_Step2" 22 1.5 22 $dpX ($dpY + 1.5) $dpZ 0.4 0.36 0.48 -Material "Cobblestone" -Shape "Cylinder"
# Golden Glowing Vault Disc
Add-Part $lobby "DepositPad" 18 0.6 18 $dpX ($dpY + 2.4) $dpZ 1 0.84 0 -Material "Neon" -Shape "Cylinder"
# 4 Golden Pillars with Braziers
Add-Part $lobby "VaultPillar_NW" 3 14 3 ($dpX - 11) ($dpY + 7.0) ($dpZ - 11) 0.85 0.65 0.1 -Material "Metal"
Add-Part $lobby "VaultPillar_NE" 3 14 3 ($dpX + 11) ($dpY + 7.0) ($dpZ - 11) 0.85 0.65 0.1 -Material "Metal"
Add-Part $lobby "VaultPillar_SW" 3 14 3 ($dpX - 11) ($dpY + 7.0) ($dpZ + 11) 0.85 0.65 0.1 -Material "Metal"
Add-Part $lobby "VaultPillar_SE" 3 14 3 ($dpX + 11) ($dpY + 7.0) ($dpZ + 11) 0.85 0.65 0.1 -Material "Metal"

# -------------------------------------------------------------
# 5. REBIRTH SANCTUARY (Runic Stone Henge Altar)
# -------------------------------------------------------------
$rbX = 48.0
$rbZ = -145.0
$rbY = 18.0

Add-Part $lobby "RebirthBase" 22 1.5 22 $rbX ($rbY + 0.5) $rbZ 0.2 0.15 0.3 -Material "Cobblestone" -Shape "Cylinder"
Add-Part $lobby "RebirthAltar" 14 2.5 14 $rbX ($rbY + 2.0) $rbZ 1 0.2 0.8 -Material "Neon" -Shape "Cylinder"
# 6 Surrounding Stone Henge Obelisks
for ($i = 0; $i -lt 6; $i++) {
    $ang = ($i / 6.0) * [Math]::PI * 2.0
    $obX = [double]($rbX + [Math]::Cos($ang) * 9.5)
    $obZ = [double]($rbZ + [Math]::Sin($ang) * 9.5)
    $obName = "RebirthObelisk_" + $i
    Add-Part $lobby $obName 2.5 10 2.5 $obX ($rbY + 6.0) $obZ 0.25 0.18 0.35 -Material "Slate"
}

# -------------------------------------------------------------
# 6. THE HATCHERY RANCH (6 Fenced Player Plots)
# -------------------------------------------------------------
$plotsCoords = @(
    @(-45.0, -200.0),
    @(-15.0, -200.0),
    @( 15.0, -200.0),
    @( 45.0, -200.0),
    @(-30.0, -232.0),
    @( 30.0, -232.0)
)

for ($p = 0; $p -lt 6; $p++) {
    $pX = [double]$plotsCoords[$p][0]
    $pZ = [double]$plotsCoords[$p][1]
    $pY = 18.0
    $plotNum = $p + 1

    # Plot Pasture
    Add-Part $plots ("Plot_" + $plotNum) 24 1.5 24 $pX ($pY + 0.5) $pZ 0.12 0.18 0.12 -Material "Slate"
    # Wooden Fences around 3 sides (Back, Left, Right)
    Add-Part $plots ("PlotFence_N_" + $plotNum) 24 3 0.8 $pX ($pY + 2.5) ($pZ - 12.0) 0.4 0.25 0.12 -Material "WoodPlanks"
    Add-Part $plots ("PlotFence_W_" + $plotNum) 0.8 3 24 ($pX - 12.0) ($pY + 2.5) $pZ 0.4 0.25 0.12 -Material "WoodPlanks"
    Add-Part $plots ("PlotFence_E_" + $plotNum) 0.8 3 24 ($pX + 12.0) ($pY + 2.5) $pZ 0.4 0.25 0.12 -Material "WoodPlanks"
    # Cobblestone pathway inside plot
    Add-Part $plots ("PlotPath_" + $plotNum) 4 0.2 10 $pX ($pY + 1.4) ($pZ + 6.0) 0.3 0.3 0.38 -Material "Cobblestone"
    # Incubator Pedestal
    Add-Part $plots ("PlotIncubator_" + $plotNum) 6 1 6 $pX ($pY + 1.8) ($pZ - 4.0) 0 0.9 1 -Material "Neon" -Shape "Cylinder"
    # Signpost
    Add-Part $plots ("PlotSign_" + $plotNum) 1 5 1 ($pX + 10.0) ($pY + 3.5) ($pZ + 11.0) 0.35 0.22 0.1 -Material "WoodPlanks"
}

# -------------------------------------------------------------
# 7. PROPS & NATURE (Trees, Benches, Lanterns)
# -------------------------------------------------------------
$treeLocs = @(
    @(-25.0, 18.0, -170.0),
    @( 25.0, 18.0, -170.0),
    @(-55.0, 18.0, -125.0),
    @( 55.0, 18.0, -125.0),
    @(-15.0, 18.0, -130.0),
    @( 15.0, 18.0, -130.0),
    @(-60.0, 18.0, -160.0),
    @( 60.0, 18.0, -160.0)
)

for ($t = 0; $t -lt $treeLocs.Length; $t++) {
    $tX = [double]$treeLocs[$t][0]
    $tY = [double]$treeLocs[$t][1]
    $tZ = [double]$treeLocs[$t][2]
    # Trunk
    Add-Part $props ("TreeTrunk_" + $t) 2.2 10 2.2 $tX ($tY + 5.0) $tZ 0.3 0.18 0.1 -Material "WoodPlanks"
    # Foliage Canopy (Layered Low-Poly)
    if ($t % 2 -eq 0) {
        Add-Part $props ("TreeFoliage1_" + $t) 9 6 9 $tX ($tY + 11.0) $tZ 0 0.8 0.6 -Material "SmoothPlastic"
        Add-Part $props ("TreeFoliage2_" + $t) 6 5 6 $tX ($tY + 15.0) $tZ 0 0.8 0.6 -Material "SmoothPlastic"
    } else {
        Add-Part $props ("TreeFoliage1_" + $t) 9 6 9 $tX ($tY + 11.0) $tZ 0.6 0.15 0.9 -Material "SmoothPlastic"
        Add-Part $props ("TreeFoliage2_" + $t) 6 5 6 $tX ($tY + 15.0) $tZ 0.6 0.15 0.9 -Material "SmoothPlastic"
    }
}

# Street Lantern Posts
$lampLocs = @(
    @(-8.0, 18.0, -120.0),
    @( 8.0, 18.0, -120.0),
    @(-8.0, 18.0, -145.0),
    @( 8.0, 18.0, -145.0)
)
for ($l = 0; $l -lt $lampLocs.Length; $l++) {
    $lX = [double]$lampLocs[$l][0]
    $lY = [double]$lampLocs[$l][1]
    $lZ = [double]$lampLocs[$l][2]
    Add-Part $props ("LampPost_" + $l) 1 12 1 $lX ($lY + 6.0) $lZ 0.2 0.2 0.25 -Material "Metal"
    Add-Part $props ("Lantern_" + $l)  2.5 2.5 2.5 $lX ($lY + 12.0) $lZ 1 0.85 0.3 -Material "Neon"
}

# -------------------------------------------------------------
# 8. TRANSIT CYBER BRIDGE
# -------------------------------------------------------------
Add-Part $lobby "CyberBridge" 18 2 44 0 10 -78 0.18 0.14 0.28 -Material "Metal"
Add-Part $lobby "BridgeRailL" 1.2 3.5 44 -9 12.5 -78 0 0.9 1 -Material "Neon"
Add-Part $lobby "BridgeRailR" 1.2 3.5 44 9 12.5 -78 0 0.9 1 -Material "Neon"

# -------------------------------------------------------------
# 9. THE 4 EXPANDED THEMED ZONES
# -------------------------------------------------------------
# ZONE 1: STARDUST MEADOWS (Cyan Biome)
$z1 = $zones["Zone1_Stardust"]
Add-Part $z1 "Floor" 110 4 110 -75 4 -20 0.04 0.1 0.18 -Material "Slate"
Add-Part $z1 "Cliff" 104 8 104 -75 -2 -20 0.02 0.05 0.1 -Material "Slate"
Add-Part $z1 "Beacon_NW" 4 28 4 -125 18 -70 0 0.9 1 -Material "Neon"
Add-Part $z1 "Beacon_NE" 4 28 4 -25 18 -70 0 0.9 1 -Material "Neon"
Add-Part $z1 "Beacon_SW" 4 28 4 -125 18 30 0 0.9 1 -Material "Neon"
Add-Part $z1 "Beacon_SE" 4 28 4 -25 18 30 0 0.9 1 -Material "Neon"
# Giant Cyan Crystal Spires
Add-Part $z1 "CrystalSpire1" 4 16 4 -95 12 -40 0 0.95 1 -Material "Neon"
Add-Part $z1 "CrystalSpire2" 3 12 3 -55 10 0 0 0.95 1 -Material "Neon"

# ZONE 2: SOLAR BADLANDS (Amber / Gold Desert Biome)
$z2 = $zones["Zone2_Solar"]
Add-Part $z2 "Floor" 110 4 110 75 4 -20 0.2 0.1 0.03 -Material "Slate"
Add-Part $z2 "Cliff" 104 8 104 75 -2 -20 0.12 0.05 0.01 -Material "Slate"
Add-Part $z2 "Beacon_NW" 4 28 4 25 18 -70 1 0.7 0 -Material "Neon"
Add-Part $z2 "Beacon_NE" 4 28 4 125 18 -70 1 0.7 0 -Material "Neon"
Add-Part $z2 "Beacon_SW" 4 28 4 25 18 30 1 0.7 0 -Material "Neon"
Add-Part $z2 "Beacon_SE" 4 28 4 125 18 30 1 0.7 0 -Material "Neon"
# Giant Solar Crystal Spikes
Add-Part $z2 "SolarSpike1" 4 16 4 95 12 -40 1 0.75 0 -Material "Neon"
Add-Part $z2 "SolarSpike2" 3 12 3 55 10 0 1 0.75 0 -Material "Neon"

# ZONE 3: VOID NEBULA (Deep Purple Biome)
$z3 = $zones["Zone3_Void"]
Add-Part $z3 "Floor" 140 4 100 0 6 85 0.12 0.04 0.22 -Material "Slate"
Add-Part $z3 "Cliff" 134 8 94 0 0 85 0.06 0.02 0.12 -Material "Slate"
Add-Part $z3 "Beacon_NW" 4 28 4 -65 20 40 0.8 0.25 1 -Material "Neon"
Add-Part $z3 "Beacon_NE" 4 28 4 65 20 40 0.8 0.25 1 -Material "Neon"
Add-Part $z3 "Beacon_SW" 4 28 4 -65 20 130 0.8 0.25 1 -Material "Neon"
Add-Part $z3 "Beacon_SE" 4 28 4 65 20 130 0.8 0.25 1 -Material "Neon"
# Floating Anti-Gravity Rocks
Add-Part $z3 "FloatingRock1" 8 6 8 -30 24 75 0.18 0.06 0.3 -Material "Slate"
Add-Part $z3 "FloatingRock2" 6 5 6 30 26 95 0.18 0.06 0.3 -Material "Slate"

# ZONE 4: THE CHRONOS CORE (Floating Imperial Fortress)
$z4 = $zones["Zone4_Core"]
Add-Part $z4 "DaisFoundation" 52 6 52 0 7 0 0.1 0.05 0.15 -Material "Slate"
Add-Part $z4 "VaultDais"      46 6 46 0 12 0 0.18 0.08 0.25 -Material "Metal"
Add-Part $z4 "DaisGoldTrim"   47 1 47 0 15.5 0 1 0.84 0 -Material "Neon"
Add-Part $z4 "CoreVortex"     18 1 18 0 16.2 0 1 0.15 0.6 -Material "Neon" -Shape "Cylinder"
# 4 Grand Obsidian Monoliths
Add-Part $z4 "Pillar_1" 5 32 5 18 28 18 0 0.9 1 -Material "Neon"
Add-Part $z4 "Pillar_2" 5 32 5 -18 28 18 0 0.9 1 -Material "Neon"
Add-Part $z4 "Pillar_3" 5 32 5 18 28 -18 0 0.9 1 -Material "Neon"
Add-Part $z4 "Pillar_4" 5 32 5 -18 28 -18 0 0.9 1 -Material "Neon"

# Save JSON without BOM
$jsonText = $project | ConvertTo-Json -Depth 20
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path (Get-Location) "default.project.json"), $jsonText, $utf8NoBom)

Write-Host "SUCCESS: default.project.json successfully rebuilt with 110+ low-poly parts (No BOM)!"
