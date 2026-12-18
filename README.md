# server-popolla-01

Servidor de **Minecraft Java 1.21.1** con **NeoForge 21.1.268** listo para descargar, montar en local o en un VPS. Incluye el mundo guardado, los mods, las configuraciones, las librerías de NeoForge y scripts de arranque.

- **Versión:** Minecraft 1.21.1
- **Modloader:** NeoForge 21.1.268
- **Java:** 21
- **Jugadores:** hasta 8 (pensado para 5-6)
- **Online-mode:** desactivado (no premium) con SimpleLogin
- **Mods:** 79 (Aventura y Minas) + AutoModpack
- **Mundo:** incluido en `world/`

---

## Contenido del repositorio

| Carpeta / archivo | Qué es |
|---|---|
| `mods/` | Los 79 mods del servidor |
| `config/`, `defaultconfigs/` | Configuración de los mods |
| `world/` | El mundo guardado (Overworld, Nether, End y dimensiones de mods) |
| `libraries/` | Librerías de NeoForge 21.1.268 y Minecraft 1.21.1 |
| `automodpack/` | Configuración de AutoModpack y `host-modpack/` (mods de cliente que reparte) |
| `user_jvm_args.txt` | Memoria asignada (por defecto `-Xms2G -Xmx5G`) |
| `server.properties` | Puerto, MOTD, RCON, online-mode, etc. |
| `iniciar-servidor.bat` | Arranque para Windows |
| `iniciar-servidor.sh` | Arranque para Linux / macOS |
| `cliente/Aventura-1.21.1-AutoModpack.mrpack` | Pack mínimo de cliente para importar en HMCL/Prism/Modrinth/CurseForge |
| `eula.txt` | EULA aceptado (`eula=true`) |

---

## Requisitos

- **Java 21** (recomendado Eclipse Temurin 21). Comprobar con `java -version`.
- **6 GB de RAM libre** como mínimo (el servidor usa 5 GB).
- **~2 GB de disco** para el servidor y el mundo (más espacio para backups).
- **Puerto TCP 25565** libre (y 25575 si usas RCON).
- Sistema operativo: Windows 10/11, Linux o macOS.

---

## 1. Descargar

Opción A: botón verde **Code → Download ZIP** en GitHub y descomprimir.

Opción B: con Git:

```bash
git clone https://github.com/Scorpion647/server-popolla-01.git
cd server-popolla-01
```

---

## 2. Montar en Windows

1. Instalar **Java 21**: https://adoptium.net/temurin/releases/?version=21
2. Abrir la carpeta del servidor.
3. Doble clic en **`iniciar-servidor.bat`**.
4. Esperar a que aparezca `Done (...)` en la consola (el primer arranque tarda 1-2 minutos).
5. Dejar la consola abierta mientras se juega. Para apagar correctamente, escribir `stop` en la consola y pulsar Enter.

Conectarse desde el mismo PC con `localhost`; desde otro PC con la IP local o pública y el puerto `25565`.

---

## 3. Montar en Linux / macOS

```bash
sudo apt install openjdk-21-jre-headless   # Debian/Ubuntu
chmod +x iniciar-servidor.sh
./iniciar-servidor.sh
```

Recomendado ejecutarlo dentro de `screen` o `tmux` para que siga vivo al cerrar la terminal:

```bash
screen -S minecraft ./iniciar-servidor.sh
```

Abrir el puerto **25565/TCP** en el cortafuegos del servidor o VPS.

---

## 4. Configuración básica

### Memoria
Editar `user_jvm_args.txt`:

```text
-Xms2G
-Xmx5G
```

Si el servidor tiene más RAM, se puede subir `-Xmx` a `6G` u `8G`.

### Puerto y RCON
En `server.properties`:

```properties
server-port=25565
max-players=8
enable-rcon=true
rcon.password=changeme
rcon.port=25575
online-mode=false
```

> **Cambia `rcon.password=changeme`** por una contraseña propia antes de exponer el servidor a Internet.

### EULA
`eula.txt` ya trae `eula=true`. Si lo cambias, recuerda aceptar el EULA de Minecraft: https://aka.ms/MinecraftEULA

### Dificultad y progresión
- Dificultad por jugador de Improved Mobs: `config/improvedmobs/common.toml`
- Hordas (Undead Nights): `config/undeadnights-server.toml` y `config/undeadnights_difficulty_config.json`
- Purga (Purge Night): `config/purge_night-common.toml`
- Lunas: datapack en `world/datapacks/menos_lunas_dificiles/` y `config/` de Enhanced Celestials / Destructive Moon
- Dificultad de jugadores por comando: `/improvedmobs difficulty player <jugador> set <valor>`

### SimpleLogin
La base de datos `config/SimpleLogin/passwords.db` **no se incluye** por seguridad; se crea sola en el primer arranque. Los jugadores deben registrarse con:

```text
/register <contraseña> <contraseña>
/login <contraseña>
```

---

## 5. AutoModpack (descarga automática de mods)

El servidor usa **AutoModpack** para enviar el modpack a los clientes al entrar.

La configuración `automodpack/server.conf` viene apuntando al túnel original (`cheerleader-soma.tun.ply.gg:13576`). **Para montar el servidor en otro lado** tienes dos opciones:

### Opción A: usar tu propia dirección (recomendado)
Edita `automodpack/server.conf` y cambia:

```toml
advertised-endpoint-host: "TU_IP_O_DOMINIO"
advertised-endpoint-port: 25565
```

Si usas **playit.gg** o un túnel similar, pon la dirección y el puerto que te asigne el túnel.

### Opción B: desactivar AutoModpack
Edita `automodpack/server.conf`:

```toml
modpack-host: false
require-modpack: false
```

Así los jugadores tendrán que instalar los mods manualmente (o usar el `.mrpack` incluido y los mods de `automodpack/host-modpack/main/mods/`).

### Notas importantes
- Las carpetas `automodpack/credentials/` y la caché `automodpack/server/` **no se incluyen** (contienen claves privadas / archivos regenerables). AutoModpack las vuelve a crear en el primer arranque.
- `automodpack/host-modpack/` sí se incluye: contiene los mods de cliente que AutoModpack envía (Jade, JEI, JourneyMap, Embeddium, etc.).
- No publiques tu carpeta `automodpack/credentials/` si algún día subes el servidor a otro repo.

---

## 6. Cliente para conectarse

1. Crear una instancia **Minecraft 1.21.1 + NeoForge 21.1.268** con **Java 21** en HMCL, Prism Launcher, Modrinth App o CurseForge.
2. Instalar **AutoModpack** en el cliente (Modrinth: https://modrinth.com/project/automodpack) **o** importar el pack mínimo:
   `cliente/Aventura-1.21.1-AutoModpack.mrpack`
3. Entrar a la dirección del servidor; AutoModpack descargará los mods automáticamente.
4. No usar OptiFine ni Sodium; para shaders el pack usa **Embeddium / NeOculus**.

> El `.mrpack` solo trae AutoModpack; el resto de mods los descarga del servidor.

---

## 7. Jugar desde fuera de la red

El servidor no incluye el túnel. Opciones:

- Abrir el puerto **25565/TCP** en el router (redirección al PC) y usar la IP pública o un dominio DDNS.
- Usar **playit.gg** (u otro túnel TCP) apuntando al puerto 25565 y poner la dirección resultante en `advertised-endpoint-host`/`port` de AutoModpack.
- En un VPS con IP pública solo hay que abrir el puerto en el cortafuegos.

---

## 8. Backups

Copia periódicamente:

- `world/` (imprescindible)
- `config/`
- `mods/`

Ejemplo rápido en Linux:

```bash
tar -czf backup-$(date +%F).tar.gz world config mods
```

---

## 9. Qué se limpió antes de publicar

Para subir este servidor a un repositorio público se eliminaron o cambiaron:

- `logs/` y `crash-reports/` (podían contener IPs)
- `automodpack/credentials/` (clave privada TLS, secretos de provisión)
- `automodpack/server/` (caché regenerable de ~347 MB)
- `config/SimpleLogin/passwords.db` (hashes de contraseñas de jugadores)
- Contraseña de RCON reemplazada por `changeme`

El mundo **sí incluye** las construcciones, cofres, camas, mascotas y datos de los jugadores originales.

---

## 10. Solución de problemas

| Problema | Solución |
|---|---|
| `UnsupportedClassVersionError` o error de Java | Instala Java 21 y verifica `java -version` |
| El servidor se cierra por falta de memoria | Sube `-Xmx` en `user_jvm_args.txt` |
| `FAILED TO BIND TO PORT` | El puerto 25565 está ocupado; cambia `server-port` |
| No entran desde fuera | Abre 25565/TCP en el cortafuegos/router o usa túnel |
| AutoModpack no descarga mods | Revisa `advertised-endpoint-host`/`port`; o desactívalo |
| Error de conexión con AutoModpack | Borra `automodpack/credentials/` y reinicia para regenerar |
| “Ya existe una sesión con ese nombre” | SimpleLogin: inicia sesión con `/login` |

---

## Créditos y licencias

- Minecraft es propiedad de Mojang/Microsoft. El servidor incluye `eula=true`; al usarlo aceptas el EULA.
- Los mods incluidos pertenecen a sus autores y se distribuyen según sus licencias. Revisa cada mod antes de redistribuirlo.
- El mundo y las construcciones fueron creados por el grupo de jugadores original.
