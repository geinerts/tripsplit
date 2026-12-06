<?php
declare(strict_types=1);

use PHPUnit\Framework\TestCase;

class AdminPasswordPolicyTest extends TestCase
{
    private const PERSONAL = ['Anna Bērziņa', 'anna.b', 'anna.berzina@example.com'];

    public function test_long_unrelated_passphrase_is_allowed(): void
    {
        $this->assertNull(admin_password_problem('blue cactus ferry window', self::PERSONAL));
        $this->assertNull(admin_password_problem('Tr0mb0ne-k1te-lamp', self::PERSONAL));
    }

    public function test_short_password_is_rejected(): void
    {
        $this->assertSame('Password must be at least 12 characters.', admin_password_problem('Xk7#pq2!Lm9', []));
    }

    public function test_length_counts_characters_not_bytes(): void
    {
        $this->assertNull(admin_password_problem('ļūķēšžčņģāīx', []));
    }

    public function test_password_over_bcrypt_limit_is_rejected(): void
    {
        $this->assertStringContainsString('too long', (string) admin_password_problem(str_repeat('abcdefgh', 10), []));
    }

    public function test_personal_values_are_rejected_in_any_case(): void
    {
        foreach (['MyAnnaKey-2026x', 'BERZINA-blue-sky', 'xx-ANNA.B-yy-zz'] as $password) {
            $this->assertSame(
                'Password must not contain the name, username or email.',
                admin_password_problem($password, self::PERSONAL),
                $password
            );
        }
    }

    public function test_common_roots_with_padding_are_rejected(): void
    {
        foreach (['Password123!', 'Qwerty123456', 'Splyto2026!!', '123456789012', 'letmein-letmein', 'aaaaaaaaaaaa', '121212121212', 'abababab1212'] as $password) {
            $this->assertSame('Password is too common or too simple.', admin_password_problem($password, []), $password);
        }
    }

    public function test_common_root_inside_a_longer_passphrase_is_allowed(): void
    {
        $this->assertNull(admin_password_problem('admin of the green harbour', []));
    }

    public function test_name_and_username_rules(): void
    {
        $this->assertNull(admin_full_name_problem('Anna Bērziņa'));
        $this->assertNotNull(admin_full_name_problem('A'));
        $this->assertNotNull(admin_full_name_problem("Anna\u{0007}"));
        $this->assertNull(admin_username_problem('anna.b'));
        $this->assertNotNull(admin_username_problem('Anna B'));
        $this->assertNotNull(admin_username_problem('ab'));
        $this->assertNull(admin_email_problem('anna@example.com'));
        $this->assertNotNull(admin_email_problem('anna@'));
        $this->assertNotNull(admin_email_problem(str_repeat('a', 250) . '@example.com'));
    }
}
