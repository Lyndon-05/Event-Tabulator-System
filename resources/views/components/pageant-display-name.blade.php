@props(['division' => null, 'value' => ''])
@php
    $departments = ['Hospitality Management', 'Computer Studies', 'Tourism Management', 'Engineering', 'AB', 'Criminology', 'Basic Education', 'Accountancy'];
    $options = in_array($division, ['Mr', 'Ms'], true) ? array_map(fn ($department) => $division.'. '.$department, $departments) : [];
@endphp
<select name="display_name" required>
    <option value="">{{ $division ? 'Select display name' : 'Assign a division first' }}</option>
    @if($value && !in_array($value, $options, true))<option value="{{ $value }}" selected>{{ $value }} (current)</option>@endif
    @foreach($options as $option)<option value="{{ $option }}" @selected($value === $option)>{{ $option }}</option>@endforeach
</select>