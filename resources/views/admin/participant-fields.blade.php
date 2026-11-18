@php $restoreForm = old('_form_action') === (isset($item) ? route('admin.update', ['participants', $item->participant_id]) : route('admin.store', 'participants')); @endphp
<div class="form-grid">
    @if(!isset($item))
        <label>Enrolled student <span class="required-label">(required)</span>
            <select name="student_id" required>
                <option value="">Select a student</option>
                @foreach($eligibleStudents as $student)
                    <option value="{{ $student->student_id }}" @selected($restoreForm && old('student_id') == $student->student_id)>{{ $student->last_name }}, {{ $student->first_name }} — {{ $student->student_number ?? ('Student #'.$student->student_id) }}</option>
                @endforeach
            </select>
        </label>
        @if($eligibleStudents->isEmpty())<p>No eligible students are available. Students must have a confirmed enrollment and not already be participants.</p>@endif
        <p>Only students with a confirmed enrollment in any academic period are listed. Their name and student number are copied from the student record.</p>
    @else
        <p><strong>{{ $item->first_name }} {{ $item->last_name }}</strong><br>Student reference: {{ $item->student_reference ?? 'Not linked' }}</p>
        @if(!$item->student_id)<p>This existing participant is not linked to a student. Contact an administrator to review the record.</p>@endif
        <p>Student identity details cannot be changed here.</p>
    @endif
    <label>Type <span class="required-label">(required)</span><select name="participant_type" required>@foreach(['Individual','Team Member'] as $type)<option @selected(($restoreForm ? old('participant_type', 'Individual') : ($item->participant_type ?? 'Individual')) === $type)>{{ $type }}</option>@endforeach</select></label>
    <label>Status <span class="required-label">(required)</span><select name="status" required>@foreach(['Active','Inactive'] as $status)<option @selected(($restoreForm ? old('status', 'Active') : ($item->status ?? 'Active')) === $status)>{{ $status }}</option>@endforeach</select></label>
</div>
@if(!isset($item))
    <div class="form-grid participant-add-photo" x-data="{ preview: null, selectPhoto(event) { if (this.preview) URL.revokeObjectURL(this.preview); const file = event.target.files[0]; this.preview = file && file.type.startsWith('image/') ? URL.createObjectURL(file) : null } }" @reset.window="if ($event.target.contains($el)) { if (preview) URL.revokeObjectURL(preview); preview = null }">
        <label>Participant photo (optional)
            <input class="participant-photo-input" type="file" name="photo" accept="image/jpeg,image/png,image/webp" @change="selectPhoto($event)" aria-describedby="add-photo-help">
            <span id="add-photo-help" class="form-hint">Choose a JPG, PNG, or WebP image up to 2 MB. The photo stays private until approved for public events.@if($restoreForm && $errors->any()) Please choose the photo again if you had selected one. @endif</span>
        </label>
        <img x-cloak x-show="preview" :src="preview" alt="Selected participant photo preview" class="participant-add-photo-preview">
    </div>
@endif