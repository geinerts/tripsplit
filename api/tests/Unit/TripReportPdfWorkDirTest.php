<?php
declare(strict_types=1);
require_once __DIR__ . '/../../lib/helpers/helper_trip_report_render.php';
use PHPUnit\Framework\TestCase;

/** The PDF renderer must never use a work directory that another local user made. */
final class TripReportPdfWorkDirTest extends TestCase
{
    private string $base;
    private int $euid;

    protected function setUp(): void
    {
        if (!function_exists('posix_geteuid')) {
            self::markTestSkipped('posix extension is not available.');
        }
        $this->euid = posix_geteuid();
        $this->base = sys_get_temp_dir() . '/splyto-pdf-dir-test-' . bin2hex(random_bytes(6));
        mkdir($this->base, 0700);
    }

    protected function tearDown(): void
    {
        if (isset($this->base) && is_dir($this->base)) {
            trip_report_remove_work_dir($this->base);
        }
    }

    private function shared(): string
    {
        return $this->base . '/splyto-dompdf-' . $this->euid;
    }

    public function test_creates_and_reuses_a_private_per_user_directory(): void
    {
        [$dir, $oneOff] = trip_report_pdf_work_dir($this->base, $this->euid);
        self::assertSame($this->shared(), $dir);
        self::assertFalse($oneOff);
        self::assertSame(0, fileperms($dir) & 0077);

        [$again, $oneOffAgain] = trip_report_pdf_work_dir($this->base, $this->euid);
        self::assertSame($dir, $again);
        self::assertFalse($oneOffAgain);
    }

    public function test_a_directory_open_to_others_is_not_used(): void
    {
        mkdir($this->shared(), 0700);
        chmod($this->shared(), 0777);
        [$dir, $oneOff] = trip_report_pdf_work_dir($this->base, $this->euid);
        self::assertNotSame($this->shared(), $dir);
        self::assertTrue($oneOff);
        self::assertTrue(trip_report_dir_is_private($dir, $this->euid));
    }

    public function test_a_directory_owned_by_someone_else_is_not_used(): void
    {
        $otherUser = $this->euid + 1;
        mkdir($this->base . '/splyto-dompdf-' . $otherUser, 0700);
        // Owned by this process, so for "user + 1" it belongs to someone else.
        [$dir, $oneOff] = trip_report_pdf_work_dir($this->base, $otherUser);
        self::assertTrue($oneOff);
        self::assertNotSame($this->base . '/splyto-dompdf-' . $otherUser, $dir);
    }

    public function test_a_symlink_is_not_followed(): void
    {
        $target = $this->base . '/elsewhere';
        mkdir($target, 0700);
        symlink($target, $this->shared());
        [$dir, $oneOff] = trip_report_pdf_work_dir($this->base, $this->euid);
        self::assertTrue($oneOff);
        self::assertNotSame($this->shared(), $dir);
        self::assertFalse(trip_report_dir_is_private($this->shared(), $this->euid));
    }

    public function test_removing_a_one_off_directory_leaves_link_targets_alone(): void
    {
        $outside = $this->base . '/keep.txt';
        file_put_contents($outside, 'keep');
        $dir = $this->base . '/work';
        mkdir($dir . '/nested', 0700, true);
        file_put_contents($dir . '/nested/a.tmp', 'x');
        symlink($outside, $dir . '/link');

        trip_report_remove_work_dir($dir);

        self::assertDirectoryDoesNotExist($dir);
        self::assertSame('keep', file_get_contents($outside));
    }

    public function test_renders_a_pdf_without_a_log_file(): void
    {
        $dir = sys_get_temp_dir() . '/splyto-dompdf-' . $this->euid;
        @unlink($dir . '/dompdf.log'); // left by renders before the log was turned off
        $pdf = trip_report_render_pdf('<html><body><p>Ā č ē — test</p></body></html>');
        self::assertStringStartsWith('%PDF-', $pdf);
        if (trip_report_dir_is_private($dir, $this->euid)) {
            self::assertFileDoesNotExist($dir . '/dompdf.log');
        }
    }
}
