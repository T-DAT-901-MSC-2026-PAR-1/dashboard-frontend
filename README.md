# Dashboard Frontend

Frontend standalone pour le projet CryptoViz Dashboard, extrait du monorepo NX.

## Structure du projet

```
dashboard-frontend/
├── src/                    # Code source React
│   ├── app/               # Composant App principal
│   ├── components/        # Composants réutilisables
│   ├── contexts/          # Contextes React (ThemeContext, etc.)
│   ├── hooks/             # Hooks personnalisés
│   ├── pages/             # Pages de l'application
│   ├── services/          # Services (API, WebSocket, etc.)
│   ├── types/             # Types TypeScript
│   └── utils/             # Utilitaires
├── shared/                # Bibliothèque partagée (types WebSocket, VWAP, etc.)
│   ├── lib/
│   │   ├── shared.ts
│   │   └── vwap.types.ts
│   └── index.ts
├── public/                # Assets statiques
├── index.html             # Point d'entrée HTML
├── package.json           # Dépendances
├── tsconfig.json          # Configuration TypeScript
├── vite.config.ts         # Configuration Vite
├── tailwind.config.js     # Configuration Tailwind CSS
└── postcss.config.js      # Configuration PostCSS
```

## Installation

```bash
# Installer les dépendances
npm install
```

## Scripts disponibles

```bash
# Lancer le serveur de développement (port 4200)
npm run dev

# Build de production
npm run build

# Prévisualiser le build
npm run preview

# Vérification des types TypeScript
npm run type-check

# Linter
npm run lint
```

## Configuration

### Variables d'environnement

Copier `.env.example` vers `.env` et ajuster les valeurs :

```bash
cp .env.example .env
```

### Port de développement

Le serveur de développement démarre par défaut sur le port **4200**. Pour changer le port, modifiez `vite.config.ts`.

## Bibliothèque partagée

Le dossier `shared/` contient les types et interfaces partagés entre le frontend et le backend :

- **VwapMessage** : Format des messages VWAP reçus via WebSocket
- **VwapSubscription** : Format des souscriptions VWAP
- **WebSocketEvent** : Énumération des événements WebSocket
- **ServerToClientEvents** & **ClientToServerEvents** : Types pour Socket.IO

Ces types sont importés via l'alias `@dashboard/shared` :

```typescript
import { VwapMessage, WebSocketEvent } from '@dashboard/shared';
```

## Technologies

- **React 19** - Framework UI
- **TypeScript** - Typage statique
- **Vite** - Build tool
- **Tailwind CSS** - Framework CSS
- **Socket.IO Client** - Communication temps réel
- **React Router** - Routing
- **Lightweight Charts** - Graphiques financiers
- **Lucide React** - Icônes

## Path Aliases

Le projet utilise des alias de chemins pour simplifier les imports :

- `@/*` → `./src/*`
- `@dashboard/shared` → `./shared/index.ts`

## Notes

Ce projet a été extrait du monorepo NX original et configuré pour fonctionner de manière autonome en local sans Docker.

Les dépendances NX ont été retirées et les chemins d'import ont été adaptés pour pointer vers les fichiers locaux.
