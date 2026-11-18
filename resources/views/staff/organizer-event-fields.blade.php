@php $restore = old('_organizer_form') === $formKey; @endphp
<div class="form-grid">
<label>Event name<input name="event_name" required maxlength="150" value="{{ $restore ? old('event_name') : ($item->event_name ?? '') }}"></label>
<label>Category<input name="event_category" required maxlength="100" value="{{ $restore ? old('event_category') : ($item->event_category ?? '') }}"></label>
<label>Date<input name="event_date" type="date" value="{{ $restore ? old('event_date') : ($item->event_date ?? '') }}"><span>New dates must be today or later, through the end of next year. Existing dates can remain unchanged.</span></label>
<label>Status<select name="status">@foreach(['Upcoming','Ongoing','Completed'] as $status)<option @selected(($restore ? old('status') : ($item->status ?? 'Upcoming')) === $status)>{{ $status }}</option>@endforeach</select></label>
<label>Description<input name="description" value="{{ $restore ? old('description') : ($item->description ?? '') }}"></label>
</div>
