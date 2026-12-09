
# Mini NorteLog Kubernetes

Proyecto de despliegue y administración de una infraestructura empresarial ficticia llamada **NorteLog**, utilizando Kubernetes en un entorno local con **k3d sobre Ubuntu en WSL2**.

El objetivo es simular una pequeña infraestructura empresarial, aplicando buenas prácticas de contenedores, orquestación, persistencia, configuración y automatización.

## Arquitectura

La infraestructura está formada por los siguientes servicios:

| Servicio | Tecnología | Función |
|---|---|---|
| Web | Nginx | Servidor web personalizado |
| Envíos | Traefik Whoami | Servicio HTTP de prueba |
| Base de datos | PostgreSQL | Almacenamiento persistente |
| Administración | Adminer | Interfaz web para PostgreSQL |
| Entrada | Traefik Ingress | Acceso HTTP a los servicios |

## Tecnologías

- Ubuntu en WSL2
- Docker
- Kubernetes y K3s
- k3d
- kubectl
- Kustomize
- PostgreSQL
- Adminer
- Git y GitHub Actions
- Kubeconform
- Make

## Requisitos previos

- Ubuntu en WSL2.
- Docker instalado y funcionando.
- kubectl.
- k3d.
- Make.
- Kubeconform.

## Estructura del repositorio

```text
mini-nortelog-k8s/
├── .github/
│   └── workflows/
│       └── ci.yml
├── docs/
│   └── adr/
│       └── 001-k3d.md
├── k3d/
│   └── cluster.yaml
├── k8s/
│   ├── base/
│   │   ├── adminer/
│   │   ├── envios/
│   │   ├── postgres/
│   │   ├── web/
│   │   ├── ingress.yaml
│   │   ├── namespace.yaml
│   │   └── kustomization.yaml
│   └── overlays/
│       └── local/
├── .env.example
├── .gitignore
├── LICENSE
├── Makefile
└── README.md
```

## Despliegue local

### 1. Clonar el repositorio

```bash
git clone https://github.com/Victorbarrero01/mini-nortelog-k8s.git
cd mini-nortelog-k8s
```

### 2. Crear el clúster

```bash
k3d cluster create --config k3d/cluster.yaml
```

### 3. Configurar las variables de entorno

Crear el archivo local a partir del ejemplo:

```bash
cp .env.example .env
```

Editar `.env` y establecer una contraseña segura para PostgreSQL.

No compartas el archivo `.env` ni subas contraseñas reales a GitHub.

### 4. Crear el secreto de Kubernetes

```bash
kubectl create secret generic postgres-secret \
  --namespace mini-nortelog \
  --from-env-file=.env
```

### 5. Validar los manifiestos

```bash
make validate
```

### 6. Desplegar NorteLog

```bash
make deploy
```

## Acceso a los servicios

Una vez desplegada la infraestructura:

| Servicio | Dirección |
|---|---|
| Web | http://web.nortelog.localhost:8080 |
| Envíos | http://envios.nortelog.localhost:8080 |
| Adminer | http://adminer.nortelog.localhost:8080 |

PostgreSQL funciona como base de datos interna del clúster y utiliza almacenamiento persistente.

## Comandos disponibles

| Comando | Descripción |
|---|---|
| `make help` | Mostrar comandos disponibles |
| `make cluster-status` | Consultar el estado del clúster |
| `make validate` | Generar los manifiestos |
| `make deploy` | Desplegar NorteLog |
| `make status` | Consultar el estado de la aplicación |
| `make delete` | Eliminar los recursos desplegados |

## Validación e integración continua

El proyecto incorpora un flujo de integración continua mediante **GitHub Actions**.

El workflow realiza dos trabajos:

1. **Validate:** genera y valida los manifiestos Kubernetes utilizando Kustomize y Kubeconform.
2. **Deploy:** crea un clúster k3d temporal, despliega NorteLog y comprueba la disponibilidad de los servicios HTTP.

## Pruebas realizadas

- Recuperación automática de pods.
- Escalado de réplicas.
- Distribución del tráfico entre pods.
- Actualización y rollback de despliegues.
- Detección y recuperación de nodos.
- Persistencia de datos PostgreSQL.
- Reconstrucción de la infraestructura.

## Documentación

La decisión de utilizar k3d para ejecutar Kubernetes en local está documentada en:

`docs/adr/001-k3d.md`

## Estado del proyecto

**En desarrollo.**

Proyecto personal de aprendizaje y portfolio orientado a Kubernetes, contenedores y automatización de infraestructura.

---

Desarrollado por **Victor Barrero**.
