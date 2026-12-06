<?php
declare(strict_types=1);

// Password and profile rules for admin accounts (create and edit).
// admin2/js/views/admin.js shows the same password rules live; the server decides.
// Length over composition (NIST SP 800-63B): no forced upper case or digits,
// but no short, personal, repetitive or well-known passwords.

const ADMIN_PASSWORD_MIN_CHARS = 12;
const ADMIN_PASSWORD_MAX_BYTES = 72; // bcrypt ignores everything after 72 bytes

/** Words and runs that make a password guessable however they are padded. */
function admin_password_common_roots(): array
{
    return [
        'password', 'passwort', 'parole', 'qwerty', 'qwertz', 'azerty', 'asdfgh', 'zxcvbn',
        'letmein', 'welcome', 'iloveyou', 'admin', 'splyto', 'tripsplit', 'monkey', 'dragon',
        'sunshine', 'football', 'abcdef', '123456', '654321', '111111', '000000', '121212',
    ];
}

/**
 * Why a password is not allowed, or null when it is.
 * $personal: the account's own values (name, username, email) it must not contain.
 */
function admin_password_problem(string $password, array $personal = []): ?string
{
    if (mb_strlen($password, 'UTF-8') < ADMIN_PASSWORD_MIN_CHARS) {
        return 'Password must be at least ' . ADMIN_PASSWORD_MIN_CHARS . ' characters.';
    }
    if (strlen($password) > ADMIN_PASSWORD_MAX_BYTES) {
        return 'Password is too long (at most ' . ADMIN_PASSWORD_MAX_BYTES . ' bytes).';
    }
    $lower = mb_strtolower($password, 'UTF-8');
    foreach (admin_password_personal_parts($personal) as $part) {
        if (str_contains($lower, $part)) {
            return 'Password must not contain the name, username or email.';
        }
    }
    if (admin_password_is_common($lower)) {
        return 'Password is too common or too simple.';
    }
    return null;
}

/** Lower-case pieces of at least 3 characters from the name, username and email. */
function admin_password_personal_parts(array $values): array
{
    $parts = [];
    foreach ($values as $value) {
        $value = mb_strtolower(trim((string) $value), 'UTF-8');
        if ($value === '') {
            continue;
        }
        $at = strpos($value, '@');
        if ($at !== false) {
            $value = substr($value, 0, $at);
        }
        foreach (preg_split('/[^\p{L}\p{N}]+/u', $value) ?: [] as $piece) {
            if (mb_strlen($piece, 'UTF-8') >= 3) {
                $parts[$piece] = true;
            }
        }
    }
    return array_keys($parts);
}

/** Fewer than 5 different characters, or a common root plus at most 3 other letters. */
function admin_password_is_common(string $lower): bool
{
    if (count(array_unique(mb_str_split($lower, 1, 'UTF-8'))) < 5) {
        return true;
    }
    $rest = $lower;
    $found = false;
    foreach (admin_password_common_roots() as $root) {
        if (str_contains($rest, $root)) {
            $rest = str_replace($root, '', $rest);
            $found = true;
        }
    }
    if (!$found) {
        return false;
    }
    $letters = preg_replace('/[^\p{L}]+/u', '', $rest) ?? '';
    return mb_strlen($letters, 'UTF-8') < 4;
}

/** Why a full name is not allowed, or null. 2–100 characters, no control characters. */
function admin_full_name_problem(string $name): ?string
{
    $length = mb_strlen($name, 'UTF-8');
    if ($length < 2 || $length > 100) {
        return 'Name must be 2 to 100 characters.';
    }
    if (preg_match('/[\p{C}]/u', $name)) {
        return 'Name contains characters that are not allowed.';
    }
    return null;
}

/** Why an email address is not allowed, or null. */
function admin_email_problem(string $email): ?string
{
    if (strlen($email) > 255 || filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
        return 'Email address is not valid.';
    }
    return null;
}

/** Why a username is not allowed, or null. 3–64 of a-z, 0-9, dot, dash, underscore. */
function admin_username_problem(string $username): ?string
{
    if (!preg_match('/^[a-z0-9._-]{3,64}$/', $username)) {
        return 'Username must be 3 to 64 lower-case letters, digits, dots, dashes or underscores.';
    }
    return null;
}
