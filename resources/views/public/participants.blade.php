<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <title>All participants | ADFC Event Tabulation</title>
    <link rel="stylesheet" href="{{ asset('vendor/offline/fonts.css') }}">
    <link rel="stylesheet" href="{{ asset('landing.css') }}">
    <link rel="stylesheet" href="{{ asset('event-detail.css') }}">
    <link rel="stylesheet" href="{{ asset('participant-directory.css') }}?v={{ filemtime(public_path('participant-directory.css')) }}">
</head>
<body>
<a class="landing-skip" href="#main-content">Skip to main content</a>
<header class="site-header"><div class="site-container nav-wrap"><a class="site-brand" href="{{ route('home') }}"><span><strong>ADFC</strong><small>EVENT TABULATION</small></span></a><a class="event-link" href="{{ route('home') }}#participants">← Back to participants</a></div></header>
<main id="main-content" class="event-detail" tabindex="-1"><div class="site-container event-detail-inner"><section class="event-detail-card" aria-labelledby="directory-heading">
    <h1 id="directory-heading">All participants</h1>
    <p>Registered participants in published events. A participant may appear more than once if registered for multiple events. Photos appear only when approved for public display.</p>
    @if($participants->isEmpty())
        <p>No registered participants are available on this page.</p>
    @else
        <p>Showing {{ $participants->firstItem() }}–{{ $participants->lastItem() }} of {{ $participants->total() }} entries.</p>
        <div class="participant-gallery">
            @foreach($participants as $participant)
                <article class="public-participant participant-post">
                    <div class="participant-post-details"><h3>{{ $participant->first_name }} {{ $participant->last_name }}</h3><p>{{ $participant->event_name }} · Entry: {{ $participant->entry_code }}</p></div>
                    <div class="participant-post-photo">
                        @if($participant->is_public)
                            <a href="{{ route('public.participant-photo', [$participant->event_id, $participant->participant_id]) }}" data-candidate-photo data-candidate-name="{{ $participant->first_name }} {{ $participant->last_name }}" aria-label="View larger photo of {{ $participant->first_name }} {{ $participant->last_name }}">
                                <img src="{{ route('public.participant-photo', [$participant->event_id, $participant->participant_id]) }}" alt="Photo of {{ $participant->first_name }} {{ $participant->last_name }}" loading="lazy" data-directory-photo>
                            </a>
                        @endif
                        <span class="participant-photo-placeholder" @if($participant->is_public) hidden @endif>No photo</span>
                    </div>
                </article>
            @endforeach
        </div>
    @endif
    @if($participants->hasPages())<nav class="participant-pagination" aria-label="Participant pages">
        @if($participants->onFirstPage())<span aria-disabled="true">Previous</span>@else<a href="{{ $participants->previousPageUrl() }}">← Previous</a>@endif
        <span>Page {{ $participants->currentPage() }} of {{ $participants->lastPage() }}</span>
        @if($participants->hasMorePages())<a href="{{ $participants->nextPageUrl() }}">Next →</a>@else<span aria-disabled="true">Next</span>@endif
    </nav>@endif
</section></div></main>
<dialog class="participant-photo-dialog" data-photo-dialog aria-labelledby="participant-photo-title">
    <div class="participant-photo-dialog-header"><h2 id="participant-photo-title" data-photo-title>Participant photo</h2><button type="button" data-photo-close aria-label="Close photo">×</button></div>
    <div class="participant-photo-dialog-body"><img data-photo-image alt=""><p data-photo-error hidden>Photo is unavailable.</p></div>
</dialog>
<script defer src="{{ asset('pageant-photo-modal.js') }}"></script>
<script defer src="{{ asset('participant-directory.js') }}"></script>
</body></html>