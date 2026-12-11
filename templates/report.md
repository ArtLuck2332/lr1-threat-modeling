# PyTM: HelpDesk

{tm.description}

## Потоки

| Потік | Джерело | Призначення | Протокол | Порт |
|---|---|---|---|---|
{dataflows:repeat:|{{item.name}}|{{item.source.name}}|{{item.sink.name}}|{{item.protocol}}|{{item.dstPort}}|
}

## Потенційні загрози

{findings:repeat:
### {{item:call:getThreatId}} — {{item:call:getFindingDescription}}

- Об'єкт: {{item:call:getFindingTarget}}
- Серйозність PyTM: {{item:call:getFindingSeverity}}
- Заходи: {{item:call:getFindingMitigations}}

}||
