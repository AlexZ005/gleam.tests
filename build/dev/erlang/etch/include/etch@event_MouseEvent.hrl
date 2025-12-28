-record(mouse_event, {
    kind :: etch@event:mouse_event_kind(),
    column :: integer(),
    row :: integer(),
    modifiers :: etch@event:modifiers()
}).
