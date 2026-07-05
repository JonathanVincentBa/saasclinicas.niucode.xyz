<?php

namespace App\Models;

use App\Models\Concerns\BelongsToClinica;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Cache;

class Configuracion extends Model
{
    use BelongsToClinica;

    protected $table = 'configuraciones';

    protected $fillable = ['clinica_id', 'clave', 'valor'];

    public $timestamps = true;

    private static function clinicaId(): ?int
    {
        return auth()->check() ? auth()->user()->clinica_id : null;
    }

    /** Obtiene un valor de configuracion de la clinica actual. */
    public static function get(string $clave, ?string $default = null, ?int $clinicaId = null): ?string
    {
        $cid = $clinicaId ?? self::clinicaId();
        $cacheKey = 'config_'.($cid ?? 'global');
        $all = Cache::rememberForever($cacheKey, function () use ($cid): array {
            $query = static::query();
            if ($cid) {
                $query->where('clinica_id', $cid);
            }

            return $query->pluck('valor', 'clave')->toArray();
        });

        return $all[$clave] ?? $default;
    }

    /** Guarda (o actualiza) un valor para la clinica actual. */
    public static function set(string $clave, ?string $valor, ?int $clinicaId = null): void
    {
        $cid = $clinicaId ?? self::clinicaId();
        $attributes = ['clave' => $clave];
        $values = ['valor' => $valor];
        if ($cid) {
            $attributes['clinica_id'] = $cid;
            $values['clinica_id'] = $cid;
        }

        static::withoutGlobalScope('clinica')->updateOrCreate($attributes, $values);
        Cache::forget('config_'.($cid ?? 'global'));
    }
}
