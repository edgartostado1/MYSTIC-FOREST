# 🎮 MYSTIC FOREST - Juego de Plataformas 2D

Un videojuego de plataformas 2D con arte pixel desarrollado en GameMaker. Explora un bosque mágico, combate enemigos, recoge monedas, supera trampas y derrota al jefe final.

## 📋 Tabla de Contenidos

- [Descripción](#descripción)
- [Controles](#controles)
- [Mecánicas de Juego](#mecánicas-de-juego)
- [Logros](#logros)
- [Niveles](#niveles)
- [Requisitos del Sistema](#requisitos-del-sistema)
- [Instalación](#instalación)
- [Equipo de Desarrollo](#equipo-de-desarrollo)
- [Créditos](#créditos)

---

## 📖 Descripción

Mystic Forest es un videojuego de plataformas 2D donde el jugador explora un bosque mágico, combate enemigos, recoge monedas y supera trampas a través de múltiples niveles. El proyecto incluye sistema de combate, checkpoints, transiciones entre escenarios, música, efectos de sonido y una interfaz completa con menú principal.

**Objetivo:** Cruza el bosque, derrota al jefe final, consigue la llave y abre el cofre para completar la aventura.

---

## 🕹️ Controles

### 📱 Controles Táctiles (Celular/Android)

| Acción | Ubicación en Pantalla |
|--------|----------------------|
| Mover Izquierda | Flecha izquierda (esquina inferior izquierda) |
| Mover Derecha | Flecha derecha (esquina inferior izquierda) |
| Saltar | Botón circular "SALTAR" (esquina inferior derecha) |
| Atacar | Botón circular "ATACAR" (medio derecho) |
| Pausa | Botón "II" (esquina superior derecha) |

### ⌨️ Controles de Teclado (PC/Testing)

| Tecla | Acción |
|-------|--------|
| A / Flecha Izquierda | Mover a la izquierda |
| D / Flecha Derecha | Mover a la derecha |
| W / Flecha Arriba / Espacio | Saltar |
| F | Atacar |
| ESC | Pausar / Menú |

---

## 🎯 Mecánicas de Juego

### Sistema de Combate
- El jugador puede atacar presionando **F** o tocando el botón "ATACAR"
- Los enemigos pueden ser derrotados saltando encima de ellos o atacándolos
- El jugador tiene **5 vidas** (representadas por corazones)
- Recibir daño reduce una vida y activa invulnerabilidad temporal

### Sistema de Llave y Cofre
- En el último nivel (Bosque 2), el jefe suelta una **llave** al ser derrotado
- El jugador debe recoger la llave tocándola
- Para ganar, el jugador debe abrir el **cofre** presionando **E** o tocándolo (celular)
- El cofre solo se abre si el jugador tiene la llave

### Sistema de Checkpoints
- Los checkpoints (banderas) guardan la posición del jugador
- Al morir, el jugador reaparece en el último checkpoint activado
- El progreso se guarda entre niveles

### Sistema de Partículas
- Efectos visuales al saltar, caer y recibir daño
- Partículas decorativas flotantes en el fondo

---

## 🏆 Logros (11 en total)

| Logro | Descripción | Cómo desbloquear |
|-------|-------------|------------------|
| Primera sangre | Derrota a tu primer enemigo | Mata 1 enemigo |
| Cazador de goblins | Derrota 10 enemigos | Acumula 10 muertes de enemigos |
| Coleccionista | Recoge todas las monedas de los 3 niveles | Recoge cada moneda única en los 3 niveles |
| Explorador | Llega a la torre | Llega al nivel 2 (rm_bosque_1) |
| Superviviente | Completa un nivel sin perder vida | Gana un nivel sin recibir daño |
| Inmortal | Completa el juego sin morir | Gana el juego con 0 muertes |
| Mataboss 2 | Derrota al Boss 2 | Vence al jefe del último nivel |
| Tanque Humano | Derrota 50 enemigos | Acumula 50 muertes de enemigos |
| Viajero del Mundo | Visita los 3 niveles | Entra a los 3 habitaciones del juego |
| Cazador de Secretos | Consigue la llave del Boss 2 | Recoge la llave que suelta el jefe |
| Velocista | Gana en menos de 5 minutos | Completa el juego en menos de 5 minutos |

Los logros se muestran organizados por categorías: Combate, Exploración, Coleccionables y Habilidad.

---

## 🗺️ Niveles

| Nivel | Habitación | Nombre | Descripción |
|-------|-----------|--------|-------------|
| 1 | rm_bosque | Valle Esmeralda | Nivel introductorio con plataformas básicas |
| 2 | rm_bosque_1 | Torre Olvidada | Nivel intermedio con más enemigos y trampas |
| 3 | rm_bosque_2 | El Bosque Eterno | Nivel final con Boss 2 y cofre de victoria |

---

## 💻 Requisitos del Sistema

### Para Android (Celular)
- Sistema operativo: Android 5.0 o superior
- Memoria RAM: 2 GB o más recomendada
- Espacio de almacenamiento: 100 MB libres
- Pantalla táctil

### Para Windows (PC)
- Sistema operativo: Windows 7, 8, 10 o 11
- Procesador: 1.6 GHz o superior
- Memoria RAM: 2 GB o más
- Espacio de almacenamiento: 100 MB libres
- Tarjeta de video compatible con DirectX 9

---

## 🚀 Instalación

### Versión Android (APK)
1. Descarga el archivo `Mystic_Forest.apk`
2. En tu celular Android, ve a Ajustes > Seguridad y activa **"Instalar aplicaciones de fuentes desconocidas"**
3. Abre el archivo descargado y toca **Instalar**
4. Una vez instalado, toca el ícono del juego para iniciarlo

### Versión Windows (PC)
1. Descarga el ejecutable `.exe`
2. Ejecuta el archivo para iniciar el juego
3. No requiere instalación adicional

---

## 👥 Equipo de Desarrollo

| Integrante | Rol | Responsabilidades |
|------------|-----|-------------------|
| **Edgar Tostado** | **Líder del Proyecto y Programador Principal** | Código GML completo (movimiento, combate, jefes, logros, menús, controles táctiles, sistema de llaves), arquitectura del juego, integración de sprites y sonidos, exportación del APK, supervisión general del desarrollo |
| Osvaldo | Diseñador de Niveles y Artista de Sprites | Creación y colocación de habitaciones, diseño de plataformas, trampas, decoración, sprites de personajes y enemigos, arte pixel art del entorno |
| Jose Luis | Diseñador de Sonido y Música | Efectos de sonido (salto, monedas, daño, enemigos, victoria), música de fondo, sonido de logros, implementación de audio en GameMaker |
| Jesus Mario | Tester y Control de Calidad (QA) | Pruebas del juego en celular y PC, reporte de bugs, verificación de controles táctiles, equilibrio de dificultad, prueba de logros y pantallas de victoria |
| Kevin Jassiel | Diseñador de Interfaz y Documentación | Menús principales, pantallas de pausa, ventana de logros, indicadores visuales, documentación del proyecto, distribución de roles y presentación en clase |

---

## 🎵 Créditos

- **Motor:** GameMaker 2026.1.1.34
- **Arte:** Pixel art creado por el equipo
- **Música y Efectos:** Sonidos originales del equipo
- **Inspiración:** Juegos clásicos de plataformas 2D

---

## 📞 Contacto

Para reportar problemas o sugerencias, contacta al líder del proyecto: Edgar Tostado

---

© 2026 Mystic Forest - Todos los derechos reservados
