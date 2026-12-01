<?php
declare(strict_types=1);

/**
 * Words on the shared quick split page (/split), in the same languages as the other share
 * pages. `{name}` and `{total}` are filled in by split.php; `paid_total` and `own_share` label the payer's card; `pays` is read out for the arrow in each row below it.
 */
const SPLYTO_SPLIT_PAGE_TEXT = [
    'en' => [
        'title_fallback' => 'Shared bill',
        'total' => 'Total',
        'who_pays_whom' => 'Who pays whom',
        'pays' => 'pays',
        'paid_total' => 'paid {total}',
        'own_share' => 'own share',
        'people' => 'People',
        'everyone' => 'Everyone',
        'items' => 'Items',
        'shared' => 'Shared',
        'extra' => 'Other costs',
        'receipt' => 'Receipt',
        'view' => 'View',
        'close' => 'Close',
        'cta' => 'Split bills with friends in SPLYTO',
        'not_shared' => 'This bill is no longer shared.',
        'og_title' => '{name} shared a bill: {total}',
        'og_description' => 'See your share',
    ],
    'lv' => [
        'title_fallback' => 'Kopīgs rēķins',
        'total' => 'Kopā',
        'who_pays_whom' => 'Kurš kam maksā',
        'pays' => 'maksā',
        'paid_total' => 'samaksāja {total}',
        'own_share' => 'sava daļa',
        'people' => 'Dalībnieki',
        'everyone' => 'Visi',
        'items' => 'Pozīcijas',
        'shared' => 'Kopīgi',
        'extra' => 'Citas izmaksas',
        'receipt' => 'Čeks',
        'view' => 'Skatīt',
        'close' => 'Aizvērt',
        'cta' => 'Dali rēķinus ar draugiem SPLYTO',
        'not_shared' => 'Šis rēķins vairs netiek kopīgots.',
        'og_title' => '{name} kopīgoja rēķinu: {total}',
        'og_description' => 'Apskati savu daļu',
    ],
    'de' => [
        'title_fallback' => 'Geteilte Rechnung',
        'total' => 'Gesamt',
        'who_pays_whom' => 'Wer zahlt wem',
        'pays' => 'zahlt an',
        'paid_total' => 'hat {total} bezahlt',
        'own_share' => 'eigener Anteil',
        'people' => 'Personen',
        'everyone' => 'Alle',
        'items' => 'Positionen',
        'shared' => 'Geteilt',
        'extra' => 'Weitere Kosten',
        'receipt' => 'Beleg',
        'view' => 'Ansehen',
        'close' => 'Schließen',
        'cta' => 'Teile Rechnungen mit Freunden in SPLYTO',
        'not_shared' => 'Diese Rechnung wird nicht mehr geteilt.',
        'og_title' => '{name} hat eine Rechnung geteilt: {total}',
        'og_description' => 'Sieh dir deinen Anteil an',
    ],
    'es' => [
        'title_fallback' => 'Cuenta compartida',
        'total' => 'Total',
        'who_pays_whom' => 'Quién paga a quién',
        'pays' => 'paga a',
        'paid_total' => 'pagó {total}',
        'own_share' => 'su parte',
        'people' => 'Personas',
        'everyone' => 'Todos',
        'items' => 'Artículos',
        'shared' => 'Compartido',
        'extra' => 'Otros gastos',
        'receipt' => 'Recibo',
        'view' => 'Ver',
        'close' => 'Cerrar',
        'cta' => 'Divide cuentas con amigos en SPLYTO',
        'not_shared' => 'Esta cuenta ya no se comparte.',
        'og_title' => '{name} compartió una cuenta: {total}',
        'og_description' => 'Mira tu parte',
    ],
    'fr' => [
        'title_fallback' => 'Addition partagée',
        'total' => 'Total',
        'who_pays_whom' => 'Qui paie qui',
        'pays' => 'paie',
        'paid_total' => 'a payé {total}',
        'own_share' => 'sa part',
        'people' => 'Personnes',
        'everyone' => 'Tout le monde',
        'items' => 'Articles',
        'shared' => 'Partagé',
        'extra' => 'Autres frais',
        'receipt' => 'Ticket',
        'view' => 'Voir',
        'close' => 'Fermer',
        'cta' => 'Partagez les additions entre amis avec SPLYTO',
        'not_shared' => "Cette addition n'est plus partagée.",
        'og_title' => '{name} a partagé une addition : {total}',
        'og_description' => 'Voir votre part',
    ],
    'it' => [
        'title_fallback' => 'Conto condiviso',
        'total' => 'Totale',
        'who_pays_whom' => 'Chi paga a chi',
        'pays' => 'paga a',
        'paid_total' => 'ha pagato {total}',
        'own_share' => 'la sua quota',
        'people' => 'Persone',
        'everyone' => 'Tutti',
        'items' => 'Voci',
        'shared' => 'Condiviso',
        'extra' => 'Altri costi',
        'receipt' => 'Scontrino',
        'view' => 'Vedi',
        'close' => 'Chiudi',
        'cta' => 'Dividi i conti con gli amici su SPLYTO',
        'not_shared' => 'Questo conto non è più condiviso.',
        'og_title' => '{name} ha condiviso un conto: {total}',
        'og_description' => 'Guarda la tua quota',
    ],
    'pt' => [
        'title_fallback' => 'Conta partilhada',
        'total' => 'Total',
        'who_pays_whom' => 'Quem paga a quem',
        'pays' => 'paga a',
        'paid_total' => 'pagou {total}',
        'own_share' => 'a sua parte',
        'people' => 'Pessoas',
        'everyone' => 'Todos',
        'items' => 'Artigos',
        'shared' => 'Partilhado',
        'extra' => 'Outros custos',
        'receipt' => 'Recibo',
        'view' => 'Ver',
        'close' => 'Fechar',
        'cta' => 'Divide contas com amigos no SPLYTO',
        'not_shared' => 'Esta conta já não está partilhada.',
        'og_title' => '{name} partilhou uma conta: {total}',
        'og_description' => 'Vê a tua parte',
    ],
    'pl' => [
        'title_fallback' => 'Wspólny rachunek',
        'total' => 'Razem',
        'who_pays_whom' => 'Kto komu płaci',
        'pays' => 'płaci',
        'paid_total' => 'zapłacił(a) {total}',
        'own_share' => 'własna część',
        'people' => 'Osoby',
        'everyone' => 'Wszyscy',
        'items' => 'Pozycje',
        'shared' => 'Wspólne',
        'extra' => 'Inne koszty',
        'receipt' => 'Paragon',
        'view' => 'Zobacz',
        'close' => 'Zamknij',
        'cta' => 'Dziel rachunki ze znajomymi w SPLYTO',
        'not_shared' => 'Ten rachunek nie jest już udostępniany.',
        'og_title' => '{name} udostępnił(a) rachunek: {total}',
        'og_description' => 'Zobacz swoją część',
    ],
    'nl' => [
        'title_fallback' => 'Gedeelde rekening',
        'total' => 'Totaal',
        'who_pays_whom' => 'Wie betaalt wie',
        'pays' => 'betaalt',
        'paid_total' => 'betaalde {total}',
        'own_share' => 'eigen deel',
        'people' => 'Personen',
        'everyone' => 'Iedereen',
        'items' => 'Items',
        'shared' => 'Gedeeld',
        'extra' => 'Overige kosten',
        'receipt' => 'Bon',
        'view' => 'Bekijken',
        'close' => 'Sluiten',
        'cta' => 'Deel rekeningen met vrienden in SPLYTO',
        'not_shared' => 'Deze rekening wordt niet meer gedeeld.',
        'og_title' => '{name} deelde een rekening: {total}',
        'og_description' => 'Bekijk je deel',
    ],
    'sv' => [
        'title_fallback' => 'Delad nota',
        'total' => 'Totalt',
        'who_pays_whom' => 'Vem betalar vem',
        'pays' => 'betalar',
        'paid_total' => 'betalade {total}',
        'own_share' => 'egen andel',
        'people' => 'Personer',
        'everyone' => 'Alla',
        'items' => 'Artiklar',
        'shared' => 'Delad',
        'extra' => 'Övriga kostnader',
        'receipt' => 'Kvitto',
        'view' => 'Visa',
        'close' => 'Stäng',
        'cta' => 'Dela notor med vänner i SPLYTO',
        'not_shared' => 'Den här notan delas inte längre.',
        'og_title' => '{name} delade en nota: {total}',
        'og_description' => 'Se din del',
    ],
    'da' => [
        'title_fallback' => 'Delt regning',
        'total' => 'I alt',
        'who_pays_whom' => 'Hvem betaler hvem',
        'pays' => 'betaler',
        'paid_total' => 'betalte {total}',
        'own_share' => 'egen andel',
        'people' => 'Personer',
        'everyone' => 'Alle',
        'items' => 'Varer',
        'shared' => 'Delt',
        'extra' => 'Andre omkostninger',
        'receipt' => 'Kvittering',
        'view' => 'Se',
        'close' => 'Luk',
        'cta' => 'Del regninger med venner i SPLYTO',
        'not_shared' => 'Denne regning deles ikke længere.',
        'og_title' => '{name} delte en regning: {total}',
        'og_description' => 'Se din del',
    ],
    'nb' => [
        'title_fallback' => 'Delt regning',
        'total' => 'Totalt',
        'who_pays_whom' => 'Hvem betaler hvem',
        'pays' => 'betaler',
        'paid_total' => 'betalte {total}',
        'own_share' => 'egen andel',
        'people' => 'Personer',
        'everyone' => 'Alle',
        'items' => 'Varer',
        'shared' => 'Delt',
        'extra' => 'Andre kostnader',
        'receipt' => 'Kvittering',
        'view' => 'Vis',
        'close' => 'Lukk',
        'cta' => 'Del regninger med venner i SPLYTO',
        'not_shared' => 'Denne regningen deles ikke lenger.',
        'og_title' => '{name} delte en regning: {total}',
        'og_description' => 'Se din del',
    ],
    'fi' => [
        'title_fallback' => 'Jaettu lasku',
        'total' => 'Yhteensä',
        'who_pays_whom' => 'Kuka maksaa kenelle',
        'pays' => 'maksaa',
        'paid_total' => 'maksoi {total}',
        'own_share' => 'oma osuus',
        'people' => 'Henkilöt',
        'everyone' => 'Kaikki',
        'items' => 'Tuotteet',
        'shared' => 'Jaettu',
        'extra' => 'Muut kulut',
        'receipt' => 'Kuitti',
        'view' => 'Näytä',
        'close' => 'Sulje',
        'cta' => 'Jaa laskut ystävien kanssa SPLYTOssa',
        'not_shared' => 'Tätä laskua ei enää jaeta.',
        'og_title' => '{name} jakoi laskun: {total}',
        'og_description' => 'Katso osuutesi',
    ],
    'cs' => [
        'title_fallback' => 'Sdílený účet',
        'total' => 'Celkem',
        'who_pays_whom' => 'Kdo komu platí',
        'pays' => 'platí',
        'paid_total' => 'zaplatil(a) {total}',
        'own_share' => 'vlastní podíl',
        'people' => 'Lidé',
        'everyone' => 'Všichni',
        'items' => 'Položky',
        'shared' => 'Společné',
        'extra' => 'Další náklady',
        'receipt' => 'Účtenka',
        'view' => 'Zobrazit',
        'close' => 'Zavřít',
        'cta' => 'Dělte účty s přáteli v SPLYTO',
        'not_shared' => 'Tento účet už není sdílený.',
        'og_title' => '{name} sdílel(a) účet: {total}',
        'og_description' => 'Podívej se na svůj podíl',
    ],
    'ru' => [
        'title_fallback' => 'Общий счёт',
        'total' => 'Итого',
        'who_pays_whom' => 'Кто кому платит',
        'pays' => 'платит',
        'paid_total' => 'оплатил(а) {total}',
        'own_share' => 'своя доля',
        'people' => 'Участники',
        'everyone' => 'Все',
        'items' => 'Позиции',
        'shared' => 'Общее',
        'extra' => 'Прочие расходы',
        'receipt' => 'Чек',
        'view' => 'Открыть',
        'close' => 'Закрыть',
        'cta' => 'Делите счета с друзьями в SPLYTO',
        'not_shared' => 'Этот счёт больше не доступен по ссылке.',
        'og_title' => '{name} поделился(-ась) счётом: {total}',
        'og_description' => 'Посмотрите свою долю',
    ],
    'uk' => [
        'title_fallback' => 'Спільний рахунок',
        'total' => 'Разом',
        'who_pays_whom' => 'Хто кому платить',
        'pays' => 'платить',
        'paid_total' => 'оплатив(ла) {total}',
        'own_share' => 'своя частка',
        'people' => 'Учасники',
        'everyone' => 'Усі',
        'items' => 'Позиції',
        'shared' => 'Спільне',
        'extra' => 'Інші витрати',
        'receipt' => 'Чек',
        'view' => 'Переглянути',
        'close' => 'Закрити',
        'cta' => 'Діліть рахунки з друзями в SPLYTO',
        'not_shared' => 'Цей рахунок більше не доступний за посиланням.',
        'og_title' => '{name} поділився(-лася) рахунком: {total}',
        'og_description' => 'Перегляньте свою частку',
    ],
];

/** Language keys the share pages use, mapped to a locale for numbers and dates. */
const SPLYTO_SPLIT_PAGE_LOCALES = [
    'en' => 'en_GB', 'lv' => 'lv_LV', 'de' => 'de_DE', 'es' => 'es_ES', 'fr' => 'fr_FR',
    'it' => 'it_IT', 'pt' => 'pt_PT', 'pl' => 'pl_PL', 'nl' => 'nl_NL', 'sv' => 'sv_SE',
    'da' => 'da_DK', 'nb' => 'nb_NO', 'fi' => 'fi_FI', 'cs' => 'cs_CZ', 'ru' => 'ru_RU',
    'uk' => 'uk_UA',
];

function splyto_split_text(string $language, string $key, array $values = []): string
{
    $text = SPLYTO_SPLIT_PAGE_TEXT[$language][$key] ?? SPLYTO_SPLIT_PAGE_TEXT['en'][$key] ?? $key;
    foreach ($values as $name => $value) {
        $text = str_replace('{' . $name . '}', (string) $value, $text);
    }
    return $text;
}

function splyto_split_money(int $cents, string $currency, string $language): string
{
    $locale = SPLYTO_SPLIT_PAGE_LOCALES[$language] ?? 'en_GB';
    $noDecimals = defined('CURRENCY_CODES_WITHOUT_DECIMALS') && in_array($currency, CURRENCY_CODES_WITHOUT_DECIMALS, true);
    if (class_exists('NumberFormatter')) {
        $formatter = new NumberFormatter($locale, NumberFormatter::CURRENCY);
        if ($noDecimals) {
            $formatter->setAttribute(NumberFormatter::FRACTION_DIGITS, 0);
        }
        $out = $formatter->formatCurrency($cents / 100, $currency);
        if (is_string($out) && $out !== '') {
            return $out;
        }
    }
    return splyto_split_money_plain($cents, $currency, $language, $noDecimals);
}

/** Without the intl extension: the usual symbol, and the separators each language uses. */
function splyto_split_money_plain(int $cents, string $currency, string $language, bool $noDecimals = false): string
{
    $symbols = ['EUR' => '€', 'USD' => '$', 'GBP' => '£', 'JPY' => '¥', 'CHF' => 'CHF', 'PLN' => 'zł',
        'CZK' => 'Kč', 'SEK' => 'kr', 'NOK' => 'kr', 'DKK' => 'kr', 'UAH' => '₴', 'RUB' => '₽', 'TRY' => '₺'];
    $symbol = $symbols[$currency] ?? $currency;
    $english = $language === 'en';
    $number = number_format(
        abs($cents) / 100,
        $noDecimals ? 0 : 2,
        $english ? '.' : ',',
        $english ? ',' : "\u{00A0}"
    );
    $sign = $cents < 0 ? '-' : '';
    if ($english && in_array($currency, ['EUR', 'USD', 'GBP', 'JPY'], true)) {
        return $sign . $symbol . $number;
    }
    return $sign . $number . "\u{00A0}" . $symbol;
}

function splyto_split_date(string $date, string $language): string
{
    $time = strtotime($date . ' 12:00:00 UTC');
    if ($time === false) {
        return $date;
    }
    if (class_exists('IntlDateFormatter')) {
        $formatter = new IntlDateFormatter(
            SPLYTO_SPLIT_PAGE_LOCALES[$language] ?? 'en_GB',
            IntlDateFormatter::MEDIUM,
            IntlDateFormatter::NONE,
            'UTC'
        );
        $out = $formatter->format($time);
        if (is_string($out) && $out !== '') {
            return $out;
        }
    }
    // Without intl: English month names only for English, numbers for the rest.
    return $language === 'en' ? gmdate('j M Y', $time) : gmdate('j.m.Y', $time);
}
