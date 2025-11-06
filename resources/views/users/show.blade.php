@extends('layouts.app')

@section('title', 'User Details')

@section('content')
<h1>User: {{ $user->name }}</h1>

<ul class="list-group">
    <li class="list-group-item"><strong>Email:</strong> {{ $user->email }}</li>
    <li class="list-group-item"><strong>Role:</strong> {{ $user->role }}</li>
    <li class="list-group-item"><strong>Active:</strong> {{ $user->active ? 'Yes' : 'No' }}</li>
    <li class="list-group-item"><strong>Created:</strong> {{ $user->created_at }}</li>
</ul>

<a href="{{ route('users.index') }}" class="btn btn-link mt-3">Back to list</a>

@endsection