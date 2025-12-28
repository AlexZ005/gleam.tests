-record(key_event, {
    code :: etch@event:key_code(),
    modifiers :: etch@event:modifiers(),
    kind :: etch@event:key_event_kind(),
    state :: etch@event:key_event_state(),
    text :: binary()
}).
