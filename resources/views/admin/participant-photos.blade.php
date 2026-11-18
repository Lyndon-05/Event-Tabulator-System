<div id="participant-photos" tabindex="-1">
<x-card title="Participant photos" subtitle="Photos remain private unless approved for public events.">
    @if(!$photoStorageAvailable)
        <p>Photo management is not available yet. Please contact your system administrator.</p>
    @elseif($participants->isEmpty())
        <p>Save a participant first to add their photo.</p>
    @else
        <p class="form-hint">Choose a JPG, PNG, or WebP image up to 2 MB. Removing a photo does not remove the participant.</p>
        <div class="participant-photo-list">
            @foreach($participants as $p)
                @php $hasPhoto = in_array($p->participant_id, $photoParticipantIds); @endphp
                <article class="participant-photo-card" x-data="{ preview: null, busy: false, changePhoto(event) { if (this.preview) URL.revokeObjectURL(this.preview); const file = event.target.files[0]; this.preview = file && file.type.startsWith('image/') ? URL.createObjectURL(file) : null } }">
                    <div class="participant-photo-identity">
                        <div class="participant-photo-frame">
                            <img x-cloak x-show="preview" :src="preview" alt="Selected photo preview">
                            @if($hasPhoto)
                                <img x-show="!preview" src="{{ route('admin.participant-photo.show', $p->participant_id) }}" alt="Photo of {{ $p->first_name }} {{ $p->last_name }}" loading="lazy">
                            @else
                                <span x-show="!preview" aria-label="No photo">No photo</span>
                            @endif
                        </div>
                        <div><strong>{{ $p->first_name }} {{ $p->last_name }}</strong><p>{{ $p->program_section ?? 'No program or section listed' }}</p></div>
                    </div>
                    <form method="POST" action="{{ route('admin.participant-photo.store', $p->participant_id) }}" enctype="multipart/form-data" @submit="busy = true" data-confirm-message="{{ $hasPhoto ? 'Replace this participant photo? The replacement will need public approval again.' : 'Save this participant photo? It will remain private until approved for public events.' }}" class="participant-photo-form">
                        @csrf
                        <input type="hidden" name="_photo_participant" value="{{ $p->participant_id }}">
                        <label for="photo-{{ $p->participant_id }}">{{ $hasPhoto ? 'Replace photo' : 'Choose photo' }}</label>
                        <input class="participant-photo-input" id="photo-{{ $p->participant_id }}" name="photo" type="file" accept="image/jpeg,image/png,image/webp" required @change="changePhoto($event)" @if(old('_photo_participant') == $p->participant_id && $errors->has('photo')) aria-invalid="true" aria-describedby="photo-error-{{ $p->participant_id }}" @endif>
                        @if(old('_photo_participant') == $p->participant_id && $errors->has('photo'))
                            <p id="photo-error-{{ $p->participant_id }}" role="alert">{{ $errors->first('photo') }} Please choose the photo again.</p>
                        @endif
                        <button class="btn-primary" type="submit" :disabled="busy" x-text="busy ? 'Saving...' : 'Save photo'">Save photo</button>
                    </form>
                    @if($hasPhoto)
                        @if($photoVisibilityAvailable)
                            @php $photo = $participantPhotos->get($p->participant_id); @endphp
                            <form method="POST" action="{{ route('admin.participant-photo.visibility', $p->participant_id) }}" data-confirm-message="{{ $photo->is_public ? 'Make this photo private? It will no longer appear on public events.' : 'Allow this photo on public events? It may be visible to everyone when the participant is eligible.' }}">
                                @csrf
                                <input type="hidden" name="filename" value="{{ $photo->filename }}">
                                <input type="hidden" name="is_public" value="{{ $photo->is_public ? 0 : 1 }}">
                                <p>{{ $photo->is_public ? 'Approved for public events' : 'Private photo' }}</p>
                                <button type="submit" class="btn-secondary">{{ $photo->is_public ? 'Make photo private' : 'Allow photo on public events' }}</button>
                            </form>
                        @else
                            <p>Public photo approval is not available yet.</p>
                        @endif
                        <form method="POST" action="{{ route('admin.participant-photo.destroy', $p->participant_id) }}" data-confirm-message="Remove this participant photo? The participant will not be deleted.">
                            @csrf @method('DELETE')
                            <button type="submit" class="btn-secondary" :disabled="busy" aria-label="Remove photo of {{ $p->first_name }} {{ $p->last_name }}">Remove photo</button>
                        </form>
                    @endif
                </article>
            @endforeach
        </div>
    @endif
</x-card>
</div>