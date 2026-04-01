<div align="center">

# Lab Linux — Administration, sécurisation et segmentation d’une infrastructure virtualisée

Portfolio project orienté **Linux**, **réseau** et **cybersécurité**  
Infrastructure virtualisée avec **Ubuntu Server**, **Kali Linux**, **Windows**, **Nginx**, **UFW**, **Fail2ban**, **Suricata**, **Nmap** et **Bash**

</div>

---

## Présentation

Ce projet personnel a été réalisé dans le cadre de mon apprentissage de l’**administration système**, du **réseau** et de la **cybersécurité**.

L’objectif était de construire un **lab technique virtualisé** proche d’une petite infrastructure réelle, puis d’y intégrer progressivement :

- une administration distante sécurisée,
- un serveur web exposé en **HTTP** et **HTTPS**,
- des mécanismes de **filtrage** et de **protection**,
- une **segmentation réseau**,
- des fonctions d’**audit** et de **détection**,
- ainsi qu’un début d’**automatisation** avec Bash.

---

## Objectifs

- Déployer une infrastructure **multi-VM** sous VirtualBox
- Administrer un serveur Ubuntu en **SSH**
- Héberger un service web **Nginx**
- Sécuriser les services avec **UFW** et **Fail2ban**
- Segmenter le lab en plusieurs zones réseau
- Réaliser un **audit réseau** depuis Kali Linux
- Détecter une activité suspecte avec **Suricata**
- Automatiser des tâches de maintenance avec **Bash**

---

## Environnement technique

| Domaine | Technologies |
|---|---|
| Virtualisation | VirtualBox |
| Système | Ubuntu Server, Kali Linux, Windows |
| Services | SSH, Nginx |
| Sécurité | UFW, Fail2ban, Suricata |
| Audit | Nmap |
| Automatisation | Bash, Cron |
| Réseau | NAT, VLAN_1, VLAN_2 / DMZ |

---

## Architecture du lab

L’infrastructure repose sur **trois machines virtuelles principales** :

- **Ubuntu Server** : serveur central multi-interface
- **Kali Linux** : machine d’audit et de test
- **Windows** : poste client sur zone séparée

### Segmentation réseau

- **NAT** : accès Internet
- **VLAN_1 / réseau interne** : `192.168.10.0/24`
- **VLAN_2 / zone séparée / DMZ** : `192.168.20.0/24`

### Adressage

| Machine | Interface | Adresse |
|---|---|---|
| Ubuntu Server | `enp0s3` | `10.0.2.15/24` |
| Ubuntu Server | `enp0s8` | `192.168.10.1/24` |
| Ubuntu Server | `enp0s9` | `192.168.20.1/24` |
| Kali Linux | `eth1` | `192.168.10.10/24` |
| Windows | Carte client | `192.168.20.10/24` |

---

## Travaux réalisés

### 1. Administration distante sécurisée
- Activation et vérification du service **SSH**
- Désactivation du **login root**
- Désactivation de l’**authentification par mot de passe**
- Activation d’une authentification par **clé publique**
- Vérification de la configuration effective du service

### 2. Réseau multi-VM
- Mise en place d’une communication entre plusieurs VM
- Vérification des interfaces et de la connectivité
- Compréhension des modes **NAT**, **réseau interne** et **segmentation**

### 3. Serveur web Nginx
- Installation et configuration de **Nginx**
- Exposition des ports **80** et **443**
- Mise en place du **HTTPS** avec certificat auto-signé
- Observation et lecture des **logs web**

### 4. Sécurisation des services
- Mise en place d’**UFW**
- Contrôle des ports exposés
- Installation de **Fail2ban**
- Détection puis **bannissement** d’une IP après tentatives SSH invalides

### 5. Automatisation
- Création d’un script Bash de maintenance
- Mise à jour des paquets
- Sauvegarde du site web
- Vérification du service Nginx
- Affichage des ports ouverts

### 6. Segmentation, audit et détection
- Séparation du lab en plusieurs segments réseau
- Audit depuis **Kali** avec **Nmap**
- Vérification des services exposés
- Détection d’une activité de scan avec **Suricata**

---

## Compétences mobilisées

- Administration **Linux**
- Gestion des **services système**
- Configuration **réseau**
- **Segmentation** logique d’une infrastructure
- **Durcissement SSH**
- Pare-feu et contrôle d’accès
- Analyse de **logs**
- Détection d’activité suspecte
- Automatisation de tâches techniques
- Audit de services exposés avec **Nmap**

---

## Captures et preuves

Le dossier `screenshots/` contient les principales preuves techniques du projet :

- `01-vm-overview.png` — vue générale des machines virtuelles
- `02-ubuntu-vlan1.png` — interface Ubuntu liée au VLAN_1
- `03-ubuntu-vlan2.png` — interface Ubuntu liée au VLAN_2
- `04-ubuntu-ip-config.png` — adressage IP du serveur Ubuntu
- `05-ubuntu-open-ports.png` — ports ouverts observés sur Ubuntu
- `06-ufw-status.png` — état du pare-feu UFW
- `07-ssh-service.png` — statut du service SSH
- `08-nginx-service.png` — statut du service Nginx
- `09-fail2ban-status.png` — état initial de Fail2ban
- `10-kali-connectivite-et-ip.png` — connectivité réseau Kali → Ubuntu
- `11-kali-nmap-scan.png` — scan Nmap depuis Kali
- `12-kali-ssh-refused.png` — tentative SSH refusée
- `13-ubuntu-ssh-logs.png` — journaux SSH côté Ubuntu
- `14-fail2ban-ban-proof.png` — bannissement d’une IP par Fail2ban
- `15-suricata-alerts.png` — alerte Suricata liée à une activité de scan
- `16-maintenance-script.png` — contenu du script Bash
- `17-maintenance-script-run.png` — exécution du script de maintenance
- `18-ssh-hardening-config.png` — directives de durcissement SSH

---

## Structure du dépôt

```text
lab-linux-securisation-infrastructure/
├── README.md
├── .gitignore
├── docs/
│   └── compte-rendu-lab-linux.pdf
├── screenshots/
│   ├── 01-vm-overview.png
│   ├── 02-ubuntu-vlan1.png
│   ├── 03-ubuntu-vlan2.png
│   ├── 04-ubuntu-ip-config.png
│   ├── 05-ubuntu-open-ports.png
│   ├── 06-ufw-status.png
│   ├── 07-ssh-service.png
│   ├── 08-nginx-service.png
│   ├── 09-fail2ban-status.png
│   ├── 10-kali-connectivite-et-ip.png
│   ├── 11-kali-nmap-scan.png
│   ├── 12-kali-ssh-refused.png
│   ├── 13-ubuntu-ssh-logs.png
│   ├── 14-fail2ban-ban-proof.png
│   ├── 15-suricata-alerts.png
│   ├── 16-maintenance-script.png
│   ├── 17-maintenance-script-run.png
│   └── 18-ssh-hardening-config.png
└── docs/
    └── compte-rendu-lab-linux.pdf
```

---

## Documentation

Le compte rendu détaillé du projet est disponible dans :

```text
docs/compte-rendu-lab-linux.pdf
```

---

## Résultat

Ce projet m’a permis de construire une base concrète en :

- administration système,
- gestion de services Linux,
- sécurisation d’un accès distant,
- configuration réseau et segmentation,
- audit de services exposés,
- lecture de journaux techniques,
- détection d’activité suspecte,
- automatisation de tâches de maintenance.

---

## Auteur

**Iliasse Kahla**
