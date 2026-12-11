<x-layout title="Staff accounts" subtitle="Review event staff applications and create event-scoped accounts.">
    <link rel="stylesheet" href="{{ asset('staff-accounts.css') }}?v={{ filemtime(public_path('staff-accounts.css')) }}">
    <x-card title="Registration applications" subtitle="Applications do not grant access until approved.">
        <div data-staff-list>
        <div class="staff-account-list" id="application-list">
        @forelse($requests as $application)
            <article class="staff-account-row" data-staff-item>
                <div class="staff-account-identity"><span class="staff-account-avatar" aria-hidden="true"><i data-lucide="user-round"></i></span><div><strong>{{ $application->full_name }}</strong><p>{{ $application->requested_role }} <span aria-hidden="true">·</span> {{ $application->username }}</p></div></div>
                <div class="staff-account-actions"><span class="staff-account-status {{ $application->status === 'Pending' ? 'is-pending' : ($application->status === 'Approved' ? 'is-approved' : 'is-other') }}">{{ $application->status }}</span>
                @if($application->status === 'Pending')
                    <form class="staff-review-actions" method="POST" action="{{ route('staff.accounts.review', $application->id) }}" data-confirm-message="Review this staff account application?">@csrf
                        @if($application->requested_role !== 'Judge')<button class="btn-primary" type="submit" name="decision" value="approve" data-confirm-message="Approve this application and grant its event role?" data-confirm-label="Approve">Approve</button>@else<p>Judge accounts are no longer created. This application can be rejected.</p>@endif
                        <button class="btn-secondary" type="submit" name="decision" value="reject" data-confirm-message="Reject this staff account application?" data-confirm-label="Reject">Reject</button>
                    </form>
                @endif
                @if($application->status === 'Approved' && $managedUsers->contains('user_id', $application->user_id))
                    <details><summary class="btn-secondary">Edit account</summary>
                        <form class="staff-registration-form" method="POST" action="{{ route('staff.accounts.update', $application->user_id) }}">@csrf @method('PUT')
                            <label>Full name<input name="full_name" maxlength="150" required value="{{ $application->full_name }}"></label>
                            <label>Username<input name="username" maxlength="50" required value="{{ $application->username }}"></label>
                            <button class="btn-primary" type="submit">Save account</button>
                        </form>
                    </details>
                    @if(in_array($application->user_id, $eventStaffUserIds))<form method="POST" action="{{ route('staff.accounts.remove-access', $application->user_id) }}" data-confirm-message="Remove this user's event staff access? Their shared account and event history will remain.">@csrf @method('DELETE')<button class="btn-secondary" type="submit">Remove event access</button></form>@else<span class="staff-account-status is-other">Event access removed</span>@endif
                @endif
                </div>
            </article>
        @empty
            <p class="staff-list-empty">No applications yet.</p>
        @endforelse
        </div>
        <button type="button" class="staff-view-all" data-staff-toggle aria-controls="application-list" aria-expanded="false" hidden>View all</button>
        </div>
    </x-card>
    <x-card title="Password manager" subtitle="Reset passwords for accounts created through approved Event Tabulation applications.">
        <div class="staff-password-notice"><i data-lucide="shield-check" aria-hidden="true"></i><p><strong>Temporary passwords only.</strong> Share the password securely; the user must change it at sign-in. This changes their shared OneCampus password and may affect other systems. Existing OneCampus accounts assigned an event role cannot be managed here.</p></div>
        <div data-staff-list>
        <label class="staff-account-search" for="password-account-search"><span>Search accounts</span><input id="password-account-search" type="search" data-staff-search placeholder="Search by name or username" autocomplete="off" aria-controls="password-account-list"></label>
        <div class="staff-account-list staff-password-list" id="password-account-list">
        @forelse($managedUsers as $managedUser)
            <details class="staff-password-item" data-staff-item data-name="{{ $managedUser->full_name }}" data-username="{{ $managedUser->username }}"><summary><span class="staff-account-identity"><span class="staff-account-avatar" aria-hidden="true"><i data-lucide="user-round"></i></span><span><strong>{{ $managedUser->full_name }}</strong><span class="staff-account-username">{{ $managedUser->username }}</span></span></span><span class="staff-password-action">@if($managedUser->must_change_password)<span class="staff-account-status is-pending">Change required</span>@endif <span class="staff-password-action-label">Reset password</span><i data-lucide="chevron-down" aria-hidden="true"></i></span></summary>
                <form method="POST" action="{{ route('staff.accounts.password', $managedUser->user_id) }}" class="staff-registration-form" autocomplete="off" data-confirm-message="Reset this shared account password?">@csrf
                    <label>Your administrator password<input type="password" name="current_password" autocomplete="current-password" required></label>
                    <label>Temporary password<input type="password" name="password" minlength="8" maxlength="72" autocomplete="new-password" required></label>
                    <label>Confirm temporary password<input type="password" name="password_confirmation" minlength="8" maxlength="72" autocomplete="new-password" required></label>
                    <button type="submit" class="btn-secondary">Set temporary password</button>
                </form>
            </details>
        @empty<p class="staff-list-empty">No active application-created accounts are available.</p>@endforelse
        <p class="staff-list-empty" data-staff-no-results role="status" hidden>No accounts match your search.</p>
        </div>
        <button type="button" class="staff-view-all" data-staff-toggle aria-controls="password-account-list" aria-expanded="false" hidden>View all</button>
        </div>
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
    <script defer src="{{ asset('staff-person-search.js') }}?v={{ filemtime(public_path('staff-person-search.js')) }}"></script>
    <script defer src="{{ asset('staff-account-list.js') }}?v={{ filemtime(public_path('staff-account-list.js')) }}"></script>
</x-layout>
