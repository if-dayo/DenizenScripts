command_viewer_command:
    type: command
    name: cmdray
    description: 커맨드 블록 내용 보기를 켜고 끕니다.
    usage: /cmdray (on/off)
    script:
    - if <context.source_type> != player:
        - narrate "<red>플레이어만 사용할 수 있는 명령어입니다."
        - stop
    - if !<player.is_op>:
        - narrate "<red>OP만 사용할 수 있는 명령어입니다."
        - stop
    - if <context.args.is_empty>:
        - if <player.has_flag[command_viewer]>:
            - define mode off
        - else:
            - define mode on
    - else:
        - define mode <context.args.first>
    - choose <[mode]>:
        - case on:
            - flag <player> command_viewer
            - narrate "<green>커맨드 블록 보기를 켰습니다."
        - case off:
            - flag <player> command_viewer:!
            - narrate "<red>커맨드 블록 보기를 껐습니다."
        - default:
            - narrate "<red>사용법: /cmdray (on/off)"

command_viewer_world:
    type: world
    debug: false
    events:
        on tick every:2:
        - definemap colors:
            command_block: <gold>
            chain_command_block: <aqua>
            repeating_command_block: <green>
        - foreach <server.online_players_flagged[command_viewer].filter[is_op]> as:target:
            - define block <[target].cursor_on[5].if_null[null]>
            - if <[block]> == null:
                - foreach next
            - define type <[block].material.name>
            - if <[colors].contains[<[type]>]>:
                - actionbar <[colors].get[<[type]>]><[block].command_block> targets:<[target]>
