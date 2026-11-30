<?php
declare(strict_types=1);
require_once __DIR__ . '/../../lib/helpers/helper_trip_report.php';
use PHPUnit\Framework\TestCase;

final class TripReportCategoryCapTest extends TestCase
{
    public function test_few_categories_are_kept_as_they_are(): void
    {
        $categories = [['key' => 'food', 'cents' => 500], ['key' => 'fuel', 'cents' => 900]];
        self::assertSame($categories, trip_report_top_categories($categories));
    }

    public function test_many_custom_categories_become_the_largest_plus_other(): void
    {
        $categories = [];
        for ($i = 1; $i <= 5000; $i++) {
            $categories[] = ['key' => 'c' . $i, 'cents' => $i];
        }
        $rows = trip_report_top_categories($categories);
        self::assertCount(TRIP_REPORT_MAX_CATEGORY_ROWS, $rows);
        self::assertSame('c5000', $rows[0]['key']);
        self::assertSame('other', $rows[TRIP_REPORT_MAX_CATEGORY_ROWS - 1]['key']);
        self::assertSame(array_sum(range(1, 5000)), array_sum(array_column($rows, 'cents')));
    }

    public function test_an_existing_other_row_takes_the_rest(): void
    {
        $categories = [['key' => 'Other', 'cents' => 100000]];
        for ($i = 1; $i <= 40; $i++) {
            $categories[] = ['key' => 'c' . $i, 'cents' => $i];
        }
        $rows = trip_report_top_categories($categories);
        self::assertCount(TRIP_REPORT_MAX_CATEGORY_ROWS - 1, $rows);
        self::assertSame(1, count(array_filter($rows, static fn(array $r): bool => strtolower($r['key']) === 'other')));
        self::assertSame(100000 + array_sum(range(1, 40)), array_sum(array_column($rows, 'cents')));
    }
}
