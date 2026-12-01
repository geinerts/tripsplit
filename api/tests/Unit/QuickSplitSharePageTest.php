<?php
declare(strict_types=1);

use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/../../lib/helpers/helper_quick_split_share.php';
require_once __DIR__ . '/../../lib/web/splyto_split_page_text.php';

final class QuickSplitSharePageTest extends TestCase
{
    private static function person(int $id, int $cents, bool $payer = false): array
    {
        return ['id' => $id, 'name' => 'P' . $id, 'initials' => 'P', 'amount_cents' => $cents, 'is_payer' => $payer];
    }

    public function test_everyone_else_pays_their_share_to_the_one_payer(): void
    {
        $people = [self::person(1, 1565), self::person(2, 3032, true), self::person(3, 0), self::person(4, 700)];
        self::assertSame([
            ['from' => 1, 'to' => 2, 'amount_cents' => 1565],
            ['from' => 4, 'to' => 2, 'amount_cents' => 700],
        ], quick_split_share_transfers($people));
    }

    public function test_no_transfers_without_a_payer_or_when_the_payer_is_alone(): void
    {
        self::assertSame([], quick_split_share_transfers([self::person(1, 500), self::person(2, 500)]));
        self::assertSame([], quick_split_share_transfers([self::person(1, 900, true)]));
        self::assertSame([], quick_split_share_transfers([]));
    }

    public function test_every_language_has_every_split_page_text(): void
    {
        self::assertCount(16, SPLYTO_SPLIT_PAGE_TEXT);
        $keys = array_keys(SPLYTO_SPLIT_PAGE_TEXT['en']);
        foreach (SPLYTO_SPLIT_PAGE_TEXT as $language => $text) {
            self::assertSame($keys, array_keys($text), $language);
            foreach ($text as $key => $value) {
                self::assertNotSame('', trim($value), "$language $key");
            }
        }
    }
}
