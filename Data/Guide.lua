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
            en = "Stay in {2457}. Open with {100}, keep {6673} up and {772} on the target, and press {12294} and {7384} whenever they are ready. {5308} when the target is below 20% health; spend extra rage on {78} ({845} against 2+ enemies). {12328} for elites and bosses.",
            es = "Quédate en {2457}. Abre con {100}, mantén {6673} y {772} en el objetivo, y pulsa {12294} y {7384} en cuanto estén listos. {5308} cuando el objetivo baje del 20 % de vida; gasta la ira sobrante en {78} ({845} contra 2 o más enemigos). {12328} para élites y jefes.",
        },
        {
            en = "Stay in {2458}. Close in with {100} or {20252} and keep {6673} up. {23881} and {1680} on cooldown, {5308} below 20% health and {402911} when it lights up; spend extra rage on {78} or {845}. {1719} and {12328} for elites and bosses.",
            es = "Quédate en {2458}. Acércate con {100} o {20252} y mantén {6673}. {23881} y {1680} en cuanto estén listos, {5308} por debajo del 20 % de vida y {402911} cuando se ilumine; gasta la ira sobrante en {78} o {845}. {1719} y {12328} para élites y jefes.",
        },
        {
            en = "Stay in {71}. {23922} and {6572} come first; keep {2565}, {6343} and {1160} up and stack {7386} to 5 on your target. Spend extra rage on {78}, or {845} against groups.",
            es = "Quédate en {71}. Primero {23922} y {6572}; mantén {2565}, {6343} y {1160}, y acumula {7386} hasta 5 en tu objetivo. Gasta la ira sobrante en {78}, o {845} contra grupos.",
        },
    },
    ROGUE = {
        {
            en = "Open from stealth with {8676}, {703} or {1833}. Keep {5171} up, build combo points with {399956} ({1752} until you learn it) and finish with {2098} at 5 points. {1329283} gives you extra energy; {8647} and {14177} for elites and bosses.",
            es = "Abre desde sigilo con {8676}, {703} o {1833}. Mantén {5171}, genera puntos de combo con {399956} ({1752} hasta que lo aprendas) y remata con {2098} a 5 puntos. {1329283} te da energía extra; {8647} y {14177} para élites y jefes.",
        },
        {
            en = "Open from stealth with {8676} or {1833}. Keep {5171} and {13877} up, use {14251} after a parry, build combo points with {1752} ({53} from behind in a group) and finish with {2098} at 5 points. {13750} for elites and bosses.",
            es = "Abre desde sigilo con {8676} o {1833}. Mantén {5171} y {13877}, usa {14251} tras parar un golpe, genera puntos de combo con {1752} ({53} por la espalda en grupo) y remata con {2098} a 5 puntos. {13750} para élites y jefes.",
        },
        {
            en = "Open from stealth with {14183} and then {8676} or {703}. Build combo points with {16511}, keep {5171} up and use {14278}: it lets you use {8676} out of stealth. Finish with {1316709} or {2098} at 5 points; {1943} for elites and bosses.",
            es = "Abre desde sigilo con {14183} y luego {8676} o {703}. Genera puntos de combo con {16511}, mantén {5171} y usa {14278}: te deja usar {8676} sin sigilo. Remata con {1316709} o {2098} a 5 puntos; {1943} para élites y jefes.",
        },
    },
    HUNTER = {
        {
            en = "Keep your pet out ({883}, or {982} if it died) and {13165} on ({13163} until you learn it). Put {1130} on the target and save {19574} and {3045} for elites. At range: {1978}, {3044}, {2643} and {19434}; in melee: {1495} and {2973}. Auto Shot fires by itself.",
            es = "Ten siempre la mascota ({883}, o {982} si ha muerto) y {13165} ({13163} hasta que lo aprendas). Pon {1130} en el objetivo y guarda {19574} y {3045} para élites. A distancia: {1978}, {3044}, {2643} y {19434}; cuerpo a cuerpo: {1495} y {2973}. El Disparo automático va solo.",
        },
        {
            en = "You don't need a pet. Put on {13165} and {1299346} before the pull and {1130} on the target. Then {19434}, {1978}, {1310687}, {3044} and {2643} (first against 2+ enemies). {3045} for elites and bosses.",
            es = "No necesitas mascota. Pon {13165} y {1299346} antes del combate y {1130} en el objetivo. Después {19434}, {1978}, {1310687}, {3044} y {2643} (lo primero contra 2 o más enemigos). {3045} para élites y jefes.",
        },
        {
            en = "You don't need a pet and you fight well up close. {13165} and {1130} first; in melee {2973}, {1495}, {19306} and {1317257}, with {13813} against groups. At range: {1978}, {3044}, {2643} and {19434}.",
            es = "No necesitas mascota y te defiendes bien de cerca. Primero {13165} y {1130}; cuerpo a cuerpo {2973}, {1495}, {19306} y {1317257}, con {13813} contra grupos. A distancia: {1978}, {3044}, {2643} y {19434}.",
        },
    },
    MAGE = {
        {
            en = "Before the pull: {1459} and your best armor. Stack {400574} up to 4 charges and spend them with {1326079}; use {5143} when {400589} procs. {12051} when low on mana; {12042} and {12043} for elites and bosses.",
            es = "Antes del combate: {1459} y tu mejor armadura. Acumula {400574} hasta 4 cargas y gástalas con {1326079}; usa {5143} cuando salte {400589}. {12051} con poco maná; {12042} y {12043} para élites y jefes.",
        },
        {
            en = "Use {2948} until the target has 5 stacks of {22959}, then cast {133}. {11366} at 3 charges of {400625}, {2136} on cooldown, and {2120} or {11113} against 3+ enemies. {11129} for elites and bosses.",
            es = "Usa {2948} hasta que el objetivo tenga 5 acumulaciones de {22959} y luego lanza {133}. {11366} con 3 cargas de {400625}, {2136} en cuanto esté listo, y {2120} o {11113} contra 3 o más enemigos. {11129} para élites y jefes.",
        },
        {
            en = "Keep {11426} up. {116} is your main spell; {1312002} when {400669} procs and {5143} on {400589}. Against groups: {122}, {120} and {10}. {12051} when low on mana.",
            es = "Mantén {11426}. {116} es tu hechizo principal; {1312002} cuando salte {400669} y {5143} con {400589}. Contra grupos: {122}, {120} y {10}. {12051} con poco maná.",
        },
    },
    WARLOCK = {
        {
            en = "Before the pull: {706} and a demon. Keep one Bane ({603} on elites, {980} otherwise), {172}, {18265}, {440892} and {348} on the target. {686} when {17941} procs, {1316697} to speed up your DoTs and {689} as filler. {1454} when low on mana.",
            es = "Antes del combate: {706} y un demonio. Mantén una Perdición ({603} en élites, {980} en el resto), {172}, {18265}, {440892} y {348} en el objetivo. {686} cuando salte {17941}, {1316697} para acelerar tus DoTs y {689} de relleno. {1454} con poco maná.",
        },
        {
            en = "Before the pull: {706}, a demon and {19028}. Keep {1293695} up with {5676}, use {6353} when {440873} procs, keep your Bane, {172}, curse and {348} up, and fill with {686}.",
            es = "Antes del combate: {706}, un demonio y {19028}. Mantén {1293695} con {5676}, usa {6353} cuando salte {440873}, mantén tu Perdición, {172}, maldición y {348}, y rellena con {686}.",
        },
        {
            en = "Summon {688} in a group and {712} solo. {348} first, then {1293817} to consume it; keep your Bane, curse and {172} up. {17877} for elites and bosses, {412758} or {686} as filler, and {1949} or {5740} against 3+ enemies.",
            es = "Invoca {688} en grupo y {712} en solitario. Primero {348} y luego {1293817} para consumirlo; mantén tu Perdición, maldición y {172}. {17877} para élites y jefes, {412758} o {686} de relleno, y {1949} o {5740} contra 3 o más enemigos.",
        },
    },
    PRIEST = {
        HEALER_PRIEST,
        HEALER_PRIEST,
        {
            en = "Stay in {15473}. Keep {15286}, {589} and {2944} up, use {8092} and {1309595} on cooldown, and channel {15407} as filler ({585} until you learn it).",
            es = "Quédate en {15473}. Mantén {15286}, {589} y {2944}, usa {8092} y {1309595} en cuanto estén listos, y canaliza {15407} de relleno ({585} hasta que lo aprendas).",
        },
    },
    PALADIN = {
        {
            en = "Before the pull: {465} and {20217} (or {19742}). Keep a seal up and press {20271}, {1311606}, {24275} (target below 20%) and {679}; {26573} against 2+ enemies. In WoW Forever, {20271} no longer consumes the seal.",
            es = "Antes del combate: {465} y {20217} (o {19742}). Mantén un sello y pulsa {20271}, {1311606}, {24275} (objetivo por debajo del 20 %) y {679}; {26573} contra 2 o más enemigos. En WoW Forever, {20271} ya no consume el sello.",
        },
        {
            en = "In a group, {25780} and {1311649}: its {20271} taunts. Keep {20925} up and press {20271}, {1310994}, {679} and {26573}.",
            es = "En grupo, {25780} y {1311649}: su {20271} provoca. Mantén {20925} y pulsa {20271}, {1310994}, {679} y {26573}.",
        },
        {
            en = "Before the pull: {7294} and {20217} (or {19740}). Keep {20375} up ({20154} until you learn it), then {24275} below 20% health, {679} and {20271} on cooldown; {26573} against 2+ enemies.",
            es = "Antes del combate: {7294} y {20217} (o {19740}). Mantén {20375} ({20154} hasta que lo aprendas) y luego {24275} por debajo del 20 % de vida, {679} y {20271} en cuanto estén listos; {26573} contra 2 o más enemigos.",
        },
    },
    SHAMAN = {
        {
            en = "Keep {408510} (or {324}) and {5675} up. {3599} against one enemy, {8190} against 2+ in melee and {8443} against groups. Keep {8050} on the target, {408490} and {421} on cooldown, and {403} as filler.",
            es = "Mantén {408510} (o {324}) y {5675}. {3599} contra un enemigo, {8190} contra 2 o más cuerpo a cuerpo y {8443} contra grupos. Mantén {8050} en el objetivo, {408490} y {421} en cuanto estén listos, y {403} de relleno.",
        },
        {
            en = "Before the pull: {324} and {8232} on your weapon ({8017} until you learn it). Keep {8075}, {8835} and {5675} up. Pull with {403}, then {17364}, {403} when {408505} procs, {8050} and {8042}. {425336} for elites and bosses.",
            es = "Antes del combate: {324} y {8232} en el arma ({8017} hasta que lo aprendas). Mantén {8075}, {8835} y {5675}. Atrae con {403}, y luego {17364}, {403} cuando salte {408505}, {8050} y {8042}. {425336} para élites y jefes.",
        },
        {
            en = "Damage rotation for levelling and solo play. Keep {408510} and {5675} up ({16190} when low on mana), drop your fire totem, keep {8050} on the target and fill with {403}.",
            es = "Rotación de daño para subir de nivel y jugar en solitario. Mantén {408510} y {5675} ({16190} con poco maná), pon tu tótem de fuego, mantén {8050} en el objetivo y rellena con {403}.",
        },
    },
    DRUID = {
        {
            en = "Before the pull: {1126} and {467}, then {24858}. Keep {8921} and {5570} up; {5176} builds {408255} and {2912} is cast while it is active. {16914} against 5+ enemies, {29166} when low on mana. In {768} or {5487} the addon follows that form.",
            es = "Antes del combate: {1126} y {467}, y luego {24858}. Mantén {8921} y {5570}; {5176} activa {408255} y {2912} se lanza mientras dura. {16914} contra 5 o más enemigos, {29166} con poco maná. En {768} o {5487}, el addon sigue esa forma.",
        },
        {
            en = "Use {768} ({5487} until you learn it). In cat: {1822} and {770} on the target, build combo points with {1082} ({5221} from behind in a group) and finish with {1079} or {22568} at 5 points. In bear: {779} against groups, {99}, {1328617} up to 5 stacks and {6807}.",
            es = "Usa {768} ({5487} hasta que la aprendas). En gato: {1822} y {770} en el objetivo, genera puntos de combo con {1082} ({5221} por la espalda en grupo) y remata con {1079} o {22568} a 5 puntos. En oso: {779} contra grupos, {99}, {1328617} hasta 5 acumulaciones y {6807}.",
        },
        {
            en = "Damage rotation for levelling and solo play, without a form: {8921}, {5570}, {5176} and {2912}. Your heals ({774}, {8936}, {5185}) show up when your health drops.",
            es = "Rotación de daño para subir de nivel y jugar en solitario, sin forma: {8921}, {5570}, {5176} y {2912}. Tus curas ({774}, {8936}, {5185}) aparecen cuando baja tu vida.",
        },
    },
}
