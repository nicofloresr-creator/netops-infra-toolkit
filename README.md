# NetOps Infra Toolkit

Conjunto de utilidades TypeScript para validar y automatizar tareas de
infraestructura cloud de **NetOps Solutions**: validación de bloques CIDR,
nombres de recursos, tamaños de instancia permitidos, y scripts de apoyo
para operaciones (respaldo, configuración de acceso a la nube).

## Instalación

```bash
npm install
```

## Ejecutar las pruebas unitarias

```bash
npm test
```

## Ejecutar las pruebas con cobertura

```bash
npm run test:coverage
```

## Estructura del proyecto

```
src/
  validators/
    cidr-validator.ts
    resource-name-validator.ts
    instance-size-validator.ts
  utils/
    backup-runner.ts
    cloud-config.ts
test/
  validators/
    cidr-validator.test.ts
    resource-name-validator.test.ts
```
## Estrategia de Versionamiento (GitFlow & SemVer)
- **`main`**: Código estable en producción (protegido mediante Rulesets y aprobación obligatoria de entorno).
- **`develop`**: Rama de integración continua donde convergen las nuevas funcionalidades.
- **`feature/*`**: Desarrollo aislado de mejoras, remediación de vulnerabilidades y pipelines (`feature/despliegue-seguro-y-remediacion`).
- **`release/*`**: Preparación y estabilización de versiones antes de pasar a producción (`release/v1.1.0` aplicando Semantic Versioning).
- **`hotfix/*`**: Correcciones rápidas y documentación crítica aplicada directamente sobre producción (`hotfix/activa-deploy-y-documenta-gitflow`).

## Pipeline CI/CD y DevSecOps
1. **Integración Continua y Pruebas:** Ejecución automatizada de pruebas unitarias con Jest y reporte de cobertura (`lcov.info`).
2. **Análisis Estático y Seguridad:** Auditoría de calidad con SonarCloud, escaneo de dependencias con Snyk y Dependabot, análisis SAST con CodeQL y escaneo de contenedores con Docker Scout (bloqueo activo ante vulnerabilidades críticas).
3. **Despliegue Continuo Seguro:** Publicación en Docker Hub condicionada a controles de seguridad, ejecución de pruebas de aceptación (Smoke Tests) y despliegue controlado en entorno `produccion-simulada` con revisión manual obligatoria.