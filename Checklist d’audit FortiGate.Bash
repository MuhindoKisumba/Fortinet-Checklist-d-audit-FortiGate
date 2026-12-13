========================================================
CHECKLIST D’AUDIT FORTIGATE ENTREPRISE
========================================================

############################
1. INFORMATIONS GENERALES
############################

[ ] Nom du firewall correctement défini
[ ] Modèle FortiGate identifié
[ ] Version FortiOS documentée
[ ] Numéro de série enregistré
[ ] Fuseau horaire correct
[ ] Firmware à jour
[ ] Sauvegarde récente disponible
[ ] Licence FortiGuard valide

Commandes utiles :
get system status
diagnose autoupdate versions
execute backup config flash backup.conf

========================================================
2. ACCES ADMINISTRATEUR
========================================================

[ ] Mot de passe admin fort
[ ] Compte admin par défaut renommé ou désactivé
[ ] HTTPS activé uniquement
[ ] HTTP désactivé
[ ] SSH limité aux IP autorisées
[ ] MFA activé pour administrateurs
[ ] Accès admin limité au VLAN management
[ ] Timeout session admin configuré
[ ] Tentatives login limitées
[ ] Certificat valide installé

Commandes :
show system admin
show system global
show system interface

========================================================
3. INTERFACES RESEAU
========================================================

[ ] Interfaces inutilisées désactivées
[ ] Interfaces WAN correctement sécurisées
[ ] VLAN correctement segmentés
[ ] Aucun réseau plat
[ ] Adresse IP documentée
[ ] Rôles interfaces corrects
[ ] Ping désactivé sur WAN si inutile

Commandes :
show system interface
get system interface physical

========================================================
4. ROUTAGE
========================================================

[ ] Route par défaut correcte
[ ] Routes statiques documentées
[ ] Routes inutilisées supprimées
[ ] SD-WAN vérifié
[ ] Routage asymétrique vérifié

Commandes :
get router info routing-table all
show router static

========================================================
5. POLITIQUES FIREWALL
========================================================

[ ] Politique ANY-ANY absente
[ ] Politiques nommées correctement
[ ] Règles inutilisées supprimées
[ ] NAT vérifié
[ ] Logging activé sur règles critiques
[ ] Politique deny finale présente
[ ] Segmentation inter-VLAN sécurisée
[ ] Services limités au strict nécessaire
[ ] Objets firewall organisés

Commandes :
show firewall policy
diagnose firewall iprope show

========================================================
6. SERVICES & PORTS
========================================================

[ ] Ports inutiles fermés
[ ] Accès RDP limité
[ ] SSH limité
[ ] SMB filtré
[ ] DNS sécurisé
[ ] ICMP contrôlé

Commandes :
show firewall service custom

========================================================
7. UTILISATEURS & AUTHENTIFICATION
========================================================

[ ] Comptes inutilisés supprimés
[ ] Groupes utilisateurs documentés
[ ] LDAP / AD sécurisé
[ ] MFA activé
[ ] Politique mot de passe forte
[ ] Comptes invités contrôlés

Commandes :
show user local
show user group
diagnose test authserver ldap

========================================================
8. VPN IPSec
========================================================

[ ] Chiffrement AES256 utilisé
[ ] SHA256 minimum
[ ] PSK fort
[ ] Dead Peer Detection activé
[ ] Accès VPN limité
[ ] Réseaux VPN documentés
[ ] Logs VPN activés

Commandes :
show vpn ipsec phase1-interface
show vpn ipsec phase2-interface
diagnose vpn tunnel list

========================================================
9. SSL VPN
========================================================

[ ] MFA activé
[ ] Certificat valide
[ ] Split tunneling vérifié
[ ] Accès limité par groupe
[ ] Port SSL VPN personnalisé
[ ] Logs activés

Commandes :
show vpn ssl settings
diagnose vpn ssl statistics

========================================================
10. UTM / SECURITE AVANCEE
========================================================

[ ] Antivirus activé
[ ] IPS activé
[ ] Web Filter activé
[ ] Application Control activé
[ ] DNS Filter activé
[ ] SSL Inspection configuré
[ ] Botnet protection activée

Commandes :
show antivirus profile
show ips sensor
show webfilter profile

========================================================
11. JOURNAUX & MONITORING
========================================================

[ ] Logs activés
[ ] FortiAnalyzer configuré
[ ] Syslog externe configuré
[ ] Logs critiques conservés
[ ] Alertes email configurées
[ ] Monitoring SNMP sécurisé

Commandes :
show log setting
execute log display
diagnose log test

========================================================
12. HAUTE DISPONIBILITE (HA)
========================================================

[ ] HA synchronisé
[ ] Heartbeat opérationnel
[ ] Priorités correctes
[ ] Failover testé
[ ] Sessions synchronisées

Commandes :
get system ha status
diagnose sys ha status

========================================================
13. PERFORMANCE
========================================================

[ ] CPU normal
[ ] RAM normale
[ ] Sessions normales
[ ] Température correcte
[ ] Disque OK

Commandes :
get system performance status
diagnose hardware sysinfo memory
diagnose sys top

========================================================
14. SAUVEGARDE & RESTAURATION
========================================================

[ ] Sauvegarde automatique activée
[ ] Sauvegarde chiffrée
[ ] Test restauration effectué
[ ] Sauvegarde hors site disponible

Commandes :
execute backup config flash backup.conf

========================================================
15. CONFORMITE & DOCUMENTATION
========================================================

[ ] Architecture réseau documentée
[ ] Diagrammes réseau disponibles
[ ] Inventaire IP disponible
[ ] Politique sécurité disponible
[ ] Procédure incident disponible
[ ] Procédure PRA/PCA disponible

========================================================
16. TESTS DE SECURITE
========================================================

[ ] Scan Nmap effectué
[ ] Test vulnérabilité effectué
[ ] Test VPN effectué
[ ] Test segmentation VLAN effectué
[ ] Test failover effectué
[ ] Test restauration effectué

Outils recommandés :
- Nmap
- Nessus
- OpenVAS
- Wireshark
- FortiAnalyzer
- FortiManager

========================================================
17. COMMANDES DIAGNOSTIC IMPORTANTES
========================================================

# Etat système
get system status

# Sessions firewall
diagnose sys session list

# CPU/RAM
get system performance status

# Sniffer trafic
diagnose sniffer packet any 'host 8.8.8.8' 4

# Debug flow
diagnose debug enable
diagnose debug flow filter addr x.x.x.x
diagnose debug flow trace start 100

# VPN
diagnose vpn tunnel list

# Logs
execute log display

