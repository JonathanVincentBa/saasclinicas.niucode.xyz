<?php

namespace App\Console\Commands;

use App\Models\Cita;
use App\Services\ClinicMailService;
use Carbon\Carbon;
use Illuminate\Console\Command;

class EnviarRecordatoriosCitas extends Command
{
    protected $signature = 'citas:recordatorios {--dias=1 : Dias de anticipacion}';

    protected $description = 'Envia recordatorios de las citas proximas y las marca como recordadas';

    public function handle(): int
    {
        $fecha = Carbon::today()->addDays((int) $this->option('dias'))->toDateString();

        // Sin contexto de usuario, el scope por clinica esta inactivo: procesa todas las clinicas.
        $citas = Cita::with(['paciente', 'medico'])
            ->whereDate('fecha', $fecha)
            ->where('estado', '!=', 'cancelada')
            ->where('recordatorio_enviado', false)
            ->get();

        $enviados = 0;

        foreach ($citas as $cita) {
            $email = $cita->paciente?->email;

            $enviado = false;
            if ($email) {
                $cuerpo = "Estimado(a) {$cita->paciente->nombre_completo},\n\n"
                    ."Le recordamos su cita el {$cita->fecha->format('d/m/Y')} a las ".substr($cita->hora, 0, 5)
                    ." con Dr(a). ".($cita->medico?->nombre_completo ?? '')."\n\nGracias.";
                $enviado = (new ClinicMailService())->sendText($email, 'Recordatorio de su cita', $cuerpo, $cita->clinica_id);
                if (! $enviado) {
                    $this->warn("No se pudo enviar a {$email}");
                }
            }

            $cita->update(['recordatorio_enviado' => $enviado, 'recordatorio_at' => $enviado ? now() : null]);
            if ($enviado) {
                $enviados++;
            }
        }

        $this->info("Recordatorios procesados para {$fecha}: {$enviados}");

        return self::SUCCESS;
    }
}
