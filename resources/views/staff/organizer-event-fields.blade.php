@php $restore = old('_organizer_form') === $formKey; @endphp
<div class="form-grid">
<label>Event name<input name="event_name" required maxlength="150" list="organizer-pageant-names-{{ $formKey }}" value="{{ $restore ? old('event_name') : ($item->event_name ?? '') }}"><datalist id="organizer-pageant-names-{{ $formKey }}"><option value="Miss Sports"><option value="Mr. &amp; Ms. ADFC"><option value="Queen of Asian"></datalist><span>For a pageant, select or enter its name and set the category to Pageant.</span></label>
<label>Category<input name="event_category" required maxlength="100" value="{{ $restore ? old('event_category') : ($item->event_category ?? '') }}"></label>
<label>Date<input name="event_date" type="date" value="{{ $restore ? old('event_date') : ($item->event_date ?? '') }}"><span>New dates must be today or later, through the end of next year. Existing dates can remain unchanged.</span></label>
<label>Venue<input name="venue" maxlength="255" value="{{ $restore ? old('venue') : ($item->venue ?? '') }}"></label>
<label>Start time<input name="start_time" type="time" value="{{ $restore ? old('start_time') : substr($item->start_time ?? '', 0, 5) }}"></label>
<label>End time<input name="end_time" type="time" value="{{ $restore ? old('end_time') : substr($item->end_time ?? '', 0, 5) }}"><span>Optional; must be later than the start time on the same day.</span></label>
<label>Status<select name="status">@foreach(['Upcoming','Ongoing','Completed'] as $status)<option @selected(($restore ? old('status') : ($item->status ?? 'Upcoming')) === $status)>{{ $status }}</option>@endforeach</select></label>
<label>Description<input name="description" value="{{ $restore ? old('description') : ($item->description ?? '') }}"></label>
</div>
