<nav aria-label="Tabulator assignment categories" class="workspace-actions-buttons">
    @foreach(['pageant' => 'Pageant', 'sports' => 'Sports', 'other' => 'Other events'] as $key => $label)
        <a class="{{ $section === $key ? 'btn-primary' : 'btn-secondary' }}" href="{{ route('assignments.index', ['section' => $key]) }}" @if($section === $key) aria-current="page" @endif>{{ $label }}</a>
    @endforeach
</nav>