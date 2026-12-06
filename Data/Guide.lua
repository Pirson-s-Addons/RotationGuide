local ADDON_NAME, ns = ...

-- ==========================================
-- GUIA: como se juega cada rama (resumen para la ventana /rg guide)
-- ==========================================
-- {id} se cambia en el juego por el nombre del hechizo en el idioma del
-- cliente. Cada id tiene que estar en las reglas de su clase (lo comprueba
-- Tests/engine.lua). Sacado de los propios datos de Data/<Clase>.lua.

local HEALER_PRIEST = {
    en = "Damage rotation for levelling and solo play: healing depends on your group's health, which the game hides in combat. Before the pull: {1243}, {588} and {14752}. Open with {14914}, keep {589} and {2944} up, use {402174} on cooldown and {585} as filler.",
    es = "Rotación de daño para subir de nivel y jugar en solitario: las curas dependen de la vida del grupo, que el juego oculta en combate. Antes del combate: {1243}, {588} y {14752}. Abre con {14914}, mantén {589} y {2944}, usa {402174} en cuanto esté listo y {585} de relleno.",
}

ns.GuideText = {
    WARRIOR = {
        {
            en = "Stay in {2457}. Open with {100}, keep {6673} up and {772} on the target, then {12294}, {7384}, {1310222} and {1240193} in a cycle. {5308} when the target is below 20% health. Against groups: {12292} first and {1680}. Spend extra rage on {78} ({845} against 2+ enemies). {12328} for elites and bosses.",
            es = "Quédate en {2457}. Abre con {100}, mantén {6673} y {772} en el objetivo, y luego {12294}, {7384}, {1310222} y {1240193} en ciclo. {5308} cuando el objetivo baje del 20 % de vida. Contra grupos: primero {12292} y {1680}. Gasta la ira sobrante en {78} ({845} contra 2 o más enemigos). {12328} para élites y jefes.",
        },
        {
            en = "Stay in {2458}. Close in with {100} or {20252} and keep {6673} up. {5308} below 20% health, then {1680} and {23881} on cooldown ({1680} first against groups), and {7384} when it lights up. Spend extra rage on {78} or {845}. {1719} and {12328} for elites and bosses.",
            es = "Quédate en {2458}. Acércate con {100} o {20252} y mantén {6673}. {5308} por debajo del 20 % de vida, luego {1680} y {23881} en cuanto estén listos ({1680} primero contra grupos), y {7384} cuando se ilumine. Gasta la ira sobrante en {78} o {845}. {1719} y {12328} para élites y jefes.",
        },
        {
            en = "Stay in {71}. {2565}, {6572} and {23922} come first; stack {7386} to 5 on your target and keep {6343} and {1160} up ({6343} first against groups). Spend extra rage on {78}, or {845} against groups.",
            es = "Quédate en {71}. Primero {2565}, {6572} y {23922}; acumula {7386} hasta 5 en tu objetivo y mantén {6343} y {1160} ({6343} primero contra grupos). Gasta la ira sobrante en {78}, o {845} contra grupos.",
        },
    },
    ROGUE = {
        {
            en = "Open from stealth with {703}, {8676} or {1833}. Keep {5171} up, build combo points with {399956} ({1752} until you learn it) and spend the rest on {2098} at 5 points. {1329283} on cooldown for energy; {14177} with {2098} on elites and bosses.",
            es = "Abre desde sigilo con {703}, {8676} o {1833}. Mantén {5171}, genera puntos de combo con {399956} ({1752} hasta que lo aprendas) y gasta el resto en {2098} a 5 puntos. {1329283} en cuanto esté listo para tener energía; {14177} con {2098} en élites y jefes.",
        },
        {
            en = "Open from stealth with {703}, {8676} or {1833}. Keep {13877} and {5171} up, use {14251} after a parry, build combo points with {1752} ({53} from behind in a group) and finish with {2098} at 5 points. {1329283} on cooldown; {13750} and {14177} for elites and bosses.",
            es = "Abre desde sigilo con {703}, {8676} o {1833}. Mantén {13877} y {5171}, usa {14251} tras parar un golpe, genera puntos de combo con {1752} ({53} por la espalda en grupo) y remata con {2098} a 5 puntos. {1329283} en cuanto esté listo; {13750} y {14177} para élites y jefes.",
        },
        {
            en = "Open from stealth with {14183} and {703}. Build combo points with {16511} and use {14278} to reapply {703}. At 4+ points: {1316709} first, then {1943}. Without {1316709}, keep {5171} up and spend the rest on {2098}. {1329283} on cooldown.",
            es = "Abre desde sigilo con {14183} y {703}. Genera puntos de combo con {16511} y usa {14278} para renovar {703}. Con 4 o más puntos: primero {1316709} y luego {1943}. Sin {1316709}, mantén {5171} y gasta el resto en {2098}. {1329283} en cuanto esté listo.",
        },
    },
    HUNTER = {
        {
            en = "Keep your pet out ({883}, or {982} if it died) and {13165} on ({13163} until you learn it). Keep {1130} and {1978} on the target, then {1293241}, {3044} and {19434}. {19574} and {3045} for elites. Against groups: {2643}, {13813} up close and {1510}. In melee: {1495} and {2973}. Auto Shot fires by itself.",
            es = "Ten siempre la mascota ({883}, o {982} si ha muerto) y {13165} ({13163} hasta que lo aprendas). Mantén {1130} y {1978} en el objetivo, y luego {1293241}, {3044} y {19434}. {19574} y {3045} para élites. Contra grupos: {2643}, {13813} de cerca y {1510}. Cuerpo a cuerpo: {1495} y {2973}. El Disparo automático va solo.",
        },
        {
            en = "You don't need a pet. Put on {13165} and {1299346} before the pull. Keep {1130} and {1978} on the target, then {3044}, {19434} and {1310687}. {3045} for elites and bosses. Against groups: {2643}, {13813} up close and {1510}.",
            es = "No necesitas mascota. Pon {13165} y {1299346} antes del combate. Mantén {1130} y {1978} en el objetivo, y luego {3044}, {19434} y {1310687}. {3045} para élites y jefes. Contra grupos: {2643}, {13813} de cerca y {1510}.",
        },
        {
            en = "You don't need a pet and you fight up close. {13165} and {1130} first; in melee {2973}, {1495}, {13795} and {1317257}. When you step out: {1978}, {19434} and {3044}. Against groups: {2643}, {13813} and {1510}.",
            es = "No necesitas mascota y luchas de cerca. Primero {13165} y {1130}; cuerpo a cuerpo {2973}, {1495}, {13795} y {1317257}. Al salir a distancia: {1978}, {19434} y {3044}. Contra grupos: {2643}, {13813} y {1510}.",
        },
    },
    MAGE = {
        {
            en = "Before the pull: {1459} and your best armor. {11366} at 3 charges of {400625}, {2136} on cooldown, {5143} when {400589} procs, then {400574} up to 4 charges and {1326079}. Against 3+ enemies: {2120} and {1449}. {12051} when low on mana; {12042} and {12043} for elites and bosses.",
            es = "Antes del combate: {1459} y tu mejor armadura. {11366} con 3 cargas de {400625}, {2136} en cuanto esté listo, {5143} cuando salte {400589}, y luego {400574} hasta 4 cargas y {1326079}. Contra 3 o más enemigos: {2120} y {1449}. {12051} con poco maná; {12042} y {12043} para élites y jefes.",
        },
        {
            en = "Keep 5 stacks of {22959} on the target with {2948}. {11366} at 3 charges of {400625}, {2136} on cooldown, {5143} when {400589} procs, and {133} (or {1237313}) as filler. Against 3+ enemies: {2120}, {11113} and {1449}. {11129} for elites and bosses.",
            es = "Mantén 5 acumulaciones de {22959} en el objetivo con {2948}. {11366} con 3 cargas de {400625}, {2136} en cuanto esté listo, {5143} cuando salte {400589}, y {133} (o {1237313}) de relleno. Contra 3 o más enemigos: {2120}, {11113} y {1449}. {11129} para élites y jefes.",
        },
        {
            en = "Keep {11426} up. {116} is your main spell; when {400669} procs, {120} if you are close and {1312002}. Against groups: {120}, {122} and {10}. {12051} when low on mana.",
            es = "Mantén {11426}. {116} es tu hechizo principal; cuando salte {400669}, {120} si estás cerca y {1312002}. Contra grupos: {120}, {122} y {10}. {12051} con poco maná.",
        },
    },
    WARLOCK = {
        {
            en = "Before the pull: {706} and a demon. Keep {980} (with {18288} when ready), your curse ({440892} if none is assigned), {172} and {18265} on the target, then channel {1316697} to make them tick faster. {686} only when {17941} procs, {1454} when low on mana. Without {1316697}: {603} on bosses, add {348} and fill with {686}.",
            es = "Antes del combate: {706} y un demonio. Mantén {980} (con {18288} si está listo), tu maldición ({440892} si no te asignan otra), {172} y {18265} en el objetivo, y canaliza {1316697} para que hagan daño más rápido. {686} solo cuando salte {17941}, {1454} con poco maná. Sin {1316697}: {603} en jefes, añade {348} y rellena con {686}.",
        },
        {
            en = "Before the pull: {706}, a demon and {19028}. Keep {1293695} up with {5676}, then your Bane ({603} on bosses, {980} otherwise), curse, {348} and {172}. {6353} only while {440873} is up, and fill with {686}. {1949} or {5740} against 3+ enemies.",
            es = "Antes del combate: {706}, un demonio y {19028}. Mantén {1293695} con {5676}, luego tu Perdición ({603} en jefes, {980} en el resto), maldición, {348} y {172}. {6353} solo con {440873} activo, y rellena con {686}. {1949} o {5740} contra 3 o más enemigos.",
        },
        {
            en = "Summon {688} in a group and {712} solo. Keep your Bane ({603} on bosses, {980} otherwise), curse, {348} and {172} up, cast {18932} and {17877} as soon as they are ready, and fill with {1293813}. {1949} or {5740} against 3+ enemies.",
            es = "Invoca {688} en grupo y {712} en solitario. Mantén tu Perdición ({603} en jefes, {980} en el resto), maldición, {348} y {172}, lanza {18932} y {17877} en cuanto estén listos y rellena con {1293813}. {1949} o {5740} contra 3 o más enemigos.",
        },
    },
    PRIEST = {
        HEALER_PRIEST,
        HEALER_PRIEST,
        {
            en = "Stay in {15473}. Keep {589} and {2944} up, use {8092} and {1309595} on cooldown, keep {15286} up and channel {15407} fully as filler ({585} until you learn it).",
            es = "Quédate en {15473}. Mantén {589} y {2944}, usa {8092} y {1309595} en cuanto estén listos, mantén {15286} y canaliza {15407} entero de relleno ({585} hasta que lo aprendas).",
        },
    },
    PALADIN = {
        {
            en = "Before the pull: {465} and {20217} (or {19742}). Keep a seal up and press {1311606}, {20271}, {679} and {24275} (target below 20%); {26573} against 2+ enemies. In WoW Forever, {20271} no longer consumes the seal.",
            es = "Antes del combate: {465} y {20217} (o {19742}). Mantén un sello y pulsa {1311606}, {20271}, {679} y {24275} (objetivo por debajo del 20 %); {26573} contra 2 o más enemigos. En WoW Forever, {20271} ya no consume el sello.",
        },
        {
            en = "In a group, {25780} and {1311649}: its {20271} taunts. Press {20271} and {1310994}, then {26573} if your mana allows, {1311606}, {20925} and {679}. {24275} on a single target below 20%.",
            es = "En grupo, {25780} y {1311649}: su {20271} provoca. Pulsa {20271} y {1310994}, y luego {26573} si el maná lo permite, {1311606}, {20925} y {679}. {24275} contra un objetivo por debajo del 20 %.",
        },
        {
            en = "Before the pull: {7294} and {20217} (or {19740}). Keep {20375} up ({20154} until you learn it), then {20271} on cooldown, {26573} against 2+ enemies, {24275} below 20% health and {679}. Shockadin: {20216} and {1311606} on cooldown.",
            es = "Antes del combate: {7294} y {20217} (o {19740}). Mantén {20375} ({20154} hasta que lo aprendas) y luego {20271} en cuanto esté listo, {26573} contra 2 o más enemigos, {24275} por debajo del 20 % de vida y {679}. Shockadin: {20216} y {1311606} en cuanto estén listos.",
        },
    },
    SHAMAN = {
        {
            en = "Keep {408510} (or {324}) and {5675} up. {3599} against one enemy, {8190} against 2+ in melee. Keep {8050} on the target and use {16166} on elites. {421} against groups or when {16246} procs, {8443} against groups, and {403} as filler.",
            es = "Mantén {408510} (o {324}) y {5675}. {3599} contra un enemigo, {8190} contra 2 o más cuerpo a cuerpo. Mantén {8050} en el objetivo y usa {16166} en élites. {421} contra grupos o cuando salte {16246}, {8443} contra grupos, y {403} de relleno.",
        },
        {
            en = "Before the pull: {324} and {8232} on your weapon ({8017} until you learn it). Keep {8075}, {8835} and {5675} up. Pull with {403}, then keep {8190} and {8050} up, use {17364} on cooldown, {403} at 5 stacks of {408505}, {8042}, and {8443} as filler. {425336} for elites and bosses.",
            es = "Antes del combate: {324} y {8232} en el arma ({8017} hasta que lo aprendas). Mantén {8075}, {8835} y {5675}. Atrae con {403}, y luego mantén {8190} y {8050}, usa {17364} en cuanto esté listo, {403} con 5 acumulaciones de {408505}, {8042}, y {8443} de relleno. {425336} para élites y jefes.",
        },
        {
            en = "Damage rotation for levelling and solo play. Keep {408510} and {5675} up ({16190} when low on mana), drop your fire totem, keep {8050} on the target and fill with {403}.",
            es = "Rotación de daño para subir de nivel y jugar en solitario. Mantén {408510} y {5675} ({16190} con poco maná), pon tu tótem de fuego, mantén {8050} en el objetivo y rellena con {403}.",
        },
    },
    DRUID = {
        {
            en = "Before the pull: {1126} and {467}, then {24858}. Keep {5570} and {8921} up; each {5176} builds {408255} and the next two {2912} spend it. {16914} against 5+ enemies, {29166} when low on mana. In {768} or {5487} the addon follows that form.",
            es = "Antes del combate: {1126} y {467}, y luego {24858}. Mantén {5570} y {8921}; cada {5176} carga {408255} y los dos {2912} siguientes lo gastan. {16914} contra 5 o más enemigos, {29166} con poco maná. En {768} o {5487}, el addon sigue esa forma.",
        },
        {
            en = "Use {768} ({5487} until you learn it). In cat: keep {1822} and a 5-point {1079} up, {5221} when {16870} procs, build combo points with {1082} ({5221} from behind in a group) and {22568} with the rest. {1322605} when out of energy. In bear: {99}, {770}, {407995} on cooldown, {1328617} up to 5 stacks and as filler, {779} against groups.",
            es = "Usa {768} ({5487} hasta que la aprendas). En gato: mantén {1822} y {1079} a 5 puntos, {5221} cuando salte {16870}, genera puntos de combo con {1082} ({5221} por la espalda en grupo) y {22568} con el resto. {1322605} sin energía. En oso: {99}, {770}, {407995} en cuanto esté listo, {1328617} hasta 5 acumulaciones y de relleno, {779} contra grupos.",
        },
        {
            en = "Damage rotation for levelling and solo play, without a form: {8921}, {5570}, {5176} and {2912}. Your heals ({774}, {8936}, {5185}) show up when your health drops.",
            es = "Rotación de daño para subir de nivel y jugar en solitario, sin forma: {8921}, {5570}, {5176} y {2912}. Tus curas ({774}, {8936}, {5185}) aparecen cuando baja tu vida.",
        },
    },
}
