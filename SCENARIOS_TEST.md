# Scénarios de Test - TaskHub Application

## 📋 Vue d'ensemble
Cette application contient **13 interfaces** à tester. Voici les scénarios de test pour chaque écran.

---

## 🔐 Écrans d'Authentification (3 interfaces)

### 1. **LoginScreen** (Écran de Connexion)
**Route:** `/login`

**Scénarios de test:**
1. ✅ **Test de connexion réussie**
   - Entrer un email valide (ex: `test@example.com`)
   - Entrer un mot de passe valide
   - Cliquer sur "Connexion"
   - Vérifier la redirection vers HomeScreen
   - Vérifier l'animation FadeTransition

2. ✅ **Test d'erreur de connexion**
   - Entrer un email invalide ou un mot de passe incorrect
   - Cliquer sur "Connexion"
   - Vérifier l'affichage d'un SnackBar avec le message d'erreur

3. ✅ **Test de navigation vers inscription**
   - Cliquer sur "Inscrivez-vous"
   - Vérifier la navigation vers RegisterScreen via `Navigator.pushNamed`

4. ✅ **Test de mot de passe oublié**
   - Cliquer sur "Mot de passe oublié ?"
   - Vérifier la navigation vers ForgotPasswordScreen

---

### 2. **RegisterScreen** (Écran d'Inscription)
**Route:** `/register`

**Scénarios de test:**
1. ✅ **Test d'inscription réussie**
   - Entrer un nom complet (ex: `John Doe`)
   - Entrer un email valide (ex: `newuser@example.com`)
   - Entrer un mot de passe (ex: `password123`)
   - Confirmer le mot de passe (identique)
   - Cliquer sur "Inscription"
   - Vérifier la création du compte et la redirection

2. ✅ **Test de validation des mots de passe**
   - Entrer deux mots de passe différents
   - Cliquer sur "Inscription"
   - Vérifier l'affichage d'un SnackBar d'erreur

3. ✅ **Test de retour à la connexion**
   - Cliquer sur "Retour"
   - Vérifier la navigation vers LoginScreen

---

### 3. **ForgotPasswordScreen** (Écran de Réinitialisation)
**Route:** `/forgot-password`

**Scénarios de test:**
1. ✅ **Test d'envoi d'email de réinitialisation**
   - Entrer un email valide
   - Cliquer sur "Envoyer lien"
   - Vérifier l'affichage du message de confirmation
   - Vérifier l'animation CircularProgressIndicator pendant le chargement

2. ✅ **Test de retour à la connexion**
   - Cliquer sur "Retour à la connexion"
   - Vérifier la navigation vers LoginScreen

---

## 🏠 Écrans Principaux (4 interfaces)

### 4. **HomeScreen** (Écran d'Accueil)
**Route:** `/home`

**✅ AMÉLIORATIONS UI/UX :**
- Bouton menu (☰) visible dans tous les AppBar
- FloatingActionButton étendu avec texte "Nouvelle tâche"
- BottomNavigationBar avec couleurs améliorées
- Élévation et ombres pour meilleure profondeur visuelle

**Scénarios de test:**
1. ✅ **Test du BottomNavigationBar - AMÉLIORÉ !**
   - **✅ NAVIGATION VISIBLE** : Vérifier la présence de la barre de navigation en bas de l'écran
   - **✅ COULEURS AMÉLIORÉES** : 
     - Onglet actif : Bleu foncé
     - Onglets inactifs : Gris
     - Élévation visible pour meilleure lisibilité
   - Cliquer sur chaque onglet (Tâches, Catégories, Statistiques, Profil)
   - Vérifier le changement d'écran immédiat
   - Vérifier l'état actif de l'onglet sélectionné (couleur bleue)

2. ✅ **Test du Drawer (Menu latéral) - MAINTENANT VISIBLE !**
   - **✅ BOUTON MENU VISIBLE** : L'icône de menu (☰) est maintenant visible en haut à gauche de TOUS les écrans
   - **Ouvrir le Drawer** : Cliquer sur l'icône de menu (☰) visible dans l'AppBar (ou faire glisser depuis le bord gauche)
   - Une fois ouvert, vérifier l'affichage du **header du Drawer** avec :
     - ✅ Avatar circulaire avec initiale de l'utilisateur (fond blanc avec initiale bleue)
     - ✅ Nom d'utilisateur affiché en blanc (fond dégradé bleu)
     - ✅ Email de l'utilisateur affiché en gris clair
   - **Options principales du Drawer (visibles dans le menu) :**
     - ✅ "Mes Tâches" (icône checklist) → Change l'onglet actif vers les tâches
     - ✅ "Catégories" (icône category) → Change l'onglet actif vers les catégories
     - ✅ "Statistiques" (icône bar_chart) → Change l'onglet actif vers les statistiques
     - ✅ "Profil" (icône person) → Change l'onglet actif vers le profil
   - **Options supplémentaires (après un séparateur) :**
     - ✅ "Tâches Partagées" (icône share) → Navigation vers SharedTasksScreen via `Navigator.pushNamed`
     - ✅ "Paramètres" (icône settings) → Navigation vers SettingsScreen via `Navigator.pushNamed`
   - **Déconnexion (après un séparateur) :**
     - ✅ "Déconnexion" (icône logout en rouge) → Déconnecte l'utilisateur et retourne à LoginScreen

3. ✅ **Test du FloatingActionButton - AMÉLIORÉ !**
   - Être sur l'onglet "Tâches"
   - **✅ BOUTON VISIBLE** : Vérifier la présence du bouton flottant en bas à droite avec :
     - Icône "+" (plus)
     - Texte "Nouvelle tâche" (bouton étendu pour meilleure visibilité)
     - Couleur bleue avec élévation
   - Cliquer sur le bouton "Nouvelle tâche"
   - Vérifier la navigation vers CreateTaskScreen via `Navigator.pushNamed`
   - Vérifier que le bouton n'apparaît PAS sur les autres onglets (Catégories, Statistiques, Profil)

---

### 5. **TasksScreen** (Écran des Tâches)
**Route:** `/tasks`

**Scénarios de test:**
1. ✅ **Test du TabBar**
   - Vérifier la présence de 3 onglets: "À faire", "En cours", "Terminé"
   - Cliquer sur chaque onglet et vérifier le changement de contenu

2. ✅ **Test de la liste des tâches**
   - Vérifier l'affichage des tâches avec ListView.builder
   - Vérifier l'animation Hero sur chaque carte de tâche
   - Vérifier l'animation AnimatedContainer sur les cartes
   - Cliquer sur une tâche
   - Vérifier la navigation vers TaskDetailScreen via `Navigator.pushNamed`

3. ✅ **Test de l'état de chargement**
   - Vérifier l'affichage de CircularProgressIndicator pendant le chargement

4. ✅ **Test de gestion d'erreur**
   - Simuler une erreur
   - Vérifier l'affichage du message d'erreur

5. ✅ **Test de liste vide**
   - Vérifier l'affichage du message "Aucune tâche" quand la liste est vide

---

### 6. **CategoriesScreen** (Écran des Catégories/Collaborateurs)
**Route:** `/categories`

**Scénarios de test:**
1. ✅ **Test de l'API REST**
   - Vérifier l'appel à l'API `https://jsonplaceholder.typicode.com/users`
   - Vérifier l'utilisation de FutureBuilder
   - Vérifier l'utilisation de ListView.builder

2. ✅ **Test de l'animation AnimatedContainer**
   - Vérifier l'animation sur chaque élément de la liste
   - Observer l'effet de délai progressif

3. ✅ **Test de chargement**
   - Vérifier l'affichage de CircularProgressIndicator pendant le chargement

4. ✅ **Test d'ajout de collaborateur**
   - Cliquer sur un collaborateur
   - Vérifier l'affichage d'un SnackBar de confirmation

5. ✅ **Test de gestion d'erreur**
   - Simuler une erreur réseau
   - Vérifier l'affichage du message d'erreur

---

### 7. **StatisticsScreen** (Écran des Statistiques)
**Route:** `/statistics`

**Scénarios de test:**
1. ✅ **Test d'affichage des statistiques**
   - Vérifier l'affichage du total des tâches
   - Vérifier l'affichage des tâches "À faire"
   - Vérifier l'affichage des tâches "En cours"
   - Vérifier l'affichage des tâches "Terminé"
   - Vérifier l'affichage des statistiques par priorité (Haute, Moyenne, Basse)

2. ✅ **Test de mise à jour en temps réel**
   - Créer une nouvelle tâche
   - Vérifier la mise à jour automatique des statistiques

---

## 👤 Écrans de Profil (3 interfaces)

### 8. **ProfileScreen** (Écran de Profil)
**Route:** `/profile`

**Scénarios de test:**
1. ✅ **Test d'affichage des informations utilisateur**
   - Vérifier l'affichage du nom d'utilisateur
   - Vérifier l'affichage de l'email
   - Vérifier l'animation ScaleTransition

2. ✅ **Test de navigation vers édition de profil**
   - Cliquer sur "Modifier le profil"
   - Vérifier la navigation vers EditProfileScreen via `Navigator.pushNamed`
   - Vérifier l'animation AnimatedOpacity

3. ✅ **Test de navigation vers paramètres**
   - Cliquer sur "Paramètres"
   - Vérifier la navigation vers SettingsScreen via `Navigator.pushNamed`
   - Vérifier l'animation AnimatedOpacity

4. ✅ **Test de déconnexion**
   - Cliquer sur "Déconnexion"
   - Vérifier la déconnexion et retour à LoginScreen

---

### 9. **EditProfileScreen** (Écran d'Édition de Profil)
**Route:** `/edit-profile`

**Scénarios de test:**
1. ✅ **Test de modification du profil**
   - Modifier le nom complet
   - Modifier la bio
   - Cliquer sur "Enregistrer"
   - Vérifier la sauvegarde et le retour

2. ✅ **Test de validation du formulaire**
   - Vérifier que les champs sont éditables
   - Tester la navigation de retour

---

### 10. **SettingsScreen** (Écran des Paramètres)
**Route:** `/settings`

**Scénarios de test:**
1. ✅ **Test des paramètres**
   - Vérifier l'affichage des options (Notifications, Thème sombre, Langue, À propos)
   - Tester les switches
   - Vérifier la navigation

---

## 📝 Écrans de Tâches (3 interfaces)

### 11. **CreateTaskScreen** (Écran de Création de Tâche)
**Route:** `/create-task`

**Scénarios de test:**
1. ✅ **Test de création de tâche**
   - Entrer un titre
   - Entrer une description
   - Sélectionner une priorité (Low, Medium, High)
   - Sélectionner un statut (Todo, InProgress, Completed)
   - Cliquer sur "Créer la tâche"
   - Vérifier la création et le retour à l'écran précédent

2. ✅ **Test de validation du formulaire**
   - Vérifier l'animation AnimatedOpacity sur le bouton
   - Vérifier l'animation AnimatedContainer sur le bouton
   - Vérifier que le bouton est désactivé si les champs sont vides
   - Vérifier l'activation du bouton quand les champs sont remplis

3. ✅ **Test de chargement**
   - Vérifier l'affichage de CircularProgressIndicator pendant la création

---

### 12. **TaskDetailScreen** (Écran de Détails de Tâche)
**Route:** `/task-detail` (avec arguments)

**Scénarios de test:**
1. ✅ **Test d'affichage des détails**
   - Vérifier l'animation Hero lors de la navigation
   - Vérifier l'affichage du titre, description, priorité, statut

2. ✅ **Test de modification**
   - Modifier le titre
   - Modifier la description
   - Changer la priorité
   - Changer le statut
   - Cliquer sur "Enregistrer"
   - Vérifier la mise à jour et le retour

3. ✅ **Test de navigation**
   - Vérifier que la navigation utilise `Navigator.pushNamed` avec arguments

---

### 13. **SharedTasksScreen** (Écran des Tâches Partagées)
**Route:** `/shared-tasks`

**Scénarios de test:**
1. ✅ **Test d'affichage**
   - Vérifier l'affichage du message "Aucune tâche partagée"
   - Vérifier l'icône et le texte

---

## 🎯 Checklist Complète des Fonctionnalités

### ✅ Firebase
- [x] FirebaseAuth utilisé dans AuthProvider
- [x] CloudFirestore utilisé dans FirebaseService
- [x] Initialisation Firebase dans main.dart

### ✅ Menus
- [x] BottomNavigationBar dans HomeScreen
- [x] TabBar dans TasksScreen
- [x] Drawer dans HomeScreen

### ✅ Interfaces
- [x] 13 interfaces créées et fonctionnelles

### ✅ Animations
- [x] Hero dans TasksScreen et TaskDetailScreen
- [x] AnimatedContainer dans TasksScreen, CategoriesScreen, CreateTaskScreen
- [x] AnimatedOpacity dans CreateTaskScreen, ProfileScreen
- [x] Lottie (widget créé, peut être utilisé)
- [x] FadeTransition dans LoginScreen
- [x] ScaleTransition dans ProfileScreen

### ✅ Gestion de l'État
- [x] Provider avec ChangeNotifier
- [x] AuthProvider, TaskProvider, UserProvider

### ✅ Navigation Complexe
- [x] Navigator.pushNamed utilisé dans plusieurs écrans
- [x] Routes nommées configurées dans main.dart
- [x] BottomNavigationBar fonctionnel
- [x] Drawer avec navigation

### ✅ API REST
- [x] Package http utilisé
- [x] ApiService avec appels REST
- [x] FutureBuilder utilisé dans CategoriesScreen
- [x] ListView.builder utilisé dans TasksScreen et CategoriesScreen

### ✅ Gestion des Erreurs et Chargement
- [x] SnackBar utilisé dans plusieurs écrans
- [x] CircularProgressIndicator utilisé dans plusieurs écrans
- [x] Gestion des erreurs dans les providers

---

## 🚀 Ordre Recommandé de Test

1. **Démarrer par l'authentification:**
   - Tester RegisterScreen → Créer un compte
   - Tester LoginScreen → Se connecter
   - Tester ForgotPasswordScreen → Réinitialiser le mot de passe

2. **Tester l'écran principal:**
   - Tester HomeScreen → Vérifier Drawer et BottomNavigationBar

3. **Tester les fonctionnalités principales:**
   - Tester CreateTaskScreen → Créer des tâches
   - Tester TasksScreen → Voir les tâches avec TabBar
   - Tester TaskDetailScreen → Modifier les tâches
   - Tester CategoriesScreen → Voir les collaborateurs (API REST)
   - Tester StatisticsScreen → Voir les statistiques

4. **Tester le profil:**
   - Tester ProfileScreen → Voir le profil
   - Tester EditProfileScreen → Modifier le profil
   - Tester SettingsScreen → Voir les paramètres
   - Tester SharedTasksScreen → Voir les tâches partagées

5. **Tester la déconnexion:**
   - Déconnexion depuis ProfileScreen ou Drawer
   - Vérifier le retour à LoginScreen

---

## 📝 Notes Importantes

- **Firebase:** Assurez-vous que Firebase est correctement configuré avec `google-services.json`
- **API REST:** L'API utilisée (jsonplaceholder.typicode.com) est une API de test publique
- **Animations:** Toutes les animations sont fonctionnelles et visibles lors de la navigation
- **Navigation:** Toutes les navigations utilisent maintenant `Navigator.pushNamed` avec routes nommées

---

**✅ Application prête pour les tests !**

