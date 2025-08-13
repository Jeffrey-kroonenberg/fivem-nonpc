# FiveM Dynamic NPC System

Een geavanceerd NPC script voor FiveM dat automatisch de hoeveelheid NPCs en voertuigen aanpast op basis van het aantal spelers in de stad.

## Features

- **Dynamische NPC dichtheid**: Past automatisch aan op basis van het aantal spelers
- **Slimme voertuig beheer**: Minder auto's bij meer spelers voor betere performance
- **Real-time updates**: Systeem past zich aan zodra spelers joinen/leaven
- **Configuratie systeem**: Volledig aanpasbare dichtheid instellingen
- **Performance optimalisatie**: Betere server performance bij veel spelers

## Installatie

1. Download het script en plaats het in je `resources` map
2. Voeg `ensure npc-system` toe aan je `server.cfg`
3. Herstart je server

## Configuratie

Bewerk `config.lua` om de NPC dichtheid aan te passen:

```lua
Config.NPCDensity = {
    [1] = {0.95, 0.95, 0.95},    -- 1 speler: 95% NPCs en voertuigen
    [5] = {0.85, 0.85, 0.85},    -- 5 spelers: 85% NPCs en voertuigen
    [10] = {0.70, 0.70, 0.70},   -- 10 spelers: 70% NPCs en voertuigen
    [20] = {0.50, 0.50, 0.50},   -- 20 spelers: 50% NPCs en voertuigen
    [30] = {0.30, 0.30, 0.30},   -- 30 spelers: 30% NPCs en voertuigen
    [40] = {0.20, 0.20, 0.20},   -- 40 spelers: 20% NPCs en voertuigen
    [50] = {0.10, 0.10, 0.10},   -- 50 spelers: 10% NPCs en voertuigen
    [60] = {0.05, 0.05, 0.05},   -- 60+ spelers: 5% NPCs en voertuigen
}
```

## Commando's

- `/npcinfo` - Toont huidige NPC systeem status (alleen voor admins)
- `/npcdensity` - Toont huidige dichtheid instellingen

## Hoe het werkt

1. **Speler monitoring**: Het systeem houdt bij hoeveel spelers er online zijn
2. **Automatische aanpassing**: Bij elke speler verandering wordt de dichtheid aangepast
3. **Real-time updates**: Alle clients krijgen direct de nieuwe instellingen
4. **Performance optimalisatie**: Minder NPCs bij meer spelers voor betere server performance

## Voordelen

- **Betere performance**: Minder lag bij veel spelers
- **Realistische ervaring**: Meer NPCs bij weinig spelers, minder bij veel spelers
- **Automatisch**: Geen handmatige configuratie nodig
- **Flexibel**: Volledig aanpasbare dichtheid instellingen

## Troubleshooting

### NPCs spawnen niet
- Controleer of de resource correct is gestart
- Gebruik `/npcinfo` om de status te controleren
- Controleer de server console voor errors

### Performance problemen
- Verlaag de dichtheid waarden in de config
- Verhoog de `UpdateInterval` in de config
- Zet `Config.Debug = false` voor betere performance

## Support

Voor vragen of problemen, neem contact op via de GitHub repository.

## Licentie

Dit script is vrij te gebruiken en aan te passen voor je eigen server.
