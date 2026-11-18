<x-layout title="Staff accounts" subtitle="Review event staff applications and create event-scoped accounts.">
    <link rel="stylesheet" href="{{ asset('staff-accounts.css') }}?v={{ filemtime(public_path('staff-accounts.css')) }}">
    <x-card title="Registration applications" subtitle="Applications do not grant access until approved.">
        @forelse($requests as $application)
            <article class="workspace-empty" style="text-align:left;margin-bottom:12px">
                <strong>{{ $application->full_name }} · {{ $application->requested_role }}</strong>
                <p>Username: {{ $application->username }} · Status: {{ $application->status }}</p>
                @if($application->status === 'Pending')
                    <form method="POST" action="{{ route('staff.accounts.review', $application->id) }}" data-confirm-message="Review this staff account application?">@csrf
                        <button class="btn-primary" type="submit" name="decision" value="approve" data-confirm-message="Approve this application and grant its event role?" data-confirm-label="Approve">Approve</button>
                        <button class="btn-secondary" type="submit" name="decision" value="reject" data-confirm-message="Reject this staff account application?" data-confirm-label="Reject">Reject</button>
                    </form>
                @endif
            </article>
        @empty
            <p>No applications yet.</p>
        @endforelse
    </x-card>
    <x-card title="Assign an existing employee or student" subtitle="Organizers must be active employees. Tabulators may be active employees or students.">
        <p>Only people with active linked OneCampus user accounts are listed. Their existing username and password remain unchanged.</p>
        <form method="POST" action="{{ route('staff.accounts.assign') }}" class="staff-registration-form" data-person-picker data-confirm-message="Grant this person the selected event role?">@csrf
            <label>Role<select name="role" required><option value="Event Organizer" @selected(old('role') === 'Event Organizer')>Event Organizer</option><option value="Tabulator" @selected(old('role') === 'Tabulator')>Tabulator</option></select></label>
            <div data-person-enhanced hidden><label for="person-search"><span data-person-label>{{ old('role') === 'Tabulator' ? 'Employee or student' : 'Employee' }}</span><input id="person-search" type="text" data-person-search list="person-options" placeholder="Type a name, number, or username" autocomplete="off" aria-describedby="person-search-help"></label><datalist id="person-options"></datalist><input type="hidden" name="user_id" data-person-id disabled><p id="person-search-help" class="staff-form-help" aria-live="polite">Select a person from the suggestions.</p></div>
            <label data-person-fallback><span data-person-label>{{ old('role') === 'Tabulator' ? 'Employee or student' : 'Employee' }}</span><select name="user_id" required><option value="">Choose a person</option>@foreach($employees as $person)<option value="{{ $person->user_id }}" data-kind="employee" @selected(old('user_id') == $person->user_id && in_array(old('role'), ['Event Organizer', 'Tabulator']))>{{ $person->full_name }} — {{ $person->employee_code }}{{ $person->username ? ' · '.$person->username : '' }} (Employee #{{ $person->user_id }})</option>@endforeach @foreach($students as $person)<option value="{{ $person->user_id }}" data-kind="student" @selected(old('user_id') == $person->user_id && old('role') === 'Tabulator')>{{ $person->first_name }} {{ $person->last_name }} — {{ $person->student_number ?? 'No student number' }}{{ $person->username ? ' · '.$person->username : '' }} (Student #{{ $person->user_id }})</option>@endforeach</select></label>
            <noscript><p>JavaScript is unavailable. Choose a person from the list; the server will check role eligibility.</p></noscript>
            <button type="submit" class="btn-primary">Assign event role</button>
        </form>
    </x-card>
    <x-card title="Create a judge account" subtitle="New judge accounts must change their temporary password at first sign-in.">
        <form method="POST" action="{{ route('staff.accounts.create') }}" class="staff-registration-form" data-confirm-message="Create this event staff account?">@csrf
            <label>Full name<input name="full_name" value="{{ old('full_name') }}" required maxlength="150"></label>
            <label>Username<input name="username" value="{{ old('username') }}" required maxlength="50" autocomplete="off"></label>
            <input type="hidden" name="role" value="Judge">
            <label>Temporary password<input type="password" name="password" required minlength="8" maxlength="72" autocomplete="new-password"></label>
            <label>Confirm temporary password<input type="password" name="password_confirmation" required minlength="8" maxlength="72" autocomplete="new-password"></label>
            <button type="submit" class="btn-primary">Create account</button>
        </form>
    </x-card>
    <script defer src="{{ asset('staff-person-search.js') }}?v={{ filemtime(public_path('staff-person-search.js')) }}"></script>
</x-layout>
