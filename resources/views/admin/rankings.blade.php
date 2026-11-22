<x-layout title="Sports Rankings" subtitle="Review sports results for individual and team entries." :rankings-styles="true">
    <div class="rankings-actions">
    <details class="rankings-disclosure"><summary><span class="rankings-icon"><i data-lucide="settings-2" aria-hidden="true"></i></span><span class="rankings-action-copy"><strong>Set up or review event results</strong><small>Review matches and confirm results and points.</small></span><i class="rankings-chevron" data-lucide="chevron-down" aria-hidden="true"></i></summary><div class="rankings-disclosure-content"><x-card title="Set up results" subtitle="Choose an event to review its matches and confirm results and points.">@forelse($sportsEvents as $sportEvent)<p><a class="btn-secondary" href="{{ route('admin.sports-results.show',$sportEvent->event_id) }}">{{ $sportEvent->event_name }} — set up and review</a></p>@empty<p>No sports events available.</p>@endforelse</x-card></div></details>
    <details class="rankings-disclosure"><summary><span class="rankings-icon"><i data-lucide="clipboard-pen" aria-hidden="true"></i></span><span class="rankings-action-copy"><strong>Enter results manually</strong><small>For events without automatic setup.</small></span><i class="rankings-chevron" data-lucide="chevron-down" aria-hidden="true"></i></summary><div class="rankings-disclosure-content">
    <x-card title="Record a provisional result" subtitle="Enter the score and placement determined by event officials.">
        <form method="POST" action="{{ route('admin.results.store') }}" data-confirm-message="Record this provisional result? Verify the entry, score and placement.">@csrf
            <div class="form-grid"><label>Registered entry<select name="entry_id" required><option value="">Choose an entry</option>@foreach($entries as $entry)<option value="{{ $entry->entry_id }}" @selected(old('entry_id') == $entry->entry_id)>{{ $entry->event_name }} — {{ $entry->entry_code }}</option>@endforeach</select></label><label>Total score<input type="number" name="total_score" min="0" max="999999.9999" step="0.0001" value="{{ old('total_score') }}" required></label><label>Placement<input type="number" name="rank_position" min="1" max="4294967295" step="1" value="{{ old('rank_position') }}" required></label></div>
            <div class="form-actions"><button class="btn-primary" type="submit" @disabled($entries->isEmpty())>Record result</button></div>
        </form>
        @if($entries->isEmpty())<p>No registered entries without a result are available.</p>@endif
    </x-card>
    <x-card title="Finalize results and award points" subtitle="After finalizing a result, manually enter the approved points for its finishing place. Check the Points page for the rule; the system does not apply or check it automatically.">
        @forelse($results as $result)<article class="record-card"><strong>{{ $result->event_name }} — {{ $result->entry_code }}</strong><p>Place {{ $result->rank_position ?? 'Not ranked' }} · Score {{ $result->total_score }} · {{ $result->result_status }}</p>
            @if(in_array($result->event_id,$automaticEventIds))<p>Managed by the automatic sports results workflow.</p>@elseif($result->result_status === 'Provisional')<form method="POST" action="{{ route('admin.results.finalize', $result->result_id) }}" data-confirm-message="Finalize this result? It cannot be edited here and may become public if the event is published.">@csrf<button class="btn-primary" type="submit">Finalize result</button></form>
            @elseif(!$result->point_award_id)<form method="POST" action="{{ route('admin.results.award', $result->result_id) }}" data-confirm-message="Award these points? They cannot be edited here and may be public if the event is published.">@csrf<label>Points to award<input type="number" name="points_awarded" min="0" max="999999.99" step="0.01" required></label><div class="form-actions"><button class="btn-primary" type="submit">Award points</button></div></form>
            @else<p>Points already awarded.</p>@endif
        </article>@empty<p>No results available to finalize or award.</p>@endforelse
    </x-card>
    </div></details>
    </div>
    <x-card class="rankings-card" title="Team and participant rankings" subtitle="Each event shows the people or teams who took part. Equal places mean a tie.">
        @forelse($results->groupBy('event_id') as $eventResults)
            <section class="rankings-event" aria-label="{{ $eventResults->first()->event_name }} rankings">
                <div class="rankings-event-heading"><h3>{{ $eventResults->first()->event_name }}</h3><span>{{ $eventResults->count() }} {{ $eventResults->count() === 1 ? 'entry' : 'entries' }}</span></div>
                <div class="mobile-records">
                    @foreach($eventResults as $result)
                        <article class="record-card"><div class="record-card-heading"><div><strong>{{ $result->team_name ?? trim(($result->first_name ?? '').' '.($result->last_name ?? '')) }}</strong><p>{{ $result->entry_code }} · {{ $result->team_name !== null ? 'Team' : 'Individual' }}</p></div><x-badge :status="$result->result_status" /></div><dl><div><dt>Place</dt><dd>{{ $result->rank_position ?? 'Not ranked' }}</dd></div><div><dt>{{ in_array($result->event_id, $confirmedEventIds) ? 'Match wins' : 'Recorded score' }}</dt><dd>{{ $result->total_score }}</dd></div><div><dt>Points awarded</dt><dd>{{ $result->points_awarded ?? 'Not awarded' }}</dd></div></dl></article>
                    @endforeach
                </div>
                <div class="table-wrap desktop-records"><table><thead><tr><th>PLACE</th><th>TEAM OR PARTICIPANT</th><th>TYPE</th><th>{{ in_array($eventResults->first()->event_id, $confirmedEventIds) ? 'MATCH WINS' : 'RECORDED SCORE' }}</th><th>POINTS AWARDED</th><th>STATUS</th></tr></thead><tbody>
                    @foreach($eventResults as $result)<tr><td>{{ $result->rank_position ?? 'Not ranked' }}</td><td><strong>{{ $result->team_name ?? trim(($result->first_name ?? '').' '.($result->last_name ?? '')) }}</strong><small>{{ $result->entry_code }}</small></td><td>{{ $result->team_name !== null ? 'Team' : 'Individual' }}</td><td>{{ $result->total_score }}</td><td>{{ $result->points_awarded ?? 'Not awarded' }}</td><td><x-badge :status="$result->result_status" /></td></tr>@endforeach
                </tbody></table></div>
            </section>
        @empty
            <div class="workspace-empty"><i data-lucide="trophy" aria-hidden="true"></i><strong>No results yet</strong><p>Teams and participants will appear here when results are recorded.</p></div>
        @endforelse
    </x-card>
</x-layout>