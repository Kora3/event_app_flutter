# 📱 Event App - Fullstack Integration (Flutter & FastAPI)

Une application mobile complète de gestion d'événements permettant de gérer le cycle de vie complet des événements et des inscriptions en temps réel.

---

## 🚀 Choix de la Stack Technique

### Mobile (Frontend)
- **Flutter**: Choisi pour sa performance native sur iOS/Android et sa rapidité de développement (Hot Reload).
- **Provider**: Utilisé pour une gestion d'état réactive et légère, facilitant la synchronisation des données entre les écrans.
- **GetStorage**: Utilisé pour la persistence locale du token JWT et des données utilisateur.
- **Architecture**: Organisation par couches (`controller`, `models`, `screens`, `widgets`) pour une maintenance simplifiée.

### Backend (API)
- **FastAPI (Python)**: Framework moderne et ultra-rapide. Choisi pour son support asynchrone natif et sa validation de données via Pydantic.
- **SQLAlchemy (ORM)**: Pour une interaction fluide avec la base de données PostgreSQL, incluant la gestion des relations et des transactions.
- **PostgreSQL**: Système de gestion de base de données relationnelle choisi pour sa fiabilité et sa gestion avancée des types de données.
- **Docker**: Conteneurisation complète pour garantir que le backend fonctionne de la même manière sur toutes les machines.

---

## 📂 Structure du Projet Flutter

- `lib/controller/`: Logique métier, appels API et gestion d'état (Provider).
- `lib/models/`: Modèles de données (Event, Registration) avec parsing JSON.
- `lib/screens/`: Interfaces utilisateur (Splash, List, Detail, Formulaires).
- `lib/widgets/`: Composants UI réutilisables (Inputs, Custom Text, Loaders).
- `lib/utils/`: Utilitaires (Date formatters, Local storage).

---

## 📥 Installation & Dépendances

1. **Cloner le projet**
   ```bash
   git clone <repository_url>
   cd event_app_flutter
   ```

2. **Installer les packages Flutter**
   ```bash
   flutter pub get
   ```

---

## 🌐 Lancement du Backend

### Via Docker (Méthode Recommandée)
Le projet inclut un fichier `docker-compose.yml` qui configure l'API FastAPI et la base de données PostgreSQL.
```bash
docker compose up --build
```
*Le serveur sera disponible sur `http://localhost:1000`.*

### Documentation Interactive (Swagger)
FastAPI génère automatiquement une interface de test pour l'API. C'est l'alternative idéale à Postman :
- **Lien** : [http://localhost:1000/docs](http://localhost:1000/docs)
- Vous pouvez y tester la création d'événements, les inscriptions et voir les schémas de données attendus.

---

## 📲 Lancement de l'Application Mobile

Vérifiez la configuration de l'URL dans `lib/constants/server.dart` :
- **Android Emulator** : `10.0.2.2` (déjà configuré).
- **iOS Simulator** : `localhost`.

**Lancement :**
```bash
flutter run
```

---

## 🧪 Scénarios de Test Complets

### 1. Gestion des Événements (CRUD)
- **Création** : Cliquez sur l'icône `+` dans la liste pour ajouter un événement.
- **Modification** : Dans les détails d'un événement, utilisez l'icône `Modifier`.
- **Suppression** : Utilisez l'icône `Poubelle` dans les détails (nécessite le token JWT stocké après une inscription).

### 2. Inscriptions & Participants
- **S'inscrire** : Remplissez le formulaire d'un événement. Un token JWT vous sera attribué et stocké localement.
- **Liste des Participants** : Cliquez sur l'icône "Groupe" pour voir qui est inscrit.
- **Annulation** : Dans la liste des participants, cliquez sur l'icône `X` pour annuler une inscription.

### 3. Règles Métier (Validation Backend)
- **Événement Complet** : Si `registrationsCount >= capacity`, l'inscription est bloquée (Erreur 422).
- **Email Unique** : Impossible de s'inscrire deux fois avec le même email au même événement (Erreur 409).
- **Recherche** : Utilisez la barre de recherche pour filtrer les événements par titre en temps réel.

---

## 🔐 Sécurité & Headers
Chaque requête envoyée par l'application inclut :
- `X-Application-Id`: `appIdKey` (vérifié par le middleware backend).
- `X-Auth-Token`: Le token JWT reçu lors de l'inscription, nécessaire pour les actions sensibles comme la suppression.
