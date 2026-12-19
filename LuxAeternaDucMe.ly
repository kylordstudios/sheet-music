\version "2.24.0"
\header {
  title = "Lux Aeterna, Duc Me"
    subtitle = "Eternal Light, Lead Me for trebles and piano"
      composer = "Offered in prayer by Nicholas M. Kornoelje"
        tagline = ##f
        }
        \paper { #(set-paper-size "a4") }
        common = { \key d \major \time 6/8 }
        intro = { R2.*8 }
        verse = \relative c'' { a4\p d4 a4 | b4 g4 b4 | a2. | b4 fis4 b4 | a4 d4 e4 | fis4 e4 d4 | b4 a4 g4 | a2. | }
        chorus = \relative c'' { d4\mf e4 fis4 | e4 d4 cis4 | b4 d4 fis4 | e2. | d4 e4 fis4 | g4 fis4 e4 | d4 cis4 b4 | d2. | }
        bridge = \relative c'' { b4\p cis4 d4 | e4 d4 b4 | a4 b4 cis4 | d2. | b4 d4 e4 | fis4 e4 d4 | cis4 b4 cis4 | e2. | }
        finalChorus = \transpose d e \chorus
        lead = { \common \tempo "Flowing, ethereal" 4. = 66 \intro \mark \markup "I. Solo prayer" \verse \mark \markup "II. Eternal light" \chorus \mark \markup "III. Prayer" \verse \chorus \mark \markup "IV. Supplication" \bridge \key e \major \mark \markup "V. Eternal light" \finalChorus \finalChorus \relative c'' { e2.\pp | b2. | gis2. | e'2.\fermata | } }
        harmony = \relative c'' { fis4 a4 fis4 | g4 e4 g4 | fis2. | fis4 d4 fis4 | fis4 a4 cis4 | d4 cis4 a4 | g4 fis4 e4 | fis2. | }
        harmonyChorus = \relative c'' { a4 cis4 d4 | cis4 a4 a4 | g4 b4 d4 | cis2. | a4 cis4 d4 | e4 d4 cis4 | a4 a4 g4 | a2. | }
        harmonyBridge = \relative c'' { g4 a4 b4 | cis4 b4 g4 | fis4 g4 a4 | a2. | g4 b4 cis4 | d4 cis4 b4 | a4 g4 a4 | cis2. | }
        second = { \common R2.*16 \harmonyChorus \harmony \harmonyChorus \harmonyBridge \key e \major \transpose d e \harmonyChorus \transpose d e \harmonyChorus \relative c'' { b2. | gis2. | e2. | gis2.\fermata | } }
        thirdChorus = \relative c' { fis4 a4 a4 | a4 fis4 e4 | e4 g4 b4 | a2. | fis4 a4 a4 | b4 a4 g4 | fis4 e4 e4 | fis2. | }
        third = { \common R2.*16 \thirdChorus R2.*8 \thirdChorus R2.*8 \key e \major \transpose d e \thirdChorus \transpose d e \thirdChorus \relative c' { gis2. | e2. | b'2. | e,2.\fermata | } }
        descant = { \common R2.*48 \key e \major R2.*8 \relative c''' { b2.\p | gis2. | b2. | a2. | b2. | cis2. | b2. | b2. | gis2. | fis2. | e2. | e2.\fermata | } }
        words = \lyricmode {
         Pa -- ter nos -- ter, in cae -- lis, au -- di me, Do -- mi -- ne, cor me -- um ad te cla -- mat.
          Lux ae -- ter -- na, duc me, Je -- su, sal -- va me, in ma -- ni -- bus tu -- is, pax me -- a.
           Gra -- ti -- as a -- go ti -- bi, Pa -- ter, pro mi -- se -- ri -- cor -- di -- a tu -- a.
            Lux ae -- ter -- na, duc me, Je -- su, sal -- va me, in ma -- ni -- bus tu -- is, pax me -- a.
             In te spe -- ro, Do -- mi -- ne, ne de -- re -- lin -- quas me, ma -- ne sem -- per me -- cum.
              Lux ae -- ter -- na, duc me, Je -- su, sal -- va me, in ma -- ni -- bus tu -- is, pax me -- a.
               Lux ae -- ter -- na, duc me, Je -- su, sal -- va me, in ma -- ni -- bus tu -- is, pax me -- a.
                A -- men. A -- men.
                }
                arp = \relative c' { d8 fis a fis a fis | b, fis' b fis b fis | g, d' g d g d | a e' a e a e | d fis a fis a fis | e g b g b g | g, d' g d g d | a e' a e a e | }
                bass = \relative c { d2. | b2. | g2. | a2. | d2. | e2. | g,2. | a2. | }
                right = { \common \repeat unfold 6 { \arp } \key e \major \repeat unfold 2 { \transpose d e \arp } \relative c' { <e gis b>2.\pp | <e gis b>2. | <e gis b>2. | <e gis b>2.\fermata | } }
                left = { \common \repeat unfold 6 { \bass } \key e \major \repeat unfold 2 { \transpose d e \bass } \relative c { e2. | e2. | e2. | e2.\fermata | } }
                \score {
                 <<
                   \new ChoirStaff <<
                      \new Staff \with { instrumentName = "Descant (opt.)" shortInstrumentName = "Desc." } { \descant }
                         \new Staff \with { instrumentName = "Treble I / Solo" shortInstrumentName = "Tr. I" } { \new Voice = "solo" { \lead } }
                            \new Lyrics \lyricsto "solo" { \words }
                               \new Staff \with { instrumentName = "Treble II" shortInstrumentName = "Tr. II" } { \second }
                                  \new Staff \with { instrumentName = "Treble III" shortInstrumentName = "Tr. III" } { \third }
                                    >>
                                      \new PianoStaff \with { instrumentName = "Piano" } <<
                                         \new Staff { \right }
                                            \new Staff { \clef bass \left }
                                              >>
                                               >>
                                                \layout { }
                                                 \midi { }
                                                 }
