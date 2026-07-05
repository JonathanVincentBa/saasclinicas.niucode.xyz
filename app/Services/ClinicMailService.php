<?php

namespace App\Services;

use App\Models\Configuracion;
use Illuminate\Support\Facades\Config;
use Illuminate\Support\Facades\Mail;

class ClinicMailService
{
    public function applyForContext(?int $clinicaId = null): void
    {
        $clinicaId = $clinicaId ?? (auth()->check() ? auth()->user()?->clinica_id : null);

        $mailer = Configuracion::get('mail_mailer', config('mail.default'), $clinicaId);
        $host = Configuracion::get('mail_host', config('mail.mailers.smtp.host'), $clinicaId);
        $port = Configuracion::get('mail_port', (string) config('mail.mailers.smtp.port'), $clinicaId);
        $username = Configuracion::get('mail_username', config('mail.mailers.smtp.username'), $clinicaId);
        $password = Configuracion::get('mail_password', config('mail.mailers.smtp.password'), $clinicaId);
        $encryption = Configuracion::get('mail_encryption', config('mail.mailers.smtp.encryption'), $clinicaId);
        $fromAddress = Configuracion::get('mail_from_address', config('mail.from.address'), $clinicaId);
        $fromName = Configuracion::get('mail_from_name', config('mail.from.name'), $clinicaId);

        Config::set('mail.default', $mailer ?: config('mail.default'));
        Config::set('mail.mailers.smtp.transport', 'smtp');
        Config::set('mail.mailers.smtp.host', $host ?: config('mail.mailers.smtp.host'));
        Config::set('mail.mailers.smtp.port', $port ?: config('mail.mailers.smtp.port'));
        Config::set('mail.mailers.smtp.username', $username ?: config('mail.mailers.smtp.username'));
        Config::set('mail.mailers.smtp.password', $password ?: config('mail.mailers.smtp.password'));
        Config::set('mail.mailers.smtp.encryption', $encryption ?: config('mail.mailers.smtp.encryption'));
        Config::set('mail.from.address', $fromAddress ?: config('mail.from.address'));
        Config::set('mail.from.name', $fromName ?: config('mail.from.name'));
    }

    public function sendText(string $to, string $subject, string $body, ?int $clinicaId = null): bool
    {
        $this->applyForContext($clinicaId);

        if (! $this->canSend()) {
            return false;
        }

        try {
            Mail::raw($body, function ($message) use ($to, $subject): void {
                $message->to($to)->subject($subject);
            });

            return true;
        } catch (\Throwable $e) {
            report($e);

            return false;
        }
    }

    private function canSend(): bool
    {
        $mailer = config('mail.default');
        if (in_array($mailer, ['log', 'array', 'null'], true)) {
            return false;
        }

        return ! empty(config('mail.mailers.smtp.host'));
    }
}
