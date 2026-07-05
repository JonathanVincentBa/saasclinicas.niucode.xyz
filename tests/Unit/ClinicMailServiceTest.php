<?php

namespace Tests\Unit;

use App\Services\ClinicMailService;
use PHPUnit\Framework\TestCase;

class ClinicMailServiceTest extends TestCase
{
    public function test_returns_false_when_mail_is_not_configured_for_delivery(): void
    {
        config()->set('mail.default', 'log');
        config()->set('mail.mailers.smtp.host', null);
        config()->set('mail.mailers.smtp.port', null);

        $service = new ClinicMailService();

        $this->assertFalse($service->sendText('paciente@example.com', 'Asunto', 'Cuerpo'));
    }
}
