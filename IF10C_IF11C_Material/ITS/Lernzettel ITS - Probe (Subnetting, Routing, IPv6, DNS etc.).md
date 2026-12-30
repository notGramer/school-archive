---

# 🧠 **Lernzettel ITS Probe – Netzwerkgrundlagen & Subnetting (Autohaus Nettmann Edition)**

---
# 🧩 **1. Subnetting & Netzplanung (/24)**

- **Subnetzmaske /24** = 255.255.255.0 → 256 Adressen (254 nutzbar)
- **Broadcastadresse**: Letzte Adresse im Netz (z. B. `192.168.1.255`)
- **Netzadresse**: Erste Adresse im Netz (z. B. `192.168.1.0`)
- **Merksatz**: „2⁸ = 256 → minus 2 = 254 nutzbare Hosts“

---

### 🔢 **Subnetting-Vergleichstabelle: /25, /26, /27**

| Suffix | Subnetmaske     | Subnetze (aus /24) | Hostadressen | Schrittweite | Beispiel-Netze                        |
| ------ | --------------- | ------------------ | ------------ | ------------ | ------------------------------------- |
| /25    | 255.255.255.128 | 2                  | 126          | 128          | 192.168.10.0 / .128                   |
| /26    | 255.255.255.192 | 4                  | 62           | 64           | 192.168.10.0 / .64 / .128 / .192      |
| /27    | 255.255.255.224 | 8                  | 30           | 32           | 192.168.10.0 / .32 / .64 / … bis .224 |

---

### 🧾 **Beispieltabelle: Subnetze bei /27**

| Subnetz | Netzadresse    | Hostbereich                    | Broadcastadresse |
| ------- | -------------- | ------------------------------ | ---------------- |
| 1       | 192.168.10.0   | 192.168.10.1 – 192.168.10.30   | 192.168.10.31    |
| 2       | 192.168.10.32  | 192.168.10.33 – 192.168.10.62  | 192.168.10.63    |
| 3       | 192.168.10.64  | 192.168.10.65 – 192.168.10.94  | 192.168.10.95    |
| 4       | 192.168.10.96  | 192.168.10.97 – 192.168.10.126 | 192.168.10.127   |
| 5       | 192.168.10.128 | 192.168.10.129 – .158          | 192.168.10.159   |
| 6       | 192.168.10.160 | 192.168.10.161 – .190          | 192.168.10.191   |
| 7       | 192.168.10.192 | 192.168.10.193 – .222          | 192.168.10.223   |
| 8       | 192.168.10.224 | 192.168.10.225 – .254          | 192.168.10.255   |

---

## 📡 **2. Kommunikation im Netzwerk**

- **IP-Adresse** (Layer 3): logisch, zum Routing
- **MAC-Adresse** (Layer 2): physisch, für lokale Kommunikation
- **ARP-Protokoll**: ermittelt MAC zur IP

🟢 **Gleiches Subnetz:** direkt → MAC  
🟡 **Unterschiedliches Subnetz:** → Router muss ran

---

## 🛣️ **3. Routing & Routingtabelle**

- Router verbindet IP-Netze und bestimmt den **Weg**
- Routingtabelle enthält:
    - Ziel-IP
    - Maske
    - Gateway
    - Schnittstelle
    - Metrik (je kleiner → desto bevorzugt)

### 🚦 Routingarten:

| Typ           | Erklärung                                    |
| ------------- | -------------------------------------------- |
| **Statisch**  | Admin trägt Route manuell ein                |
| **Dynamisch** | Router lernt Routen automatisch (z. B. OSPF) |
| **Default**   | Catch-All-Route → 0.0.0.0/0                  |

---

## 🖧 **4. IPv6 – das neue Internetprotokoll**

### 🔍 **IPv4 vs IPv6 – Direktvergleich**

|Merkmal|IPv4|IPv6|
|---|---|---|
|Länge|32 Bit|128 Bit|
|Adressen|4,3 Mrd.|340 Sextillionen|
|Schreibweise|Dezimal (z. B. 192.168.1.1)|Hexadezimal (z. B. `2001::1`)|
|Private Adressen|z. B. 192.168.x.x|`fc00::/7` (ULA)|
|Automatische Konf.|DHCP|SLAAC / DHCPv6 optional|

### 🔗 **Link-Local Adressen**

- Bereich: `fe80::/10`
- Nur im lokalen Netzwerk gültig
- Wird automatisch vergeben
- Essenziell für grundlegende Kommunikation & z. B. **Neighbor Discovery**

---

## 📦 **5. IP-Header – IPv4 & IPv6**

| Merkmal   | IPv4                          | IPv6                                    |
| --------- | ----------------------------- | --------------------------------------- |
| Größe     | min. 20 Byte, optional größer | fix 40 Byte                             |
| Optionen  | Ja (Header kann wachsen)      | Nein (Erweiterungen = Extension Header) |
| Prüfsumme | Ja                            | Nein (schnellere Verarbeitung)          |


---

## 🧠 **6. DNS – Namen ins Netz bringen**

- Wandelt Domainnamen in IP-Adressen um
    
- **Protokoll:** UDP, Port 53
    
- **Ablauf:**
    
    1. Client → DNS → Root → TLD (.de) → z. B. `bayern.de`
        
    2. Antwort: IP z. B. `195.200.71.145`
        

**Beispiel:**  
`mebis.bayern.de` → DNS liefert IP zurück

---

## 📌 **8. Merksätze & Tipps**

✅ **"MAC kennt die Wohnung, IP kennt die Welt."**  
✅ **2^Hostbits – 2 = nutzbare IPs**  
✅ **IPv6 = mehr Adressen als IPv4