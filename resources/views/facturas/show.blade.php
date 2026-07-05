@extends('layouts.app')
@section('title', 'Factura '.$factura->numero)

@php
    $estadoColor = [
        'pendiente' => 'bg-amber-100 text-amber-700',
        'pagada' => 'bg-emerald-100 text-emerald-700',
        'anulada' => 'bg-rose-100 text-rose-700',
    ];
@endphp

@push('head')
<style>
@media print {
    #sidebar, header, footer, .no-print { display: none !important; }
    .lg\:pl-72 { padding-left: 0 !important; }
    body { background: #fff !important; }
    .print-card { box-shadow: none !important; }
    main { padding: 0 !important; }
}
</style>
@endpush

@section('content')
    <div class="no-print flex flex-wrap items-center justify-between gap-3 mb-6">
        <nav class="text-sm text-slate-400">
            <a href="{{ route('facturas.index') }}" class="hover:text-brand-600">Facturacion</a>
            <span class="mx-1.5">/</span><span class="text-slate-600 font-medium">{{ $factura->numero }}</span>
        </nav>
        <div class="flex items-center gap-2">
            @if ($factura->estado === 'pendiente')
                <form method="POST" action="{{ route('facturas.pagar', $factura) }}">
                    @csrf @method('PATCH')
                    <button class="px-4 py-2.5 rounded-xl bg-emerald-600 text-white text-sm font-semibold hover:bg-emerald-700 transition">Marcar pagada</button>
                </form>
            @endif
            <a href="{{ route('facturas.edit', $factura) }}" class="px-4 py-2.5 rounded-xl bg-white border border-slate-200 text-sm font-medium text-slate-600 hover:border-slate-300 transition">Editar</a>
            <button onclick="window.print()" class="px-4 py-2.5 rounded-xl bg-brand-600 text-white text-sm font-semibold hover:bg-brand-700 transition shadow-lg shadow-brand-500/30">Imprimir</button>
        </div>
    </div>

    <div class="print-card max-w-3xl mx-auto rounded-3xl bg-white shadow-card p-8 sm:p-10">
        <div class="flex items-start justify-between border-b border-slate-200 pb-5 mb-5">
            <div class="flex items-center gap-3">
                <div class="w-12 h-12 rounded-xl bg-brand-600 text-white grid place-items-center">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4"/></svg>
                </div>
                <div>
                    <p class="text-lg font-extrabold text-slate-800">{{ config('app.name') }}</p>
                    <p class="text-xs text-slate-400">Factura / Recibo</p>
                </div>
            </div>
            <div class="text-right text-sm">
                <p class="font-bold text-slate-800">{{ $factura->numero }}</p>
                <p class="text-slate-400">{{ $factura->fecha->format('d/m/Y') }}</p>
                <span class="inline-block mt-1 text-xs font-semibold px-2.5 py-1 rounded-full {{ $estadoColor[$factura->estado] ?? 'bg-slate-100 text-slate-600' }}">{{ $factura->estadoLabel() }}</span>
            </div>
        </div>

        <div class="grid sm:grid-cols-2 gap-4 text-sm mb-6">
            <div>
                <p class="text-xs uppercase tracking-wide text-slate-400">Paciente</p>
                <p class="font-semibold text-slate-800">{{ $factura->paciente?->nombre_completo }}</p>
                <p class="text-slate-500">{{ $factura->paciente?->ci ? 'CI: '.$factura->paciente->ci : '' }}</p>
            </div>
            <div class="sm:text-right">
                <p class="text-xs uppercase tracking-wide text-slate-400">Metodo de pago</p>
                <p class="font-semibold text-slate-800">{{ $factura->metodo_pago ? ucfirst($factura->metodo_pago) : '—' }}</p>
            </div>
        </div>

        <table class="w-full text-sm mb-6">
            <thead>
                <tr class="text-left text-xs uppercase tracking-wide text-slate-400 border-b border-slate-200">
                    <th class="py-2 font-semibold">Descripcion</th>
                    <th class="py-2 font-semibold text-right">Cant.</th>
                    <th class="py-2 font-semibold text-right">P. Unit.</th>
                    <th class="py-2 font-semibold text-right">Subtotal</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-slate-100">
                @foreach ($factura->items as $item)
                    <tr>
                        <td class="py-2.5 text-slate-700">{{ $item->descripcion }}</td>
                        <td class="py-2.5 text-right text-slate-500">{{ rtrim(rtrim(number_format($item->cantidad,2),'0'),'.') }}</td>
                        <td class="py-2.5 text-right text-slate-500">{{ number_format($item->precio_unitario, 2) }}</td>
                        <td class="py-2.5 text-right font-medium text-slate-700">{{ number_format($item->subtotal, 2) }}</td>
                    </tr>
                @endforeach
            </tbody>
        </table>

        <div class="ml-auto w-full sm:w-64 space-y-2 text-sm">
            <div class="flex justify-between text-slate-500"><span>Subtotal</span><span class="font-semibold text-slate-700">{{ money($factura->subtotal) }}</span></div>
            <div class="flex justify-between text-slate-500"><span>Descuento</span><span class="font-semibold text-slate-700">{{ money($factura->descuento) }}</span></div>
            <div class="flex justify-between border-t border-slate-200 pt-2 text-base"><span class="font-semibold text-slate-700">Total</span><span class="font-extrabold text-brand-600">{{ money($factura->total) }}</span></div>
        </div>

        @if ($factura->notas)
            <p class="mt-6 text-xs text-slate-400 border-t border-slate-200 pt-4">{{ $factura->notas }}</p>
        @endif
    </div>
@endsection
