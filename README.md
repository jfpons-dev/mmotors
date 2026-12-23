# M-Motors

Projet réalisé dans le cadre du Bachelor Administrateur Systèmes DevOps (Studi).

L'objectif est de concevoir, déployer et superviser une infrastructure AWS pour une application web de vente et de location de véhicules. L'infrastructure est déclarée en Terraform et le déploiement du backend est automatisé avec GitHub Actions.

## Architecture AWS

![Architecture AWS M-Motors](docs/architecture.png)

[Schéma modifiable avec Draw.io](docs/architecture.drawio)

L'infrastructure est déployée dans la région Paris (`eu-west-3`) et répartie sur deux zones de disponibilité.

- **Réseau** : VPC segmenté en sous-réseaux publics, privés applicatifs, privés DEV et isolés pour la base de données.
- **Frontend** : bucket S3 privé, accessible via deux distributions CloudFront utilisant un OAC commun.
- **Backend** : API FastAPI conteneurisée, images Docker dans ECR et service ECS Fargate derrière un Application Load Balancer.
- **Données** : RDS PostgreSQL et bucket S3 privé pour les documents clients.
- **Authentification** : Amazon Cognito.
- **Développement** : quatre postes EC2 Spot, accessibles avec Systems Manager Session Manager, sans port SSH entrant. Le démarrage et l'arrêt sont planifiés avec EventBridge Scheduler.
- **Supervision et coûts** : CloudWatch, SNS et AWS Budgets.

Le schéma représente l'architecture cible. Pour la démonstration, l'ALB utilise HTTP sur le port 80 et l'instance RDS est déployée en Single-AZ afin de limiter les coûts.

## Organisation du dépôt

```text
.
├── .github/workflows/ci.yml
├── backend/
├── docs/
│   ├── architecture.drawio
│   └── architecture.png
└── terraform/
    ├── modules/
    └── roots/
        ├── bootstrap/
        ├── application/
        └── developer-workstation/
```

Les modules Terraform séparent les responsabilités de chaque composant. Le root `bootstrap` prépare le stockage des states dans S3. Les roots `application` et `developer-workstation` disposent de leurs propres fichiers d'état.

## CI/CD

Le workflow [Backend CI](.github/workflows/ci.yml) déclenche les tests sur les branches `develop` et `main` lorsque le backend ou le workflow lui-même est modifié.

- Sur `develop`, les tests permettent de valider les changements applicatifs.
- Sur `main`, après réussite des tests, l'image Docker est construite, publiée dans ECR avec le SHA du commit comme tag, puis déployée sur ECS.
- L'authentification AWS utilise OIDC, sans clé AWS permanente dans GitHub.
- Les modifications de la documentation ou de Terraform seules ne déclenchent pas le workflow backend.

### Exécuter les tests localement

Depuis la racine du dépôt, avec Python 3.11 :

```bash
cd backend
python -m pip install -r requirements.txt pytest httpx
python -m pytest -v test_main.py
```

## Supervision

Quatre alarmes CloudWatch surveillent l'utilisation CPU du service ECS, le nombre de cibles saines de l'ALB, les erreurs applicatives et le temps de réponse du backend. Les notifications techniques sont transmises par SNS.

Deux budgets AWS permettent de suivre les dépenses globales du compte et les coûts de calcul EC2.

## Sécurité et limites de la démonstration

Le projet privilégie le moindre privilège, l'isolation réseau, le chiffrement des données et l'absence de clés AWS permanentes dans le pipeline.

Le passage à une configuration de production nécessite notamment la mise en place de HTTPS sur l'ALB, le déploiement RDS en Multi-AZ et la validation des procédures de restauration.

## Déploiement de l'infrastructure

Les roots Terraform sont appliqués progressivement dans l'ordre suivant : `bootstrap`, `application`, puis `developer-workstation`. Avant tout déploiement, vérifier les variables et la configuration propres au compte AWS, ainsi que les prérequis applicatifs et les coûts associés.
