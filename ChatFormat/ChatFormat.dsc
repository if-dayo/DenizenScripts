chat_format:
    type: format
    debug: false
    format: <aqua><player.name><gray>: <white><[text]>

chat_format_handler:
    type: world
    debug: false
    events:
        on player chats:
        - determine format:chat_format
