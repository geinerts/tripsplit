<?php
declare(strict_types=1);
require_once __DIR__ . '/../../lib/helpers/helper_trip_report_render.php';
use PHPUnit\Framework\TestCase;

final class TripReportCsvFormulaTest extends TestCase
{
    public function test_plain_text_is_unchanged(): void
    {
        self::assertSame('', trip_report_csv_text(''));
        self::assertSame('Dinner, drinks; taxi', trip_report_csv_text('Dinner, drinks; taxi'));
        self::assertSame('a-b+c=d', trip_report_csv_text('a-b+c=d'));
    }

    public function test_a_leading_formula_sign_is_neutralized(): void
    {
        self::assertSame("'=1+1", trip_report_csv_text('=1+1'));
        self::assertSame("'@SUM(A1)", trip_report_csv_text('@SUM(A1)'));
    }

    public function test_a_formula_after_a_separator_is_neutralized(): void
    {
        self::assertSame("Taxi,'=HYPERLINK(A2),", trip_report_csv_text('Taxi,=HYPERLINK(A2),'));
        self::assertSame("Taxi, '=1+1", trip_report_csv_text('Taxi, =1+1'));
        self::assertSame("a;'+1", trip_report_csv_text('a;+1'));
        self::assertSame("a\n'-1", trip_report_csv_text("a\n-1"));
        self::assertSame("a,\"'=1\"", trip_report_csv_text('a,"=1"'));
        self::assertSame("'=a,'=b", trip_report_csv_text('=a,=b'));
    }

    public function test_no_comma_split_fragment_starts_a_formula(): void
    {
        $note = 'Dinner,=1+1,x, "@cmd",;-2';
        foreach (preg_split('/[,;]/', trip_report_csv_text($note)) as $fragment) {
            self::assertDoesNotMatchRegularExpression('/^[\s"]*[=+\-@]/', $fragment);
        }
    }
}
