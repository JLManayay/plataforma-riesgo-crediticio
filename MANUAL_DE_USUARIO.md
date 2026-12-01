# Manual de Usuario — plataforma-riesgo-crediticio

Manual de uso de los archivos del repositorio para quienes deseen **probar o implementar el módulo piloto** `EcuacionSegundoGradoMain` del proyecto *Propuesta de implementación de un proceso de gestión de la configuración y versiones para la Plataforma de Evaluación y Riesgo Crediticio (FinanTech, 2026)*.

- **Autor:** José Luis Manayay Ayachi — Herramientas de Desarrollo, UTP
- **Repositorio:** https://github.com/JLManayay/plataforma-riesgo-crediticio

---

## 1. Requisitos previos

| Requisito | Uso | ¿Obligatorio? |
|---|---|---|
| JDK (Java Development Kit) 17 o superior | Compilar y ejecutar el módulo localmente | Sí, para la ejecución local |
| Git | Clonar el repositorio y trabajar con ramas | Sí |
| Docker Desktop | Ejecutar el módulo dentro de un contenedor, sin instalar Java | Opcional |
| Cuenta de GitHub con acceso de lectura | Ver Issues, Pull Requests y ejecuciones de Actions | Sí |
| IDE (IntelliJ IDEA, Eclipse o VS Code con extensión de Java) | Editar el código | Opcional |

## 2. Estructura del repositorio

```text
plataforma-riesgo-crediticio/
├── .github/workflows/
│   ├── ci.yml              # Integración Continua: compila, prueba y valida la imagen Docker
│   ├── cd-dev.yml          # Despliegue Continuo a Desarrollo (push a develop)
│   ├── cd-prod.yml         # Despliegue Continuo a Producción con respaldo (push a main)
│   └── docker-publish.yml  # Publicación manual de la imagen en GHCR
├── src/main/java/ecuacionsegundogradomain/Main.java   # Módulo piloto
├── test/EcuacionSegundoGradoTest.java                 # Pruebas automatizadas
├── Dockerfile              # Imagen multi-etapa (JDK 17 para compilar, JRE 17 para ejecutar)
├── docker-compose.yml      # Servicio motor-calculo
├── .dockerignore / .gitignore
├── MANUAL_DE_USUARIO.md    # Este manual
└── README.md               # Documentación general del proceso
```

## 3. Obtener el código

```bash
git clone https://github.com/JLManayay/plataforma-riesgo-crediticio.git
cd plataforma-riesgo-crediticio
```

La **versión estable** del módulo siempre está en la rama `main`. Los cambios en desarrollo se integran primero en la rama `develop`.

## 4. Ejecutar el módulo de forma local (sin Docker)

Desde la raíz del repositorio:

```bash
javac -d build/classes src/main/java/ecuacionsegundogradomain/Main.java
java -cp build/classes ecuacionsegundogradomain.Main
```

El programa solicita los coeficientes `a`, `b` y `c` de la ecuación `ax² + bx + c = 0`. Ejemplo:

```text
Ingrese a: 1
Ingrese b: -5
Ingrese c: 6
Dos raices reales diferentes:
x1 = 3.0
x2 = 2.0
```

Para ejecutar las pruebas automatizadas:

```bash
javac -d build/classes -cp build/classes test/EcuacionSegundoGradoTest.java
java -ea -cp build/classes ecuacionsegundogradomain.EcuacionSegundoGradoTest
```

## 5. Ejecutar el módulo con Docker (no requiere Java instalado)

Con Docker Desktop iniciado, desde la raíz del repositorio:

```bash
docker compose build
docker compose run --rm motor-calculo
```

Se usa `docker compose run` porque el módulo pide los datos por teclado; el resultado es el mismo que en la ejecución local.

## 6. Flujo de trabajo en GitHub

1. **Issues:** toda incidencia, mejora o error se registra primero como un *Issue* en la pestaña **Issues**, siguiendo la convención del Anexo E del documento del proyecto (título, tipo, prioridad, sprint y checklist).
2. **Tablero Kanban:** cada Issue se gestiona en GitHub Projects con las columnas Backlog → To Do → In Progress → Code Review → Done.
3. **Ramas:** el trabajo se realiza en `develop` (o en ramas `feature/*`), nunca directamente en `main`.
4. **Pull Request:** los cambios se integran a `main` mediante un Pull Request desde `develop`. Solo se revisa y fusiona si el workflow de **Integración Continua (CI)** termina en verde.
5. **Cierre automático:** si la descripción del Pull Request incluye `Closes #<número>`, el Issue se cierra solo al fusionarlo y pasa a **Done** en el tablero.

## 7. Workflows de GitHub Actions

| Workflow | Se ejecuta cuando… | Qué hace |
|---|---|---|
| `ci.yml` | Push a `develop` o Pull Request hacia `main` | Compila con JDK 17, ejecuta las pruebas y valida el build de la imagen Docker |
| `cd-dev.yml` | Push a `develop` | Empaqueta el `.jar` versionado, lo publica como artefacto y despliega a Desarrollo (simulado) |
| `cd-prod.yml` | Push a `main` (tras fusionar un Pull Request) | Registra un punto de respaldo (rollback) y despliega a Producción (simulado) |
| `docker-publish.yml` | Manualmente, desde la pestaña **Actions** → *Run workflow* | Construye y publica la imagen en GitHub Container Registry |

Los resultados de cada ejecución se consultan en la pestaña **Actions** del repositorio.
