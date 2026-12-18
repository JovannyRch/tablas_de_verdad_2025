# Ficha de Google Play con fastlane

Los textos de la ficha y las notas de cada versión viven en el repo:

```
fastlane/metadata/android/<idioma>/
  title.txt               # máx. 30 caracteres
  short_description.txt   # máx. 80
  full_description.txt    # máx. 4000
  changelogs/<versionCode>.txt   # notas de la versión, máx. 500
```

`test/store_listing_test.dart` revisa esos límites y que existan notas para el
`versionCode` actual de `pubspec.yaml` (corre en la CI).

## Configuración (una sola vez)

1. `brew install fastlane`
2. En Google Cloud, crea una cuenta de servicio y descarga su clave JSON.
3. En Play Console → Usuarios y permisos, invita el correo de la cuenta de
   servicio con permiso para editar la ficha y publicar en pistas de prueba.
4. Guarda la clave en `~/.config/play/tablas.json` (fuera del repo; nunca se
   sube). Otra ruta: `export PLAY_JSON_KEY=/ruta/clave.json`.
5. `fastlane check` — valida la clave y la ficha sin cambiar nada en Play.

## Uso

| Comando | Qué hace |
|---|---|
| `fastlane pull_listing` | Baja lo que Play tiene hoy a `fastlane/play_current/` (ignorada por git) para comparar; no toca `metadata/` |
| `fastlane check` | Valida sin publicar |
| `fastlane listing` | Sube título y descripciones en todos los idiomas |
| `fastlane internal` | Sube `app-release.aab` + notas a prueba interna |
| `fastlane promote rollout:0.2` | Pasa la versión de prueba interna a producción al 20 % |

Flujo de una versión: subir `version` en `pubspec.yaml`, escribir
`changelogs/<versionCode>.txt` en cada idioma, `flutter build appbundle`,
`fastlane internal`, probar, `fastlane promote`.
