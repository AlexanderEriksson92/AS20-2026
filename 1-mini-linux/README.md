# Systeminfo – Bash-skript

Ett Bash-skript för Linux som samlar in systeminformation direkt i terminalen.

## Vad skriptet gör
Hämtar info om användare, system, hårdvara, nätverk och aktiva processer. Sparar senaste körningen i outdata.txt.

## Körning
```bash
chmod +x script.sh
./script.sh
```

## Skärmdump
![Systeminfo](dump.png)

## Bonus 1 - LinPEAS
- **SUID:** Hittar filer med SUID-biten aktiverad. Källa: `suid.sh`.
- **Capabilities:** Hittar filer med tilldelade capabilities. Källa: `linpeas.sh`.

## Bonus 2 - Github commit verification
Git konfigurerat för att signera commits med en SSH-nyckel.
