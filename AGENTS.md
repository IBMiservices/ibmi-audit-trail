<!-- Verified 2026-12-25 against 03ec173. -->

# ibmi-audit-trail

Système d'audit automatique pour IBM i : traçabilité des INSERT/UPDATE/DELETE sur les
tables DB2 for i, avec objectif de conformité RGPD / SOX / ISO 27001. RPGLE (SQLRPGLE)
packagé pour TOBi (`makei`), tests iRPGUnit, CI GitHub Actions qui build et teste sur
IBM i via SSH. Documentation de référence : `docs/API.md` et `docs/COMPLIANCE.md`.

## Policy

- Ne jamais pousser directement sur `main` : toute modification passe par une PR, CI verte avant merge.
- Ne jamais committer de credentials (mot de passe, clé SSH) dans `.env` ou tout autre fichier suivi : la CI utilise les secrets GitHub `IBMI_HOST`, `IBMI_USER`, `IBMI_SSH_PORT`, `IBMI_PRIVATE_KEY` (ou `IBMI_PASSWORD`).

## Where things are

- Module et programme de service : `core/auditlog.sqlrpgle`, `core/auditlog.bnd` ; règles de build dans `core/Rules.mk`.
- API publique (copybook consommé par les utilisateurs du package) : `ref/auditlog.rpgleinc`.
- Démo et exemples : `examples/demo_audit.rpgle`, `examples/triggers_example.sql` et `examples/trigger_program.rpgle` (exemples manuels, hors build par défaut).
- Suite de tests iRPGUnit : `qtestsrc/auditlog.test.rpgle` et `qtestsrc/testing.json`.
- Modifier l'API publique ou son comportement : mettre à jour `docs/API.md` et `docs/API.en.md`.
- Affirmations de conformité (RGPD, SOX, ISO 27001) : vérifier `docs/COMPLIANCE.md` et `docs/COMPLIANCE.en.md`.
- Build, déploiement et tests CI : `.github/workflows/ci.yml`.

## Running and verifying

- Build (sur IBM i PASE uniquement) : `makei build -e BUILDLIB=MYLIB` ; cible unique : `makei build -e BUILDLIB=MYLIB -t AUDITLOG.SRVPGM`.
- `makei` et `itest` ne s'exécutent pas sur le poste local : passez par les tasks VS Code « TOBi: Build project » ou la CI ; ne tentez pas de builder localement.
- Le `Rules.mk` racine ne contient que `SUBDIRS = core examples` ; ajoutez les règles d'objets dans `core/Rules.mk` ou `examples/Rules.mk`, jamais à la racine.
- Tests : suite iRPGUnit dans `qtestsrc/`, exécutée en CI via `itest` (@ibm/itest@1.4.2) dans une bibliothèque éphémère ; en local, requiert un IBM i avec RPGUNIT >= 6.0.
- CI : `@ibm/ibmi-ci@0.3.0` (`ici`), Node 20 ; le payload déployé est une liste explicite de fichiers qui exclut `.env` et `.git`.
- CCSID cible 297 (`iproj.json`, `qtestsrc/testing.json`) : la préserver dans toute modification de configuration de build.

## Conventions that differ from defaults

- Toute modification d'un document bilingue impose la mise à jour de son pendant dans l'autre langue dans le même change : `README.md`/`README.en.md`, `CHANGELOG.md`/`CHANGELOG.en.md`, `docs/API.md`/`docs/API.en.md`, `docs/COMPLIANCE.md`/`docs/COMPLIANCE.en.md`.
