#!/usr/bin/env bash

# Configuración estricta para evitar errores silenciosos
set -euo pipefail

echo "🚀 Iniciando proceso de subida a GitHub..."

# 1. Inicializar el repositorio si aún no existe
if [ ! -d ".git" ]; then
    echo "📦 Inicializando repositorio Git local..."
    git init -b main
fi

# 2. Mostrar con qué usuario se firmarán los commits (verificación)
usuario_actual=$(git config user.name || echo "⚠️ No configurado")
echo "👤 Autor configurado en Git: $usuario_actual"

# 3. Añadir todos los archivos al área de preparación
git add .

# 4. Comprobar si hay cambios reales antes de hacer commit
if git diff --cached --quiet; then
    echo "ℹ️ No hay cambios nuevos para confirmar."
else
    # Pedir el mensaje del commit (si se pulsa Enter, usa uno por defecto)
    read -rp "📝 Mensaje del commit (Enter para 'Actualización'): " mensaje
    mensaje=${mensaje:-"Actualización"}
    git commit -m "$mensaje"
fi

# 5. Comprobar si ya existe un repositorio remoto 'origin'
if ! git remote get-url origin >/dev/null 2>&1; then
    echo "🔗 No hay remoto configurado."
    read -rp "Introduce la URL de tu repo en GitHub (ej. https://github.com/allrandomchat-lab/mi-repo.git): " url
    git remote add origin "$url"
fi

# 6. Subir los cambios a la rama actual
rama_actual=$(git branch --show-current)
rama_actual=${rama_actual:-main}

echo "⬆️ Subiendo cambios a la rama '$rama_actual'..."
git push -u origin "$rama_actual"

echo "✅ ¡Proyecto subido correctamente a GitHub!"
