no-links =
    .text = Ingen lenkjer
    .tts = Ingen lenkjer
    .morse = INGEN LENKJER

incoming-text =
    .text = { $source } seier: { $body }
    .tts = { $kind ->
        [node] Node { $source } seier: { $body }
       *[callsign] { $source } seier: { $body }
        }
    .morse = { $source } SEIER { $body }

peer-connected-local =
    .text = { $peer } kopla til
    .tts = { $peer } kopla til
    .morse = { $peer } KOPLA TIL

peer-disconnected-local =
    .text = { $peer } kopla frå
    .tts = { $peer } kopla frå
    .morse = { $peer } KOPLA FRAA

link-status =
    .text = { $count ->
        [1] LENKJE { $peer } { $mode ->
            [transceive] SEND MOTTA
            [monitor] LYTT
           *[local] LOKAL
        }
       *[other] { $count } LENKJER { $peer } { $mode ->
            [transceive] SEND MOTTA
            [monitor] LYTT
           *[local] LOKAL
        }
    }
    .tts = { $count ->
        [1] Lenkje til { $peer }, { $mode ->
            [transceive] sending og mottak
            [monitor] berre lytting
           *[local] lokal
        }
       *[other] { $count } lenkjer. { $peer }, { $mode ->
            [transceive] sending og mottak
            [monitor] berre lytting
           *[local] lokal
        }
    }
    .morse = { $count ->
        [1] LENKJE { $peer } { $mode ->
            [transceive] SEND MOTTA
            [monitor] LYTT
           *[local] LOKAL
        }
       *[other] { $count } LENKJER { $peer } { $mode ->
            [transceive] SEND MOTTA
            [monitor] LYTT
           *[local] LOKAL
        }
    }

last-keyed-none =
    .text = Ingen stasjon har sendt enno
    .tts = Ingen stasjon har sendt enno
    .morse = INGA SENDING

last-keyed =
    .text = Node { $peer } sende sist
    .tts = Node { $peer } sende sist
    .morse = SISTE TX { $peer }

peer-connected-third-party =
    .text = { $first } KOPLA TIL { $second }
    .tts = { $first } kopla til { $second }
    .morse = { $first } KOPLA TIL { $second }

peer-disconnected-third-party =
    .text = { $first } KOPLA FRAA { $second }
    .tts = { $first } kopla frå { $second }
    .morse = { $first } KOPLA FRAA { $second }

day-of-week =
    .text = { $day ->
        [sunday] Sundag
        [monday] Måndag
        [tuesday] Tysdag
        [wednesday] Onsdag
        [thursday] Torsdag
        [friday] Fredag
        *[saturday] Laurdag
    }
    .tts = { $day ->
        [sunday] Sundag
        [monday] Måndag
        [tuesday] Tysdag
        [wednesday] Onsdag
        [thursday] Torsdag
        [friday] Fredag
        *[saturday] Laurdag
    }
    .morse = { $day ->
        [sunday] SUNDAG
        [monday] MAANDAG
        [tuesday] TYSDAG
        [wednesday] ONSDAG
        [thursday] TORSDAG
        [friday] FREDAG
        *[saturday] LAURDAG
    }

greeting-morning =
    .text = God morgon
    .tts = God morgon
    .morse = GOD MORGON

greeting-afternoon =
    .text = God ettermiddag
    .tts = God ettermiddag
    .morse = GOD ETTERMIDDAG

greeting-evening =
    .text = God kveld
    .tts = God kveld
    .morse = GOD KVELD

time-announcement =
    .text = { $greeting_text }. Klokka er { $time }.
    .tts = { $greeting_tts }. Klokka er { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour ->
        [tolv] { $period ->
            [am] { $exact_hour ->
                [yes] midnatt
               *[no] tolv
                }
           *[pm] tolv
            }
       *[other] { $hour }
    }{ $join }{ $exact_hour ->
        [yes] presis
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }og{ $join }{ $second_number ->
                [0] null sekund
                [1] eitt sekund
                [2] to sekund
                [3] tre sekund
                [4] fire sekund
                [5] fem sekund
                [6] seks sekund
                [7] sju sekund
                [8] åtte sekund
                [9] ni sekund
               *[other] { $second }{ $join }sekund
            }
           *[no] { "" }
        }
    }{ $join }{ $period ->
        [am] { $hour ->
            [tolv] { $exact_hour ->
                [yes] { "" }
               *[no] om natta
                }
            [eitt] om natta
            [to] om natta
            [tre] om natta
            [fire] om natta
            [fem] om natta
           *[other] om morgonen
            }
       *[pm] { $hour ->
            [tolv] på dagen
            [eitt] om ettermiddagen
            [to] om ettermiddagen
            [tre] om ettermiddagen
            [fire] om ettermiddagen
            [fem] om ettermiddagen
           *[other] om kvelden
            }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour ->
        [null] { $exact_hour ->
            [yes] midnatt
           *[no] null
            }
       *[other] { $hour }
    }{ $join }{ $exact_hour ->
        [yes] presis
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }og{ $join }{ $second }{ $join }{ $second_number ->
                [1] sekund
               *[other] sekund
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = null{ $join }{ $number ->
        [0] null
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] null
        [1] eitt
        [2] to
        [3] tre
        [4] fire
        [5] fem
        [6] seks
        [7] sju
        [8] åtte
        [9] ni
        [10] ti
        [11] elleve
        [12] tolv
        [13] tretten
        [14] fjorten
        [15] femten
        [16] seksten
        [17] sytten
        [18] atten
        [19] nitten
        [20] tjue
        [21] tjueein
        [22] tjueto
        [23] tjuetre
        [24] tjuefire
        [25] tjuefem
        [26] tjueseks
        [27] tjuesju
        [28] tjueåtte
        [29] tjueni
        [30] tretti
        [31] trettiein
        [32] trettito
        [33] trettitre
        [34] trettifire
        [35] trettifem
        [36] trettiseks
        [37] trettisju
        [38] trettiåtte
        [39] trettini
        [40] førti
        [41] førtiein
        [42] førtito
        [43] førtitre
        [44] førtifire
        [45] førtifem
        [46] førtiseks
        [47] førtisju
        [48] førtiåtte
        [49] førtini
        [50] femti
        [51] femtiein
        [52] femtito
        [53] femtitre
        [54] femtifire
        [55] femtifem
        [56] femtiseks
        [57] femtisju
        [58] femtiåtte
        [59] femtini
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = Node, { $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Klokka er { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatur: { $temperature }
    .tts = Temperaturen er { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } utilgjengeleg
    .tts = { $label } er utilgjengeleg.
    .morse = { $label } IKKJE TILG

site-query-unavailable =
    .text = Førespurd måling er utilgjengeleg
    .tts = Den førespurde målinga er utilgjengeleg.
    .morse = MAALING IKKJE TILG

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } aktiv
    .tts = { $label } er aktiv.
    .morse = { $label } AKTIV

site-input-inactive =
    .text = { $label } inaktiv
    .tts = { $label } er inaktiv.
    .morse = { $label } INAKTIV

site-unit-volts =
    .text = volt
    .tts = volt
    .morse = V

site-unit-amps =
    .text = ampere
    .tts = ampere
    .morse = A

site-unit-celsius =
    .text = grader celsius
    .tts = grader celsius
    .morse = C

site-unit-watts =
    .text = watt
    .tts = watt
    .morse = W

site-unit-joules =
    .text = joule
    .tts = joule
    .morse = J

site-unit-rpm =
    .text = omdr./min.
    .tts = omdreiingar i minutt
    .morse = omdr./min.

site-unit-percent =
    .text = prosent
    .tts = prosent
    .morse = PROSENT

loop-rejected =
    .text = Lenkje til node { $node } avvist: ville danne en sløyfe
    .tts = Tilkopling til { $node } avvist for å unngå en lenkjesløyfe.
    .morse = LENKJE TIL { $node } AVVIST SLOEYFE

remote-command-unsupported =
    .text = Node { $node } støttar ikkje fjernkommandoar
    .tts = { $node } støttar ikkje fjernkommandoar.
    .morse = NODE { $node } STOETTAR IKKJE FJERNKOMMANDOAR

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] node { $node } { $callsign }
       *[node] node { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] node { $node } { $callsign }
       *[node] node { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NODE { $node } { $callsign }
       *[node] NODE { $node }
    }

priority-group-selected =
    .text = { $group }: node { $peer } kopla til
    .tts = { $group }. { $peer } kopla til.
    .morse = { $group } NODE { $peer } KOPLA TIL

priority-group-unavailable =
    .text = { $group } er utilgjengeleg.
    .tts = { $group } er utilgjengeleg.
    .morse = { $group } IKKJE TILG

scheduled-link-change =
    .text = { $direction ->
        [connect] Koplar til { $target } om { $time_remaining }
       *[disconnect] Koplar frå { $target } om { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] LENKJE TIL { $target } OM { $time_remaining }
       *[disconnect] FRA { $target } OM { $time_remaining }
        }

repeater-timed-out =
    .text = Sendetida til repeateren gjekk ut etter { $duration }.
    .tts = Sendetida til repeateren gjekk ut etter { $duration }.
    .morse = SENDETID UTLOEPT ETTER { $duration }

repeater-timeout-cleared =
    .text = Repeateren kan sende att.
    .tts = Repeateren kan sende att.
    .morse = SENDING OK ATT

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } måned
           *[other] { $count } måneder
            }
        [week] { $count ->
            [one] { $count } uke
           *[other] { $count } uker
            }
        [day] { $count ->
            [one] { $count } dag
           *[other] { $count } dager
            }
        [hour] { $count ->
            [one] { $count } time
           *[other] { $count } timar
            }
        [minute] { $count ->
            [one] { $count } minutt
           *[other] { $count } minutt
            }
       *[second] { $count ->
            [one] { $count } sekund
           *[other] { $count } sekund
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } og { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Toppnivå { $peak_dbfs } dBFS. Effektivnivå { $rms_dbfs } dBFS.
    .tts = Toppnivå { $peak_dbfs } dBFS. Effektivnivå { $rms_dbfs } dBFS.
    .morse = TOPP { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = ingen siffer
    .tts = ingen siffer
    .morse = INGEN SIFFER
pad-test-overflow =
    .text = for mange siffer
    .tts = for mange siffer
    .morse = FOR MANGE SIFFER
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] stjerne
        [pound] firkant
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] STJERNE
        [pound] FIRKANT
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Fjernkommandoen vart utført.
    .morse = FJERN OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] Fjernradioen er oppteken. Prøv igjen.
        [stopped] Fjernradioen er utilgjengeleg.
        [stale_source] Fjernkommandoen vart avbroten.
       *[rejected] Fjernkommandoen mislukkast. Feil { $code }.
        }
    .morse = FJERN { $reason ->
        [busy] OPPTEKEN
        [stopped] STOPP
        [stale_source] AVBR
       *[rejected] FEIL { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] milliwatt
        [3] D C S
        [4] desibel
        [5] ord i minuttet
        [6] forhold
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] FORH
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Mottaksfrekvens
        [2] Sendefrekvens
        [3] Modus
        [4] Passbåndbredde
        [5] V F O for mottak
        [6] V F O for sending
        [7] Splitt
        [8] Repeaterforskyving
        [9] Fininnstilling av mottaket
        [10] Fininnstilling av sending
        [11] Sendereffekt
        [12] C T C S S for sending
        [13] C T C S S for mottak
        [14] D C S for sending
        [15] D C S for mottak
        [16] C T C S S-koding
        [17] C T C S S-dekoding
        [20] Sendeknapp
        [21] Bærebølgedeteksjon
        [100] Lydforsterking
        [101] Radiofrekvensforsterking
        [102] Mikrofonforsterking
        [103] Støysperre
        [104] Kompresjon
        [105] Automatisk forsterkingsregulering
        [106] Mellomfrekvensforskyving
        [107] Forforsterker
        [108] Dempeledd
        [109] Støyreduksjon
        [110] Notchfilter
        [111] Nøklingshastighet
        [200] Antenne
        [300] Impulsstøysperre
        [301] Støyreduksjon aktiv
        [302] Automatisk notchfilter
        [303] Manuelt notchfilter
        [304] Kompressor aktiv
        [305] Antennetuner aktiv
        [306] Medlytt
        [307] Fininnstilling mottak aktiv
        [308] Fininnstilling sending aktiv
        [400] Kodarkjelde
        [401] Signalkjelde for dekoding
        [402] Programmeringskjelde for dekoding
        [403] Invertert D C S ved sending
        [404] Invertert D C S ved mottak
       *[other] Innstilling { $selector }
        }
    .morse = INNST { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Førespurde innstillingar.
        [applied] Brukte innstillingar.
        [observed] Avlesne innstillingar.
       *[memory] Minneinnstillingar.
        } { $available ->
        [0] Utilgjengelig.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] FORESP
        [applied] ANV
        [observed] AVL
       *[memory] MIN
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Mottaksfrekvens i hertz
        [tx_hz] Sendefrekvens i hertz
        [mode] Modus
        [bandwidth_hz] Passbånd i hertz
        [rx_vfo] V F O for mottak
        [tx_vfo] V F O for sending
        [split] Splitt aktiv
        [offset_hz] Forskyvning i hertz
        [rit_hz] Fininnstilling mottak i hertz
        [rit_enabled] Fininnstilling mottak aktiv
        [xit_hz] Fininnstilling sending i hertz
        [xit_enabled] Fininnstilling sending aktiv
        [power_mw] Effekt i milliwatt
        [channel] Kanal
        [encode_source] Kodarkjelde
        [encode_control_source] Styringskjelde for kodar
        [encode_enabled] Kodaren er aktiv
        [encode_ctcss_tenths_hz] C T C S S-kodingsfrekvens i hertz
        [encode_dcs_bits] D C S-kode for koding
        [encode_inverted] Koding invertert
        [decode_source] Dekodarkjelde
        [decode_control_source] Styringskjelde for dekodar
        [decode_enabled] Dekodaren er aktiv
        [decode_ctcss_tenths_hz] C T C S S-dekodingsfrekvens i hertz
        [decode_dcs_bits] D C S-kode for dekoding
        [decode_inverted] Dekoding invertert
        [tx_inhibited] Sending sperret
        [receive_permitted] Mottak tillate
        [serviced_ptt] Anvendt sendeknappstatus
        [running] Skanning er i gang
        [paused] Skanning sett på pause
        [list] Skanneliste
        [activity_hold] Skannestopp ved aktivitet
        [direction] Skanneretning
        [priority] Prioritetsminne
        [failed_memory] Minne som feilet
        [last_error] Siste skannefeil
        [deadline_ms] Tid til neste handling i millisekund
        [skipped] Oppføringar hoppa over
        [dwell_ms] Opphaldstid i millisekund
        [resume_delay_ms] Ventetid før framhald i millisekund
       *[memory] Gjeldande minne
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MIN
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Øvre sideband
            [4] Nedre sideband
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P i styreeininga
            [2] Ekstern
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P i styreeininga
            [2] Ekstern
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] utilgjengeleg
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Minne
       *[scans] Skanneliste
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MIN
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, kode { $selector }. Les { $read }, skriv { $write }. { $minimum } til { $maximum } { remote-unit.tts }, { $places } desimalar.
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Kode { $selector }, valg { $value }.
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Ingen fleire { $catalog ->
        [capabilities] innstillingar
        [memories] minne
       *[scans] skannelister
        }.
    .morse = SLUTT { $catalog ->
        [capabilities] SET
        [memories] MIN
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = Kommandosekvensen stoppa
    .tts = Kommandosekvensen stoppa
    .morse = MAKRO STOPPA

phone-authentication =
    .text = { $state ->
        [login] Tast postkassenummeret og trykk firkant
        [password] Tast PIN-koden, så firkant
        [authenticated] Logga inn i postkassa
        [unavailable] Den førespurde handlinga er utilgjengeleg
        [failed] Kommandoen mislukkast
       *[retry] Innlogging mislukkast. Tast postkassenummeret og firkant.
        }
    .tts = { $state ->
        [login] Tast postkassenummeret ditt og trykk firkant
        [password] Tast PIN-koden, så firkant
        [authenticated] Logga inn i postkassa
        [unavailable] Den førespurde handlinga er utilgjengeleg
        [failed] Kommandoen mislukkast
       *[retry] Innlogging mislukkast. Tast postkassenummeret og firkant.
        }
    .morse = { $state ->
        [login] POSTKASSE FIRKANT
        [password] PIN KODE FIRKANT
        [authenticated] INNLOGGA
        [unavailable] HANDLING IKKJE TILG
        [failed] KOMMANDOFEIL
       *[retry] INNLOGGINGSFEIL POSTKASSE FIRKANT
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Den førespurde handlinga er utilgjengeleg
        [muted] Lyd av
        [unmuted] Lyd på
        [failed] Kommandoen mislukkast
       *[completed] Kommando utført
        }
    .morse = { $result ->
        [unavailable] HANDLING IKKJE TILG
        [muted] LYD AV
        [unmuted] LYD PAA
        [failed] KOMMANDOFEIL
       *[completed] KOMMANDO OK
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] Linja er oppteken.
        [unanswered] Oppringinga vart ikkje svara på.
        [declined] Oppringinga vart avvist.
       *[failed] Oppringinga kunne ikkje fullførast.
        }
    .morse = OPPRINGINGSFEIL

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Tast postkassenummeret etterfølgd av { $terminator }.
        [pin] Tast PIN-koden, så { $terminator }. { voice-menu-back.tts }
        [retry] Innlogging mislukkast. Tast postkassenummeret og { $terminator }.
        [menu] { $voice ->
                [shown] Meldingar: 1. Legg att melding: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon til radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Kunngjeringar: 4.
               *[hidden] { "" }
            } Stadfest med { $terminator }.
        [folders] Innboks: 1. Lagra: 2. { voice-menu-back.tts }
        [inbox] Spel av: 1. Hopp over: 2. Lagre: 3. Slett: 4. { voice-menu-back.tts }
        [empty] Ingen fleire meldingar. { voice-menu-back.tts }
        [destination] Tast mottakaren sitt postkassenummer og { $terminator }. { voice-menu-back.tts }
        [record-rf] Hald sendeknappen inne for opptak. Slepp for å avslutte. { voice-menu-back.tts }
        [record-phone] Snakk etter tonen. Avslutt med { $terminator }. { voice-menu-back.tts }
        [review] Opptaket er klart. 1 spel av, 2 ta opp på nytt, 3 { $review_action ->
                [send] send
               *[save] lagre
            }. { voice-menu-back.tts }
        [saved] Lagra.
        [full] Meldingslageret er fullt.
        [interval] Intervall i minutt, etterfølgd av { $terminator }. { voice-menu-back.tts }
        [announcement] Ny kunngjering: 0. Eksisterande: 1. { voice-menu-back.tts }
       *[unavailable] Den førespurde handlinga er utilgjengeleg.
        }
    .morse = { $state ->
        [mailbox] Tast postkassenummeret etterfoelgd av { $terminator }.
        [pin] TAST PIN KODE SAA { $terminator } { voice-menu-back.morse }
        [retry] Innlogging mislukkast. Tast postkassenummeret og { $terminator }.
        [menu] { $voice ->
                [shown] Meldingar: 1. Legg att melding: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon til radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Kunngjoeringar: 4.
               *[hidden] { "" }
            } Stadfest med { $terminator }.
        [folders] Innboks: 1. Lagra: 2. { voice-menu-back.morse }
        [inbox] Spel av: 1. Hopp over: 2. Lagre: 3. Slett: 4. { voice-menu-back.morse }
        [empty] Ingen fleire meldingar. { voice-menu-back.morse }
        [destination] Tast mottakaren sitt postkassenummer og { $terminator }. { voice-menu-back.morse }
        [record-rf] Hald sendeknappen inne for opptak. Slepp for aa avslutte. { voice-menu-back.morse }
        [record-phone] Snakk etter tonen. Avslutt med { $terminator }. { voice-menu-back.morse }
        [review] Opptaket er klart. 1 spel av, 2 ta opp paa nytt, 3 { $review_action ->
                [send] send
               *[save] lagre
            }. { voice-menu-back.morse }
        [saved] Lagra.
        [full] Meldingslageret er fullt.
        [interval] Intervall i minutt, etterfoelgd av { $terminator }. { voice-menu-back.morse }
        [announcement] Ny kunngjoering: 0. Eksisterande: 1. { voice-menu-back.morse }
       *[unavailable] Den foerespurde handlinga er utilgjengeleg.
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Tilbake: tast { $back } null etterfølgd av { $terminator }.
    .morse = Tilbake: tast { $back } null etterfoelgd av { $terminator }.

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } har éi ny melding.
       *[other] { $callsign } har { $count } nye meldingar.
        }
    .morse = { $count ->
        [one] { $callsign } har ei ny melding.
       *[other] { $callsign } har { $count } nye meldingar.
        }

voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. Neste: 1. Intervall: 2. Nytt opptak: 3. { voice-menu-back.tts }
    .morse = { $name }. Neste: 1. Intervall: 2. Nytt opptak: 3. { voice-menu-back.morse }
