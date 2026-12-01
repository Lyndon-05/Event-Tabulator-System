<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="Explore ADFC events, results, and the event tabulation system.">
    <title>ADFC Event Tabulation System</title>
    <link rel="stylesheet" href="{{ asset('vendor/offline/fonts.css') }}">
    <link rel="stylesheet" href="{{ asset('landing-handoff/landing.css') }}?v={{ filemtime(public_path('landing-handoff/landing.css')) }}">
    <link rel="stylesheet" href="{{ asset('landing-handoff/event-schedule.css') }}?v={{ filemtime(public_path('landing-handoff/event-schedule.css')) }}">
    <script defer src="{{ asset('vendor/offline/lucide-1.84.0.min.js') }}"></script>
    <link rel="stylesheet" href="{{ asset('landing-handoff/action-buttons.css') }}?v={{ filemtime(public_path('landing-handoff/action-buttons.css')) }}">
    <link rel="stylesheet" href="{{ asset('landing-handoff/competition-guide.css') }}?v={{ filemtime(public_path('landing-handoff/competition-guide.css')) }}">
    <link rel="stylesheet" href="{{ asset('participant-directory.css') }}?v={{ filemtime(public_path('participant-directory.css')) }}">
</head>
<body class="race-home">
    <x-landing-handoff-cookie-notice />
    <div class="landing-loading" data-navigation-loading hidden role="status" aria-live="polite">
        <span class="sr-only">Loading the next page.</span>
        <div class="landing-loading-header" aria-hidden="true"><span class="skeleton skeleton-logo"></span><span class="skeleton skeleton-nav"></span></div>
        <div class="landing-loading-content" aria-hidden="true"><span class="skeleton skeleton-eyebrow"></span><span class="skeleton skeleton-title"></span><span class="skeleton skeleton-text"></span><div class="skeleton-cards"><div class="skeleton skeleton-card"></div><div class="skeleton skeleton-card"></div><div class="skeleton skeleton-card"></div></div></div>
    </div>
    <a class="landing-skip" href="#main-content">Skip to main content</a>
    <header class="site-header">
        <div class="site-container nav-wrap">
            <a class="site-brand" href="{{ route('home') }}" aria-label="ADFC Event Tabulation home"><img src="{{ asset('landing-handoff/images/adfc-logo.jpg') }}" alt="" width="56" height="56"></a>
            <nav class="desktop-nav" aria-label="Main navigation"><a href="#upcoming">Upcoming</a><a href="#ongoing">Ongoing</a><a href="#completed">Completed</a><a href="#sports">Sports</a><a href="#rankings">Rankings</a><a href="#points">Points</a><a href="#results">Results</a></nav>
            <details class="role-login-menu">
                <summary><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="8" r="3.5"></circle><path d="M5 20a7 7 0 0 1 14 0"></path></svg><span>Login</span></summary>
                <nav class="role-login-panel header-panel" aria-label="Choose a login role">
                    <strong>Choose your role</strong>
                    <a href="{{ route('login') }}">Administrator <span aria-hidden="true">→</span></a>
                    <a href="{{ route('staff.login', 'organizer') }}">Event Organizer <span aria-hidden="true">→</span></a>
                    <a href="{{ route('staff.login', 'judge') }}">Judge <span aria-hidden="true">→</span></a>
                    <a href="{{ route('staff.login', 'tabulator') }}">Tabulator <span aria-hidden="true">→</span></a>
                </nav>
            </details>
            <details class="mobile-menu">
                <summary>Menu <span aria-hidden="true">☰</span></summary>
                <nav class="header-panel" aria-label="Competition navigation">
                    <strong>Event schedule</strong>
                    <a href="#upcoming">Upcoming</a><a href="#ongoing">Ongoing</a><a href="#completed">Completed</a>
                    <strong>Scores &amp; results</strong>
                    <a href="#sports">Sports</a><a href="#rankings">Rankings</a><a href="#points">Points</a><a href="#results">Results</a>
                </nav>
            </details>
        </div>
    </header>

    <main id="main-content" tabindex="-1">
        <section class="hero" id="about">
            @php
                $slideFiles = collect(\Illuminate\Support\Facades\File::files(public_path('landing-handoff/images/landing')))
                    ->filter(fn ($file) => in_array(strtolower($file->getExtension()), ['jpg', 'jpeg', 'png', 'webp', 'avif']))
                    ->sortBy(fn ($file) => strtolower($file->getFilename()))->values();
            @endphp
            <div class="hero-background" data-slideshow aria-hidden="true">
                @forelse($slideFiles as $file)
                    <img class="hero-background-slide @if($loop->first) is-active @endif" src="{{ asset('landing-handoff/images/landing/'.rawurlencode($file->getFilename())) }}" alt="">
                @empty
                    <img class="hero-background-slide is-active" src="{{ asset('landing-handoff/images/landing-placeholder.svg') }}" alt="">
                    <img class="hero-background-slide" src="{{ asset('landing-handoff/images/landing-placeholder-2.svg') }}" alt="">
                @endforelse
            </div>
            <div class="site-container hero-grid">
                <div class="hero-copy">
                    <h1 class="poster-title"><span class="poster-line"><span>Campus in</span></span> <span class="poster-line"><span>competition.</span></span></h1>
                </div>
                <div class="hero-actions"><a class="landing-button light" href="#results">View results <span aria-hidden="true">↘</span></a><a class="landing-button outline" href="#upcoming">Event schedule <span aria-hidden="true">↘</span></a></div>
            </div>
        </section>

        <section class="race-intro" aria-label="About the competition guide"><p>From the court to the stage, follow the people competing for <strong>Asian Development Foundation College.</strong></p><a href="#upcoming">Browse the programme ↓</a></section>
        <nav class="race-guide" aria-labelledby="guide-title"><div class="site-container"><h2 id="guide-title">The competition guide.</h2><div class="race-chapters">
            @foreach([['01','Event schedule','upcoming','cheerdance.jpg'],['02','Scoreboards','sports','playdemo.jpg'],['03','Participants','participants','pageant.jpg']] as [$number,$label,$target,$photo])
                <a href="#{{ $target }}"><img loading="lazy" src="{{ asset('landing-handoff/images/landing/'.$photo) }}" alt=""><span class="chapter-number">#{{ $number }}</span><strong>{{ $label }}</strong><span class="chapter-arrow" aria-hidden="true">↗</span></a>
            @endforeach
        </div></div></nav>

        <section class="public-section" aria-labelledby="public-heading">
            <div class="site-container">
                <div class="section-kicker"><span></span> ADFC / PUBLIC CALENDAR</div>
                <h2 id="public-heading">The event schedule.</h2>
                <p class="public-intro">Find what’s coming up, what’s underway, and what’s finished.</p>
                @php
                    // An empty collection alone cannot distinguish a failed query from a successful empty list.
                    $listingAvailable = ($eventsAvailable ?? false) === true || (isset($events) && $events->isNotEmpty());
                @endphp
                <div class="event-schedule" aria-label="Published event schedule">
                    @foreach(['Upcoming' => 'upcoming', 'Ongoing' => 'ongoing', 'Completed' => 'completed'] as $status => $anchor)
                        <section class="schedule-group" id="{{ $anchor }}" aria-labelledby="schedule-heading-{{ $anchor }}">
                            <div class="schedule-group-header"><div><span class="schedule-kicker">ADFC · EVENT SCHEDULE</span><h3 id="schedule-heading-{{ $anchor }}">{{ $status }} events</h3></div><span class="schedule-group-count">{{ $listingAvailable ? $events->where('status', $status)->count().' events' : 'Unavailable' }}</span></div>
                            @if(!$listingAvailable)
                                <p class="schedule-empty" role="status">Event information is currently unavailable. Please check back later.</p>
                            @else
                                <div class="schedule-list">@forelse($events->where('status', $status) as $event)
                                    <article class="schedule-item">
                                        <div class="schedule-date"><div>@if($event->event_date)@php $date = \Carbon\Carbon::parse($event->event_date); @endphp<time datetime="{{ $event->event_date }}"><span>{{ $date->format('M') }}</span><strong>{{ $date->format('d') }}</strong><small>{{ $date->format('Y') }}</small></time>@else<span class="schedule-date-tba">Date to be announced</span>@endif<div class="schedule-extra"><span>@if(!empty($event->start_time)){{ \Carbon\Carbon::parse($event->start_time)->format('g:i A') }}@if(!empty($event->end_time)) – {{ \Carbon\Carbon::parse($event->end_time)->format('g:i A') }}@endif @else Time to be announced @endif</span><span>{{ $event->venue ?? 'Venue to be announced' }}</span></div></div></div>
                                        <div class="schedule-banner"><div class="schedule-banner-copy"><span class="schedule-category">{{ $event->event_category ?: 'Event' }} <span aria-hidden="true">/</span> {{ $event->status }}</span><h4><a href="{{ route('public.events.show', $event->event_id) }}">{{ $event->event_name }}</a></h4><a class="schedule-link" href="{{ route('public.events.show', $event->event_id) }}">View event <span class="sr-only">{{ $event->event_name }}</span><span aria-hidden="true">↗</span></a></div><span class="schedule-art" aria-hidden="true">✦</span></div>
                                    </article>
                                @empty
                                    <div class="schedule-empty"><strong>No published {{ strtolower($status) }} events.</strong><p>Check back for updates.</p></div>
                                @endforelse</div>
                            @endif
                        </section>
                    @endforeach
                </div>
                <div class="public-grid">
                    <section class="public-card scoreboard-section" id="sports" aria-labelledby="sports-heading">
                        <span class="public-card-icon" aria-hidden="true">03</span><h3 id="sports-heading">Sports scoreboards</h3>
                        <p>Showing up to 100 recent matches. Refresh this page for updated scores.</p>
                        @if(!$matchesAvailable)
                            <div class="public-empty"><strong>Sports match information is currently unavailable.</strong><p>Please check back later.</p></div>
                        @elseif($matches->isEmpty())
                            <div class="public-empty"><strong>No sports matches are available for published events.</strong><p>Scores will appear here when available.</p></div>
                        @else
                            <div class="public-filter" data-filter-controls hidden><label for="sport-filter">Choose a sport</label><select id="sport-filter" data-filter-select><option value="">All sports</option>@foreach($matches->map(fn ($match) => $match->sport === 'other' && $match->sport_label ? $match->sport_label : ucfirst($match->sport))->unique()->sort() as $sport)<option value="{{ $sport }}">{{ $sport }}</option>@endforeach</select></div>
                            <div class="scoreboard-grid">
                                @foreach($matches as $match)
                                    <article class="scoreboard-card" data-sport="{{ $match->sport === 'other' && $match->sport_label ? $match->sport_label : ucfirst($match->sport) }}">
                                        <h4><a href="{{ route('public.events.show', $match->event_id) }}">{{ $match->event_name }}</a></h4>
                                        <p class="scoreboard-info">{{ $match->sport === 'other' && $match->sport_label ? $match->sport_label : ucfirst($match->sport) }} · {{ ucfirst($match->status) }}</p>
                                        <dl class="scoreboard-scores">
                                            <div><dt>{{ $match->team_a ?: (trim(($match->first_a ?? '').' '.($match->last_a ?? '')) ?: $match->code_a) }}</dt><dd>{{ $match->score_a ?? 'Not available' }}</dd></div>
                                            <div><dt>{{ $match->team_b ?: (trim(($match->first_b ?? '').' '.($match->last_b ?? '')) ?: $match->code_b) }}</dt><dd>{{ $match->score_b ?? 'Not available' }}</dd></div>
                                        </dl>
                                        <p class="scoreboard-period">Period: {{ $match->period ?? 'Not available' }}</p>
                                    </article>
                                @endforeach
                            </div>
                            <div class="public-empty" data-filter-empty hidden><strong>No matches found for this sport.</strong></div>
                        @endif
                    </section>
                    <section class="public-card" id="participants" aria-labelledby="participants-heading">
                        <span class="public-card-icon">COMMUNITY</span><h3 id="participants-heading">Meet the participants</h3>
                        @if($eventsAvailable && $events->isNotEmpty())
                            <form action="{{ route('public.participants.choose') }}" method="GET" class="public-filter participant-event-choice">
                                <label for="view-event-participants">Choose an event to see all its participants</label>
                                <select id="view-event-participants" name="event" required><option value="">Select an event</option>@foreach($events as $event)<option value="{{ $event->event_id }}">{{ $event->event_name }}</option>@endforeach</select>
                                <button type="submit">View participants</button>
                            </form>
                        @endif
                        <p>Below are up to 15 registered entries from published events. The filter applies only to this preview. Choose an event above or select View all participants to see complete lists. Photos appear only when approved for public display.</p>
                        <p><a class="participant-directory-link" href="{{ route('public.participants.index') }}">View all participants <span aria-hidden="true">→</span></a></p>
                        @if(!$participantsAvailable)
                            <div class="public-empty"><strong>Participant information is currently unavailable.</strong><p>Please check back later.</p></div>
                        @elseif($participants->isEmpty())
                            <div class="public-empty"><strong>No participants are available yet.</strong></div>
                        @else
                            <div class="public-filter" data-event-controls hidden><label for="participant-event-filter">Choose an event</label><select id="participant-event-filter" data-event-select><option value="">All events</option>@foreach($participants->unique('event_id') as $event)<option value="{{ $event->event_id }}">{{ $event->event_name }}</option>@endforeach</select></div>
                            <div class="participant-gallery">
                                @foreach($participants as $participant)
                                    <article class="public-participant participant-post" data-event="{{ $participant->event_id }}">
                                        <div class="participant-post-details"><h4>{{ $participant->first_name }} {{ $participant->last_name }}</h4><p>{{ $participant->event_name }} · Entry: {{ $participant->entry_code }}</p></div>
                                        <div class="participant-post-photo">
                                            @if($participant->is_public)
                                                <a href="{{ route('public.participant-photo', [$participant->event_id, $participant->participant_id]) }}" data-candidate-photo data-candidate-name="{{ $participant->first_name }} {{ $participant->last_name }}" aria-label="View larger photo of {{ $participant->first_name }} {{ $participant->last_name }}"><img src="{{ route('public.participant-photo', [$participant->event_id, $participant->participant_id]) }}" alt="Photo of {{ $participant->first_name }} {{ $participant->last_name }}" loading="lazy" data-directory-photo></a>
                                            @endif
                                            <span class="participant-photo-placeholder" @if($participant->is_public) hidden @endif>No photo</span>
                                        </div>
                                    </article>
                                @endforeach
                            </div>
                            <div class="public-empty" data-event-empty hidden><strong>No participants found for this event.</strong></div>
                        @endif
                    </section>
                    <section class="public-card" id="rankings" aria-labelledby="rankings-heading">
                        <span class="public-card-icon" aria-hidden="true">04</span><h3 id="rankings-heading">Final event rankings</h3>
                        <p>Showing up to 100 final results from published events, grouped by event and place. Open an event to see all its results. Places are for each event, not overall standings.</p>
                        @if(!$rankingsAvailable)
                            <div class="public-empty"><strong>Public rankings are currently unavailable.</strong><p>Please check back later.</p></div>
                        @elseif($rankings->isEmpty())
                            <div class="public-empty"><strong>No final results are available for published events.</strong><p>Published results will appear here.</p></div>
                        @else
                            <div class="scoreboard-grid">
                                @foreach($rankings as $ranking)
                                    <article class="scoreboard-card">
                                        <h4><a href="{{ route('public.events.show', $ranking->event_id) }}">{{ $ranking->event_name }}</a></h4>
                                        <p>{{ $ranking->team_name ?: (trim(($ranking->first_name ?? '').' '.($ranking->last_name ?? '')) ?: $ranking->entry_code) }}</p>
                                        <dl>
                                            <div><dt>Entry</dt><dd>{{ $ranking->entry_code }}</dd></div>
                                            <div><dt>Rank</dt><dd>{{ $ranking->rank_position ?? 'Not available' }}</dd></div>
                                            <div><dt>Total score</dt><dd>{{ $ranking->total_score ?? 'Not available' }}</dd></div>
                                        </dl>
                                    </article>
                                @endforeach
                            </div>
                        @endif
                    </section>
                    <section class="public-card" id="points" aria-labelledby="points-heading">
                        <span class="public-card-icon" aria-hidden="true">05</span><h3 id="points-heading">Recorded direct-team points</h3>
                        <p>These are some of the points awarded directly to teams in published events with final results. Points awarded to individuals and awards that do not match the team entry are not included. This is not an overall ranking or a complete points total. Showing up to 100 teams in name order.</p>
                        <p>Events with included awards counts distinct published events with recorded awards, not full participation.</p>
                        @if(!$pointsAvailable)
                            <div class="public-empty"><strong>Public points information is currently unavailable.</strong><p>Please check back later.</p></div>
                        @elseif($points->isEmpty())
                            <div class="public-empty"><strong>No points awarded directly to teams are available for published events with final results.</strong><p>Team points will appear here when available.</p></div>
                        @else
                            <div class="scoreboard-grid">
                                @foreach($points as $teamPoints)
                                    <article class="scoreboard-card">
                                        <h4>{{ $teamPoints->team_name }}</h4>
                                        <dl><div><dt>Recorded points</dt><dd>{{ $teamPoints->total_points }}</dd></div><div><dt>Events with included awards</dt><dd>{{ $teamPoints->award_events }}</dd></div></dl>
                                    </article>
                                @endforeach
                            </div>
                        @endif
                    </section>
                    <section class="public-card" id="results" aria-labelledby="results-heading"><span class="public-card-icon" aria-hidden="true">OFFICIAL INFORMATION</span><h3 id="results-heading">Results</h3><p class="section-description">Explore completed events shared with everyone. Final results may not be ready yet.</p>
                        @if(!$listingAvailable)
                            <div class="public-empty"><strong>Event information is currently unavailable.</strong><p>Please check back later.</p></div>
                        @else
                            <div class="event-list-grid">@forelse($events->where('status', 'Completed') as $event)
                                <article class="event-list-item"><span class="event-status">{{ $event->status }}</span><h4>{{ $event->event_name }}</h4><p>{{ $event->event_category }}</p><a class="event-link" href="{{ route('public.events.show', $event->event_id) }}#results-heading">View final results <span class="sr-only">for {{ $event->event_name }}</span> →</a></article>
                            @empty
                                <div class="public-empty"><strong>No published completed events.</strong><p>Results will appear when available.</p></div>
                            @endforelse</div>
                        @endif
                    </section>
                </div>
            </div>
        </section>

    </main>
    <dialog class="participant-photo-dialog" data-photo-dialog aria-labelledby="landing-participant-photo-title">
        <div class="participant-photo-dialog-header"><h2 id="landing-participant-photo-title" data-photo-title>Participant photo</h2><button type="button" data-photo-close aria-label="Close photo">×</button></div>
        <div class="participant-photo-dialog-body"><img data-photo-image alt=""><p data-photo-error hidden>Photo is unavailable.</p></div>
    </dialog>
    <script defer src="{{ asset('pageant-photo-modal.js') }}"></script>
    <script defer src="{{ asset('participant-directory.js') }}"></script>
    <button type="button" class="back-to-top" aria-label="Back to top" title="Back to top" hidden><svg aria-hidden="true" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20V4m-7 7 7-7 7 7"/></svg></button>
    <footer class="site-footer"><div class="site-container footer-wrap"><a class="site-brand footer-brand" href="{{ route('home') }}"><span class="logo-mark"><img src="{{ asset('landing-handoff/images/adfc-logo.jpg') }}" alt="" style="width:100%;height:100%;object-fit:contain;border-radius:inherit"></span><span><strong>ADFC</strong><small>EVENT TABULATION</small></span></a><p>© {{ date('Y') }} Asian Development Foundation College</p></div></footer>
    <script defer src="{{ asset('landing-handoff/landing-slideshow.js') }}"></script><script defer src="{{ asset('landing-handoff/landing-navigation.js') }}"></script><script defer src="{{ asset('landing-handoff/landing-filters.js') }}?v={{ filemtime(public_path('landing-handoff/landing-filters.js')) }}"></script><script defer src="{{ asset('landing-handoff/landing-reveal.js') }}"></script><script defer src="{{ asset('landing-handoff/landing-loading.js') }}"></script><script defer src="{{ asset('landing-handoff/cookie-notice.js') }}?v={{ filemtime(public_path('landing-handoff/cookie-notice.js')) }}"></script><script>document.addEventListener('DOMContentLoaded', function () { if (window.lucide) lucide.createIcons(); });</script>
</body>
</html>