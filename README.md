# 🚀 Proyecto DevSecOps - Prueba Técnica

Este repositorio documenta un flujo `DevSecOps` de extremo a extremo, diseñado metodológicamente sobre Azure DevOps para cumplir rigurosamente con todos los requerimientos estandarizados y bonus tecnológicos planteados.

## 📝 Descripción Arquitectónica
El núcleo de la solución consiste en una aplicación **Node.js con Express** empaquetada mediante Docker, testada activamente por **SonarQube (Quality Gate)**, y finalmente orquestada a través de un ecosistema en **Kubernetes (AKS)** incluyendo *Ingress* hacia Internet y automatización de procesos en paralelo.

## 🛠 Entorno de Herramientas Requerido
- **Azure DevOps** (Organización de CI/CD).
- **Self-Hosted Azure Agent** (Para ejecutar el pipeline yaml).
- **SonarQube / SonarCloud** (Para análisis de seguridad dinámicos y Quality Gate).
- **Azure / AWS / Hypervisor** (Nube pública elegida para alojar nuestra arquitectura base Kubernetes).
- **Docker y Kubernetes (kubectl)** instalados en nuestras estaciones de gestión.
- **Ingress-Nginx Controller**: (Vital para la resolución externa `angular-app.solvextk.com`).

---

## 🏗 Arquitectura del Repositorio

```bash
/
├── .azure-pipelines/     # Archivos YAML con la configuración CI/CD (DevSecOps)
├── environment/          # Manifiestos YAML explícitos y depurados de Kubernetes (Deploy, SvC, Ingress)
├── nodejs-app/           # Código fuente base de la aplicación NodeJS bajada de Samples + Dockerfile
└── terraform/            # IaC: Automatización de infraestructura opcional para clusters base.
```

---

## 🏃‍♀️ Pasos de Demostración Local / Producción

Para replicar exactamente este pipeline, puedes ejecutar estos pasos secuencialmente:

### 1. Iniciar Cluster & Controlador de Ingress
Para este proyecto utilizamos **Kubernetes Ingress (Nginx)** para mapear nuestro Service externo hacia el exterior usando HTTP. Ya sea sobre tu motor de Minikube local, o sobre AWS/Azure:

```bash
# 1. Aplicar el Deployment y el Provider oficial de Nginx-Ingress Web
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/cloud/deploy.yaml

# 2. Configurar resolución de Host en nuestro SO y DNS
# (En Windows configurar nuestro C:\Windows\System32\drivers\etc\hosts o un DNS record Cloud real)
# XXX.XXX.XXX.XXX angular-app.solvextk.com
```

### 2. Disparando el Pipeline (Azure DevOps)
Este proyecto cuenta con un `azure-pipelines.yaml` parametrizado. 

Al intentar iniciar el Run, tendrás una opción elegible: la Inyección de Escenarios (✅ Exitoso / 🧨 Fallido).
- **Escenario 1 (Análisis Fallido)**: El Powershell de construcción inyectará credenciales falsas (`AKIA...`) antes de llamar al escáner de CLI de SonarQube, provocando a propósito una ruptura segura del pipeline antes del Docker Build. 
- **Escenario 2 (Análisis Exitoso)**: Compilará limpiamente instalando su framework con `npm install`, pasando el Quality Gate sin esfuerzo.

### 3. Bash & Tareas Paralelas Integradas
Durante la carga del stage `BackgroundTasks`, la automatización inicial ejecuta operaciones nativas requeridas:
* **a:** Se dispara PowerShell para generar el contador de *Hola Mundo impreso 10 veces*.
* **b:** Se crea una estructura de *"10 archivos con formato fecha"* en paralelo para simular tareas I/O de respaldo dentro de la factoría.

### 4. Compilación Docker y Subida al ECR/ACR
Tras sobrevivir las pruebas orgánicas y recibir luz verde del Quality Gate, el agente llama a `Docker@2`:
Se compila la base de nuestro `nodejs-app/Dockerfile`. Automáticamente se le asigna el ID Dinámico del Pipeline (ej: `501`) al Tag y se empuja a un registro de contenedor autenticado para un aprovisionamiento limpio en Kubernetes (CERO inyecciones y cero heredocs, lo cual hace al contenedor ultraligero y ajeno al dev-environment).

### 5. Despliegue hacia Kubernetes (Environment)
Descargando la carpeta remota `environment/`, Azure DevOps aplica Reemplazo Dinámico de Tokens de PowerShell para ubicar en nuestro `frontend-deployment.yaml` el container de Registry acabado de empujar.  
Seguido de esto, el clúster expone la aplicación directamente en su nodo:
`Puerto Base: 3000 -> Traffic Target (Ingress: angular-app.solvextk.com)`

---

## 💎 Bonus Implementados
* **Infraestructura como Código (IaC)**: Diseño amparado por Terraform presente en el repositorio.
* **100% Accesible por Internet**: Demostrado a través de nuestra configuración con `angular-app.solvextk.com` y nuestro controlador Ingress-Nginx.
* **Metodologías estrictas de DevSecOps aplicadas**:
   - Zero-Knowledge Credentials Management (Variables de entorno en lugar de contraseñas expuestas en `azure-pipelines.yaml`).
   - Escaneo estático dinámico pre-Merge (`SonarQube Prepare` + `SonarQube Analyze`).
   - Cargas ligeras en Imagenes Docker de Nodo, construidas solo cuando pasan controles y nunca en instancias dev fallidas.
