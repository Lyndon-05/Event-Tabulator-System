<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{{ $event->event_name }} | ADFC Event Tabulation</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('landing.css') }}">
    <link rel="stylesheet" href="{{ asset('event-detail.css') }}">
<link rel="stylesheet" href="{{ asset('action-buttons.css') }}?v={{ filemtime(public_path('action-buttons.css')) }}"></head>
<body>
    <a class="landing-skip" href="#main-content">Skip to main content</a>
    <header class="site-header"><div class="site-container nav-wrap">
        <a class="site-brand" href="{{ route('home') }}"><span class="logo-mark"><img src="{{ asset('images/adfc-logo.jpg') }}" alt="" style="width:100%;height:100%;object-fit:contain;border-radius:inherit"></span><span><strong>ADFC</strong><small>EVENT TABULATION</small></span></a>
        <a class="event-link" href="{{ route('home') }}#upcoming">← All events</a>
    </div></header>
    <main id="main-content" tabindex="-1" class="event-detail">
        <div class="site-container event-detail-inner">
            <a class="event-link" href="{{ route('home') }}#upcoming">← Back to events</a>
            <section class="event-detail-card" aria-labelledby="event-title">
                <span class="event-status">{{ $event->status }}</span>
                <h1 id="event-title">{{ $event->event_name }}</h1>
                <dl class="event-meta">
                    <div><dt>Category</dt><dd>{{ $event->event_category ?: 'Not announced' }}</dd></div>
                    <div><dt>Date</dt><dd>@if($event->event_date)<time datetime="{{ $event->event_date }}">{{ \Carbon\Carbon::parse($event->event_date)->format('F j, Y') }}</time>@else Not announced @endif</dd></div>
                    <div><dt>Time</dt><dd>@if(!empty($event->start_time)){{ \Carbon\Carbon::parse($event->start_time)->format('g:i A') }}@if(!empty($event->end_time)) – {{ \Carbon\Carbon::parse($event->end_time)->format('g:i A') }}@endif @else Not announced @endif</dd></div>
                    <div><dt>Venue</dt><dd>{{ $event->venue ?? 'Not announced' }}</dd></div>
                </dl>
                @if($event->description)<div class="event-description"><h2>About this event</h2><p>{{ $event->description }}</p></div>@endif
            </section>
            @php
                // Categories are free text; only exact, case-insensitive labels are recognized.
                $category = strtolower(trim((string) $event->event_category));
            @endphp
            @if(in_array($category, ['sports', 'pageant', 'academic'], true))
                <section class="event-detail-card category-detail" aria-labelledby="category-heading">
                    <p class="category-detail__eyebrow">Event information</p>
                    @if($category === 'sports')
                        <h2 id="category-heading">Sports event</h2>
                        <p>Match scores and periods are shown below when available. Staff enter the scores; refresh the page to see updates.</p>
                        <p class="category-detail__note">The scoreboard does not calculate winners, rankings or points.</p>
                        <a href="#sports-heading">View sports scoreboards</a>
                    @elseif($category === 'pageant')
                        <h2 id="category-heading">Pageant event</h2>
                        <p>Final results, when available, are shown below.</p>
                        <p class="category-detail__note">Registered candidates are listed below. Round and judging details are not available on this page.</p>
                        <a href="#participants-heading">View candidates</a>
                        <a href="#results-heading">View final results</a>
                    @else
                        <h2 id="category-heading">Academic event</h2>
                        <p>Final results, when available, are shown below.</p>
                        <p class="category-detail__note">Round-by-round scores and competition details are not available on this public page.</p>
                        <a href="#results-heading">View final results</a>
                    @endif
                </section>
            @endif
            <section class="event-detail-card" aria-labelledby="participants-heading">
                <h2 id="participants-heading" tabindex="-1">{{ $category === 'pageant' ? 'Candidates' : 'Participants' }}</h2>
                <p>Registered participants for this event. Photos appear only when approved for public display.</p>
                @if(!$participantsAvailable)
                    <p>Participant information is currently unavailable. Please check back later.</p>
                @elseif($participants->isEmpty())
                    <p>No participants are registered for this event yet.</p>
                @else
                    <div class="participant-gallery">
                        @foreach($participants as $participant)
                            <article class="public-participant">
                                <div class="public-participant-photo">
                                    @if($participant->is_public)<img src="{{ route('public.participant-photo', [$participant->event_id, $participant->participant_id]) }}" alt="Photo of {{ $participant->first_name }} {{ $participant->last_name }}" loading="lazy" data-public-photo>@endif
                                    <span @if($participant->is_public) hidden @endif>No photo</span>
                                </div>
                                <div><h3>{{ $participant->first_name }} {{ $participant->last_name }}</h3><p>Entry: {{ $participant->entry_code }}</p></div>
                            </article>
                        @endforeach
                    </div>
                @endif
            </section>
            <section class="event-detail-card scoreboard-section" aria-labelledby="sports-heading">
                <h2 id="sports-heading">Sports scoreboards</h2>
                <p>Showing up to 100 recent matches. Refresh this page for updated scores.</p>
                @if(!$matchesAvailable)
                    <p>Sports match information is currently unavailable.</p>
                @elseif($matches->isEmpty())
                    <p>No sports matches are available for this event.</p>
                @else
                    <div class="scoreboard-grid">
                        @foreach($matches as $match)
                            <article class="scoreboard-card">
                                <h3>{{ $match->sport === 'other' && $match->sport_label ? $match->sport_label : ucfirst($match->sport) }}</h3>
                                <p class="scoreboard-info">{{ ucfirst($match->status) }}</p>
                                <dl class="scoreboard-scores">
                                    <div><dt>{{ $match->team_a ?: (trim(($match->first_a ?? '').' '.($match->last_a ?? '')) ?: $match->code_a) }}</dt><dd>{{ $match->score_a ?? 'Not available' }}</dd></div>
                                    <div><dt>{{ $match->team_b ?: (trim(($match->first_b ?? '').' '.($match->last_b ?? '')) ?: $match->code_b) }}</dt><dd>{{ $match->score_b ?? 'Not available' }}</dd></div>
                                </dl>
                                <p class="scoreboard-period">Period: {{ $match->period ?? 'Not available' }}</p>
                            </article>
                        @endforeach
                    </div>
                @endif
            </section>
            <section class="event-detail-card" aria-labelledby="results-heading">
                <h2 id="results-heading">Final results</h2>
                @if(!$resultsAvailable)
                    <p>Final results are currently unavailable.</p>
                @else
                @forelse($results as $result)
                    @if($loop->first)<div class="result-list">@endif
                    <article class="result-item">
                        <h3>{{ $result->team_name ?: (trim(($result->first_name ?? '').' '.($result->last_name ?? '')) ?: $result->entry_code) }}</h3>
                        <dl class="result-meta">
                            <div><dt>Entry</dt><dd>{{ $result->entry_code }}</dd></div>
                            <div><dt>Rank</dt><dd>{{ $result->rank_position ?? 'Not available' }}</dd></div>
                            <div><dt>Total score</dt><dd>{{ $result->total_score ?? 'Not available' }}</dd></div>
                        </dl>
                    </article>
                    @if($loop->last)</div>@endif
                @empty
                    <p>No final results are available for this event.</p>
                @endforelse
                @endif
            </section>
        </div>
    </main>
    <footer class="site-footer"><div class="site-container footer-wrap"><p>© {{ date('Y') }} Asian Development Foundation College</p><a href="{{ route('home') }}">Home</a></div></footer>
    <script defer src="{{ asset('landing-filters.js') }}?v={{ filemtime(public_path('landing-filters.js')) }}"></script>
</body>
</html>
