# MiniMath - Aprende Jugando 🎓

Una aplicación educativa interactiva diseñada para niños de preescolar y primaria temprana, que combina aprendizaje de matemáticas, formas geométricas, colores y juegos educativos en una experiencia divertida y cautivadora.

## 🎯 Características Principales

### 📊 Módulo de Matemáticas
- **Reconocimiento de Números (0-100)**: Identifica y aprende números interactivamente
- **Sumas**: Ejercicios dinámicos de suma con múltiples opciones
- **Restas**: Problemas de resta con niveles adaptados
- **Multiplicaciones**: Tablas de multiplicación básicas (2-10)
- **Divisiones**: Ejercicios de división sencilla

### 🔷 Módulo de Formas Geométricas
- Círculo
- Cuadrado
- Triángulo
- Rectángulo
- Estrella
- Óvalo

Cada forma incluye actividades interactivas de identificación y clasificación.

### 🎨 Módulo de Colores
- Reconocimiento de colores principales
- Clasificación de objetos por color
- Ejercicios interactivos de colores
- Colores: Rojo, Azul, Verde, Amarillo, Morado

### 🎮 Módulo de Juegos
- **Memorama**: Encuentra pares de números
- **Completa la Secuencia**: Sigue patrones numéricos
- **Encuentra la Pareja**: Empareja números iguales
- Desafíos interactivos y divertidos

### 🏆 Sistema de Recompensas
- **Estrellas**: Se ganan completando actividades
- **Medallas**: Se desbloquean cada 10 estrellas
- **Personajes**: Elefante Elfy y más por desbloquear
- **Progreso Visual**: Barras de progreso por módulo
- **Estadísticas**: Seguimiento de actividades completadas

## 🎨 Diseño y UX

### Interfaz
- Diseño colorido y amigable para niños
- Navegación intuitiva con iconos claros
- Animaciones suaves y cautivadoras
- Pantalla principal con acceso rápido a todos los módulos

### Personaje
- **Elfy el Elefante** 🐘: Mascota interactiva que
  - Da instrucciones y motivación
  - Celebra respuestas correctas
  - Anima a seguir aprendiendo

### Audio e Interactividad
- ✅ **Texto a Voz (TTS)**: Pronunciación clara de números, instrucciones
- ✨ **Efectos de Celebración**: Confeti animado, banners de éxito
- 🎯 **Feedback Inmediato**: Respuesta visual y auditiva a acciones
- ⭐ **Animaciones**: Escalas, pulsaciones, transiciones suaves

## 🛠 Tecnología Utilizada

### Dependencias Principales
```yaml
flutter_tts: ^3.8.0          # Texto a voz para instrucciones
shared_preferences: ^2.2.2   # Almacenamiento local de progreso
confetti: ^0.7.0             # Efectos de confeti animados
lottie: ^2.4.0               # Animaciones JSON
```

### Estructura del Proyecto
```
lib/
├── main.dart                 # Punto de entrada de la app
├── screens/
│   ├── home_screen.dart      # Pantalla principal
│   ├── math_screen.dart      # Todas las actividades de matemáticas
│   ├── shapes_screen.dart    # Actividades de formas
│   ├── colors_screen.dart    # Actividades de colores
│   ├── games_screen.dart     # Juegos educativos
│   └── rewards_screen.dart   # Panel de recompensas
├── services/
│   ├── audio_service.dart    # Gestión de TTS
│   └── progress_service.dart # Almacenamiento de progreso
├── models/
│   └── user_progress.dart    # Modelo de datos del usuario
├── widgets/
│   ├── elephant_character.dart    # Personaje elefante dibujado
│   ├── custom_button.dart         # Botones personalizados
│   └── celebration_overlay.dart   # Overlay de celebración
└── utils/
    └── constants.dart        # Constantes, colores, mensajes
```

## 🚀 Cómo Ejecutar

### Requisitos Previos
- Flutter SDK (v3.11.0 o superior)
- Dart SDK
- Un dispositivo o emulador (Android/iOS)

### Instalación

1. **Clonar el repositorio**
```bash
git clone https://github.com/nahoYire/MiniMath.git
cd MiniMath
```

2. **Instalar dependencias**
```bash
flutter pub get
```

3. **Ejecutar la aplicación**
```bash
flutter run
```

O especificar un dispositivo:
```bash
flutter run -d <device_id>
```

### Compilar para Producción

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web --release
```

## 📋 Funcionalidades Implementadas

✅ Pantalla principal con navegación clara  
✅ Sistema completo de matemáticas (números, suma, resta, mult, div)  
✅ Identificación de formas geométricas  
✅ Reconocimiento de colores  
✅ Juegos educativos interactivos (memorama, secuencias, emparejamiento)  
✅ Audio con texto a voz en español  
✅ Animaciones y efectos visuales  
✅ Sistema de recompensas con estrellas y medallas  
✅ Almacenamiento persistente de progreso  
✅ Personaje animado (Elefante Elfy)  
✅ Interfaz responsive y amigable  
✅ Feedback visual inmediato  

## 🎮 Cómo Jugar

### Módulo de Matemáticas
1. Elige una operación (suma, resta, etc.)
2. Lee el problema que Elfy te presenta
3. Selecciona la respuesta correcta
4. ¡Gana estrellas por respuestas correctas!

### Módulo de Formas
1. Observa la forma resaltada
2. Identifica cuál es entre las opciones
3. ¡Obtén puntos por cada identificación correcta!

### Módulo de Colores
1. Busca el color mostrado
2. Toca los círculos de color
3. ¡Completa todos para ganar!

### Módulo de Juegos
- **Memorama**: Encuentra 4 pares
- **Secuencia**: Completa el patrón 2, 4, 6, 8
- **Parejas**: Empareja números iguales

## 📊 Sistema de Progreso

La app almacena automáticamente:
- Total de estrellas ganadas
- Medallas desbloqueadas
- Actividades completadas
- Progreso por módulo
- Personajes desbloqueados

Los datos se guardan en `SharedPreferences` de forma persistente en el dispositivo.

## 🎨 Paleta de Colores

- **Primario**: `#5B6CE5` (Azul índigo)
- **Secundario**: `#74C4FF` (Azul claro)
- **Éxito**: `#6ACB8E` (Verde)
- **Advertencia**: `#F9A826` (Naranja)
- **Peligro**: `#FF6B6B` (Rojo)
- **Púrpura**: `#DC76FF` (Púrpura)
- **Fondo**: `#EEF4FF` (Azul muy claro)

## 🐛 Solución de Problemas

### La app no inicia
```bash
flutter clean
flutter pub get
flutter run
```

### Problemas con TTS (Texto a Voz)
- Asegúrate de que el idioma español esté disponible en el dispositivo
- En Android: Configuración > Sistema > Idioma y entrada > Texto a voz

### El progreso no se guarda
- Verifica que la app tenga permisos de almacenamiento

## 📝 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## 👨‍💻 Autor

Desarrollado por **nahoYire**

## 🤝 Contribuir

Las contribuciones son bienvenidas. Por favor:
1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📸 Screenshots

[Pantalla Principal] Interfaz colorida con 4 módulos principales y estadísticas  
[Matemáticas] Ejercicios interactivos con múltiples opciones  
[Formas] Identificación de figuras geométricas  
[Colores] Clasificación de colores  
[Recompensas] Panel con progreso visual y logros  

## 🚀 Próximas Características

- [ ] Niveles de dificultad progresivos
- [ ] Más juegos educativos
- [ ] Tablas de clasificación
- [ ] Modo multijugador
- [ ] Más personajes desbloqueables
- [ ] Minijuegos temáticos
- [ ] Modo offline completo
- [ ] Animaciones Lottie avanzadas

---

**MiniMath - Donde el aprendizaje se convierte en diversión** 🎓✨

