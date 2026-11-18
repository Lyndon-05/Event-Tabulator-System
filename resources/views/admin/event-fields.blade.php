@php
    $restoreForm = old('_form_action') === (isset($item) ? route('admin.update', ['events', $item->event_id]) : route('admin.store', 'events'));
    $today = now('Asia/Manila');
    $year = $today->year;
    $originalDate = $item->event_date ?? '';
    $dateValue = $restoreForm ? old('event_date', '') : (isset($item) ? $originalDate : $today->toDateString());
    $minimumDate = $today->toDateString();
    $maximumDate = sprintf('%04d-12-31', $year + 1);
@endphp
<div class="form-grid">
    <label>Event name <span class="required-label">(required)</span><input name="event_name" required maxlength="150" value="{{ $restoreForm ? old('event_name', '') : ($item->event_name ?? '') }}"></label>
    <label>Category <span class="required-label">(required)</span><input name="event_category" required maxlength="100" value="{{ $restoreForm ? old('event_category', '') : ($item->event_category ?? '') }}"></label>
    <label x-data="{ original: @js($originalDate), value: @js($dateValue), min: @js($minimumDate), max: @js($maximumDate) }">Date
        <input name="event_date" type="date" value="{{ $dateValue }}" min="{{ $originalDate && $originalDate < $minimumDate ? $originalDate : $minimumDate }}" max="{{ $originalDate && $originalDate > $maximumDate ? $originalDate : $maximumDate }}" x-model="value" :min="value === original && original && original < min ? original : min" :max="value === original && original && original > max ? original : max" aria-describedby="event-date-help-{{ isset($item) ? $item->event_id : 'new' }}">
        <span class="form-hint" id="event-date-help-{{ isset($item) ? $item->event_id : 'new' }}">Choose today or a later date, up to December 31, {{ $year + 1 }}.@if($originalDate && ($originalDate < $minimumDate || $originalDate > $maximumDate)) The existing date can remain unchanged. @endif</span>
    </label>
    <label>Status <span class="required-label">(required)</span><select name="status">@foreach(['Upcoming','Ongoing','Completed'] as $status)<option @selected(($restoreForm ? old('status', 'Upcoming') : ($item->status ?? 'Upcoming')) === $status)>{{ $status }}</option>@endforeach</select></label>
    <label>Description<input name="description" value="{{ $restoreForm ? old('description', '') : ($item->description ?? '') }}"></label>
</div>