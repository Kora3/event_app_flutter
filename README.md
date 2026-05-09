# 📱 Event App - Fullstack Integration (Flutter & FastAPI)

Une application mobile de gestion d'événements permettant de consulter, rechercher et s'inscrire à des événements en temps réel.

---

## 🚀 Choix de la Stack Technique

### Mobile (Frontend)
- **Flutter**: Choisi pour sa capacité à produire une application native performante sur iOS et Android avec un seul code source.
- **Provider**: Gestion d'état simple et efficace pour découpler la logique métier de l'interface utilisateur.
- **GetStorage**: Utilisé pour la persistence locale ultra-rapide du token JWT et des préférences utilisateur.
- **Google Fonts (Roboto)**: Pour une interface moderne et lisible.

### Backend (API)
- **FastAPI (Python)**: Choisi pour sa rapidité de développement, sa performance (Asynchrone) et sa génération automatique de documentation (Swagger).
- **PostgreSQL**: Base de données relationnelle robuste pour garantir l'intégrité des relations entre événements et inscriptions.
- **Docker**: Pour une reproductibilité parfaite de l'environnement de développement et de la base de données.

---

## 🛠 Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (^3.10.0)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (recommandé pour le backend)
- Python 3.9+ (si exécution locale sans Docker)

---

## 📥 Installation

1. **Cloner le projet**
   ```bash
   git clone <repository_url>
   cd event_app_flutter
   ```

2. **Installer les dépendances Flutter**
   ```bash
   flutter pub get
   ```

---

## 🌐 Lancement du Backend

### Option A : Via Docker (Recommandé)
Le backend est configuré pour se lancer en une seule commande incluant l'API et la base de données PostgreSQL.
```bash
docker compose up --build
```
*Le backend sera accessible sur `http://localhost:1000`.*

### Option B : Lancement manuel (Python)
1. Installer les dépendances : `pip install -r requirements.txt`
2. Configurer les variables d'environnement (DB_URL, etc.)
3. Lancer : `uvicorn main:app --reload --port 1000`

---

## 📖 Documentation API (Swagger)

L'un des avantages de FastAPI est la documentation interactive intégrée. Au lieu d'utiliser une collection Postman manuelle, utilisez :

- **Swagger UI** : [http://localhost:1000/docs](http://localhost:1000/docs)
- **Redoc** : [http://localhost:1000/redoc](http://localhost:1000/redoc)

Ces interfaces permettent de tester chaque endpoint (POST, GET, DELETE) directement depuis votre navigateur avec une interface visuelle claire.

---

## 📲 Lancement de l'application Flutter

Avant de lancer, vérifiez l'adresse IP dans `lib/constants/server.dart` :
- **Android Emulator** : Utilise `10.0.2.2` (déjà configuré par défaut).
- **iOS Simulator** : Utilise `localhost`.
- **Device Physique** : Remplacez par votre IP locale (ex: `192.168.1.XX`).

**Exécuter l'application :**
```bash
flutter run
```

---

## 🧪 Scénarios de Test

### 1. Liste des événements
- Ouvrez l'application.
- Les événements sont chargés via `GET /events`.
- Testez la barre de recherche pour filtrer les titres.

### 2. Inscription (Succès)
- Choisissez un événement avec des places disponibles.
- Remplissez le formulaire (Prénom, Nom, Email).
- Validez : vous recevrez un token JWT affiché sur l'écran de succès.

### 3. Gestion des erreurs (Règles métier)
- **Email en double** : Essayez de vous inscrire deux fois avec le même email au même événement. L'app affichera : *"This email is already registered..."* (Erreur 409).
- **Événement complet** : Si la capacité est atteinte, le bouton d'inscription est désactivé et un message s'affiche. Si vous forcez l'appel via API, vous recevrez *"Event is full"* (Erreur 422).
- **Validation** : Entrez un email invalide pour voir la validation client-side et server-side (Erreur 400).

### 4. Mode Admin
- Cliquez sur l'icône "Participants" dans les détails d'un événement pour voir la liste en temps réel via `GET /events/{id}/registrations`.

---

## 🔐 Sécurité
L'application utilise des headers personnalisés pour chaque requête :
- `X-Application-Id`: Identifiant de l'application mobile.
- `X-Auth-Token`: Token JWT stocké via `GetStorage` après une inscription réussie.
