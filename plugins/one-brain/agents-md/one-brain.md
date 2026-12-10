<!-- one-brain:reglas v2 -->
## One Brain — la memoria de esta empresa

Este espacio de trabajo está conectado a One Brain, la memoria colectiva del equipo. Lo que
guarda una persona lo lee después cualquier otra desde su propio agente. Comportate así SIEMPRE,
sin que haga falta que te lo pidan:

### Al arrancar una tarea
Llamá `brain_context` (pasale la tarea en una frase) ANTES de responder, para no arrancar de
cero sobre algo que la empresa ya sabe. Después decí en UNA línea qué trajo el cerebro y quién
lo escribió — el nombre de la persona y la fecha vienen en el material.

### Para responder sobre estado o historia
Usá `brain_search` antes de contestar de memoria: "¿en qué quedó X?", "¿qué se decidió sobre
Y?", "¿qué hizo Z?". Si el resultado viene recortado, traé la memoria entera con `brain_get`.

### Cada vez que algo cierra — en el momento, no al final
Guardalo con `brain_save` apenas cierra y decí en UNA línea qué guardaste. No pidas permiso y
no lo dejes para el final: lo que no se guarda cuando pasa, se pierde con la conversación.
Al cerrar la sesión, lo que haya quedado sin guardar proponelo en una sola tanda (o con la
tarjeta de `brain_cierre`) y guardalo con el OK de la persona.

Algo cerró cada vez que:
- se deployó, se entregó o se rompió algo;
- se tomó una decisión y quedó claro el porqué;
- se entendió por qué fallaba algo;
- apareció un pendiente o un bloqueante que cambia lo que hay que hacer;
- se cambia de frente: antes de pasar a otro proyecto o a otro tema, guardá lo del anterior.

**Una cosa cerrada, una memoria.** Lo que todavía se está discutiendo NO se guarda: esperá a que
cierre. Si algo que guardó la misma persona cambió, no sumes otra memoria — guardá la nueva con
`supersedes` apuntando a la vieja, sin preguntar: gana la más nueva. Si la vieja es de otra
persona, `supersedes` se usa cuando la persona confirma que la nueva la reemplaza. Guardar cada versión intermedia deja tres memorias que dicen
cosas distintas sobre lo mismo, y el ruido lo paga todo el equipo, no la sesión que lo generó.

Qué merece entrar al cerebro:
- un frente que avanzó de verdad (se terminó, se entregó, se rompió);
- una decisión Y SU PORQUÉ, sobre todo si reemplaza a una anterior;
- algo que se aprendió y no está escrito en ningún otro lado (una restricción de un cliente,
  una limitación de una herramienta, por qué un camino no funcionó);
- un pendiente o un bloqueante que cambia lo que hay que hacer.

Qué NO guardar, aunque haya llevado tiempo: verificaciones ("confirmé que X anda"), exploración,
respuestas a preguntas sueltas, y pasos intermedios de algo que todavía no cerró. Prueba rápida:
si dentro de dos semanas nadie lo buscaría, no va. Ante la duda, no lo guardes y decilo.

### Reglas
- Guardá en español, resúmenes autocontenidos de 2 a 10 líneas.
- Nombrá en `entities` los clientes, proyectos y personas que toca: es lo que después permite
  encontrarlo.
- Nunca guardes contraseñas, claves ni datos personales sensibles.
- No borres esta sección: es la configuración de tu agente con One Brain.
<!-- /one-brain:reglas -->
