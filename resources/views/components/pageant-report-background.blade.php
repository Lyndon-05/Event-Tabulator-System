@props(['pageant'])
@php $reportTheme = \App\Support\PageantSheetTheme::safe(\App\Support\PageantSheetTheme::forEvents([$pageant->event_id])->get($pageant->event_id)); @endphp
<link rel="stylesheet" href="{{ asset('pageant-print-background.css') }}?v={{ filemtime(public_path('pageant-print-background.css')) }}">
<div class="pageant-print-background pageant-print-background--{{ $reportTheme }}" @if($reportTheme === 'custom') style="--pageant-print-image: url('{{ route('admin.pageant.sheet-background.show', $pageant->event_id) }}')" @endif aria-hidden="true"></div>